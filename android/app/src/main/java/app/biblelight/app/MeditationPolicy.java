package app.biblelight.app;

/** Bounds apply only to disposable audio; bundled Bible data is never touched. */
public final class MeditationPolicy {
    public static final long CACHE_BYTES = 25L * 1024 * 1024;
    public static final int MEMORY_BUFFER_BYTES = 8 * 1024 * 1024;
    public static final int MIN_BUFFER_MS = 180_000;
    public static final int MAX_BUFFER_MS = 300_000;
    public static final long MIN_FREE_BYTES = 100L * 1024 * 1024;
    private MeditationPolicy() {}
    public static boolean mayCache(long usableBytes) { return usableBytes >= MIN_FREE_BYTES; }
    public static boolean mayPlay(long now, long creditDeadline, long sleepDeadline) {
        return (creditDeadline == 0 || now < creditDeadline) && (sleepDeadline == 0 || now < sleepDeadline);
    }
}