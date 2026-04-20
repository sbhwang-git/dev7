package egovframework.nfu.utlsch;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.apache.commons.lang3.time.DateUtils;
import org.apache.log4j.Logger;

import com.ibm.icu.util.ChineseCalendar;

public class CommonHoliday {
	
	private static Logger log = Logger.getLogger(CommonHoliday.class);
	
	private static byte[][] lunarBaseInfo = {
			{1, 2, 4, 1, 1, 2, 1, 2, 1, 2, 2, 1},   /* 1841 */
			{2, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1},
			{2, 2, 2, 1, 2, 1, 4, 1, 2, 1, 2, 1},
			{2, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1},
			{2, 1, 2, 1, 5, 2, 1, 2, 2, 1, 2, 1},
			{2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 2, 3, 2, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2},
			{2, 2, 1, 2, 1, 1, 2, 1, 2, 1, 5, 2},   /* 1851 */
			{2, 1, 2, 2, 1, 1, 2, 1, 2, 1, 1, 2},
			{2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 1, 2, 5, 2, 1, 2, 1, 2},
			{1, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1},
			{2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2},
			{1, 2, 1, 1, 5, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2, 2},
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2},
			{2, 1, 6, 1, 1, 2, 1, 1, 2, 1, 2, 2},
			{1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 1, 2},   /* 1861 */
			{2, 1, 2, 1, 2, 2, 1, 2, 2, 3, 1, 2},
			{1, 2, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 1, 2, 4, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 1, 2, 1, 1, 2, 2, 1, 2, 2, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 2},
			{1, 2, 2, 3, 2, 1, 1, 2, 1, 2, 2, 1},
			{2, 2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 2, 2, 1, 2, 1, 2, 1, 1, 5, 2, 1},
			{2, 2, 1, 2, 2, 1, 2, 1, 2, 1, 1, 2},   /* 1871 */
			{1, 2, 1, 2, 2, 1, 2, 1, 2, 2, 1, 2},
			{1, 1, 2, 1, 2, 4, 2, 1, 2, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 2, 1},
			{2, 2, 1, 1, 5, 1, 2, 1, 2, 2, 1, 2},
			{2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 2, 4, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 1, 2},
			{1, 2, 1, 2, 1, 2, 5, 2, 2, 1, 2, 1},   /* 1881 */
			{1, 2, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2},
			{1, 1, 2, 1, 1, 2, 1, 2, 2, 2, 1, 2},
			{2, 1, 1, 2, 3, 2, 1, 2, 2, 1, 2, 2},
			{2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 2, 1, 5, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 1, 2, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2},
			{1, 5, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2},   /* 1891 */
			{1, 1, 2, 1, 1, 5, 2, 2, 1, 2, 2, 2},
			{1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 5, 1, 2, 1, 2, 1, 2, 1},
			{2, 2, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1},
			{2, 1, 5, 2, 2, 1, 2, 1, 2, 1, 2, 1},
			{2, 1, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 5, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1},   /* 1901 */
			{2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 2, 3, 2, 1, 1, 2, 2, 1, 2},
			{2, 2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 1},
			{2, 2, 1, 2, 2, 1, 1, 2, 1, 2, 1, 2},
			{1, 2, 2, 4, 1, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1},
			{2, 1, 1, 2, 2, 1, 2, 1, 2, 2, 1, 2},
			{1, 5, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 2, 1, 1, 5, 1, 2, 2, 1, 2, 2},   /* 1911 */
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2},
			{2, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2},
			{2, 2, 1, 2, 5, 1, 2, 1, 2, 1, 1, 2},
			{2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1},
			{2, 3, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1},
			{2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 5, 2, 2, 1, 2, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2, 2},
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2},   /* 1921 */
			{2, 1, 2, 2, 3, 2, 1, 1, 2, 1, 2, 2},
			{1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 1, 2},
			{2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 1},
			{2, 1, 2, 5, 2, 1, 2, 2, 1, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2},
			{1, 5, 1, 2, 1, 1, 2, 2, 1, 2, 2, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 2},
			{1, 2, 2, 1, 1, 5, 1, 2, 1, 2, 2, 1},
			{2, 2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1},   /* 1931 */
			{2, 2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2},
			{1, 2, 2, 1, 6, 1, 2, 1, 2, 1, 1, 2},
			{1, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 4, 1, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 2, 1},
			{2, 2, 1, 1, 2, 1, 4, 1, 2, 2, 1, 2},
			{2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 2, 1, 2, 2, 4, 1, 1, 2, 1, 2, 1},   /* 1941 */
			{2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 1, 2},
			{1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2},
			{1, 1, 2, 4, 1, 2, 1, 2, 2, 1, 2, 2},
			{1, 1, 2, 1, 1, 2, 1, 2, 2, 2, 1, 2},
			{2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 1, 2},
			{2, 5, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 2, 1, 2, 1, 2, 3, 2, 1, 2, 1, 2},
			{2, 1, 2, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2},   /* 1951 */
			{1, 2, 1, 2, 4, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 1, 2, 2, 1, 2, 2, 1, 2, 2},
			{1, 1, 2, 1, 1, 2, 1, 2, 2, 1, 2, 2},
			{2, 1, 4, 1, 1, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 2, 1, 1, 5, 2, 1, 2, 2},
			{1, 2, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1},
			{2, 1, 2, 1, 2, 5, 2, 1, 2, 1, 2, 1},
			{2, 1, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2},   /* 1961 */
			{1, 2, 1, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 2, 3, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 1},
			{2, 2, 5, 2, 1, 1, 2, 1, 1, 2, 2, 1},
			{2, 2, 1, 2, 2, 1, 1, 2, 1, 2, 1, 2},
			{1, 2, 2, 1, 2, 1, 5, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1},
			{2, 1, 1, 2, 2, 1, 2, 1, 2, 2, 1, 2},
			{1, 2, 1, 1, 5, 2, 1, 2, 2, 2, 1, 2},   /* 1971 */
			{1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 2, 1},
			{2, 2, 1, 5, 1, 2, 1, 1, 2, 2, 1, 2},
			{2, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2},
			{2, 2, 1, 2, 1, 2, 1, 5, 2, 1, 1, 2},
			{2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 1},
			{2, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1},
			{2, 1, 1, 2, 1, 6, 1, 2, 2, 1, 2, 1},
			{2, 1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2, 2},   /* 1981 */
			{2, 1, 2, 3, 2, 1, 1, 2, 2, 1, 2, 2},
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2},
			{2, 1, 2, 2, 1, 1, 2, 1, 1, 5, 2, 2},
			{1, 2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2},
			{1, 2, 2, 1, 2, 2, 1, 2, 1, 2, 1, 1},
			{2, 1, 2, 2, 1, 5, 2, 2, 1, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2},
			{1, 2, 1, 1, 5, 1, 2, 1, 2, 2, 2, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 2},   /* 1991 */
			{1, 2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2},
			{1, 2, 5, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2},
			{1, 2, 2, 1, 2, 2, 1, 5, 2, 1, 1, 2},
			{1, 2, 1, 2, 2, 1, 2, 1, 2, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 1, 2, 3, 2, 2, 1, 2, 2, 2, 1},
			{2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 2, 1},
			{2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 1},
			{2, 2, 2, 3, 2, 1, 1, 2, 1, 2, 1, 2},   /* 2001 */
			{2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 2, 1, 2, 2, 1, 2, 1, 1, 2, 1, 2},
			{1, 5, 2, 2, 1, 2, 1, 2, 2, 1, 1, 2},
			{1, 2, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2},
			{1, 1, 2, 1, 2, 1, 5, 2, 2, 1, 2, 2},
			{1, 1, 2, 1, 1, 2, 1, 2, 2, 2, 1, 2},
			{2, 1, 1, 2, 1, 1, 2, 1, 2, 2, 1, 2},
			{2, 2, 1, 1, 5, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 1, 2, 2, 1, 2, 1, 1, 2, 1, 2, 1},   /* 2011 */
			{2, 1, 6, 2, 1, 2, 1, 1, 2, 1, 2, 1},
			{2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2},
			{1, 2, 1, 2, 1, 2, 1, 2, 5, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 2, 2, 1, 2, 2},
			{1, 1, 2, 1, 1, 2, 1, 2, 2, 1, 2, 2},
			{2, 1, 1, 2, 3, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2},
			{2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 2},
			{2, 1, 2, 5, 2, 1, 1, 2, 1, 2, 1, 2},
			{1, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1},   /* 2021 */
			{2, 1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2},
			{1, 5, 2, 1, 2, 1, 2, 2, 1, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 2, 1, 2, 2, 1},
			{2, 1, 2, 1, 1, 5, 2, 1, 2, 2, 2, 1},
			{2, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2},
			{1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 2},
			{1, 2, 2, 1, 5, 1, 2, 1, 1, 2, 2, 1},
			{2, 2, 1, 2, 2, 1, 1, 2, 1, 1, 2, 2},
			{1, 2, 1, 2, 2, 1, 2, 1, 2, 1, 2, 1},
			{2, 1, 5, 2, 1, 2, 2, 1, 2, 1, 2, 1},   /* 2031 */
			{2, 1, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 5, 2, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1},
			{2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2},
			{2, 2, 1, 2, 1, 4, 1, 1, 2, 1, 2, 2},
			{2, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2},
			{2, 2, 1, 2, 1, 2, 1, 2, 1, 1, 2, 1},
			{2, 2, 1, 2, 5, 2, 1, 2, 1, 2, 1, 1},
			{2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 2, 1},
			{2, 1, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2},   /* 2041 */
			{1, 5, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2},
			{1, 2, 1, 1, 2, 1, 1, 2, 2, 1, 2, 2}
	};
	
	
	
    /**
     * 음력날짜 구하기
     * @param date
     * @return
     */
    public static String getLunarDate(long date) {
        ChineseCalendar cc = new ChineseCalendar(new java.util.Date(date));
        String m = String.valueOf(cc.get(ChineseCalendar.MONTH) + 1);
        m = StringUtils.leftPad(m, 2, "0");
        String d = String.valueOf(cc.get(ChineseCalendar.DAY_OF_MONTH));
        d = StringUtils.leftPad(d, 2, "0");
        
        return m + d;
    }
    
    /**
     * 양력날짜 구하기
     * @param date
     * @return
     */
    public static String getSolarDate(String date) {
    	//2025-12-10. 2026/02/16이 설연휴로 표기 안되는현상. 음력 소월,대월 관련이라는데 로직이 어려워 하드코딩 처리
    	if("2025/12/30".equals(date)) {
    		date = "2025/12/29";
    	}
    	// lunarBaseInfo 기준으로 음력 계산. 년도 미달, 초과시 아래 방법으로 사용
    			String solarDateBaseInfo = getSolarDateBaseInfo(date);
    			if(solarDateBaseInfo == null) {
    				// 기존 음력 계산시 윤달 누락으로 계산 오류 발생
    				int year = Integer.parseInt(date.substring(0, 4));
    				int isLeapMonth = 0; //윤달판별 1->윤달 0->평달
    				if(year%4 ==0 && year%100 != 0 && year%400 == 0){
    				   isLeapMonth = 1;
    				}else{
    				   isLeapMonth = 0;
    				}

    				Calendar cal = Calendar.getInstance();
    				ChineseCalendar cc = new ChineseCalendar();
    				cc.set(ChineseCalendar.EXTENDED_YEAR, Integer.parseInt(date.substring(0, 4)) + 2637);
    				cc.set(ChineseCalendar.MONTH, Integer.parseInt(date.substring(5, 7)) - 1);
    				cc.set(ChineseCalendar.DAY_OF_MONTH, Integer.parseInt(date.substring(8,10)));
    				cc.set(ChineseCalendar.IS_LEAP_MONTH, isLeapMonth); //음력윤달여부 셋팅
    				cal.setTimeInMillis(cc.getTimeInMillis());
    				  
    				SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd");
    				String solarDate = sdf.format(cal.getTime());
    				
    				return solarDate;
    			} else {
    				return solarDateBaseInfo;
    			}
    }
    
    
    /**
     * 양력날짜 구하기 (1841년 ~ 2043년)
     * @param date
     * @return solarDate
     */
    public static String getSolarDateBaseInfo(String date) {
    	String solarDate = "";
    	
		// 1841년에서 2043년까지 지원
		int fromYear = 1841;
		int toYear = 2043;
		int lyear = Integer.parseInt(date.substring(0, 4)); // 년
		int lmonth = Integer.parseInt(date.substring(5, 7)); // 월
		int lday = Integer.parseInt(date.substring(8,10)); // 일
		int[] md = {31,0,31,30,31,30,31,31,30,31,30,31};

		// 년도 미달, 초과시 null 리턴
		if(lyear < fromYear || lyear > toYear) {
			return null;
		}
			
		int y1 = lyear - fromYear; // 기준년
        int m1 = lmonth - 1;
        int td = 0;
        int i = 0;
        int j = 0;
        
		for (i=0; i<y1; i++) {
			for (j=0; j<12; j++) {
				switch (lunarBaseInfo[i][j]) {
					case 1:
						td = td + 29;
						break;
					case 2:
						td = td + 30;
						break;
					case 3:
						td = td + 58;    // 29+29
						break;
					case 4:
						td = td + 59;    // 29+30
						break;
					case 5:
						td = td + 59;    // 30+29
						break;
					case 6:
						td = td + 60;    // 30+30
						break;
					default : 
						break;
				}
			}
		}
		
		for (j=0; j<m1; j++) {
			switch (lunarBaseInfo[y1][j]) {
				case 1:
					td = td + 29;
					break;
				case 2:
					td = td + 30;
					break;
				case 3:
					td = td + 58;    // 29+29
					break;
				case 4:
					td = td + 59;    // 29+30
					break;
				case 5:
					td = td + 59;    // 30+29
					break;
				case 6:
					td = td + 60;    // 30+30
					break;
				default : 
					break;
			}
		}
		
		td =  td + lday + 22;
		 // td : 1841 년 1 월 1 일 부터 원하는 날짜까지의 전체 날수의 합
		y1 = 1840;
		
		int y2 = 0;
		do {
			y1 = y1 +1;
			if  ((y1 % 400 == 0) || ((y1 % 100 != 0) && (y1 % 4 == 0))) {
				y2 = 366;
			} else {
				y2 = 365;
			}
			if (td <= y2) {
				break;
			} else {
				td = td- y2;
			}
		} while(true);
		
		md[1] = y2 -337;
		m1 = 0;
		do {
			m1= m1 + 1;
			if (td <= md[m1-1]) {
				break;
			} else {
				td = td - md[m1-1];
			}
		} while(true);
		
		String day = "";
		String month = "";
		 
		if(m1 < 10){
			month = "0"+Integer.toString(m1);
		} else {
			month = Integer.toString(m1);
		}
		
		if(td < 10) {
			day = "0"+Integer.toString(td);
		} else {
			day = Integer.toString(td);
		}
		
		solarDate = Integer.toString(y1) + "/" + month + "/" +day;
		
    	return solarDate;
    }
    
    /**
     * 법정휴일( 공휴일 )
     * @param date
     * @return
     */
    public static List isLegalHoliday() {
    	String yyyy = CommonUtil.getYear();
    	return isLegalHoliday(yyyy);
    }
    public static List isLegalHoliday(String yyyy) {
        
        //공휴일 리스트
        List holidayList = new ArrayList();
        
        //현재년도
        String year = yyyy;
        
        //작년도
        String preYear = Integer.toString(Integer.parseInt(yyyy)-1);
        
        //양력 공휴일 설정
        String[] solarDt = {year+"/01/01", year+"/03/01", year+"/05/01", year+"/05/05", year+"/06/06", year+"/08/15",  year+"/10/01", year+"/10/03",year+"/10/09",year+"/12/25" };
        String[] solarNm = {"신정", "삼일절", "노동절", "어린이날", "현충일","광복절","국군의날","개천절","한글날","크리스마스"};

        //양력 공휴일 리스트 추가
        HashMap soMap = new HashMap();
        for ( int so = 0 ; so < solarDt.length ; so ++){
        	soMap.put("bgnde", solarDt[so]);
        	soMap.put("schdulTitle", solarNm[so]);
        	holidayList.add(soMap);
        	soMap = new HashMap();
        }
        
	    //음력 공휴일 설정
        String[] lunarDt = {preYear+"/12/30",year+"/01/01", year+"/01/02", year+"/04/08", year+"/08/14", year+"/08/15", year+"/08/16"};
        String[] lunarNm = {"설날연휴","설날", "설날연휴", "부처님오신날", "추석연휴", "추석","추석연휴"};
        
        HashMap luMap = new HashMap();
        for ( int lu = 0 ; lu < lunarDt.length ; lu++){
        	  
        	  //음력 날짜 양력으로 변환
        	  String date = getSolarDate(lunarDt[lu]);
        	  //공휴일 리스트에 추가
        	  luMap.put("bgnde",date);        	  
        	  luMap.put("schdulTitle",lunarNm[lu]);
        	  holidayList.add(luMap);
        	  luMap = new HashMap();
        }
        return holidayList;
    }
    
    /**
     * 주말 (토,일)
     * @param date
     * @return
     */
    public static String isWeekend(long date) {
        String result = "";
        
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(date);
        
        //SUNDAY:1 SATURDAY:7
        int dayOfWeek = calendar.get(Calendar.DAY_OF_WEEK);
        if ( dayOfWeek == Calendar.SATURDAY) {
            result = "sat";
        }
        if ( dayOfWeek == Calendar.SUNDAY) {
        	result = "sun";
        }
        
        return result;
    }
    
    /**
     * 대체공휴일
     * (설날 연휴와 추석 연휴가 다른 공휴일과 겹치는 경우 그 날 다음의 첫 번째 비공휴일을 공휴일로 하고, 어린이날이 토요일 또는 다른 공휴일과 겹치는 경우 그 날 다음의 첫 번째 비공휴일을 공휴일로 함)
     * @param date
     * @return
     */
    public static List isAlternative() {
    	String yyyy = CommonUtil.getYear();
    	return isAlternative(yyyy);
    }
    public static List isAlternative(String yyyy) {
    	
    	//현재년도
    	String year = yyyy;
    	
    	//날짜설정
    	java.util.Date d = null;
    	Calendar calendar = Calendar.getInstance();
    	SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd");
    	String sdDate = "";
    	
    	//대체 휴일
    	String anDate = "";
    	
    	//양력변환 날짜 설정
    	String srchDt = "";
    	
    	//1. 어린이날
    	try {
			d = DateUtils.parseDate(year+"0505", "yyyyMMdd");
		} catch (ParseException e) {
			log.debug("CommonHoliday [ isAlternative ] ParseException : "+e.getMessage());
		}
    	
        if ( isWeekend(d.getTime()).equals("sat") ) {
        	d = DateUtils.addDays(d, 2);
        	sdDate = sdf.format(d);
            anDate += sdDate+",";
        }
        else if ( isWeekend(d.getTime()).equals("sun") ) {
        	d = DateUtils.addDays(d, 1);
        	sdDate = sdf.format(d);
            anDate += sdDate+",";
        }
        //2. 설
        
        //설 양력 날짜 변환
        srchDt = year+"/12/30";
        srchDt = getSolarDate(srchDt);
        d = new java.util.Date(srchDt);
        calendar.setTime(d);
        if ( calendar.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
        	d = DateUtils.addDays(d, 3);
        	sdDate = sdf.format(d);
            anDate += sdDate+",";
        }
        
        srchDt = year+"/01/01";
        srchDt = getSolarDate(srchDt);
        d = new java.util.Date(srchDt);
        calendar.setTime(d);
        if ( calendar.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
        	d = DateUtils.addDays(d, 2);
        	sdDate = sdf.format(d);
        	anDate += sdDate+",";
        }
        
        srchDt = year+"/01/02";
        srchDt = getSolarDate(srchDt);
        d = new java.util.Date(srchDt);
        calendar.setTime(d);
        if ( calendar.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
        	d = DateUtils.addDays(d, 1);
        	sdDate = sdf.format(d);
        	anDate += sdDate+",";
        }
        
            
        //3. 추석
         
        //추석 양력 날짜 변환
        srchDt = year+"/08/14";
        srchDt = getSolarDate(srchDt);
        d = new java.util.Date(srchDt);
        calendar.setTime(d);
        if ( calendar.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
        	d = DateUtils.addDays(d, 3);
        	sdDate = sdf.format(d);
        	anDate += sdDate+",";
        }
        
        srchDt = year+"/08/15";
        srchDt = getSolarDate(srchDt);
        d = new java.util.Date(srchDt);
        calendar.setTime(d);
        if ( calendar.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
        	d = DateUtils.addDays(d, 2);
        	sdDate = sdf.format(d);
        	anDate += sdDate+",";
        }
        
        srchDt = year+"/08/16";
        srchDt = getSolarDate(srchDt);
        d = new java.util.Date(srchDt);
        calendar.setTime(d);
        if ( calendar.get(Calendar.DAY_OF_WEEK) == Calendar.SUNDAY) {
        	d = DateUtils.addDays(d, 1);
        	sdDate = sdf.format(d);
        	anDate += sdDate+",";
        }
        
        //대체휴일 리스트 설정
        List anList = new ArrayList();
        HashMap anMap = new HashMap();
        String [] anDateArr = anDate.split(",");
        for ( int an = 0 ; an < anDateArr.length ; an++){
        	
        	 	if (!anDateArr[an].equals("")){
        	 		anMap.put("bgnde", anDateArr[an]);
        	 		anMap.put("schdulTitle", "대체휴일");
        	 		anList.add(an,anMap);
        	 		anMap = new HashMap();
        	 	}
        }
            
        return anList;
    }
    
}
