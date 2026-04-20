package egovframework.nfu.ad.cv.service;

import java.io.File;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.UUID;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.ad.cv.web.validate.AbstractCvCvplVaildator;
import egovframework.nfu.ad.cv.web.validate.CvCvplValidateFactory;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CvCvplViewSchService")
public class CvCvplViewSchServiceImpl extends EgovAbstractServiceImpl implements CvCvplViewSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;
    
    public String cvplViewList(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/list";
    }
    
    public String guide(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/guide";
    }
    
    public String passwd(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/n_passwd";
    }
    
    public String name(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/n_name";
    }
    
    public String birthday(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/n_birthday";
    }
    
    public String selfCert(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/n_selfCert";
    }

    public String other(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/n_other";
    }
    
    public String instt2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {


        return "nfu/sch/ad/cv/view/o_passwd";
    }
    
    public String instt(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

        /***
        IssacInitialize init		= new IssacInitialize();	// CIS 모듈 초기화
        IssacEASIGCONTEXT eaContext	= new IssacEASIGCONTEXT();	// 전자서명 인증 방식
        IssacBASE64 base64 = new IssacBASE64();		// challenge 값 base64 Encoding

        // Server challenge생성
        byte[] pbChallenge;
        String base64Challenge;

        try {
            pbChallenge = eaContext.MakeChallenge();      		// challenge 생성
            base64Challenge = base64.Encode(pbChallenge); 		// challenge 값 base64 Encoding
            model.addAttribute("base64Challenge", base64Challenge);
        } finally {
            eaContext.Delete();
        }

        Map<String, Object> flashMap = (Map<String, Object>) RequestContextUtils.getInputFlashMap(request);
        String pkiInfo = "";
        if (flashMap != null) {
            pkiInfo = (String) flashMap.get("pkiInfo");

            if (pkiInfo != null && !pkiInfo.isEmpty()) {
                pkiInfo = HtmlUtils.htmlUnescape(pkiInfo);
            }

            model.addAttribute("pkiInfo", pkiInfo);
        }
         **/

        return "nfu/sch/ad/cv/view/o_passwd";
    }
    
    private static final String[] fileAllowExt = new String[]{"jpeg", "jpg", "gif", "png", "hwp", "pdf", "ppt", "pptx", "doc", "docx", "xls", "xlsx"};
    
    public void save(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        Map<String, Object> requestMap = commonMap.getMap();
        Map<String, Object> resultMap = new HashMap<String, Object>();

        String message = null;
        int count = 0;
    	/*if(request.getHeader("referer")!=null){
	    	if(request.getHeader("referer").indexOf("login.cne.go.kr") > -1  || request.getHeader("referer").indexOf("localhost") > -1  
	        		|| request.getHeader("referer").indexOf("211.251.148.116") > -1 || request.getHeader("referer").indexOf("211.251.148.117") > -1
	        		|| request.getHeader("referer").indexOf("211.251.148.118") > -1  || request.getHeader("referer").indexOf("dev-login.cne.go.kr") > -1	){
	        	response.setHeader("Access-Control-Allow-Origin", "*");
	        } 
    	}*/
        response.setHeader("Access-Control-Allow-Origin", "*");
        try {
            Object seCode = requestMap.get("cvplSeCode");
            if (StringUtils.isEmpty(seCode)) {
                throw new Exception("[cvpl_err]민원구분코드 값이 없습니다.");
            }
            String discrHash = Objects.toString(request.getParameter("gpinDupInfo"), "");
            if(!"".equals(discrHash)) {
                requestMap.put("selfCrtfcInfo", discrHash);
            }
            AbstractCvCvplVaildator validate = CvCvplValidateFactory.get((String) seCode, requestMap);
            if(validate != null) {
            	validate.validator();
            }


            if("".equals(discrHash) && !"5".equals(seCode)){
                MultipartRequest multipartRequest = (MultipartRequest) request;
                MultipartFile file = multipartRequest.getFile("file");

                if (file != null && file.getSize() > 0) {
                    String orignlFileNm = file.getOriginalFilename();
                    String streFileNm = null;
                    String streFilePath = null;
                    String fileExt = "";

                    if (orignlFileNm != null) {
                        fileExt = orignlFileNm.substring(orignlFileNm.lastIndexOf(".") + 1).toLowerCase();
                    } else {
                        throw new Exception("[cvpl_err]정상적인 파일명이 아닙니다.");
                    }

                    List<String> listFileAllowExt = Arrays.asList(fileAllowExt);
                    if (!listFileAllowExt.contains(fileExt)) {
                        throw new IllegalArgumentException("[cvpl_err]허용된 파일의 확장자가 아닙니다.");
                    }

                    if (file.getSize() > 1024 * 1024 * 10) {
                        throw new IllegalArgumentException("[cvpl_err]한 파일당 최대 10MB까지 올릴 수 있습니다.");
                    }

                    streFileNm = UUID.randomUUID().toString() + System.currentTimeMillis() + "." + fileExt;
                    streFilePath = globalsProperties.getProperty("Globals.schFileStorePath") + "/cv/cvpl";
                    
                    //경로 필터링
                    streFilePath = WebFilterUtil.getFilePathFilter(streFilePath);

                    File filePathDir = new File(streFilePath);
                    if (!filePathDir.exists()) {
                        filePathDir.setExecutable(false, true);
                        filePathDir.setReadable(true);
                        filePathDir.setWritable(false, true);
                        filePathDir.mkdirs();
                    }

                    requestMap.put("realFileNm", orignlFileNm);
                    requestMap.put("flpth", streFilePath + "/" + streFileNm);
                    requestMap.put("fileSize", file.getSize());

                    String safeFileNm = streFileNm.replaceAll("[\\\\/]", "");  // 슬래시 제거
                    safeFileNm = safeFileNm.replaceAll("\\.\\.", "");  // 상위경로 제거
                    safeFileNm = safeFileNm.replaceAll("[^a-zA-Z0-9._-]", ""); // 허용문자만 유지
                    
                    file.transferTo(new File(streFilePath + "/" + safeFileNm));
                }
            }
            {//get client IP
                requestMap.put("regIp", request.getRemoteAddr());
            }

            count += commonService.updateQuery("sch_cv_cvpl.mergeCvplInfo", requestMap);
        } catch (IllegalStateException e) {
            log.error("[CvCvplViewController] IllegalStateException 발생", e);

            message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
        } catch (Exception e) {
            log.error("[CvCvplViewController] Exception 발생", e);

            message = "\n에러가 발생하였습니다.\n관리자에게 문의바랍니다.";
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
    
    public String done(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return "nfu/sch/ad/cv/view/done";
    }
}
