package egovframework.nfu.utlsch;

import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Vector;

import org.apache.log4j.Logger;

/**
 * 유용한 static method들을 포함한다.
 * 
 * @author klframe
 * @version 1.0
 */
public class UtilsCalendar {
	
	static Logger log = Logger.getLogger(UtilsCalendar.class);
	
	/**
	 *  현재일 리턴하기
	 */
	public static String getDate(){
		StringBuffer wDate = new StringBuffer();
		
		Calendar wNow = Calendar.getInstance();
		int wYear    = wNow.get(Calendar.YEAR);
		int wMonth   = wNow.get(Calendar.MONTH) + 1;
		int wDay     = wNow.get(Calendar.DATE);
		
		wDate.append(wYear + "/");
		
		if(wMonth < 10) wDate.append("0");
		wDate.append(wMonth + "/");
		
		if(wDay < 10) wDate.append("0");
		wDate.append("" + wDay);
		
		return wDate.toString();
	}
	  
	/**
	 * 텍스트를 지정된 길이 만큼 자르기
	 *
	 * @param  reqValue  원본문자열
	 * @param  reqSize    일정하게 잘라낼 Byte크기
	 * @see  
	 * <pre>
	 * 문자열이 잘릴경우 끝네 "..." 로 표시함
	 * </pre>
	 */
	public static String getCutString(String reqValue, int reqSize){
		return getCutString(reqValue, reqSize, "...");
	}
	  
	/**
	 * 텍스트를 지정된 길이 만큼 자르기
	 *
	 * @param  reqValue  원본문자열
	 * @param  reqSize    일정하게 잘라낼 Byte크기
	 * @param  reqTailStr  문자열이 잘릴 경우 끝에 표현할 문자열
	 */
	public static String getCutString(String reqValue, int reqSize, String reqTailStr){
		if(reqValue == null) return "";
	    String wValue = new String(reqValue);
	    
	    while(wValue.getBytes().length > reqSize){
	    	wValue = wValue.substring(0, wValue.length() - 1);
	    }

	    if (!reqValue.equals(wValue)){wValue = wValue + reqTailStr;}

	    return wValue;
	}
	  
	/**
	 * 문자열이 null일때 다른 문자열을 리턴한다.
	 * 
	 * @param str	문자열
	 * @param ifNull	null일때 반환할 문자열
	 * @return 문자열
	 */
	public static String nvl(String str, String ifNull){
		if (str == null || str.equals("null"))
			return ifNull;

		return str;
	}

	/**
	 * 문자열이 null일때 ""를 리턴한다.
	 * 
	 * @param str	문자열
	 * @return 문자열
	 */
	public static String nvl(String str){
		if (str == null || str.equals("null"))
			return "";

		return str;
	}
		
	/**
	 * 문자열 찾기 함수
	 *
	 * @param  reqString  원본문자열
	 * @param  reqPattern  찾을 문자열
	 */
	public static boolean find(String reqString, String reqPattern){
		if(reqString == null || reqPattern == null) return false;
			
		String wUPPER = reqString.toUpperCase();
		String wPattern = reqPattern.toUpperCase();

		int wStart = 0;
		int wEnd = 0;

		wEnd = wUPPER.indexOf(wPattern, wStart);
		if(wEnd >= 0){
			return true;
		}

		return false;
	}
		  
	// 달력에서 공휴일 체크
	public static String GetOffDay(Vector _veList, String _strDate){
		for(int i=0;i<_veList.size();i++){
			String strOffDay = (String)_veList.get(i);
			Vector veData    = GetEleFromString(strOffDay, ",");
			String strDate	 = "" + veData.get(0);
			String strName   = "" + veData.get(1);

			if(strDate.equals(_strDate))
				return strName;
		}
		return "";
	}
	  
	/**
	 *  문자열 분리
	 */
	public static Vector GetEleFromString(String _strData, String _strSplit){
		Vector	veResult = new Vector();
		String	strBuf = "";

		if(_strData == null || _strData.equals(""))
			return veResult;

		for(int i=0;i<_strData.length();i++){
			if(_strSplit.equals("" + _strData.charAt(i))){
				veResult.add(strBuf);
				strBuf = "";
			}
			else{
				strBuf += _strData.charAt(i);
			}
		}

		veResult.add(strBuf);

		return veResult;
	}

	/**
	 *  현재년도 리턴하기
	 */
	public static String getYear(){
		StringBuffer wDate = new StringBuffer();

		Calendar wNow = Calendar.getInstance();
		int wYear    = wNow.get(Calendar.YEAR);
		wDate.append(wYear);
	    
		return wDate.toString();

	}
	  
	/**
	 *  현재월 리턴하기
	 */
	public static String getMonth(){
		StringBuffer wDate = new StringBuffer();
		
		Calendar wNow = Calendar.getInstance();
		int wYear    = wNow.get(Calendar.YEAR);
		int wMonth   = wNow.get(Calendar.MONTH) + 1;
		
		wDate.append(wYear + "/");
		
		if(wMonth < 10) wDate.append("0");
		wDate.append(wMonth);
		
		return wDate.toString();
	}

	//공휴일(수동)
	public static Vector GetOffList(){
		Vector veOffList = new Vector();

		veOffList.addElement("2014/01/01, 신정");
		veOffList.addElement("2014/01/30, 설날");
		veOffList.addElement("2014/01/31, 설날");
		veOffList.addElement("2014/03/01, 삼일절");
		veOffList.addElement("2014/05/05, 어린이날");
		veOffList.addElement("2014/05/06, 석가탄신일");
		veOffList.addElement("2014/06/06, 현충일");
		veOffList.addElement("2014/08/15, 광복절");
		veOffList.addElement("2014/09/08, 추석");
		veOffList.addElement("2014/09/09, 추석");
		veOffList.addElement("2014/10/03, 개천절");
		veOffList.addElement("2014/10/09, 한글날");			
		veOffList.addElement("2014/12/25, 성탄절");
			
		veOffList.addElement("2015/01/01, 신정");
		veOffList.addElement("2015/02/18, 설날");
		veOffList.addElement("2015/02/19, 설날");
		veOffList.addElement("2015/02/20, 설날");
		veOffList.addElement("2015/05/05, 어린이날");
		veOffList.addElement("2015/05/25, 석가탄신일");
		veOffList.addElement("2015/09/28, 추석");
		veOffList.addElement("2015/09/29, 추석");
		veOffList.addElement("2015/10/09, 한글날");
		veOffList.addElement("2015/12/25, 성탄절");
			
		veOffList.addElement("2016/01/01, 신정");
		veOffList.addElement("2016/02/08, 설날");
		veOffList.addElement("2016/02/09, 설날");
		veOffList.addElement("2016/02/10, 설날");
		veOffList.addElement("2016/03/01, 삼일절");
		veOffList.addElement("2016/05/05, 어린이날");
		veOffList.addElement("2016/06/06, 현충일");
		veOffList.addElement("2016/08/15, 광복절");
		veOffList.addElement("2016/09/14, 추석");
		veOffList.addElement("2016/09/15, 추석");
		veOffList.addElement("2016/09/16, 추석");
		veOffList.addElement("2016/10/03, 개천절");
			
		return veOffList;
	}
	
	//공휴일(자동)
	public static Vector getVectorHolyDay(){		   
		// 달력 날짜 계산
		Vector veOffList = new Vector();
		
		String strStateYear = getYear();
		int endYear = Integer.parseInt(strStateYear)+10;
		
		// 휴일
		for(int i=2011; i<endYear; i++)
		{
			String strYear = ""+i;
			
			if(i>2012)
			{
				veOffList.addElement(strYear+"/10/09, 한글날");
			}
			veOffList.addElement(strYear+"/01/01, 신정");
			veOffList.addElement(strYear+"/03/01, 삼일절");
			veOffList.addElement(strYear+"/05/05, 어린이날");
			veOffList.addElement(strYear+"/06/06, 현충일");
			veOffList.addElement(strYear+"/08/15, 광복절");
			veOffList.addElement(strYear+"/10/03, 개천절");
			veOffList.addElement(strYear+"/12/25, 성탄절");
				
			// 구정하루전날 찾기
			String strA = ChangeDay.getSolarCalendar((Integer.parseInt(strYear)-1)+"1228","B");
			String strB = ChangeDay.getSolarCalendar((Integer.parseInt(strYear)-1)+"1229","B");
			String strC = ChangeDay.getSolarCalendar((Integer.parseInt(strYear)-1)+"1230","B");
			String strD = ChangeDay.getSolarCalendar((Integer.parseInt(strYear)-1)+"1231","B");
			String strE = ChangeDay.getSolarCalendar(strYear+"0101","B");
			String strRealDay = strD;
				
			String strRealDayCheck = "";
			
			if(strE.equals(strD))
			{
				strRealDay = strC;
				strRealDayCheck = (Integer.parseInt(strYear)-1)+"1230";
			}
			else if(strE.equals(strC))
			{
				strRealDay = strB;
				strRealDayCheck = (Integer.parseInt(strYear)-1)+"1229";
			}
			else if(strE.equals(strB))
			{
				strRealDay = strA;
				strRealDayCheck = (Integer.parseInt(strYear)-1)+"1228";
			}
				
			// 설
			String strDay01 = strRealDay;
			String strDay02 = ChangeDay.getSolarCalendar(strYear+"0101","B");
			String strDay03 = ChangeDay.getSolarCalendar(strYear+"0102","B");
			
			veOffList.addElement(strDay01+", 설날");
			veOffList.addElement(strDay02+", 설날");
			veOffList.addElement(strDay03+", 설날");
			
			// 대체휴일(설날)
			/*if( i > 2014 ){
				// 요일계산
				String day01Check = nvl(Utils.getDayOfTheWeek(ChangeDay.getSolarCalendar(strRealDayCheck,"B")));
				String day02Check = nvl(Utils.getDayOfTheWeek(ChangeDay.getSolarCalendar(strYear+"0101","B")));
				String day03Check = nvl(Utils.getDayOfTheWeek(ChangeDay.getSolarCalendar(strYear+"0102","B")));

				if( day01Check.equals("토") || day01Check.equals("일") ||
					day02Check.equals("토") || day02Check.equals("일") ||
					day03Check.equals("토") || day03Check.equals("일")){
						
					
					veOffList.addElement(ChangeDay.getSolarCalendar(strYear+"0103","B")+", 설날(대체휴일)");
				}
			}*/

			// 석가탄신일
			String strDay04 = ChangeDay.getSolarCalendar(strYear+"0408","B");
			veOffList.addElement(strDay04+", 석가탄신일");
				
			// 추석
			String strDay05 = ChangeDay.getSolarCalendar(strYear+"0814","B");
			String strDay06 = ChangeDay.getSolarCalendar(strYear+"0815","B");
			String strDay07 = ChangeDay.getSolarCalendar(strYear+"0816","B");
			veOffList.addElement(strDay05+", 추석");
			veOffList.addElement(strDay06+", 추석");
			veOffList.addElement(strDay07+", 추석");

			// 대체휴일(추석)
			/*if( i > 2014 ){
				// 요일계산
				String day05Check = nvl(Utils.getDayOfTheWeek(ChangeDay.getSolarCalendar(strYear+"0814","B")));
				String day06Check = nvl(Utils.getDayOfTheWeek(ChangeDay.getSolarCalendar(strYear+"0815","B")));
				String day07Check = nvl(Utils.getDayOfTheWeek(ChangeDay.getSolarCalendar(strYear+"0816","B")));
					
				if( day05Check.equals("토") || day05Check.equals("일") ||
					day06Check.equals("토") || day06Check.equals("일") ||
					day07Check.equals("토") || day07Check.equals("일")){
						
					
					veOffList.addElement(ChangeDay.getSolarCalendar(strYear+"0817","B")+", 추석(대체휴일)");
				}
			}*/

		}
			
		// 2014년도 대체휴일
		veOffList.addElement("2014/09/10, 추석(대체휴일)");			
		// 2015년도 대체휴일
		veOffList.addElement("2015/09/29, 추석(대체휴일)");
		// 2016년도 대체휴일
		veOffList.addElement("2016/02/10, 설날(대체휴일)");		
		//2017년도 대체휴일
		veOffList.addElement("2017/10/02, (임시공휴일)");
		veOffList.addElement("2017/10/06, 추석(대체휴일)");		
		
		//2018~2035년도 대체휴일
		veOffList.addElement("2018/05/07, 어린이날(대체휴일)");
		veOffList.addElement("2018/06/13, (지방선거)");
		veOffList.addElement("2018/09/26, 추석(대체휴일)");		
		veOffList.addElement("2019/05/06, 대체휴일");		
		veOffList.addElement("2020/01/27, 대체휴일");		
		veOffList.addElement("2022/09/12, 대체휴일");		
		veOffList.addElement("2023/01/24, 대체휴일");		
		veOffList.addElement("2025/05/06, 대체휴일");
		veOffList.addElement("2025/10/08, 대체휴일");		
		veOffList.addElement("2027/02/09, 대체휴일");		
		veOffList.addElement("2028/10/05, 대체휴일");		
		veOffList.addElement("2029/05/07, 대체휴일");
		veOffList.addElement("2029/09/24, 추석(대체휴일)");		
		veOffList.addElement("2030/02/05, 설날(대체휴일)"); 
		veOffList.addElement("2030/05/06, 어린이날(대체휴일)");		 
		veOffList.addElement("2032/09/21, 추석(대체휴일)");
		veOffList.addElement("2033/02/02, 설날(대체휴일)");		
		veOffList.addElement("2034/02/21, 설날(대체휴일)"); 
		veOffList.addElement("2035/05/07, 어린이날(대체휴일)"); 
		veOffList.addElement("2035/09/18, 추석(대체휴일)");		
		
		return veOffList;
	}
	
	/**
	 *  특정날짜에서 날짜 더하기
	 * @throws ParseException 
	 */
	public static String getAddDate(String strDate, int plusNum){
		StringBuffer wDate = new StringBuffer();		
		Calendar wNow = Calendar.getInstance();
		DateFormat df = new SimpleDateFormat("yyyy/MM/dd");
		Date date = null;
		try {
			date = df.parse(strDate);
		} catch (ParseException e) {
			log.debug(e.getClass().getName() +" [getAddDate]");
		}
		wNow.setTime(date);
		wNow.add(Calendar.DATE, plusNum);		
		int wYear    = wNow.get(Calendar.YEAR);
		int wMonth   = wNow.get(Calendar.MONTH) + 1;
		int wDay     = wNow.get(Calendar.DATE);
		
		wDate.append(wYear + "/");
		
		if(wMonth < 10) wDate.append("0");
		wDate.append(wMonth + "/");
		
		if(wDay < 10) wDate.append("0");
		wDate.append("" + wDay);
		
		return wDate.toString();
	}
	
	public static String getAddMonth(String strDate, int plusNum){
		StringBuffer wDate = new StringBuffer();		
		Calendar wNow = Calendar.getInstance();
		DateFormat df = new SimpleDateFormat("yyyy/MM/dd");
		Date date = null;
		try {
			date = df.parse(strDate);
		} catch (ParseException e) {
			log.debug(e.getClass().getName() +" [getAddMonth]");
		}
		wNow.setTime(date);
		wNow.add(Calendar.MONTH, plusNum);		
		int wYear    = wNow.get(Calendar.YEAR);
		int wMonth   = wNow.get(Calendar.MONTH) + 1;
		int wDay     = wNow.get(Calendar.DATE);
		
		wDate.append(wYear + "/");
		
		if(wMonth < 10) wDate.append("0");
		wDate.append(wMonth + "/");
		
		if(wDay < 10) wDate.append("0");
		wDate.append("" + wDay);
		
		return wDate.toString();
	}
	// 요일구하기
	public static String getDayOfTheWeek(String strDate){
	  	String strResult = "";
		if(strDate == null || strDate.length() < 10) return null;
		
		java.util.Calendar cal	= java.util.Calendar.getInstance();
		
		int iYear = Integer.parseInt(strDate.substring(0,4));
		int iMonth = Integer.parseInt(strDate.substring(5,7));
		int iDay = Integer.parseInt(strDate.substring(8,10));
		
		cal.set(iYear, iMonth-1, iDay);
		int iUseDayofWeek = cal.get(java.util.Calendar.DAY_OF_WEEK)-2;
		if(iUseDayofWeek == -1) iUseDayofWeek = 6;
		
		switch(iUseDayofWeek){
			case 0 : strResult = "월"; break;
			case 1 : strResult = "화"; break;
			case 2 : strResult = "수"; break;
			case 3 : strResult = "목"; break;
			case 4 : strResult = "금"; break;
			case 5 : strResult = "토"; break;
			case 6 : strResult = "일"; break;
		}
		return strResult;
	}
}
