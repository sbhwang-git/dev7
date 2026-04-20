package egovframework.nfu.utlsch;

import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.X509Certificate;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.Vector;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import javax.servlet.http.HttpServletRequest;
import javax.xml.bind.DatatypeConverter;

import org.apache.log4j.Logger;


public class AddonUtil {

    /**
     * <pre>
     * 1. 개요 : 문자열 찾기 함수
     * 2. 처리내용 : 문자가 있을 경우 true, 없을 경우 false 반환한다.
     * </pre>
     */
    public static boolean find(String reqString, String reqPattern)
    {
        if(reqString == null || reqPattern == null) {
            return false;
        }

        String wUPPER = reqString.toUpperCase();
        String wPattern = reqPattern.toUpperCase();

        int wStart = 0;
        int wEnd = 0;

        wEnd = wUPPER.indexOf(wPattern, wStart);
        if(wEnd >= 0)
        {
            return true;
        }

        return false;
    }

    /**
     * <pre>
     * 1. 개요 : 문자열 분리
     * 2. 처리내용 : 문자열을 입력받은 문자로 분리시켜 Vector로 반환한다.
     * </pre>
     */
    public static Vector GetEleFromString(String _strData, String _strSplit)
    {
        Vector	veResult = new Vector();
        String	strBuf = "";

        if(_strData == null || _strData.equals("")){
            return veResult;
        }
        for(int i=0;i<_strData.length();i++)
        {
            if(_strSplit.equals("" + _strData.charAt(i)))
            {
                veResult.add(strBuf);
                strBuf = "";
            }else{
                strBuf += _strData.charAt(i);
            }
        }
        veResult.add(strBuf);
        return veResult;
    }

    /**
     * <pre>
     * 1. 개요 : 문자열 분리
     * 2. 처리내용 : 문자열을 입력받은 문자로 분리시켜 String[]으로 반환한다.
     * </pre>
     */
    public static String[] GetStringEleFromString(String _strData, String _strSplit)
    {
        String[]	strResult = null;
        String	strBuf = "";

        if(_strData == null || _strData.equals("")){
            return strResult;
        }

        int strListCnt = 1;
        for(int i=0;i<_strData.length();i++)
        {
            if(_strSplit.equals("" + _strData.charAt(i)))
            {
                strListCnt += 1;
            }
        }
        strResult = new String[strListCnt];
        strListCnt = 0;
        for(int i=0;i<_strData.length();i++)
        {
            if(_strSplit.equals("" + _strData.charAt(i)))
            {
                strResult[strListCnt] = strBuf;
                strBuf = "";
                strListCnt += 1;
            }
            else
            {
                strBuf += _strData.charAt(i);
            }
        }
        strResult[strListCnt] = strBuf;
        return strResult;
    }

    /**
     * <pre>
     * 1. 개요 : 구분값(_strSplit) 기준으로 중복문자열 제거
     * 2. 처리내용 : 구분값(_strSplit) 기준으로 문자열에서 중복된 데이터가 있는 경우 전부 제거후 수집한 중복데이터를 한번만 입력하여 리턴한다.
     * </pre>
     */
    public static String removeDupString(String _strData, String _strSplit){
        return removeDupString(_strData, _strSplit, "A"+_strSplit+"N"+_strSplit);
    }
    public static String removeDupString(String _strData, String _strSplit, String _defaultFirstDataList){
        // 원본문자열에 비교를 위해 구분자를 형식에 맞춰 변환해서 기본비교 데이터로 사용
    	String _ori_strData = "";
		
		if (_strData != null) {
			_ori_strData = _strData;
		}
		
        while(find(_ori_strData,_strSplit+_strSplit)){
            _ori_strData = _ori_strData.replaceAll(_strSplit+_strSplit,_strSplit);
        }
        String oriStr = (_strSplit+_ori_strData).replace(_strSplit,_strSplit+_strSplit);
        // 원본문자열에 구분자를 앞뒤로 추가하여 반환할 문자로 사용
        String modStr = _strSplit+oriStr+_strSplit;
        // 최초 입력받은 데이터를 지정한 구분자로 구분하여 백터로 반환
        Vector vcDataList = GetEleFromString(_ori_strData,_strSplit);
        Vector vcDupList = new Vector();
        // 반환할 문자열 앞에 붙일 중복문자저장소
        String _strDupFirstValue = "";
        // 반환할 문자열 뒤에 붙일 중복문자저장소
        String _strDupConvertDataList = "";
        for(int i=0; i<vcDataList.size(); i++){
            String _strDataValue = ""+vcDataList.get(i);
            if(!_strDataValue.equals("")){
                String findValue = _strSplit+_strDataValue+_strSplit;
                int checkIndexVal = oriStr.indexOf(findValue);
                int checkIndexPlusVal = _strDataValue.length()+_strSplit.length()+_strSplit.length();
                int checkIndexTotalVal = checkIndexVal+checkIndexPlusVal;
                if(_ori_strData.length()-1 < checkIndexTotalVal){
                    checkIndexTotalVal = _ori_strData.length()-1;
                }
                // 원본문자열에서 분리된 문자열로 1차검색 후 검색된 문자열을 제거
                if(checkIndexVal != -1){
                    String checkStrDataIn = oriStr.substring(checkIndexTotalVal,_ori_strData.length()-1);
                    int checkIndexInVal = checkStrDataIn.indexOf(findValue);
                    // 1차적으로 필터링된 문자열에서 분리된 문자열로 2차검색하여 중복데이터로 판단하여 체크
                    // 이때 이미 중복체크된 데이터의 경우 목록에 저장하여 추가적으로 저장되는 것을 방지
                    if(checkIndexInVal != -1 && !find(_strDupConvertDataList,findValue)){
                        _strDupConvertDataList += findValue;
                        Vector vcDefaultFirstDataList = GetEleFromString(_defaultFirstDataList,_strSplit);
                        boolean firstDataPass = false;
                        // 반환할 문자열 앞에 붙일 데이터를 _defaultFirstDataList에 있는 분리된 문자열을 기준으로 체크하여 저장
                        for(int j=0; j<vcDefaultFirstDataList.size(); j++){
                            String strDefaultFirstData = ""+vcDefaultFirstDataList.get(j);
                            if(findValue.equals(_strSplit+strDefaultFirstData+_strSplit) || findValue.equals(_strSplit+strDefaultFirstData+_strSplit)){
                                _strDupFirstValue += findValue;
                                modStr = modStr.replaceAll(findValue,"");
                                firstDataPass = true;
                            }
                        }
                        // 반환할 문자열 뒤에 붙일 중복문자열은 앞에 붙일 중복 문자열과 매치된 경우를 제외하고 나머지를 저장
                        if(!firstDataPass){
                            vcDupList.add(findValue);
                            modStr = modStr.replaceAll(findValue,"");
                        }
                    }
                }
            }
        }
        // 반환할 문자열 뒤에 붙일 중복문자저장소에 저장된 정보를 기본 데이터의 뒤에 합산
        for(int i=0; i<vcDupList.size(); i++){
            String _strDupValue = ""+vcDupList.get(i);
            if(!_strDupValue.equals("")){
                modStr += _strDupValue+_strSplit;
            }
        }
        // 반환할 문자열 앞에 붙일 중복문자저장소에 저장된 정보를 기본 데이터의 앞에 합산
        modStr = _strDupFirstValue+modStr;
        while(find(modStr,_strSplit+_strSplit)){
            modStr = modStr.replaceAll(_strSplit+_strSplit,_strSplit);
        }
        // 최종변환된 반환할 문자에 맨앞에 구분자를 제거
        if(modStr.startsWith(_strSplit)){
            modStr = modStr.substring(1,modStr.length());
        }
        return modStr;
    }

    /**
     * Null,"","null" 인 경우 "" 처리
     * @param String data
     * @return String
     */
    public static String nvlEmpty(String data) {
        return nvlEmpty(data, "");
    }

    /**
     * Null,"","null" 인 경우 입력받은 문자열(stardardData)로 대체
     * @param String data
     * @return String
     */
    public static String nvlEmpty(String data ,String stardardData) {
        String targetData = data;
        if(data != null){
            targetData = data.toLowerCase();
        }
        if (targetData == null || (targetData != null && (targetData.equals("")||targetData.equals("null")))){
            return stardardData;
        } else {
            return data;
        }
    }


    /**)
     * type : 1(영문[소]반환), 2(영문[대]반환), 3(숫자반환), 4(영문[대/소]반환), 5(영문[대/소],숫자반환)
     * @param String data
     * @return boolean
     */
    public static String checkInputStringConverter(String textInput, String type){
        String type1 = "N";
        String type2 = "N";
        String type3 = "N";
        String type4 = "N";
        String type5 = "N";
        if(type.equals("1")){
            type1 = "Y";
        }else if(type.equals("2")){
            type2 = "Y";
        }else if(type.equals("3")){
            type3 = "Y";
        }else if(type.equals("4")){
            type4 = "Y";
        }else if(type.equals("5")){
            type5 = "Y";
        }
        return checkInputStringConverter(textInput, type1, type2, type3, type4, type5);
    }
    /**)
     * type1(영문[소]반환) : Y/N(활성화/비활성화)
     * type2(영문[대]반환) : Y/N(활성화/비활성화
     * type3(숫자반환) : Y/N(활성화/비활성화)
     * type4(영문[대/소]반환) : Y/N(활성화/비활성화)
     * type5(영문[대/소],숫자반환) : Y/N(활성화/비활성화)
     * @param String data
     * @return boolean
     */
    public static String checkInputStringConverter(String textInput, String type1, String type2, String type3, String type4, String type5) {
        String converterString = "";
        char chrInput;
        boolean converterCheck = false;
        for (int i = 0; i < textInput.length(); i++) {
            converterCheck = false;
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            // type1(영문[소]반환)
            if (type1.equals("Y") && chrInput >= 0x61 && chrInput <= 0x7A) {
                converterCheck = true;
            }
            // type2(영문[대]반환)
            if (type2.equals("Y") && chrInput >=0x41 && chrInput <= 0x5A) {
                converterCheck = true;
            }
            // type3(숫자반환)
            if (type3.equals("Y") && chrInput >= 0x30 && chrInput <= 0x39) {
                converterCheck = true;
            }
            // type4(영문[대/소]반환)
            if (type4.equals("Y") && (chrInput >= 0x61 && chrInput <= 0x7A) || (chrInput >=0x41 && chrInput <= 0x5A)) {
                converterCheck = true;
            }
            // type5(영문[대/소],숫자반환)
            if (type5.equals("Y") && ((chrInput >= 0x61 && chrInput <= 0x7A) || (chrInput >=0x41 && chrInput <= 0x5A) || (chrInput >= 0x30 && chrInput <= 0x39))) {
                // 영문(대문자) OK!
                converterCheck = true;
            }
            if(converterCheck){
                converterString += chrInput;
            }
        }
        return converterString;
    }

    /**
     * 영문(대/소문자),숫자 인 경우 true, 아닐 경우 false 반환
     * @param String data
     * @return boolean
     */
    public static boolean checkInputOnlyNumberAndAlphabet(String textInput) {
        char chrInput;
        for (int i = 0; i < textInput.length(); i++) {
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            if (chrInput >= 0x61 && chrInput <= 0x7A) {
                // 영문(소문자) OK!
            }
            else if (chrInput >=0x41 && chrInput <= 0x5A) {
                // 영문(대문자) OK!
            }
            else if (chrInput >= 0x30 && chrInput <= 0x39) {
                // 숫자 OK!
            }
            else {
                return false;   // 영문자도 아니고 숫자도 아님!
            }
        }
        return true;
    }

    /**
     * 영문(대문자) 아닐 경우 false 반환
     * @param String data
     * @return boolean
     */
    public static boolean checkInputOnlyAlphabetUpperCase(String textInput) {
        char chrInput;
        for (int i = 0; i < textInput.length(); i++) {
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            if (chrInput >=0x41 && chrInput <= 0x5A) {
                // 영문(대문자) OK!
            }
            else {
                return false;   // 영문자도 아니고 숫자도 아님!
            }
        }
        return true;
    }
 // 파라미터 변환태그 복구
 	public static String getParamtrCnvrTagRecovry(String value) {
 		value = nvlEmpty(value);
 		if(value.equals("")){
 			return "";
 		}
 		value = value.replaceAll("&lt;", "<");
 		value = value.replaceAll("&gt;", ">");
 		value = value.replaceAll("&amp;", "&");
 		value = value.replaceAll("&quot;", "\"");
 		value = value.replaceAll("&apos;", "'");
 		return value;
 	}

    /**
     * 영문(소문자) 아닐 경우 false 반환
     * @param String data
     * @return boolean
     */
    public static boolean checkInputOnlyAlphabetLowerCase(String textInput) {
        char chrInput;
        for (int i = 0; i < textInput.length(); i++) {
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            if (chrInput >=0x41 && chrInput <= 0x5A) {
                // 영문(대문자) OK!
            }
            else {
                return false;   // 영문자도 아니고 숫자도 아님!
            }
        }
        return true;
    }

    /**
     * 영문(대/소문자) 아닐 경우 false 반환
     * @param String data
     * @return boolean
     */
    public static boolean checkInputOnlyAlphabet(String textInput) {
        char chrInput;
        for (int i = 0; i < textInput.length(); i++) {
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            if (chrInput >= 0x61 && chrInput <= 0x7A) {
                // 영문(소문자) OK!
            }
            else if (chrInput >=0x41 && chrInput <= 0x5A) {
                // 영문(대문자) OK!
            }
            else {
                return false;   // 영문자도 아니고 숫자도 아님!
            }
        }
        return true;
    }

    /**
     * 숫자 인 경우 true, 아닐 경우 false 반환
     * @param String data
     * @return boolean
     */
    public static boolean checkInputOnlyNumber(String textInput) {
        char chrInput;
        for (int i = 0; i < textInput.length(); i++) {
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            if (chrInput >= 0x30 && chrInput <= 0x39) {
                // 숫자 OK!
            }
            else {
                return false;   // 숫자 아님!
            }
        }
        return true;
    }

    /**
     * 숫자인 경우 true, 아닐 경우 false 반환
     * @param String data
     * @return String
     */
    public static boolean numberTypeCheck(String typeValue) {
        return numberTypeCheck(typeValue, "");
    }
    /**
     * 타잆구분값을 입력받아 특정정보(standardType)를 제외시킨후 숫자만 남은 경우 true, 아닐 경우 false 반환
     * @param String data
     * @return String
     */
    public static boolean numberTypeCheck(String typeValue, String standardType) {
        boolean numberTypeCheck = false;
        typeValue = nvlEmpty(typeValue).replaceAll(standardType,"");
        if(!typeValue.equals("") && checkInputOnlyNumber(typeValue)){
            numberTypeCheck = true;
        }
        return numberTypeCheck;
    }

    /**
     * 기본 문자열 찾기 함수
     *
     * @param  reqString  원본문자열
     * @param  reqPattern  찾을 문자열
     */
    public static boolean basicFind(String reqString, String reqPattern)
    {
        if(reqString == null || reqPattern == null) {
            return false;
        }

        int wStart = 0;
        int wEnd = 0;

        wEnd = reqString.indexOf(reqPattern, wStart);
        if(wEnd >= 0)
        {
            return true;
        }

        return false;
    }

    // 사용자 환경정보
    public static String getUserAgent(HttpServletRequest request) {
    	return nvlEmpty((String)request.getHeader("User-Agent"));
    }
    
    // 모바일기기체크
    public static boolean getMobileAt(HttpServletRequest request) {
    	return getMobileAt(getUserAgent(request));
    }
    public static boolean getMobileAt(String userAgent) {
    	boolean mobileAt = false;
    	String clientOS = getClientOS(userAgent);
    	if(clientOS.equals("iphone") || clientOS.equals("ipad") || clientOS.equals("ipod") || clientOS.equals("android")){
    		mobileAt = true;
    	}
    	return mobileAt;
    }
    
    //사용자 OS 체크
    public static String getClientOS(HttpServletRequest request) {
    	return getClientOS(getUserAgent(request));
    }
    public static String getClientOS(String userAgent) {
    	userAgent = userAgent.toLowerCase();
        String os = "etc";
        if (userAgent.indexOf("windows nt 6.1") > -1) {
            os = "windows7";
        }
        else if (userAgent.indexOf("windows nt 6.2") > -1 || userAgent.indexOf("windows nt 6.3") > -1 ) {
            os = "windows8";
        }
        else if (userAgent.indexOf("windows nt 10.0") > -1) {
            os = "windows10";
        }
        else if (userAgent.indexOf("windows nt 6.0") > -1) {
            os = "windowsVista";
        }
        else if (userAgent.indexOf("windows nt 5.1") > -1) {
            os = "windowsXP";
        }
        else if (userAgent.indexOf("windows nt 5.0") > -1) {
            os = "windows2000";
        }
        else if (userAgent.indexOf("windows nt 4.0") > -1) {
            os = "windowsNT";
        }
        else if (userAgent.indexOf("windows 98") > -1) {
            os = "windows98";
        }
        else if (userAgent.indexOf("windows 95") > -1) {
            os = "windows95";
        }
        //window 외
        else if (userAgent.indexOf("iphone") > -1) {
            os = "iphone";
        }
        else if (userAgent.indexOf("ipad") > -1) {
            os = "ipad";
        }
        else if (userAgent.indexOf("android") > -1) {
            os = "android";
        }
        else if (userAgent.indexOf("mac") > -1) {
            os = "mac";
        }
        else if (userAgent.indexOf("linux") > -1) {
            os = "linux";
        }
        return os;
    }

    //사용자 브라우저 체크
    public static String getClientBrowser(HttpServletRequest request) {
    	return getClientBrowser(getUserAgent(request));
    }
    public static String getClientBrowser(String userAgent) {
    	userAgent = userAgent.toLowerCase();
        String browser = "etc";
        if (userAgent.indexOf("edge/") > -1) {
            browser = "edge";
        }
        else if (userAgent.indexOf("trident/7.0") > -1) {
            browser = "ie11";
        }
        else if (userAgent.indexOf("msie 10") > -1) {
            browser = "ie10";
        }
        else if (userAgent.indexOf("msie 9") > -1) {
            browser = "ie9";
        }
        else if (userAgent.indexOf("msie 8") > -1) {
            browser = "ie8";
        }
        else if (userAgent.indexOf("msie 7") > -1) {
            browser = "ie7";
        }
        else if (userAgent.indexOf("opr/") > -1 || userAgent.indexOf("opera/") > -1) {
            browser = "opera";
        }
        else if (userAgent.indexOf("chrome/") > -1) {
            browser = "chrome";
        }
        else if (userAgent.indexOf("safari/") > -1) {
            browser = "safari";
        }
        else if (userAgent.indexOf("firefox/") > -1) {
            browser = "firefox";
        }
        return browser;
    }

    // 특정 달,날짜 연산 (+,-) - 기본
    public static String getMonthAndDayCalc(String strDate, int calMonth,int calDay)
    {
        return getMonthAndDayCalc(strDate, calMonth,  calDay, "/");
    }
    
    // 특정 달,날짜 연산 (+,-)
    public static String getMonthAndDayCalc(String strDate, int calMonth,int calDay, String ty)
    {
    	String dataType = "yyyy/MM/dd";
    	if(!ty.equals("/")){
    		dataType = "yyyy"+ty+"MM"+ty+"dd";
    	}
        DateFormat dfInfo = new SimpleDateFormat(dataType);
        Date date = null;
        try {
            date = dfInfo.parse(strDate);
        } catch (ParseException e) {
            // TODO Auto-generated catch block
            System.out.println("getMonthAndDayCalc : "+e);
        }

        // 날짜 연산하기 (+,-) 디폴트값은+
        Calendar cal = Calendar.getInstance();
        cal.setTime(date);
        cal.add(Calendar.MONTH, calMonth);
        cal.add(Calendar.DATE, calDay);

        return dfInfo.format(cal.getTime());
    }

    // 요일구하기
    public static String getDayOfTheWeek(String year, String month, String day)
    {
        String strDayOfWeek = "";
        int uYear;
        int uMonth;
        int iYear = Integer.parseInt(year);
        int iMonth = Integer.parseInt(month);
        int iDay = Integer.parseInt(day);

        if(Integer.parseInt(month) < 3) { // 월값이 3보다 작으면
            uMonth = iMonth; // 월 + 12
            uYear = iYear - 1; // 연 - 1
        }else{
            uMonth = iMonth;
            uYear = iYear;
        }

        int computation = iDay + (26 * (uMonth + 1)) / 10 + uYear + uYear / 4 + 6 * (uYear / 100) + uYear / 400;
        int dayOfWeek = computation % 7;

        switch(dayOfWeek) // 0~6까지 토~금요일로 표시
        {
        case 0:
            strDayOfWeek = "토";
            break;
        case 1:
            strDayOfWeek = "일";
            break;
        case 2:
            strDayOfWeek = "월";
            break;
        case 3:
            strDayOfWeek = "화";
            break;
        case 4:
            strDayOfWeek = "수";
            break;
        case 5:
            strDayOfWeek = "목";
            break;
        case 6:
            strDayOfWeek = "금";
            break;
        }
        return strDayOfWeek;
    }

    // 요일구하기
    public static String getDayOfTheWeek(String strDate)
    {
        String strResult = "";
        if(strDate == null || strDate.length() < 10) {
            return null;
        }

        java.util.Calendar cal	= java.util.Calendar.getInstance();

        int iYear = Integer.parseInt(strDate.substring(0,4));
        int iMonth = Integer.parseInt(strDate.substring(5,7));
        int iDay = Integer.parseInt(strDate.substring(8,10));

        cal.set(iYear, iMonth-1, iDay);
        int iUseDayofWeek = cal.get(java.util.Calendar.DAY_OF_WEEK)-2;
        if(iUseDayofWeek == -1) {
            iUseDayofWeek = 6;
        }

        switch(iUseDayofWeek)
        {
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

    /**
     * 문자의 세자리마다 ,를 삽입한다.<br>
     * 즉, '1000000'를 '1,000,000'으로 만들어 준다.
     *
     * @param str
     *            원래 문자열
     * @return ,를 삽입한 문자열
     */
    public static String getCommaString(String str) {
        if(str == null) {
            return "";
        }
        // 소수점을 잘라둔다.
        Vector veNum = GetEleFromString(str, ".");
        String strExt = "";
        if(veNum.size() > 1) {
            str 	= "" + veNum.get(0);
            strExt 	= "" + veNum.get(veNum.size()-1);
        }

        StringBuffer sb = new StringBuffer();
        char aChar;
        int len = str.length();

        int commaIndex = (len - 1) % 3;

        for (int i = 0; i < len; i++) {
            aChar = str.charAt(i);

            sb.append(aChar);
            if (i == commaIndex && i < len - 1) {
                sb.append(',');
                commaIndex += 3;
            }
        }

        String strResult = sb.toString();
        if(!strExt.equals("")) {
            strResult += "." + strExt;
        }

        return strResult;
    }

    // 파일용량정보 컨버터
    // type : G(기가바이트), M(메가바이트), K(킬로바이트), B(바이트) - 경고표기할 용량의 단위
    // startTag, endTag 경고표기할때 사용할 태그를 입력
    public static String getFileSizeInfoConverter(long fileSize, String type, int limitSize, String startTag, String endTag)
    {

        // 리턴될 파일사이즈 정보
        String fileSizeInfo = "";
        // 단위변경된 파일사이즈 정보
        String modfileSize = "";
        // 실제파일사이즈
        long realFileSize = fileSize;
        // 파일사이즈실수형
        String viewFileSize = "";
        // 정수
        String viewFileSize1 = "";
        // 소수
        String viewFileSize2 = "";

        if(nvlEmpty(type).equals("")){
            type = "M";
        }

        // 용량경고유무
        boolean sizeLimit = false;
        if(type.equals("G")){
            viewFileSize = ""+(float)(realFileSize/1048576)/1024;
        }else if(type.equals("M")){
            viewFileSize = ""+(float)realFileSize/1048576;
        }else if(type.equals("K")){
            viewFileSize = ""+(float)realFileSize/1024;
        }else{
            viewFileSize = ""+(float)realFileSize;
        }

        viewFileSize1 = viewFileSize.substring(0,viewFileSize.indexOf("."));
        if(Integer.parseInt(viewFileSize1) >= limitSize){
            sizeLimit = true;
        }

        // 1메가이상
        if(realFileSize >= 1048576){
            viewFileSize = ""+(float)realFileSize/1048576;
            // 1기가이상
            if((float)realFileSize/1048576 >= 1024){
                viewFileSize = ""+(float)(realFileSize/1048576)/1024;
                viewFileSize1 = viewFileSize.substring(0,viewFileSize.indexOf("."));
                viewFileSize2 = viewFileSize.substring(viewFileSize.indexOf(".")+1,viewFileSize.indexOf(".")+2);
                modfileSize = " ( "+getCommaString(""+viewFileSize1)+"."+viewFileSize2+" Gbyte )";
            }else{
                viewFileSize1 = viewFileSize.substring(0,viewFileSize.indexOf("."));
                viewFileSize2 = viewFileSize.substring(viewFileSize.indexOf(".")+1,viewFileSize.indexOf(".")+2);
                modfileSize = " ( "+getCommaString(""+viewFileSize1)+"."+viewFileSize2+" Mbyte )";
            }
            // 1킬로바이트이상
        }else if(realFileSize >= 1024){
            viewFileSize = ""+(float)realFileSize/1024;
            viewFileSize1 = viewFileSize.substring(0,viewFileSize.indexOf("."));
            viewFileSize2 = viewFileSize.substring(viewFileSize.indexOf(".")+1,viewFileSize.indexOf(".")+2);
            modfileSize = " ( "+getCommaString(""+viewFileSize1)+"."+viewFileSize2+" Kbyte )";
            // 바이트
        }else{
            viewFileSize = ""+realFileSize;
            modfileSize = " ( "+getCommaString(""+viewFileSize)+ " byte )";
        }

        if(nvlEmpty(startTag).equals("") || nvlEmpty(endTag).equals("")){
            startTag = "<span style=\"color:red;\">";
            endTag = "</span>";
        }

        if(sizeLimit){
            fileSizeInfo = startTag+modfileSize+endTag;
        }else{
            fileSizeInfo = modfileSize;
        }
        return fileSizeInfo;

    }

    // 시간표기기본:24
    // 현재일+시간 리턴하기(구분값 없음)
    public static String getDateTime() {
        return getConverterDateTime("","","","","","","24");
    }
    // 현재일+시간 리턴하기(YYYY/MM/DD HH:MI:SS)
    public static String getDateTime1() {
        return getConverterDateTime("","/","/"," ",":",":","24");
    }
    // 현재일+시간 리턴하기(YYYY-MM-DD HH:MI:SS)
    public static String getDateTime2() {
        return getConverterDateTime("","-","-"," ",":",":","24");
    }
    // 현재일+시간 리턴하기(컨버터)
    public static String getConverterDateTime(String strYear,String strMonth,String strDay,String strHour,String strMin, String strSec) {
        return getConverterDateTime(strYear,strMonth,strDay,strHour,strMin, strSec, "24");
    }
    // 시간표기변경
    // 현재일+시간 리턴하기(구분값 없음)
    public static String getDateTime(String hourType) {
        return getConverterDateTime("","","","","","",hourType);
    }
    // 현재일+시간 리턴하기(YYYY/MM/DD HH:MI:SS)
    public static String getDateTime1(String hourType) {
        return getConverterDateTime("","/","/"," ",":",":",hourType);
    }
    // 현재일+시간 리턴하기(YYYY-MM-DD HH:MI:SS)
    public static String getDateTime2(String hourType) {
        return getConverterDateTime("","-","-"," ",":",":",hourType);
    }
    // 현재일+시간 리턴하기(컨버터)
    public static String getConverterDateTime(String strYear,String strMonth,String strDay,String strHour,String strMin, String strSec, String hourType) {
        StringBuffer wDate = new StringBuffer();

        Calendar wNow = Calendar.getInstance();
        int wYear    = wNow.get(Calendar.YEAR);
        int wMonth   = wNow.get(Calendar.MONTH) + 1;
        int wDay     = wNow.get(Calendar.DATE);
        int wHour     = 0;
        if(hourType.equals("24")){
            wHour = wNow.get(Calendar.HOUR_OF_DAY);
        }else{
            wHour = wNow.get(Calendar.HOUR);
        }
        int wMin     = wNow.get(Calendar.MINUTE);
        int wSec     = wNow.get(Calendar.SECOND);

        wDate.append(strYear + wYear + strMonth);

        if(wMonth < 10){
            wDate.append("0");
        }
        wDate.append(wMonth + strDay);

        if(wDay < 10){
            wDate.append("0");
        }
        wDate.append(wDay + strHour);

        if(wHour < 10){
            wDate.append("0");
        }
        wDate.append(wHour + strMin);

        if(wMin < 10){
            wDate.append("0");
        }
        wDate.append(wMin + strSec);

        if(wSec < 10){
            wDate.append("0");
        }
        wDate.append(wSec);

        return wDate.toString();

    }

    // 사이트정보 출력
    public static String getSiteInfo(List gropList, List teamList){
        String siteInfo = "";
        for(int i=0; i<gropList.size(); i++){
            Map gropInfo = (Map)gropList.get(i);
            /*
			sysId(시스템아이디),gId(그룹아이디),gNm(그룹이름),ord(정렬순서),tId(시퀀스),etc(URL정보),siteYn(사이트표시유무)
             */
            String main_siteYn = ""+gropInfo.get("siteYn");
            String main_gId = ""+gropInfo.get("gId");
            String main_gNm = ""+gropInfo.get("gNm");
            if(main_siteYn.equals("Y")){
                siteInfo +="<h3 class=\"campusMainLinkUrlInfoTitle\">"+main_gNm+"</h3>\n";
                siteInfo +="<ul>\n";
                for(int j=0; j<teamList.size(); j++){
                    /*
		    		sysId(시스템아이디),gId(그룹아이디),ord(정렬순서),dtCd(시퀀스),dtNm(홈페이지명),fax(FAX번호),descs(상세),homepage(홈페이지정보URL정보),positn(새창유무)
                     */
                    Map teamInfo = (Map)teamList.get(j);
                    String sub_gId = ""+teamInfo.get("gId");
                    String sub_homepage = ""+teamInfo.get("homepage");
                    String sub_dtNm = ""+teamInfo.get("dtNm");
                    String sub_siteYn = ""+teamInfo.get("siteYn");
                    if(sub_gId.equals(main_gId) && sub_siteYn.equals("Y")){
                        siteInfo += "<li><a href=\""+sub_homepage+"\" target=\"_blank\" title=\""+sub_dtNm+"(새창)\">"+sub_dtNm+"</a></li>\n";
                    }
                }
                siteInfo +="</ul>\n";
            }
        }
        return siteInfo;
    }

    // 관리자아이피 정보 출력
    public static String getAdminIpInfo(List adminIpList){
        String adminIpInfo = "@";
        for(int i=0; i<adminIpList.size(); i++){
            Map ipInfo = (Map)adminIpList.get(i);
            /*
			acsSeq(아이피그룹시퀀스),cmnuseIp(대상아이피),mberId(대상아이디),confmDate(승인일시),confmAt(승인유무),confmMberId(승인자아이디),insttNm(소속)
			pvtesblIp(내부아이피),macAdrs(물리아이피),confmTy(승인유형),insttCode(기타)
             */
            String confmAt = ""+ipInfo.get("confmAt"); //승인유무
            String mberId = ""+ipInfo.get("mberId"); // 대상아이디
            String cmnuseIp = ""+ipInfo.get("cmnuseIp"); // 대상아이피
            if(confmAt.equals("Y")){
                adminIpInfo += mberId+"#";
                adminIpInfo += cmnuseIp+"@";
            }
        }
        //System.out.println("adminIpInfo->"+adminIpInfo);
        return adminIpInfo;
    }

    // 타입구분 : checkType
    // 0 : 한글, 1 : 받침이 없는 글자(한글), 2 : 받침이 있는 글자(한글), 3 : 한글이 아님
    public static boolean checkInputKor(String textInput, String checkType) {
        char chrInput;
        boolean type = false;
        boolean type0 = true; // 한글
        boolean type1 = true; // 받침이 없는 글자(한글)
        boolean type2 = true; // 받침이 있는 글자(한글)
        boolean type3 = true; // 한글이 아님
        for (int i = 0; i < textInput.length(); i++) {
            chrInput = textInput.charAt(i); // 입력받은 텍스트에서 문자 하나하나 가져와서 체크
            // 한글
            if(chrInput >= 0xac00 && chrInput <= 0xd7a3){
                // 한글아님 false
                type3 = false;
                // 받침이 없는 글자(한글)
                if((chrInput - 0xac00) % 28 == 0){
                    // 받침이 있는 글자(한글) false
                    type2 = false;
                }
                // 받침이 있는 글자(한글)
                else{
                    // 받침이 없는 글자(한글) false
                    type1 = false;
                }
            }else{
                // 한글전체 false
                type0 = false;
                type1 = false;
                type2 = false;
            }
        }
        if(checkType.equals("0")){
            type = type0;
        }else if(checkType.equals("1")){
            type = type1;
        }else if(checkType.equals("2")){
            type = type2;
        }else if(checkType.equals("3")){
            type = type3;
        }
        return type;
    }


    /**
     * BASE64 Encoder
     * @param str
     * @return
     * @throws java.io.IOException
     */
	/*
	 * public static String base64Encode(String str) throws java.io.IOException {
	 * sun.misc.BASE64Encoder encoder = new sun.misc.BASE64Encoder(); byte[] b1 =
	 * str.getBytes(); String result = encoder.encode(b1); return result ; }
	 */
    /**
     * BASE64 Decoder
     * @param str
     * @return
     * @throws java.io.IOException
     */
	/*
	 * public static String base64Decode(String str) throws java.io.IOException {
	 * sun.misc.BASE64Decoder decoder = new sun.misc.BASE64Decoder(); byte[] b1 =
	 * decoder.decodeBuffer(str); String result = new String(b1); return result ; }
	 */
    
    public static String base64Encode(String str) throws java.io.IOException {
        // Base64 인코더 생성
        Base64.Encoder encoder = Base64.getEncoder();
        byte[] b1 = str.getBytes();
        String result = encoder.encodeToString(b1);
        return result;
    }

    /**
     * BASE64 Decoder
     * @param str
     * @return
     * @throws java.io.IOException
     */
    public static String base64Decode(String str) throws java.io.IOException {
        // Base64 디코더 생성
        Base64.Decoder decoder = Base64.getDecoder();
        byte[] b1 = decoder.decode(str);
        String result = new String(b1);
        return result;
    }
    
    // CommonMap의 idKey값에 대한 해당사항체크 : containsKey(존재유무), checkInputOnlyNumber(숫자유무)
    public static boolean checkContainKeyAndOnlyNumber(CommonMap paramMap, String idKey) {
        boolean checkContainKeyAndOnlyNumber = true;
        if(!paramMap.containsKey(idKey) || !checkInputOnlyNumber(""+paramMap.get(idKey))){
            checkContainKeyAndOnlyNumber = false;
        }
        return checkContainKeyAndOnlyNumber;
    }

    // 공통게시판 권한 등록시 필수값 설정
    public static CommonMap insertBbsAuthorDefaultValueSetting(CommonMap commonMap) {
        commonMap.put("readngMssage",(AddonUtil.nvlEmpty(""+commonMap.get("readngMssage"),"게시물 열람권한이 없습니다.")));
        commonMap.put("writMssage",(AddonUtil.nvlEmpty(""+commonMap.get("writMssage"),"게시물 쓰기권한이 없습니다.")));
        //commonMap.put("secretMssage",(AddonUtil.nvlEmpty(""+commonMap.get("secretMssage"),"비밀글 열람권한이 없습니다.")));
        commonMap.put("secretMssage",(AddonUtil.nvlEmpty(""+commonMap.get("secretMssage"),"게시물 열람권한이 없습니다.")));
        commonMap.put("answerMssage",(AddonUtil.nvlEmpty(""+commonMap.get("answerMssage"),"댓글 쓰기권한이 없습니다.")));
        commonMap.put("writButtonIndictAt",(AddonUtil.nvlEmpty(""+commonMap.get("writButtonIndictAt"),"Y")));
        commonMap.put("answerButtonIndictAt",(AddonUtil.nvlEmpty(""+commonMap.get("answerButtonIndictAt"),"Y")));
        return commonMap;
    }

    // 공통게시판 등록시 필수값 설정
    public static CommonMap insertBbsInfoDefaultValueSetting(CommonMap commonMap) {
        commonMap.put("registPdUseAt",(AddonUtil.nvlEmpty(""+commonMap.get("registPdUseAt"),"N")));
        return commonMap;
    }

    // 기관관리 ,시스템 관리 리스트 In관련조건(천개이상 이슈예외처리) sql
    public static CommonMap selectInsttInQryExceptionSetting(CommonMap commonMap, List<Map<String, Object>> manageList, String settingName) {
        int listSize = manageList.size();
        List<String> sysList = new ArrayList<String>();
        List<String> sysList2 = null;
        List<String> sysList3 = null;
        if(listSize>1900){
            sysList3 = new ArrayList<String>();
            sysList2 = new ArrayList<String>();
            for (int i = 0; i < listSize; i++) {
                if(i>1950){
                    sysList3.add((String)manageList.get(i).get("sysId"));
                }else if(i>950){
                    sysList2.add((String)manageList.get(i).get("sysId"));
                }else{
                    sysList.add((String)manageList.get(i).get("sysId"));
                }
            }
            commonMap.put(settingName+"3",sysList3);
            commonMap.put(settingName+"2",sysList2);
        }else if(listSize>950){
            sysList2 = new ArrayList<String>();
            for (int i = 0; i < listSize; i++) {
                if(i>950){
                    sysList2.add((String)manageList.get(i).get("sysId"));
                }else{
                    sysList.add((String)manageList.get(i).get("sysId"));
                }
            }
            commonMap.put(settingName+"2",sysList2);
        }else{
            for (int i = 0; i < listSize; i++) {
                sysList.add((String)manageList.get(i).get("sysId"));
            }
        }
        commonMap.put(settingName,sysList);
        return commonMap;
    }

    // 자릿수 맞춤
    // location : 앞,뒤 key를 val에 붙일 위치지정 (1:앞,2:뒤)
    // key : val의 자리수가 length의 길이와 동일할때까지 채울 값
    // length : val의 보정길이 값
    // val : 자릿수를 맞출 원본값
    public static String keyStandTypeTrans(String location,String key,int length, String val) {
        String returnVal = "";
        String addVal = "";
        location = nvlEmpty(location,"1");
        while(length>0){
            if(val.length()<length){
                addVal += key;
                length -= 1;
            }else{
                length = 0;
            }
        }
        if(location.equals("2")){
            returnVal = val+addVal;
        }else{
            returnVal = addVal+val;
        }
        return returnVal;
    }


    private static interface Patterns {
        // javascript tags and everything in between
        public static final Pattern SCRIPTS = Pattern.compile("<(no)?script[^>]*>.*?</(no)?script>", Pattern.DOTALL);

        public static final Pattern STYLE = Pattern.compile("<style[^>]*>.*</style>", Pattern.DOTALL);
        // HTML/XML tags

        public static final Pattern table = Pattern.compile("<table[^>]*>.*</table>", Pattern.DOTALL);

        public static final Pattern TAGS0 = Pattern.compile("<(\"[^\"]*\")*>");
        public static final Pattern TAGS1 = Pattern.compile("<(\'[^\']*\')*>");
        public static final Pattern TAGS2 = Pattern.compile("<([^\'\">])*>");

        public static final Pattern nTAGS = Pattern.compile("<\\w+\\s+[^<]*\\s*>");
        // entity references
        public static final Pattern ENTITY_REFS = Pattern.compile("&[^;]+;");
        // repeated whitespace
        public static final Pattern WHITESPACE = Pattern.compile("\\s\\s+");

        //태그 제거
        public static final Pattern TagDel = Pattern.compile("<(/)?([a-zA-Z]*)(\\s[a-zA-Z]*=[^>]*)?(\\s)*(/)?>", Pattern.CASE_INSENSITIVE);
        public static final Pattern TagDel2 = Pattern.compile("\r|\n|&nbsp;");

    }

    /**
     * Clean the HTML input.
     */
    public static String clean(String s) {
        if (s == null) {
            return null;
        }

        Matcher m;

        m = Patterns.SCRIPTS.matcher(s);
        s = m.replaceAll("");
        m = Patterns.STYLE.matcher(s);
        s = m.replaceAll("");

        //m = Patterns.table.matcher(s);
        //s = m.replaceAll("");

        m = Patterns.TAGS0.matcher(s); // FIXME
        s = m.replaceAll("");
        m = Patterns.TAGS1.matcher(s); // FIXME
        s = m.replaceAll("");
        m = Patterns.TAGS2.matcher(s); // FIXME
        s = m.replaceAll("");
        m = Patterns.ENTITY_REFS.matcher(s);
        s = m.replaceAll("");
        m = Patterns.WHITESPACE.matcher(s);
        s = m.replaceAll(" ");
        m = Patterns.TagDel.matcher(s);
        s = m.replaceAll("");
        m = Patterns.TagDel2.matcher(s);

        return s;
    }


    // 시간차이를 계산한다.
    // new태그를 위해 하루 간격을 찾으므로 윤달은 계산하지 않는다.
    public static int getTimeInterval(String fTime, String sTime)
    {
        if(fTime == null || sTime == null || fTime.length() < 10 || sTime.length() < 10) {
            return 100;
        }

        String strFYear     = fTime.substring(0, 4);
        String strFMonth    = fTime.substring(4, 6);
        String strFDay  = fTime.substring(6, 8);
        String strFHour     = fTime.substring(8, 10);
        long lFHours    = Integer.parseInt(strFYear)*360*24 + Integer.parseInt(strFMonth)*30*24 + Integer.parseInt(strFDay)*24 + Integer.parseInt(strFHour);

        String strSYear     = sTime.substring(0, 4);
        String strSMonth    = sTime.substring(4, 6);
        String strSDay  = sTime.substring(6, 8);
        String strSHour     = sTime.substring(8, 10);
        long lSHours    = Integer.parseInt(strSYear)*360*24 + Integer.parseInt(strSMonth)*30*24 + Integer.parseInt(strSDay)*24 + Integer.parseInt(strSHour);

        int iResult = (int) (lFHours - lSHours);
        return iResult;
    }

	/**
	 *  현재일 리턴하기 - 기본
	 */
	public static String getDate() {
	    return getDate("/");
	}
	
	/**
	 *  현재일 리턴하기
	 */
	public static String getDate(String ty) {
	    StringBuffer wDate = new StringBuffer();

	    Calendar wNow = Calendar.getInstance();
	    int wYear    = wNow.get(Calendar.YEAR);
	    int wMonth   = wNow.get(Calendar.MONTH) + 1;
	    int wDay     = wNow.get(Calendar.DATE);

	    wDate.append(wYear + ty);

	    if(wMonth < 10){
	    	wDate.append("0");
	    }
	    wDate.append(wMonth + ty);

	    if(wDay < 10){
	    	wDate.append("0");
	    }
	    wDate.append("" + wDay);

	    return wDate.toString();

	}
	
    /**
     *  현재일 시간 리턴하기
     */
    public static String getDateH()
    {
        StringBuffer wDate = new StringBuffer();

        Calendar wNow = Calendar.getInstance();
        int wYear    = wNow.get(Calendar.YEAR);
        int wMonth   = wNow.get(Calendar.MONTH) + 1;
        int wDay     = wNow.get(Calendar.DATE);
        int wHour     = wNow.get(Calendar.HOUR_OF_DAY);

        wDate.append("" + wYear);

        if(wMonth < 10) {
            wDate.append("0");
        }
        wDate.append("" + wMonth);

        if(wDay < 10) {
            wDate.append("0");
        }
        wDate.append("" + wDay);

        if(wHour < 10) {
            wDate.append("0");
        }
        wDate.append("" + wHour);

        return wDate.toString();

    }

    // 데이터 날짜형식숫자만표기
    public static String getDateFormat(String strTime)
    {

        if(strTime == null) {
            return "";
        }
        strTime = strTime.replaceAll("-", "");
        strTime = strTime.replaceAll("/", "");
        String strResult = "";
        strResult = strTime.substring(0,4) + strTime.substring(4,6) + strTime.substring(6,8);

        return strResult;
    }

    // AES암호화 정상동작 체커
    public static boolean decryptAesChecker(String value){
    	boolean bnDecryptAes = true;
    	try{
    		CommonUtil.decryptAes(value);
    	}catch (NullPointerException e){
    		bnDecryptAes = false;
    	}catch (Exception e){
    		bnDecryptAes = false;
    	}
    	return bnDecryptAes;
    }
    
    // URL에서 파라미터정보 획득
    public static String urlGetParam(String url, String param){
    	if(nvlEmpty(url).equals("") || nvlEmpty(param).equals("")){
    		return "";
    	}
	    String targetUri = url;
	    String targetParam = param+"=";
	    int targetParam_length = targetParam.length();
	    String getParam_dept = targetUri.substring(targetUri.indexOf(targetParam)+targetParam_length,targetUri.length());
	    //String getParam = getParam_dept.substring(0,getParam_dept.length());
	    String getParam = getParam_dept;
	    if(getParam_dept.indexOf("&") > -1){
	    	getParam = getParam_dept.substring(0,getParam_dept.indexOf("&"));
	    }
	    return getParam;
    }

	// 배열날짜순으로 재정렬 
    // compareDateList : 반환리스트 / addTargetDate1 ~ 3 : 키값
    public static ArrayList reSortDateList(ArrayList compareDateList, String addTargetDate1){
    	return reSortDateList(compareDateList,addTargetDate1,"","");
    }
    public static ArrayList reSortDateList(ArrayList compareDateList, String addTargetDate1, String addTargetDate2){
    	return reSortDateList(compareDateList,addTargetDate1,addTargetDate2,"");
    }
	public static ArrayList reSortDateList(ArrayList compareDateList, String addTargetDate1, String addTargetDate2, String addTargetDate3){
		String outTemp = null;
		String inTemp = null;
		Map outMap;
		Map inMap;
		for(int i=0; i<compareDateList.size(); ++i){
			outMap = (Map) compareDateList.get(i);
			outTemp =  nvlEmpty(""+outMap.get(addTargetDate1));
			if(outTemp.equals("")){
				outTemp = nvlEmpty(""+outMap.get(addTargetDate2));
			}
			if(outTemp.equals("")){
				outTemp = nvlEmpty(""+outMap.get(addTargetDate3));
			}
			for(int j=i+1; j<compareDateList.size(); ++j){
				inMap = (Map) compareDateList.get(j);
				inTemp =  nvlEmpty(""+inMap.get(addTargetDate1));
				if(inTemp.equals("")){
					inTemp = nvlEmpty(""+inMap.get(addTargetDate2));
				}
				if(inTemp.equals("")){
					inTemp = nvlEmpty(""+inMap.get(addTargetDate3));
				}
				if(outTemp.equals(inTemp)){//같을경우
					continue;
				}else{//다를경우
					if(outTemp.compareTo(inTemp) > 0){//outTemp가 클경우
						compareDateList.remove(j);
						compareDateList.remove(i);
						compareDateList.add(i,inMap);
						compareDateList.add(j,outMap);
						
						outMap = (Map) compareDateList.get(i);//리스트 순서에 맞게 맵,스트링 값을 다시 조정
						outTemp =  nvlEmpty(""+outMap.get(addTargetDate1));
						if(outTemp.equals("")){
							outTemp = nvlEmpty(""+outMap.get(addTargetDate2));
						}
						if(outTemp.equals("")){
							outTemp = nvlEmpty(""+outMap.get(addTargetDate3));
						}
						
						inMap = (Map) compareDateList.get(j);
						inTemp =  nvlEmpty(""+inMap.get(addTargetDate1));
						if(inTemp.equals("")){
							inTemp = nvlEmpty(""+inMap.get(addTargetDate2));
						}
						if(inTemp.equals("")){
							inTemp = nvlEmpty(""+inMap.get(addTargetDate3));
						}
					}
				}
			}
		}
		return compareDateList;
	}
	
	// 날짜배열합산
	// totalList : 반환리스트 / input_List : 합산리스트 / targetDate : 날짜값 / addTargetDate1~3 :키값
	public static ArrayList sumArrayList(ArrayList totalList, List input_List){
		return sumArrayList(totalList, input_List,"","","","");
	}
	public static ArrayList sumArrayList(ArrayList totalList, List input_List, String targetDate, String addTargetDate1){
		return sumArrayList(totalList, input_List, targetDate, addTargetDate1,"","");
	}
	public static ArrayList sumArrayList(ArrayList totalList, List input_List, String targetDate, String addTargetDate1, String addTargetDate2){
		return sumArrayList(totalList, input_List, targetDate, addTargetDate1, addTargetDate2,"");
	}
	public static ArrayList sumArrayList2(ArrayList totalList, List input_List, String targetDate, String addTargetDate1, String addTargetDate2){
		return sumArrayList2(totalList, input_List, targetDate, addTargetDate1, addTargetDate2,"");
	}
	public static ArrayList sumArrayList(ArrayList totalList, List input_List, String targetDate, String addTargetDate1, String addTargetDate2, String addTargetDate3){
		boolean bnAddTargetDate = false;
		if(!addTargetDate1.equals("") || !addTargetDate2.equals("") || !addTargetDate3.equals("")){
			bnAddTargetDate = true;
		}
		for(int i=0; i<input_List.size(); i++){
			Map input_Data = (Map)input_List.get(i);
			String ori_addTargetDate = "";
			if(!addTargetDate1.equals("")){
				ori_addTargetDate = ""+input_Data.get(addTargetDate1);
			}
			if(!addTargetDate2.equals("")){
				if(ori_addTargetDate.equals("")){
					ori_addTargetDate = ""+input_Data.get(addTargetDate2);
				}
			}
			if(!addTargetDate3.equals("")){
				if(ori_addTargetDate.equals("")){
					ori_addTargetDate = ""+input_Data.get(addTargetDate3);
				}
			}
			// 날짜조건 일치일 경우에만 조건부차단
			if(bnAddTargetDate){
				if (ori_addTargetDate.indexOf(targetDate) > -1){
					totalList.add(input_Data);
				}
			}else{
				totalList.add(input_Data);
			}
		}
		return totalList;
	}
	public static ArrayList sumArrayList2(ArrayList totalList, List input_List, String targetDate, String addTargetDate1, String addTargetDate2, String addTargetDate3){
		boolean bnAddTargetDate = false;
		if(!addTargetDate1.equals("") || !addTargetDate2.equals("") || !addTargetDate3.equals("")){
			bnAddTargetDate = true;
		}
		for(int i=0; i<input_List.size(); i++){
			Map input_Data = (Map)input_List.get(i);
			String ori_addTargetDate = "";
			if(!addTargetDate1.equals("")){
				ori_addTargetDate = ""+input_Data.get(addTargetDate1);
			}
			if(!addTargetDate2.equals("")){
				if(ori_addTargetDate.equals("")){
					ori_addTargetDate = ""+input_Data.get(addTargetDate2);
				}
			}
			if(!addTargetDate3.equals("")){
				if(ori_addTargetDate.equals("")){
					ori_addTargetDate = ""+input_Data.get(addTargetDate3);
				}
			}
			// 날짜조건 일치일 경우에만 조건부차단
			/*if(bnAddTargetDate){
//				if (ori_addTargetDate.indexOf(targetDate) > -1){
					totalList.add(input_Data);
//				}
			}else{
				totalList.add(input_Data);
			}*/
			totalList.add(input_Data);
		}
		return totalList;
	}
	
	 // 날짜-날짜 : 기본
    // ex) 2019/08/28, 2019/08/31
    // result-단위:일) 3
    public static long getDateMinusDate(String date1, String date2) throws Exception{
        return getDateMinusDate(date1, date2, "/");
    }
    public static long getDateMinusDate(String date1, String date2, String ty) throws Exception{
    	long result = 0; 
        try {
            SimpleDateFormat formatter = new SimpleDateFormat("yyyy"+ty+"MM"+ty+"dd");
            Date beginDate = formatter.parse(date1);
            Date endDate = formatter.parse(date2);
             
            // 시간차이를 시간,분,초를 곱한 값으로 나누면 하루 단위가 나옴
            long diff = endDate.getTime() - beginDate.getTime();
            result = diff / (24 * 60 * 60 * 1000);
             
        } catch (NullPointerException e) {
        	Logger.getLogger(e.getClass()).debug(" AddonUtil[getDateMinusDate] NullPointerException", e);
        } catch (Exception e) {
        	Logger.getLogger(e.getClass()).error(" AddonUtil[getDateMinusDate] Exception", e);
        }
        return result;
    }
    
    public static void trustAllHttpsCertificates() throws Exception {
	    TrustManager[] trustAllCerts = new TrustManager[] {
	            new X509TrustManager() {
	                public X509Certificate[] getAcceptedIssuers() {
	                    return null;
	                }
	                public void checkClientTrusted(X509Certificate[] certs, String authType) {
	                }
	                public void checkServerTrusted(X509Certificate[] certs, String authType) {
	                }
	            }
	    };

	    // Install the all-trusting trust manager
	    SSLContext sslContext = SSLContext.getInstance("SSL");
	    sslContext.init(null, trustAllCerts, new java.security.SecureRandom());
	    HttpsURLConnection.setDefaultSSLSocketFactory(sslContext.getSocketFactory());

	    // Create all-trusting host name verifier
	    HostnameVerifier allHostsValid = new HostnameVerifier() {
	        public boolean verify(String hostname, SSLSession session) {
	            return true;
	        }
	    };

	    // Install the all-trusting host verifier
	    HttpsURLConnection.setDefaultHostnameVerifier(allHostsValid);
	}


	/**
	 * make signature
	 * @param secretKey
	 * @param data
	 * @return String
	 */
    public static String makeSignature(String secretKey, String data) {
	    String signature = null;
	    Mac mac;
	    try {
	        SecretKeySpec secretKeySpec = new SecretKeySpec(secretKey.getBytes(), "HmacSHA1");
	        mac = Mac.getInstance("HmacSHA1");
	        mac.init(secretKeySpec);
	        mac.update(data.getBytes());
	        byte[] signatureBytes = mac.doFinal();
	        signature = DatatypeConverter.printBase64Binary(signatureBytes);
	    } catch (NoSuchAlgorithmException e) {
	        System.out.println(e.toString());
	    } catch (InvalidKeyException e) {
	        System.out.println(e.toString());
	    }

	    return signature;
	}
    
}
