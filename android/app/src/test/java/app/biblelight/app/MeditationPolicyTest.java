package app.biblelight.app;

import org.junit.Test;
import static org.junit.Assert.*;

public class MeditationPolicyTest {
    @Test public void cacheNeverExceeds25MiB() { assertEquals(26_214_400L, MeditationPolicy.CACHE_BYTES); }
    @Test public void prebufferTargetsAtLeastThreeMinutes() { assertEquals(180_000, MeditationPolicy.MIN_BUFFER_MS); }
    @Test public void prebufferStopsAtFiveMinutes() { assertEquals(300_000, MeditationPolicy.MAX_BUFFER_MS); }
    @Test public void memoryBufferIsBounded() { assertEquals(8_388_608, MeditationPolicy.MEMORY_BUFFER_BYTES); }
    @Test public void lowStorageDisablesDiskWrites() {
        assertFalse(MeditationPolicy.mayCache(104_857_599L));
        assertTrue(MeditationPolicy.mayCache(104_857_600L));
    }
    @Test public void expiredCreditStopsEvenInBackground() {
        assertFalse(MeditationPolicy.mayPlay(1000, 1000, 0));
        assertTrue(MeditationPolicy.mayPlay(999, 1000, 0));
    }
    @Test public void sleepDeadlineStopsEvenInBackground() {
        assertFalse(MeditationPolicy.mayPlay(1000, 0, 1000));
        assertTrue(MeditationPolicy.mayPlay(999, 0, 1000));
    }
    @Test public void premiumHasNoCreditDeadline() { assertTrue(MeditationPolicy.mayPlay(Long.MAX_VALUE, 0, 0)); }
}