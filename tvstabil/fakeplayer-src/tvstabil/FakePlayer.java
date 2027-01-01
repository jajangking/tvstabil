package tvstabil;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Surface;

import androidx.media3.common.C;
import androidx.media3.common.MediaItem;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.common.VideoSize;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.DefaultHttpDataSource;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.hls.HlsMediaSource;
import androidx.media3.exoplayer.source.ProgressiveMediaSource;
import androidx.media3.exoplayer.source.MediaSource;

import java.util.Collections;

/**
 * Pengganti MediaPlayer berbasis ExoPlayer (drop-in subclass).
 * Aplikasi memanggil API MediaPlayer seperti biasa; di belakangnya
 * ExoPlayer yang memutar — termasuk HLS fMP4/CMAF (Vidio) yang
 * tidak bisa diputar MediaPlayer bawaan.
 *
 * URL khusus: "vidio:<streamid>" -> token di-mint di dalam app
 * oleh VidioMint (guest, tanpa server pendamping), di-refresh
 * otomatis saat error/ended/kedaluwarsa.
 */
public class FakePlayer extends MediaPlayer {
    private static final String UA =
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                    + "(KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36";

    private final ExoPlayer exo;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());

    private String dataSourceUrl;
    private String vidioId;
    private boolean vidioMode;
    private volatile boolean vidioBusy;
    private boolean preparedFired;
    private boolean wantPlay;
    private long lastRetryAt;

    private MediaPlayer.OnPreparedListener prepListener;
    private MediaPlayer.OnErrorListener errorListener;
    private MediaPlayer.OnInfoListener infoListener;
    private MediaPlayer.OnVideoSizeChangedListener videoSizeListener;
    private MediaPlayer.OnCompletionListener completionListener;

    public FakePlayer(Context context) {
        super();
        android.util.DisplayMetrics dm = context.getResources().getDisplayMetrics();
        int cap = Math.max(dm.widthPixels, dm.heightPixels);
        androidx.media3.exoplayer.trackselection.DefaultTrackSelector ts =
                new androidx.media3.exoplayer.trackselection.DefaultTrackSelector(context);
        ts.setParameters(ts.buildUponParameters().setMaxVideoSize(cap, cap).build());
        exo = new ExoPlayer.Builder(context)
                .setBandwidthMeter(new androidx.media3.exoplayer.upstream.DefaultBandwidthMeter.Builder(context)
                        .setInitialBitrateEstimate(4000000).build())
                .setTrackSelector(ts)
                .build();
        exo.addListener(new Player.Listener() {
            @Override
            public void onPlaybackStateChanged(int state) {
                if (state == Player.STATE_READY) {
                    if (infoListener != null) {
                        infoListener.onInfo(FakePlayer.this, 702, 0);
                    }
                    if (!preparedFired) {
                        preparedFired = true;
                        if (prepListener != null) {
                            prepListener.onPrepared(FakePlayer.this);
                        }
                    }
                } else if (state == Player.STATE_BUFFERING) {
                    if (infoListener != null) {
                        infoListener.onInfo(FakePlayer.this, 701, 0);
                    }
                } else if (state == Player.STATE_ENDED) {
                    if (vidioMode) {
                        startVidio(true);
                    } else if (completionListener != null) {
                        completionListener.onCompletion(FakePlayer.this);
                    }
                }
            }

            @Override
            public void onPlayerError(PlaybackException e) {
                Log.w("TVFake", "exo error: " + e.getMessage());
                if (vidioMode && !vidioBusy) {
                    startVidio(exo.getPlayWhenReady());
                    return;
                }
                // Pemulihan umum: coba putar ulang sumber yang sama
                // (proxy/minter akan me-refresh token) maksimal 1x per 30 dtk.
                long nowMs = android.os.SystemClock.uptimeMillis();
                if (dataSourceUrl != null && nowMs - lastRetryAt > 30000) {
                    lastRetryAt = nowMs;
                    Log.w("TVFake", "retry same source: " + dataSourceUrl);
                    exo.stop();
                    attach(dataSourceUrl);
                    exo.prepare();
                    if (wantPlay) {
                        exo.play();
                    }
                    return;
                }
                if (errorListener != null) {
                    errorListener.onError(FakePlayer.this, 1, e.errorCode);
                }
            }

            @Override
            public void onVideoSizeChanged(VideoSize vs) {
                if (videoSizeListener != null) {
                    videoSizeListener.onVideoSizeChanged(FakePlayer.this, vs.width, vs.height);
                }
            }
        });
    }

    private DataSource.Factory httpFactory() {
        return new DefaultHttpDataSource.Factory()
                .setUserAgent(UA)
                .setConnectTimeoutMs(15000)
                .setReadTimeoutMs(20000)
                .setAllowCrossProtocolRedirects(true);
    }

    private void attach(String url) {
        MediaItem item = MediaItem.fromUri(url);
        MediaSource ms;
        if (url.contains(".m3u8")) {
            ms = new HlsMediaSource.Factory(httpFactory()).createMediaSource(item);
        } else {
            ms = new ProgressiveMediaSource.Factory(httpFactory()).createMediaSource(item);
        }
        preparedFired = false;
        exo.setMediaSource(ms);
    }

    private void startVidio(final boolean resume) {
        if (vidioBusy) {
            return;
        }
        vidioBusy = true;
        final String id = vidioId;
        new Thread(new Runnable() {
            @Override
            public void run() {
                final String hls = VidioMint.mint(id, false);
                mainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        vidioBusy = false;
                        if (hls == null) {
                            if (errorListener != null) {
                                errorListener.onError(FakePlayer.this, 1, -1004);
                            }
                            return;
                        }
                        attach(hls);
                        exo.prepare();
                        if (resume || wantPlay) {
                            exo.play();
                        }
                    }
                });
            }
        }).start();
    }

    // ---- MediaPlayer API overrides (yang dipakai MainActivity) ----

    @Override
    public void setDataSource(String path) {
        dataSourceUrl = path;
        preparedFired = false;
        if (path != null && path.startsWith("vidio:")) {
            vidioMode = true;
            vidioId = path.substring("vidio:".length());
        } else {
            vidioMode = false;
            vidioId = null;
        }
    }

    @Override
    public void prepareAsync() {
        if (vidioMode) {
            startVidio(wantPlay);
            return;
        }
        if (dataSourceUrl == null) {
            return;
        }
        attach(dataSourceUrl);
        exo.prepare();
        if (wantPlay) {
            exo.play();
        }
    }

    @Override
    public void start() {
        wantPlay = true;
        exo.play();
    }

    @Override
    public void pause() {
        wantPlay = false;
        exo.pause();
    }

    @Override
    public void stop() {
        wantPlay = false;
        exo.stop();
        preparedFired = false;
    }

    @Override
    public void reset() {
        wantPlay = false;
        preparedFired = false;
        dataSourceUrl = null;
        vidioMode = false;
        vidioId = null;
        exo.stop();
        exo.clearMediaItems();
    }

    @Override
    public void release() {
        try {
            exo.release();
        } catch (Throwable ignored) {
        }
        try {
            super.release();
        } catch (Throwable ignored) {
        }
    }

    @Override
    public boolean isPlaying() {
        try {
            return exo.isPlaying();
        } catch (Throwable t) {
            return false;
        }
    }

    @Override
    public int getCurrentPosition() {
        try {
            long p = exo.getCurrentPosition();
            return p <= 0 ? 0 : (int) Math.min(p, Integer.MAX_VALUE);
        } catch (Throwable t) {
            return 0;
        }
    }

    @Override
    public int getDuration() {
        try {
            long d = exo.getDuration();
            if (d == C.TIME_UNSET || d <= 0) {
                return -1;
            }
            return (int) Math.min(d, Integer.MAX_VALUE);
        } catch (Throwable t) {
            return -1;
        }
    }

    @Override
    public void seekTo(int msec) {
        try {
            exo.seekTo(Math.max(0, msec));
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void setSurface(Surface surface) {
        try {
            exo.setVideoSurface(surface);
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void setWakeMode(Context context, int mode) {
        // Diurus WakeLock oleh aplikasi sendiri.
    }

    @Override
    public void setAudioAttributes(AudioAttributes attributes) {
        try {
            int usage = C.USAGE_MEDIA;
            int content = C.AUDIO_CONTENT_TYPE_MOVIE;
            if (attributes != null) {
                switch (attributes.getUsage()) {
                    case AudioAttributes.USAGE_GAME:
                        usage = C.USAGE_GAME;
                        break;
                    case AudioAttributes.USAGE_ASSISTANT:
                        usage = C.USAGE_ASSISTANT;
                        break;
                    case AudioAttributes.USAGE_ALARM:
                        usage = C.USAGE_ALARM;
                        break;
                    case AudioAttributes.USAGE_NOTIFICATION:
                        usage = C.USAGE_NOTIFICATION;
                        break;
                    default:
                        usage = C.USAGE_MEDIA;
                        break;
                }
                if (attributes.getContentType() == AudioAttributes.CONTENT_TYPE_MUSIC) {
                    content = C.AUDIO_CONTENT_TYPE_MUSIC;
                } else if (attributes.getContentType() == AudioAttributes.CONTENT_TYPE_SONIFICATION) {
                    content = C.AUDIO_CONTENT_TYPE_SONIFICATION;
                } else {
                    content = C.AUDIO_CONTENT_TYPE_MOVIE;
                }
            }
            exo.setAudioAttributes(
                    new androidx.media3.common.AudioAttributes.Builder()
                            .setUsage(usage)
                            .setContentType(content)
                            .build(),
                    true);
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void setOnPreparedListener(MediaPlayer.OnPreparedListener l) {
        prepListener = l;
    }

    @Override
    public void setOnErrorListener(MediaPlayer.OnErrorListener l) {
        errorListener = l;
    }

    @Override
    public void setOnInfoListener(MediaPlayer.OnInfoListener l) {
        infoListener = l;
    }

    @Override
    public void setOnVideoSizeChangedListener(MediaPlayer.OnVideoSizeChangedListener l) {
        videoSizeListener = l;
    }

    @Override
    public void setOnCompletionListener(MediaPlayer.OnCompletionListener l) {
        completionListener = l;
    }
}
