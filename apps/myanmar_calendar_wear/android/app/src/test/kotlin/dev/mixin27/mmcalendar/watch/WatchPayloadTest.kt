package dev.mixin27.mmcalendar.watch

import java.time.LocalDate
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class WatchPayloadTest {
    private fun day(date: String, extra: String = "") =
        """{"d":"$date","wd":1,"my":"Wagaung Waxing 5","ln":"5","ph":0,"il":0.3,"hol":[],"sab":0$extra}"""

    private fun payload(vararg days: String) =
        """
        {"lang":"en","s":{"today":"Today","tomorrow":"Tomorrow","inDays":"in {n} days",
        "digits":"0123456789","weekdays":["Sun","Mon","Tue","Wed","Thu","Fri","Sat"],
        "monthsShort":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],
        "moonPhases":["Waxing","Full moon","Waning","New moon"]},
        "days":[${days.joinToString(",")}],"upcoming":[]}
        """.trimIndent()

    @Test
    fun readsLentSunAndBirthdays() {
        val json =
            payload(
                day(
                    "2026-08-10",
                    ""","lt":"Lent day 13 of 89","sun":"Sunrise 5:58 · Sunset 6:39",""" +
                        """"bd":[{"n":"Ma Hla's birthday","a":"Turns 30"}]""",
                ),
            )
        val day = WatchPayload.parse(json)!!.day(LocalDate.parse("2026-08-10"))!!
        assertEquals("Lent day 13 of 89", day.lt)
        assertEquals("Sunrise 5:58 · Sunset 6:39", day.sun)
        assertEquals("Sunrise 5:58", day.sunrise)
        assertEquals(1, day.bd.size)
        assertEquals("Ma Hla's birthday", day.bd[0].name)
        assertEquals("Turns 30", day.bd[0].age)
    }

    @Test
    fun leavesThemOutOnAPlainDay() {
        val day = WatchPayload.parse(payload(day("2026-12-07")))!!.day(LocalDate.parse("2026-12-07"))!!
        assertNull(day.lt)
        assertNull(day.sun)
        assertNull(day.sunrise)
        assertTrue(day.bd.isEmpty())
    }
}
