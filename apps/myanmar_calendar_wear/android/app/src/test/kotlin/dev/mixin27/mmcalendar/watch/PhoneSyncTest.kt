package dev.mixin27.mmcalendar.watch

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class PhoneSyncTest {
    @Test
    fun decodesWhatThePhoneSends() {
        val json = """{"v":1,"city":"yangon","bd":[{"d":"2026-12-25","n":"မမြ","a":30,"m":true}]}"""
        assertEquals(json, PhoneSync.decode(json.toByteArray(Charsets.UTF_8)))
    }

    @Test
    fun ignoresAnythingElse() {
        assertNull(PhoneSync.decode(null))
        assertNull(PhoneSync.decode(ByteArray(0)))
        assertNull(PhoneSync.decode("[1,2]".toByteArray()))
        assertNull(PhoneSync.decode("""{"v":1,"city":"yangon"}""".toByteArray()))
    }
}
