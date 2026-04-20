package egovframework.nfu.ad.cv.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.channels.Channels;
import java.nio.channels.FileChannel;
import java.nio.channels.WritableByteChannel;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import com.google.gson.Gson;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.service.GlobalsConfigMap;
import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.ad.cv.web.validate.JavaMailAction;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

/**
 * @history 260128
 * 기존에는 펜타 서버에 직접 호출하는 방식으로 되어 있었느나 테스트 결과는 아래와 같이 정상적으로 되지 않음.
 * (조회 api는 알 수 없으나 수정 요청 api는 데이터 수정은 수행되나 서버에러가 발생했다는 응답이 오고 있다.)
 * 
 * 펜타 쪽에 openapi 관련 스펙을 요구 했으나 별도로 존재하지 않는다고 한다.
 * 원인 찾기 보다는 통합 로그인 쪽에 별도의 api를 만들어 수정하는 방법이 더 수월하여 다음과 같이 수정을 진행하였다.
 * 
 * apiScretKey는 isign 관리자에서 api 등록 후 발급 받은 secretKey를 내부 통신에서도 그대로 사용하기로 했다.
 * 
 * 관련 API 명세서는 WIKI에 작성되어 있다.
 * http://123.41.17.10/doc/api-szyaBt8liq
 * 
 */

@Service("CvCvplManageSchService")
public class CvCvplManageSchServiceImpl extends EgovAbstractServiceImpl implements CvCvplManageSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;

    private static final String[] useMinwonAuthor = new String[]{"1", "2"};
    
    /** 할당 받은 APIKey */
	public static final String API_USER_ID = Globals.ISIGN_API_KEY;
	public static final String API_PASSWORD = GlobalsConfigMap.getISignSecretKey();
	public static final String SSO_OPENAPI_BASE_URL = Globals.SSO_POD_URL + "api/v1/openapi/member";
    
	@Override
	public String list(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            return CommonUtil.alertException(response, "접근 불가능한 권한입니다.", "http://helpsc.cne.go.kr/help/main.do");
        }

        int pageList = 20;
        if (commonMap.get("pageList") != null) {
            pageList = Integer.parseInt(commonMap.get("pageList") + "");
        }
        model.addAttribute("pageList", pageList);

        String srchYear = null;
        if (commonMap.get("srchYear") != null) {
            srchYear = (String) commonMap.get("srchYear");
            model.addAttribute("srchYear", srchYear);
        }

        String srchMonth = null;
        if (commonMap.get("srchMonth") != null) {
        	srchMonth = (String) commonMap.get("srchMonth");
            model.addAttribute("srchMonth", srchMonth);
        }
        
        String srchSeCode = null;
        if (commonMap.get("srchSeCode") != null) {
            srchSeCode = (String) commonMap.get("srchSeCode");
            model.addAttribute("srchSeCode", srchSeCode);
        }

        String srchSttusCode = null;
        if (commonMap.get("srchSttusCode") != null) {
            srchSttusCode = (String) commonMap.get("srchSttusCode");
            model.addAttribute("srchSttusCode", srchSttusCode);
        }

        String srchText = null;
        if (commonMap.get("srchText") != null) {
        	srchText = (String) commonMap.get("srchText");
            model.addAttribute("srchText", srchText);
        }

        List<Map<String, Object>> yearList = commonService.selectList("sch_cv_cvpl.selectYearList", commonMap.getMap());
        model.addAttribute("yearList", yearList);

        Map<String, Object> pagingList = commonService.selectPageList("sch_cv_cvpl.selectCvplInfoList", commonMap.getMap(), pageList, request);
        model.addAttribute("pagingList", pagingList);
        model.addAttribute("content", "nfu/sch/ad/cv/list.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}

	@Override
	public String info(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            return CommonUtil.alertException(response, "접근 불가능한 권한입니다.", "http://helpsc.cne.go.kr/help/main.do");
        }

        String srchYear = null;
        if (commonMap.get("srchYear") != null) {
            srchYear = (String) commonMap.get("srchYear");
            model.addAttribute("srchYear", srchYear);
        }

        String srchMonth = null;
        if (commonMap.get("srchMonth") != null) {
        	srchMonth = (String) commonMap.get("srchMonth");
            model.addAttribute("srchMonth", srchMonth);
        }
        
        String srchSeCode = null;
        if (commonMap.get("srchSeCode") != null) {
            srchSeCode = (String) commonMap.get("srchSeCode");
            model.addAttribute("srchSeCode", srchSeCode);
        }

        String srchSttusCode = null;
        if (commonMap.get("srchSttusCode") != null) {
            srchSttusCode = (String) commonMap.get("srchSttusCode");
            model.addAttribute("srchSttusCode", srchSttusCode);
        }

        String srchText = null;
        if (commonMap.get("srchText") != null) {
            srchSttusCode = (String) commonMap.get("srchText");
            model.addAttribute("srchText", srchText);
        }

        Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());
        if ( cvplInfo.get("cvplCn") != null ) {
            cvplInfo.put("cvplCn", WebFilterUtil.getSecReverseTxt(cvplInfo.get("cvplCn").toString()) );
        }
        model.addAttribute("cvplCn", cvplInfo.get("cvplCn"));
        model.addAttribute("cvplInfo", cvplInfo);

        String realFileNm = (String) cvplInfo.get("realFileNm");
        String flpth = (String) cvplInfo.get("flpth");
        
        // 문서호출용-저장파일명
        cvplInfo.put("saveFileName",realFileNm);
        // 문서호출용-저장경로
        cvplInfo.put("saveFilePath",flpth);
        String cvplSeqToStr = Objects.toString(cvplInfo.get("cvplSeq"), "");
        if(!EgovStringUtil.isEmpty(cvplSeqToStr)) {
        	cvplInfo.put("fileKey", CommonUtil.encryptAes(cvplSeqToStr));
        }

        List<Map<String, Object>> cvplHistList = commonService.selectList("sch_cv_cvpl.selectCvplHistList", commonMap.getMap());
        model.addAttribute("cvplHist", cvplHistList);
        
        List<Map<String, Object>> cvplPageInfo = commonService.selectList("sch_cv_cvpl.selectCvplPageInfo", commonMap.getMap());
        model.addAttribute("cvplPage", cvplPageInfo);
        model.addAttribute("content", "nfu/sch/ad/cv/info.jsp");
        
        if (!"6".equalsIgnoreCase((String) cvplInfo.get("cvplSeCode"))) {
            try {
                String userId = (String) cvplInfo.get("regId");
                String signature = AddonUtil.makeSignature(API_PASSWORD, userId);
                
                HttpHeaders headers = new HttpHeaders();
                headers.set("X-API-Key", API_USER_ID);
                headers.set("X-Signature", signature);
                
                String url = SSO_OPENAPI_BASE_URL + "/selectInfo.do?userId=" + userId;
                
                RestTemplate restTemplate = new RestTemplate();
                ResponseEntity<String> res = restTemplate.exchange(url, HttpMethod.GET, new HttpEntity<>(headers), String.class);
                
                JSONParser parser = new JSONParser();
                JSONObject jsonResponse = (JSONObject) parser.parse(res.getBody());
                String resultCode = jsonResponse.get("resultCode").toString();
                
                if ("000000".equalsIgnoreCase(resultCode) && !"6".equalsIgnoreCase((String) cvplInfo.get("cvplSeCode"))) {
                	JSONObject resultData = (JSONObject) parser.parse(jsonResponse.get("resultData").toString());
                	String id = (String) resultData.get("ID");
                	String nameKor = (String) resultData.get("NAME_KOR");
                	String birthday = (String) resultData.get("BIRTHDAY");
                	String birthdayCalendar = (String) resultData.get("BIRTHDAY_CALENDAR");
                	
                	System.out.println(" > id : " + id);
                    System.out.println(" > nameKor : " + nameKor);
                    System.out.println(" > birthday : " + birthday);
                    System.out.println(" > birthdayCalendar : " + birthdayCalendar);

                    Map<String, Object> acntInfo = new HashMap<String, Object>();
                    acntInfo.put("SSO_ID", nameKor);
                    acntInfo.put("SSO_NAME", nameKor);

                   
                    //생년월일 정보가 있을경우로 변경
                	if (!EgovStringUtil.isEmpty(birthday)) {
	                    String year = birthday.substring(0,4);
	                    String month = birthday.substring(4, 6);
	                    String day = birthday.substring(6, 8);
	                    birthday = year + "-" + month + "-" + day;
	                    birthday += "S".equalsIgnoreCase(birthdayCalendar) ? " (양력)" : " (음력)";
	                    acntInfo.put("SSO_BIRTHDAY", birthday);
	                    acntInfo.put("SSO_BIRTHDAY_YEAR", year);
	                    acntInfo.put("SSO_BIRTHDAY_MONTH", month);
	                    acntInfo.put("SSO_BIRTHDAY_DAY", day);
                    }
                	
                    model.addAttribute("acntInfo", acntInfo);
                }
            } catch (HttpClientErrorException e) {
                log.error("SSO API 요청 오류 4xx", e);
            } catch (HttpServerErrorException e) {
                log.error("SSO API 서버 오류 5xx", e);
            } catch (ResourceAccessException e) {
                log.error("SSO API 연결 실패", e);
            } catch (RestClientException e) {
                log.error("SSO API 호출 중 기타 오류", e);
            } catch (Exception e) {
                log.error("기타 오류", e);
            }
        }


        Map<String, Object> paramMap = new HashMap<String, Object>();
        paramMap.put("cvplSeq", commonMap.get("cvplSeq"));
        paramMap.put("count", "1");
        //카운트 증가
        commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", paramMap);

        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}

	@Override
	public void message(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }

        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
        try {
            Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());
            if (cvplInfo == null || cvplInfo.isEmpty()) {
                throw new Exception("[cvpl_err]올바른 민원정보가 아닙니다.");
            }

            Object seCode = cvplInfo.get("cvplSeCode");
            if (EgovStringUtil.isEmpty(Objects.toString(seCode, ""))) {
                throw new Exception("[cvpl_err]민원구분코드 값이 없습니다.");
            }

            String cvplSttusCode = (String) requestMap.get("cvplSttusCode");
            String cvplSeCode = (String) cvplInfo.get("cvplSeCode");

            count += commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", requestMap);
            String sndngCn = (String) requestMap.get("sndngCn");

            //메세지를 보낸다
            if (!EgovStringUtil.isEmpty(sndngCn)) {
                count += commonService.updateQuery("sch_cv_cvpl.insertCvplHistInfo", requestMap);
                String ntcnCode = cvplInfo.get("ntcnSeCode") + "";
                if ("1".equalsIgnoreCase(ntcnCode)) {
                    sendSms((String) cvplInfo.get("mbtlnum"), sndngCn);
                } else if ("2".equalsIgnoreCase(ntcnCode)) {
                    JavaMailAction.JavaMailAction((String) cvplInfo.get("email"), sndngCn);
                }

            }



        } catch (IOException e) {
            if (message.contains("[cvpl_err]")) {
                message = message.replace("[cvpl_err]", "");
            } else {
                log.error("[CvCvplViewContreoller] 에러가 발생하였습니다.", e.fillInStackTrace());
                message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
            }
        } finally {
            response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");

            PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
                resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }

            Gson json = new Gson();
            out.print(json.toJson(resultMap));

            out.flush();
            out.close();
        }
		
	}
	
	private boolean sendSms(String mbtlnum, String body) throws Exception {
        Map<String, Object> paramMap = new HashMap<String, Object>();
        paramMap.put("mbtlnum", mbtlnum.replace("-", ""));
        paramMap.put("sndngCn", body);

        return commonService.updateQuery("sch_cv_cvpl.insertMsgData", paramMap) == 1 ? true : false;
    }

	@Override
	public void message2(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }

        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
        try {
            Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());
            if (cvplInfo == null || cvplInfo.isEmpty()) {
                throw new Exception("[cvpl_err]올바른 민원정보가 아닙니다.");
            }

            Object seCode = cvplInfo.get("cvplSeCode");
            if (EgovStringUtil.isEmpty(Objects.toString(seCode, ""))) {
                throw new Exception("[cvpl_err]민원구분코드 값이 없습니다.");
            }

            String cvplSttusCode = (String) requestMap.get("cvplSttusCode");
            String cvplSeCode = (String) cvplInfo.get("cvplSeCode");

            count += commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", requestMap);
            String sndngCn = (String) requestMap.get("sndngCn2");

            //메세지를 보낸다
            if (!EgovStringUtil.isEmpty(sndngCn)) {
                requestMap.put("sndngCn", sndngCn);
                count += commonService.updateQuery("sch_cv_cvpl.insertCvplHistInfo", requestMap);
                String ntcnCode = cvplInfo.get("ntcnSeCode") + "";
                if ("1".equalsIgnoreCase(ntcnCode)) {
                    sendSms((String) cvplInfo.get("mbtlnum"), sndngCn);
                } else if ("2".equalsIgnoreCase(ntcnCode)) {
                    JavaMailAction.JavaMailAction((String) cvplInfo.get("email"), sndngCn);
                }

            }



        } catch (IOException e) {
            if (message.contains("[cvpl_err]")) {
                message = message.replace("[cvpl_err]", "");
            } else {
                log.error("[CvCvplViewContreoller] 에러가 발생하였습니다.", e.fillInStackTrace());
                message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
            }
        } finally {
            response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");

            PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
                resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }

            Gson json = new Gson();
            out.print(json.toJson(resultMap));

            out.flush();
            out.close();
        }
		
	}

	@Override
	public void sendMessage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }

        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
        try {
            Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());
            if (cvplInfo == null || cvplInfo.isEmpty()) {
                throw new Exception("[cvpl_err]올바른 민원정보가 아닙니다.");
            }

            Object seCode = cvplInfo.get("cvplSeCode");
            if (EgovStringUtil.isEmpty(Objects.toString(seCode, ""))) {
                throw new Exception("[cvpl_err]민원구분코드 값이 없습니다.");
            }

            String cvplSttusCode = (String) requestMap.get("cvplSttusCode");
            String cvplSeCode = (String) cvplInfo.get("cvplSeCode");

            count += commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", requestMap);
            String sndngCn = (String) requestMap.get("sndngCn");

            //메세지를 보낸다
            if (!EgovStringUtil.isEmpty(sndngCn)) {
//                count += commonService.updateQuery("sch_cv_cvpl.insertCvplHistInfo", requestMap);
                String ntcnCode = cvplInfo.get("ntcnSeCode") + "";
                int msgKey = 0;
                if ("1".equalsIgnoreCase(ntcnCode)) {
                	msgKey =  sendMsg((String) cvplInfo.get("mbtlnum"), sndngCn); //msgKey 를 리턴받아 이력에 넣기위함
                } else if ("2".equalsIgnoreCase(ntcnCode)) {
                    JavaMailAction.JavaMailAction((String) cvplInfo.get("email"), sndngCn);
                    msgKey = 0; // 메일전송의 경우 msgKey가 없어 0값 사용
                }
                requestMap.put("msgKey",msgKey);
                count += commonService.updateQuery("sch_cv_cvpl.insertCvplHistInfo", requestMap);

            }



        } catch (IOException e) {
            if (message.contains("[cvpl_err]")) {
                message = message.replace("[cvpl_err]", "");
            } else {
                log.error("[CvCvplViewContreoller] 에러가 발생하였습니다.", e.fillInStackTrace());
                message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
            }
        } finally {
            response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");

            PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
                resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }

            Gson json = new Gson();
            out.print(json.toJson(resultMap));

            out.flush();
            out.close();
        }
		
	}

	@Override
	public void sendMessage2(String sysID, HttpServletRequest request, HttpServletResponse response,
			CommonMap commonMap, ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }

        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
        try {
            Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());
            if (cvplInfo == null || cvplInfo.isEmpty()) {
                throw new Exception("[cvpl_err]올바른 민원정보가 아닙니다.");
            }

            Object seCode = cvplInfo.get("cvplSeCode");
            if (EgovStringUtil.isEmpty(Objects.toString(seCode, ""))) {
                throw new Exception("[cvpl_err]민원구분코드 값이 없습니다.");
            }

            String cvplSttusCode = (String) requestMap.get("cvplSttusCode");
            String cvplSeCode = (String) cvplInfo.get("cvplSeCode");

            count += commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", requestMap);
            String sndngCn = (String) requestMap.get("sndngCn2");

            //메세지를 보낸다
            if (!EgovStringUtil.isEmpty(sndngCn)) {
                requestMap.put("sndngCn", sndngCn);
//                count += commonService.updateQuery("sch_cv_cvpl.insertCvplHistInfo", requestMap);
                String ntcnCode = cvplInfo.get("ntcnSeCode") + "";
                int msgKey = 0;
                if ("1".equalsIgnoreCase(ntcnCode)) {
                	msgKey = sendMsg((String) cvplInfo.get("mbtlnum"), sndngCn); //msgKey 를 리턴받아 이력에 넣기위함
                } else if ("2".equalsIgnoreCase(ntcnCode)) {
                    JavaMailAction.JavaMailAction((String) cvplInfo.get("email"), sndngCn);
                    msgKey = 0; // 메일전송의 경우 msgKey가 없어 0값 사용
                }
                requestMap.put("msgKey",msgKey);
                count += commonService.updateQuery("sch_cv_cvpl.insertCvplHistInfo", requestMap);

            }



        } catch (IOException e) {
            if (message.contains("[cvpl_err]")) {
                message = message.replace("[cvpl_err]", "");
            } else {
                log.error("[CvCvplViewContreoller] 에러가 발생하였습니다.", e.fillInStackTrace());
                message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
            }
        } finally {
            response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");

            PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
                resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }

            Gson json = new Gson();
            out.print(json.toJson(resultMap));

            out.flush();
            out.close();
        }
		
	}
	
	private int sendMsg(String mbtlnum, String body) throws Exception {
		Map<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("mbtlnum", mbtlnum.replace("-", ""));
		String trimMsg = Objects.toString(body).trim();
		String reverseMsg = WebFilterUtil.getSecReverseTxt(trimMsg);
		String xmsMsg = reverseMsg
								.replace("\r\n", "\n")
								.replace("\r", "\n"); // 줄바꿈만 통일하고 그대로 저장
		
		String escaped = reverseMsg
								.replace("\t", " ")		// 탭 → 공백
								.replace("/", "\\/")	// 슬래시 → \/
								.replace("\\", "\\\\")	// 역슬래시 → \\
								.replace("\"", "\\\"")	// 쌍따옴표 → \"
								.replace("\r\n", "\n")	// CRLF → LF
								.replace("\r", "\n")	// CR → LF
								.replace("\n", "\\n");	// 줄바꿈 → \n (JSON 내부 표현)
		String altMsg = "{\"text\":\"" + escaped + "\"}";
		String rcsMsg = "{\"msg\":{\"body\":{\"description\":\"" + escaped + "\"},\"copyAllowed\":true,\"header\":\"0\"}}";
		
		paramMap.put("xmsMsg",xmsMsg);
		paramMap.put("altMsg",altMsg);
		paramMap.put("rcsMsg",rcsMsg);

		int length = xmsMsg.getBytes("EUC-KR").length;
		
		String contentsType2 =		(length <= 90) ? "RCS" : "RCL";
		String rcsMessageBaseId =	(length <= 90) ? "SS000000" : "SL000000";
		String msgType3 = 			(length <= 90) ? "SMS" : "MMS";
		String contentsType3 =		(length <= 90) ? "SMS" : "LMS";
		
		paramMap.put("contentsType2", contentsType2);
		paramMap.put("rcsMessageBaseId", rcsMessageBaseId);
		paramMap.put("msgType3", msgType3);
		paramMap.put("contentsType3", contentsType3);
		int msgKeySeq = (int) commonService.selectObject("sch_cv_cvpl.selectMsgKeySeq", paramMap);
		paramMap.put("msgKeySeq",msgKeySeq);
		commonService.updateQuery("sch_cv_cvpl.insertMblMsg", paramMap);
		return msgKeySeq;
	}

	@Override
	public void save(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;
        
        System.out.println("* 크롤링 가능 사용권한 배열 활용 사영여부 체크 : ");
        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }
        
        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }
        
        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
        try {
            Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());
            if (cvplInfo == null || cvplInfo.isEmpty()) {
                throw new Exception("[cvpl_err]올바른 민원정보가 아닙니다.");
            }
            System.out.println("cvplInfocvplInfocvplInfo"+cvplInfo);
            String realSeCode = (String) cvplInfo.get("cvplSeCode");
            if (EgovStringUtil.isEmpty(realSeCode)) {
                throw new Exception("[cvpl_err]민원구분코드 값이 없습니다.");
            }
            
            String userId = (String) cvplInfo.get("regId");
            String signature = AddonUtil.makeSignature(API_PASSWORD, userId);
            
            HttpHeaders headers = new HttpHeaders();
            headers.set("X-API-Key", API_USER_ID);
            headers.set("X-Signature", signature);
            
            RestTemplate restTemplate = new RestTemplate();
            ResponseEntity<String> res;
            
            String url = "";
            if ("5".equals(realSeCode) || "1".equals(realSeCode)) {
				url = SSO_OPENAPI_BASE_URL + "/initPassword.do?userId=" + userId;
				System.out.println("* API URL : " + url);
				
				res = restTemplate.exchange(url, HttpMethod.POST, new HttpEntity<>(headers), String.class);
			} else {
				headers.setContentType(MediaType.APPLICATION_JSON);
				 
				url = SSO_OPENAPI_BASE_URL + "/updateInfo.do";
				System.out.println("* API URL : " + url);
				
				StringBuilder sb = new StringBuilder();
				sb.append("{");
				sb.append(String.format("\"userId\":\"%s\"", userId)); // userId는 항상 포함
				
				if (realSeCode.equals("2")) {
       				String changeNm = (String) requestMap.get("changeUserNm") ;
       				sb.append(String.format(",\"nameKor\":\"%s\"", changeNm));
       			} else if (realSeCode.equals("3")) {
       				String birthday = (String) requestMap.get("changeBrthdy");
   			       	birthday = birthday.replace("-", "");
   			       	sb.append(String.format(",\"birthday\":\"%s\"", birthday));
       			} else if (realSeCode.equals("4") || realSeCode.equals("6")) {
       				Object crtfcInfo = cvplInfo.get("selfCrtfcInfo");
       				sb.append(String.format(",\"di\":\"%s\"", crtfcInfo));
       			} 
				
				sb.append("}");
				
				String body = sb.toString();
				System.out.println("* API body : " + body);
				
				res = restTemplate.exchange(url, HttpMethod.POST, new HttpEntity<>(body, headers), String.class);

			} 
            
            JSONParser parser = new JSONParser();
            JSONObject jsonResponse = (JSONObject) parser.parse(res.getBody());
            String resultCode = jsonResponse.get("resultCode").toString();
            String resultMessage = jsonResponse.get("resultMessage").toString();
            
            System.out.println("------------------------------------");
            System.out.println("[ Result Data ]");
            System.out.println("------------------------------------");
            System.out.println(" > resultCode : " + resultCode);
            System.out.println(" > resultMessage : " + resultMessage);
            
            if ("000000".equals(resultCode)) {
	            requestMap.put("stateYn", "Y");
	            requestMap.put("opetrId",appleInfo.get("mberId"));
	            count += commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", requestMap);
	        }
            
        } catch (HttpClientErrorException e) {
            log.error("SSO API 요청 오류 4xx", e);
        } catch (HttpServerErrorException e) {
            log.error("SSO API 서버 오류 5xx", e);
        } catch (ResourceAccessException e) {
            log.error("SSO API 연결 실패", e);
        } catch (RestClientException e) {
            log.error("SSO API 호출 중 기타 오류", e);
        } catch (Exception e) {
        	log.error("기타 오류", e);
        } finally {
        	response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");
            
        	PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
            	resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }
            
            Gson json = new Gson();
            out.print(json.toJson(resultMap));
        }
		
	}

	@Override
	public void remove(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }

        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
        try {

            Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", commonMap.getMap());

            Object cvplSeq = requestMap.get("cvplSeq");
            if (EgovStringUtil.isEmpty(Objects.toString(cvplSeq, ""))) {
                throw new Exception("[cvpl_err]해당하는 민원정보가 없습니다.");
            }

            System.out.println("flpth : " + cvplInfo.get("flpth"));
            count += commonService.updateQuery("sch_cv_cvpl.removeAcntInfo", requestMap);

            String flpth = commonFileService.replaceFlpthIfOldFilePath((String) cvplInfo.get("flpth"));
            String filePath = globalsProperties.getProperty("Globals.schFileRoot") + flpth;
            filePath = WebFilterUtil.getFilePathFilter(filePath);
            File file = new File(filePath);

            if (file.exists()) {
                file.delete();
            } else {
                log.debug(" file delete false");
            }

        } catch (IOException e) {
            if (message.contains("[cvpl_err]")) {
                message = message.replace("[cvpl_err]", "");
            } else {
                log.error("[CvCvplViewContreoller] 에러가 발생하였습니다.", e.fillInStackTrace());
                message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
            }
        } finally {
            response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");

            PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
                resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }

            Gson json = new Gson();
            out.print(json.toJson(resultMap));

            out.flush();
            out.close();
        }
		
	}

	@Override
	public void removeAll(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws Exception {
		// 사용가능한 권한 체크
        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        boolean isAuth = false;

        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
        if (loginInfo != null) {
            for (String element : useMinwonAuthor) {
                isAuth |= CommonAuth.hasAuth(loginInfo, sysID, element);
            }
        }

        // 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
            throw new Exception("접근 불가능한 권한입니다.");
        }

        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        
        String message = null;
        int count = 0;
        
        try {
        	//기간삭제
        	List<Map<String, Object>> periodList = commonService.selectList("sch_cv_cvpl.selectCvPeriodList", commonMap.getMap());

        	if (periodList.size()>0) {
	        	for (int i=0;i<periodList.size();i++) {
	        		Map preMap = (Map) periodList.get(i);
					   preMap.put("cvplSeq", preMap.get("cvplSeq"));
					   preMap.put("flpth", preMap.get("flpth"));
					   
		        
		            count += commonService.updateQuery("sch_cv_cvpl.removeAcntInfo", preMap);
		            
		            String flpth = commonFileService.replaceFlpthIfOldFilePath((String) preMap.get("flpth"));
		            String filePath = globalsProperties.getProperty("Globals.schFileRoot") + flpth;
		            
		            filePath = WebFilterUtil.getFilePathFilter(filePath);
		
		            File file = new File(filePath);
		
		            if (file.exists()) {
		                file.delete();
		            } else {
		                log.debug(" file delete false");
		            }
	        	}//for문
        	} else {
        		count=1;
        	} //if문
        } catch (IOException e) {
            if (message.contains("[cvpl_err]")) {
                message = message.replace("[cvpl_err]", "");
            } else {
                log.error("[CvCvplViewContreoller] 에러가 발생하였습니다.", e.fillInStackTrace());
                message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
            }
        } finally {
            response.setContentType("application/text; charset=UTF-8");
            response.setCharacterEncoding("UTF-8");

            PrintWriter out = null;
            out = response.getWriter();

            if(count > 0) {
                resultMap.put("result", "succ");
            } else {
                resultMap.put("result", "fail");
                resultMap.put("message", message);
            }

            Gson json = new Gson();
            out.print(json.toJson(resultMap));

            out.flush();
            out.close();
        }
		
	}

	@Override
	public void fileDownload2(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response,
			String sysID) throws IOException, SQLException, FileNotFoundException {
		String fileKey = Objects.toString(paramMap.get("fileKey"), "");

        if ("".equals(fileKey)) {
            CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        }
        
        fileKey = CommonUtil.decryptAes(fileKey);

        response.setHeader("Pragma", "no-cache");
        response.setHeader("Cache-Control", "private");
        response.setHeader("Expires", "0");

        Map fileInfo = null;

        paramMap.put("cvplSeq", fileKey);
        fileInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", paramMap.getMap());

        try
        {
            int intBoardID = Integer.parseInt(fileKey);
            if( intBoardID < 1 )
            {
                CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
            }
        } catch (NumberFormatException e) {
            CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        }

        try{
            String filePath = "";
            String fileName = "";



            //filePath = Objects.toString(globalsProperties.getProperty("Globals.WebRoot") + fileInfo.get("flpth"), "").replace("/sch_data/src/webapp", "");
            String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("flpth"));
            filePath = globalsProperties.getProperty("Globals.schFileRoot") + Objects.toString(flpth, "");
            //경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
            fileName = Objects.toString(fileInfo.get("realFileNm"), "");

            request.setAttribute("filePath", filePath);
            request.setAttribute("fileName", fileName);

            File file = new File(filePath);
            if (!file.exists()) {
                throw new FileNotFoundException("존재하지 않는 파일입니다.");
            }
            if (!"".equals(filePath)) {

                String mimetype = "application/octet-stream";
                response.setContentType(mimetype);
                setDisposition(fileName, request, response);
                
                try (
                    FileInputStream fis = new FileInputStream(file);
                    FileChannel in = fis.getChannel();
                    WritableByteChannel outs = Channels.newChannel(response.getOutputStream());
                ) {
                    in.transferTo(0, in.size(), outs);
                }

            }else {
                CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
                return;
            }
        } catch(FileNotFoundException e4) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e4.getClass().getName() + " : " + e4.getMessage());
        } catch(IOException e3) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e3.getClass().getName() + " : " + e3.getMessage());
        } catch(Exception e2) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e2.getClass().getName() + " : " + e2.getMessage());
        }
		
	}
	
	// 브라우저 세팅
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String browser = CommonUtil.getBrwsr(request);

        String dispositionPrefix = "attachment; filename=";
        String encodedFilename = null;

        if ( browser.equals("IE")) {
            encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

        } else if (browser.equals("Firefox")) {
            encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

        } else if (browser.equals("Opera")) {
            encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

        } else if (browser.equals("Chrome")) {
            StringBuffer sb = new StringBuffer();

            for ( int i = 0; i < filename.length(); i++) {
                char c = filename.charAt(i);

                if (c > '~') {
                    sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
                } else {
                    sb.append(c);
                }
            }
            encodedFilename = sb.toString();

        } else {
            throw new IOException("Not supported browser");
        }

        response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

        if ("Opera".equals(browser)) {
            response.setContentType("application/octet-stream;charset=UTF-8");
        }
    }

	@Override
	public void cvCvplFileCheckForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {
		PrintWriter out = null;
		HashMap<String, String> retMap = new HashMap<String, String>();
		String msg = "";
		String filePath = "";
		String resultAt = "N";
		String urlPath = (String)request.getServerName();
		
		if("local".equals(Globals.DEV_MODE)) {
			urlPath = "http://localhost:8081";
		}
			

		//http로 일단 변경. 추후 인프라쪽에서 https 사용하라고 하면 변경 예정
		//urlPath = "https://" + urlPath;
		urlPath = "http://" + urlPath;
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();

			String fileKey = Objects.toString(paramMap.get("fileKey"), "");
			if ("".equals(fileKey)) {
				msg = "유효하지 않은 요청입니다.";
				return;
			}
			
//			String fileSn = CommonUtil.decryptAes(fileKey);
//			paramMap.put("fileSn", fileSn);
//
//			Map<String, Object> fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
//			if (fileInfo == null) {
//				msg = "유효하지 않은 요청입니다.";
//				return;
//			}
			
			String cvplSeq = CommonUtil.decryptAes(fileKey);
			paramMap.put("cvplSeq", cvplSeq);
			
			Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", paramMap.getMap());
			
			if (cvplInfo == null) {
				msg = "유효하지 않은 요청입니다.";
				
			}else {
				// 사용가능한 권한 체크
		        Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, "minwon");
		        Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		        boolean isAuth = false;

		        // 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
		        if (loginInfo != null) {
		            for (String element : useMinwonAuthor) {
		                isAuth |= CommonAuth.hasAuth(loginInfo, "minwon", element);
		            }
		        }

		        if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
		        	msg = "접근 불가능한 권한입니다.";
		        }else {
		        	// 파일경로 : filePath 파일이름 : fileName
		        	String flpth = commonFileService.replaceFlpthIfOldFilePath((String) cvplInfo.get("flpth"));
		        	filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot") + flpth, "");
		        	//경로 필터링
		        	filePath = WebFilterUtil.getFilePathFilter(filePath);
		        	File file = new File(filePath);
		        	
		        	if (!file.exists()) {
		        		msg = "존재하지 않는 파일입니다.";
		        	}else {
		        		resultAt = "Y";
		        	}
		        }
			}
		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[nttFileCheckForSynap] " + e.getClass().getName() + " : " + e.getMessage());
		} finally {
			retMap.put("urlPath", urlPath);
			retMap.put("msg", msg);
			retMap.put("resultAt", resultAt);
			
			Gson gson = new Gson();
			String json = gson.toJson(retMap);
			out.print(json);
			if ( out != null ) {
				out.flush();
				out.close();
			}
		}
		
	}

	@Override
	public void cvCvplFileDownloadForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {
		String fileKey = Objects.toString(paramMap.get("fileKey"), "");

		if ("".equals(fileKey)) {
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}

		String cvplSeq = CommonUtil.decryptAes(fileKey);
		paramMap.put("cvplSeq", cvplSeq);

		try {
			Map<String, Object> cvplInfo = commonService.selectMap("sch_cv_cvpl.selectCvplInfo", paramMap.getMap());
			
			if (cvplInfo == null) {
				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				return;
			}

			// 파일경로 : filePath 파일이름 : fileName
			String flpth = commonFileService.replaceFlpthIfOldFilePath((String) cvplInfo.get("flpth"));
			String filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot") + flpth, "");
			String fileName = Objects.toString(cvplInfo.get("realFileNm"), "");

			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			File file = new File(filePath);

			if (!file.exists()) {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}

			if (!"".equals(filePath)) {
				String mimetype = "application/octet-stream";

				response.setContentType(mimetype);

				OutputStream out = null;
				FileInputStream fis = null;

				try {
					CommonUtil.setDispositionForSynap(fileName, request, response);
					out = response.getOutputStream();
					fis = new FileInputStream(filePath);
					FileCopyUtils.copy(fis, out);

				} catch (IOException e) {
					log.debug(this.getClass().getName() + "[nttFileDownloadForSynap] " + e.getClass().getName() + " : " + e.getMessage());
				} finally {

					if (fis != null) {
						try {
							fis.close();
							out.flush();
						} catch (IOException e) {
							log.debug(this.getClass().getName() + "[nttFileDownloadForSynap] " + e.getClass().getName() + " : " + e.getMessage());
						}
					}
				}
			} else {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}

		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[nttFileDownloadForSynap] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
	}
    
}
