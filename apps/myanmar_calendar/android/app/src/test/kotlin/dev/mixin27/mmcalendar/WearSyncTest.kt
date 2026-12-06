package dev.mixin27.mmcalendar

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class WearSyncTest {
    private val json =
        """{"v":1,"city":"mandalay","bd":[{"d":"2026-12-25","n":"မမြ","a":30}]}"""

    @Test
    fun encodesTheJsonAsUtf8() {
        val bytes = WearSync.encode(json)!!
        assertArrayEquals(json.toByteArray(Charsets.UTF_8), bytes)
        // Myanmar names survive the round trip.
        assertEquals(json, String(bytes, Charsets.UTF_8))
    }

    @Test
    fun skipsWhatDartDidNotWrite() {
        assertNull(WearSync.encode(null))
        assertNull(WearSync.encode(""))
        assertNull(WearSync.encode("not json"))
        assertNull(WearSync.encode("""{"v":1}"""))
        assertNull(WearSync.encode("""{"bd":[]}"""))
    }

    @Test
    fun sendsAnEmptyListAndNoCity() {
        val empty = """{"v":1,"city":null,"bd":[]}"""
        assertArrayEquals(empty.toByteArray(Charsets.UTF_8), WearSync.encode(empty))
    }
}
