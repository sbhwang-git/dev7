package egovframework.nfu.ad.ms.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.net.ssl.HttpsURLConnection;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import com.google.gson.Gson;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("mSMberSbscrbSchService")
public class MSMberSbscrbSchServiceImpl implements MSMberSbscrbSchService{

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;

    
    /** 할당 받은 APIKey */
	public static final String API_USER_ID = Globals.ISIGN_API_KEY;
	public static final String API_PASSWORD = GlobalsConfigMap.getISignSecretKey();
    
    public String list ( String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        HttpSession session = request.getSession();
        
        if (sysID == null || sysID.isEmpty()) {
            return "nfu/sch/ap/am/invalidReq";
        }
        
        if (userInfo == null || userInfo.isEmpty()) {
            return "nfu/sch/ap/am/invalidReq";
        }

        if ("apple".equals(sysID)) {
            if (!CommonAuth.hasAdminAuth(userInfo)) {
                return "nfu/sch/ap/am/invalidReq";
            }
        }
        else {
            String mberTy = (String)userInfo.get("mberTy");
            if (!"3".equalsIgnoreCase(mberTy) && !"8".equalsIgnoreCase(mberTy)) {
                return "nfu/sch/ap/am/invalidReq";
            }
        }
        
       //학급홈페이지 아이디 검증 및 입력
	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
        if ( nvlClasHmpgId.equals("") ) {
        		return "nfu/sch/ap/am/invalidReq";
        		
        } else {
        	String year = CommonUtil.getYear();
	    	String clasYear = getSrchClasYear(year);
	    	commonMap.put("clasYear",clasYear);
             
        	commonMap.put("clasHmpgId", nvlClasHmpgId);
 	   	    request.setAttribute("clasHmpgId", nvlClasHmpgId);
        	
        	// 학급홈페이지 정보 체크
            if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) == null ) {
            		return "nfu/sch/ap/am/invalidReq";
            		
            } else {
            	
            	 Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+nvlClasHmpgId);

                 // 템플릿 아이디 체크
                 String tmplatId = "";
                 if ( clasHmpgInfo.get("clasTmplatId") == null) {
                 	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                 } else {
                 	tmplatId = (String) clasHmpgInfo.get("clasTmplatId");
                 }
                 
                 commonMap.put("sysId", sysID);
                 commonMap.put("userInfo", userInfo);

                 int listCo = 10;
                 if ( commonMap.get("listCo") != null ) {
                     listCo = Integer.parseInt(commonMap.get("listCo").toString());
                 }
                 model.addAttribute("listCo", listCo);
                 commonMap.put("clasTmplatId", tmplatId);
                 Map<String, Object> pagingMap = commonService.selectPageList("sch_ms_sbscrb.selectList", commonMap.getMap(), listCo, request);
                 model.addAttribute("pagingMap", pagingMap);
                 model.addAttribute("cMap", commonMap.getMap());
                 model.addAttribute("content", "nfu/sch/ad/ms/sbscrbList.jsp");
                 return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
            	
            }
        	
        }
    }
    //통합로그인 인증
    public String passwordCrtfc (String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	model.addAttribute("mberId", commonMap.get("mberId"));
    	model.addAttribute("insttCode", commonMap.get("insttCode"));
    	model.addAttribute("sysId", commonMap.get("sysId"));
    	model.addAttribute("mberSeq", commonMap.get("10"));
    	model.addAttribute("clasHmpgId", commonMap.get("clasHmpgId"));
    	
    	return "forward:/WEB-INF/jsp/nfu/sch/co/sb/passwordCrtfc.jsp";
    }
    
    public String selectSbscrbInfoList (String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        HttpSession session = request.getSession();
        if (sysID == null || sysID.isEmpty()) {
            return "nfu/sch/ap/am/invalidReq";
        }
        
        if (userInfo == null || userInfo.isEmpty()) {
            return "nfu/sch/ap/am/invalidReq";
        }

        if ("apple".equals(sysID)) {
            if (!CommonAuth.hasAdminAuth(userInfo)) {
                return "nfu/sch/ap/am/invalidReq";
            }
        }
        else {
            String mberTy = (String)userInfo.get("mberTy");
            if (!"3".equalsIgnoreCase(mberTy) && !"8".equalsIgnoreCase(mberTy)) {
                return "nfu/sch/ap/am/invalidReq";
            }
        }
                 commonMap.put("sysId", sysID);
                 commonMap.put("userInfo", userInfo);

                 int listCo = 10;
                 if ( commonMap.get("listCo") != null ) {
                     listCo = Integer.parseInt(commonMap.get("listCo").toString());
                 }
                 model.addAttribute("listCo", listCo);
                 
             	String year = CommonUtil.getYear();
		    	String clasYear = getSrchClasYear(year);
		    	commonMap.put("clasYear",clasYear);
                 
                 Map<String, Object> pagingMap = commonService.selectPageList("sch_ms_sbscrb.selectList", commonMap.getMap(), listCo, request);
                 model.addAttribute("pagingMap", pagingMap);
                 model.addAttribute("cMap", commonMap.getMap());
                 
                 model.addAttribute("content", "nfu/sch/ad/ms/sbscrbList.jsp");
                 return "forward:/WEB-INF/jsp/nfu/sch/ad/ms/sbscrbList.jsp";
                 
    }
        	
    
 // 학교조회년도 보정 *AddonCommon*
    public String getSrchClasYear(String srchClasYear)  {
        // 현재 년도 입력
            String year = CommonUtil.getYear();
            // 매해 1,2월의 경우 지난년도의 학급이 유지됨으로 자동변경
            if(AddonUtil.find(CommonUtil.getMonth(),"/01") || AddonUtil.find(CommonUtil.getMonth(),"/02")){
                year = ""+(Integer.parseInt(year)-1);
            }
            srchClasYear =  year;
            
        return srchClasYear;
    }
    
    
    

    
    public void deleteSbscrb (String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

        PrintWriter out = null;
        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        if (sysID == null || sysID.isEmpty()) {
            return;
        }
        if (userInfo == null || userInfo.isEmpty()) {
            return;
        }
       
        try {

        	commonMap.put("resultAt", "N");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();
            commonService.updateQuery("sch_ms_sbscrb.deleteMber", commonMap.getMap());       
            commonMap.put("sysId",sysID);
            Map sbscrbInfo  = commonService.selectMap("sch_ms_sbscrb.selectSbscrbInfo", commonMap.getMap());
            if(sbscrbInfo != null){
            sbscrbInfo.put("histTy", "N");
            sbscrbInfo.put("histUsid", "" + userInfo.get("mberId"));
            sbscrbInfo.put("histUsnm", "" + userInfo.get("mberNm"));
            sbscrbInfo.put("histUsip", CommonUtil.getPublicIpByUser(request));
            commonService.insertQuery("sch_isignplus.insertSbscrbHist", sbscrbInfo);
            }
                //결과값 설정
            commonMap.put("resultAt", "Y");

                String json = gson.toJson(commonMap.getMap());
                out.print(json);

        } catch (SQLException e) {
            log.debug(" deleteSbscrb[deleteSbscrb] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" deleteSbscrb[deleteSbscrb] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
    
    
    public void apply (String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        if (sysID == null || sysID.isEmpty()) {
            return;
        }

        if (userInfo == null || userInfo.isEmpty()) {
            return;
        }

        if ("apple".equalsIgnoreCase(sysID)) {
            if (!CommonAuth.hasAdminAuth(userInfo)) {
                return;
            }
        } else {
            String mberTy = (String)userInfo.get("mberTy");
            if (!"3".equalsIgnoreCase(mberTy) && !"8".equalsIgnoreCase(mberTy)) {
                return;
            }
        }

        //BufferedReader br;
        commonMap.put("sysId", sysID);
        commonMap.put("mberId", userInfo.get("mberId"));
        StringBuffer response2 = new StringBuffer();
        Map<String, Object> infoMap = commonService.selectMap("sch_ms_sbscrb.selectInfo", commonMap.getMap());
        if (infoMap == null || infoMap.isEmpty()) {
        	return;
        }
        String mberId = (String) infoMap.get("mberId");
        String mberNm = (String) infoMap.get("mberNm");
        String mberPwTmp = (String) infoMap.get("mberPassword");
        String mberPw = CommonUtil.decryptAes(mberPwTmp);
        String birthday = (String) infoMap.get("birthday");
        String birthdayCalendar = (String) infoMap.get("birthdayCalendar");
        String email = Objects.toString(infoMap.get("email"), "");
        String phonenum = Objects.toString(infoMap.get("mbtlnum"), "");
        
        String BASE = GlobalsConfigMap.getPentaUrl();
        String APIURL = BASE + "/openapi/cne/newMember";
        // 필수 데이터 입력
        
        // 요쳥 주소
        String apiUrl = APIURL;
        
        // 필수 파라미터 설정(필요 값만 설정, 값이 empty는 업데이트 되지 않음)
        JSONObject payload = new JSONObject();
        payload.put("id", mberId);
        payload.put("pwd", mberPw);
        payload.put("nameKor", mberNm);
        payload.put("birthday", birthday);
        payload.put("email", email);
        payload.put("mobile", phonenum);
        payload.put("birthdayCalendar", birthdayCalendar);
        
        System.out.println("* API URL : " + apiUrl);
        System.out.println("* Required Data : " + payload);
        
        HttpURLConnection conn = null;
        
        try {
            URL url = new URL(apiUrl);

            // get url connection
            if (url.getProtocol().equals("https")) {
                AddonUtil.trustAllHttpsCertificates();
                conn = (HttpsURLConnection)url.openConnection();
            } else {
                conn = (HttpURLConnection)url.openConnection();
            }

            // create signature data (order impotent);
            StringBuffer signaturedata = new StringBuffer();
            signaturedata.append(mberId).append(mberPw);

            // make signature            
            String signature = AddonUtil.makeSignature(API_PASSWORD, signaturedata.toString());
            System.out.println("* signature : " + signature);

            // set openapi key
            conn.setRequestProperty("APIKey", API_USER_ID);
            conn.setRequestProperty("Signature", signature);

            // set config connection
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setConnectTimeout(5000);   // connection timeout
            conn.setReadTimeout(5000);      // read timeout
            conn.setDoOutput(true);

            try (OutputStreamWriter wr = new OutputStreamWriter(conn.getOutputStream(), StandardCharsets.UTF_8)) {
                wr.write(payload.toJSONString());
                wr.flush();

            } catch (IOException e) {
                log.error("OutputStreamWriter IOException", e);
                throw e;
            } catch (Exception e) {
                log.error("OutputStreamWriter Exception", e);
                throw e;
            } finally {
                if (conn != null) conn.disconnect();
            }

            // 응답 처리
            try (InputStream is = (conn.getResponseCode() == HttpURLConnection.HTTP_OK)
                    ? conn.getInputStream()
                    : conn.getErrorStream();
				 BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
				
				String inputLine;
				while ((inputLine = br.readLine()) != null) {
				    response2.append(inputLine);
				}
				
            } catch (IOException e) {
				log.error("IOException occurred", e);
				throw e;
			} finally {
				if (conn != null) conn.disconnect();
			}
            
        } catch (IOException e) {
            log.error(e);
        } catch (Exception e) {
            log.error(e);
        } finally {
        	if (conn != null) conn.disconnect();
        }
        
        // 응답 데이터 json 파싱 처리
        JSONObject jsonResponse = (JSONObject)new JSONParser().parse(response2.toString());
        String resultCode = jsonResponse.get("resultCode").toString();
        String resultMessage = jsonResponse.get("resultMessage").toString();
        
        System.out.println("------------------------------------");
        System.out.println("[ Result Data ]");
        System.out.println("------------------------------------");
        System.out.println(" > resultCode : " + resultCode);
        System.out.println(" > resultMessage : " + resultMessage);
        
        if (infoMap != null && !infoMap.isEmpty()) {
        	if("000000".equals(resultCode)){
        		infoMap.put("resultCode", "1");
        	}else{
        		infoMap.put("resultCode", "2");
        	}
        	
        	int count = commonService.updateQuery("sch_ms_sbscrb.updateStatus", infoMap);
        	Map sbscrbInfo  = commonService.selectMap("sch_ms_sbscrb.selectSbscrbInfo", infoMap);
        	
        	if(sbscrbInfo != null){
        		sbscrbInfo.put("histTy", "Y");
        		sbscrbInfo.put("histUsid", "" + userInfo.get("mberId"));
        		sbscrbInfo.put("histUsnm", "" + userInfo.get("mberNm"));
        		sbscrbInfo.put("histUsip", CommonUtil.getPublicIpByUser(request));
        		commonService.insertQuery("sch_isignplus.insertSbscrbHist", sbscrbInfo);
        	}
        	
        }
        
        response.setContentType("application/text; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            out.print(resultCode);
            out.flush();
        }
    }
    
    
    
    public void idpwdCheck (String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        StringBuffer response2 = new StringBuffer();
        
        String userId  = (String) commonMap.get("userId");
        String pwd = (String) commonMap.get("pwd");
        
        String BASE = GlobalsConfigMap.getPentaUrl();
        String APIURL = BASE + "/openapi/cne/authenticate/idpw";
        System.out.println("<<< API Example >>>");
        System.out.println("* APIURL : " + APIURL); 
        
        try {
	        // 요쳥 주소
        	URL url = new URL(APIURL);
        	HttpURLConnection conn = null;
        	
        	// get url connection
        	if ("https".equals(url.getProtocol())) {
        		AddonUtil.trustAllHttpsCertificates();
        		conn = (HttpsURLConnection)url.openConnection();
        	} else {
        		conn = (HttpURLConnection)url.openConnection();
        	}

        	// create signature data (order impotent);
        	StringBuffer signaturedata = new StringBuffer();
        	signaturedata.append(userId)
        	.append(pwd);
        	
        	// make signature
        	String signature = AddonUtil.makeSignature(API_PASSWORD, signaturedata.toString());
        	System.out.println("* signature : " + signature);
        	
        	// set config connection
        	conn.setRequestMethod("POST");
        	conn.setRequestProperty("Content-Type", "application/json");
        	// set openapi key
        	conn.setRequestProperty("APIKey", API_USER_ID); 
        	conn.setRequestProperty("Signature", signature);
        	conn.setConnectTimeout(5000);   // connection timeout
        	conn.setReadTimeout(5000);      // read timeout
        	conn.setDoOutput(true);
        	
	        // 필수 파라미터 설정(필요 값만 설정, 값이 empty는 업데이트 되지 않음)
	        JSONObject payload = new JSONObject();
	        payload.put("id", userId);
	        payload.put("password", pwd);

	        System.out.println("* API URL : " + APIURL);
	        System.out.println("* Required Data : " + payload);
	        
	        try (OutputStream os = conn.getOutputStream();
                OutputStreamWriter wr = new OutputStreamWriter(os, StandardCharsets.UTF_8)) {
               wr.write(payload.toJSONString());
               wr.flush();
	        }
	        
	        try (InputStream is = (conn.getResponseCode() == HttpURLConnection.HTTP_OK) ? conn.getInputStream() : conn.getErrorStream();
                InputStreamReader isr = new InputStreamReader(is, StandardCharsets.UTF_8);
                BufferedReader br = new BufferedReader(isr)) {

               String line;
               while ((line = br.readLine()) != null) {
                   response2.append(line);
               }
           } finally {
               if (conn != null) conn.disconnect();
           }
        } catch (IOException e) {
            log.error(e);
        } catch (Exception e) {
            log.error(e);
        } finally {
        	
        }
        
        // 응답 데이터 json 파싱 처리
        JSONObject jsonResponse = (JSONObject)new JSONParser().parse(response2.toString());
        String resultCode = jsonResponse.get("resultCode").toString();
        String resultMessage = jsonResponse.get("resultMessage").toString();
        
        System.out.println("------------------------------------");
        System.out.println("[ Result Data ]");
        System.out.println("------------------------------------");
        System.out.println(" > resultCode : " + resultCode);
        System.out.println(" > resultMessage : " + resultMessage);
        
        response.setContentType("application/text; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            Gson gson = new Gson();
            out.print(gson.toJson(resultCode));
            out.flush();
        }
    }
    
    
}

class QueryString {
    private String query = "";

    public QueryString (String key, String value) {
        make(key, value);
    }

    public void add(String key, String value) {
        query += "&";
        make(key, value);
    }

    private void make(String key, String value) {
        try {
            query += key;
            query += "=";
            if (value.matches("^[가-힣\\s]+$")) {
                query += value;
            } else {
                query += URLEncoder.encode(value, "EUC-KR");
            }
        } catch (UnsupportedEncodingException e) {
        	CommonLog.debug(e, this.getClass(), "make");
        }
    }

    public String getQuery() {
        return query;
    }

    @Override
    public String toString() {
        return getQuery();
    }
    

}
