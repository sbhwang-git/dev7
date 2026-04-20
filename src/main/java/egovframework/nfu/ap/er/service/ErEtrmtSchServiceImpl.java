package egovframework.nfu.ap.er.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonPcrypto;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("erEtrmtSchService")
public class ErEtrmtSchServiceImpl implements ErEtrmtSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
    @Resource(name = "globalsProperties")
   	private Properties globalsProperties;
    
    @Resource(name = "commonFileService")
    CommonFileService commonFileService;
	
    /**
     * 신청안내페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectErView(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

	   	String adminAt ="N";
	   	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
	   	commonMap.put("sysId",sysId);
	   	Map reportInfo = new HashMap<>();
		try{
			
			if(userInfo != null){
				String year = CommonUtil.getYear();
		    	String clasYear = getSrchClasYear(year);
		    	userInfo.put("clasYear",clasYear);
				List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
				
				if(CommonAuth.hasHomeAdminAuth(userInfo, sysId)){
					adminAt = "Y";
				}else if(clasAuthor.size()>0){
					adminAt = "C";
				}
			}
			reportInfo = commonService.selectMap("sch_er_etrmt.selectReportInfo", commonMap.getMap());
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectErView");
		}
	
		model.addAttribute("reportInfo", reportInfo);
		model.addAttribute("userInfo", userInfo);
		model.addAttribute("adminAt", adminAt);
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/etrmtView.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
 
 
	/**
     * 보고서 첨부파일 등록 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public String reportInsertPage(String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

		String adminAt ="N";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
       	try {
	    	if(userInfo != null){
				if(!CommonAuth.hasHomeAdminAuth(userInfo, sysId)){
					return "redirect:/"+sysId+"/er/etrmt/selectErView.do";
				}else{
					adminAt = "Y";
				}
				String year = CommonUtil.getYear();
		    	String clasYear = getSrchClasYear(year);
		    	userInfo.put("clasYear",clasYear);
				List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
				if(clasAuthor.size()>0){
					adminAt ="C";
				}
	    	}else{
	    		return "redirect:/"+sysId+"/er/etrmt/selectErView.do";
	    	}
       	}catch (SQLException | IOException e) {
       		CommonLog.debug(e, this.getClass(), "reportInsertPage");
		}catch (Exception e) {
       		CommonLog.debug(e, this.getClass(), "reportInsertPage");
		}
	
	
		model.addAttribute("adminAt", adminAt);
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/reportInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
 
 
 	/**
     * 보고서 첨부파일 등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void reportInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId ) {

		String ret = "N";
		commonMap.put("sysId",sysId);//jsp에서 sysId 파라미터 변조 가능성 제거
		try {
			// 사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			if(CommonAuth.hasHomeAdminAuth(userInfo, sysId)){
					// 파일 확장 폴더
					commonMap.put("fileExtFolder", "er");
					commonMap.put("fileSavePath", commonMap.get("sysId"));

					// 파일업로드
					MultipartRequest multipartReq = (MultipartRequest) request;
					
					// 이미지 파일 수정
					List<Map<String, Object>> fileList = null;
					fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
						
						if(fileList.size()>0){
						commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(0));
						
						// 파일 PATH 세팅
						String fileStreCours = fileList.get(0).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
						
						commonMap.put("fileStreCours", fileStreCours);

						// 파일 아이디 조회
						String fileId = (String) commonService.selectObject("sch_cmm_file.selectfileId",commonMap.getMap());
						
						commonMap.put("fileId", fileId);
						
						// 파일 그룹 정보 입력
						 commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());

						// 파일 세부 정보 입력
						 commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
						 
						Map reportInfo =  commonService.selectMap("sch_er_etrmt.selectReportInfo", commonMap.getMap());
						
						if(reportInfo == null){
							commonService.insertQuery("sch_er_etrmt.insertReport", commonMap.getMap());
						}else{
							commonMap.put("reportSn", reportInfo.get("reportSn"));
							commonService.updateQuery("sch_er_etrmt.updateReport", commonMap.getMap());
						}
						ret ="Y";
				}else{
					ret="N";
				}
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "reportInsert");
		}

		PrintWriter out = null;

		try {

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "reportInsert");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	
	/**
	 * 보고서 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
    public void fileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response)
            throws FileNotFoundException {

        String fileKey = Objects.toString(paramMap.get("fileKey"), "");

        if ("".equals(fileKey)) {
        	 CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
        	 return;
        }
        paramMap.put("fileId", fileKey);

        try {

            Map fileInfo = commonService.selectMap("sch_cmm_file.selectFileInfo", paramMap.getMap());
            
            if(fileInfo == null || EgovStringUtil.isEmpty((String) fileInfo.get("fileId"))) {
            	CommonUtil.alertException(response, "파일 정보가 존재하지 않습니다.");
            	return;
            }
            /*
             * 파일경로 : filePath 파일이름 : fileName
             */
            String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("filePath"));
            String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + flpth), "");
            String fileName = Objects.toString(fileInfo.get("orignlFileNm"), "");

            File file = new File(filePath);

            if ( !file.exists()) {
                CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
                return;
            }

            if ( !"".equals(filePath)) {
                String mimetype = "application/octet-stream";

                response.setContentType(mimetype);

                OutputStream out = null;
                FileInputStream fis = null;

                try {

                    setDisposition(fileName, request, response);
                    out = response.getOutputStream();
                    fis = new FileInputStream(filePath);
                    FileCopyUtils.copy(fis, out);

                } catch (IOException e) {
                    log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : "
                            + e.getMessage());
                } finally {

                    if (fis != null) {
                        try {
                            fis.close();
                            out.flush();
                        } catch (IOException e) {
                            log.error(e.getMessage());
                        }
                    }

                }

            } else {
                CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
                return;
            }
        } catch (IOException e) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : " + e.getMessage());
        } catch (SQLException e) {
            log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : " + e.getMessage());
        }

    }
 

	// 브라우저 세팅!!!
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
        } else if(browser.equals("Safari")) {
        	encodedFilename = new String(filename.getBytes("UTF-8"), "8859_1");
        	
        } else if(browser.indexOf("iPhone")>0) {
        	encodedFilename = URLEncoder.encode(filename, "UTF-8");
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

    
    /**
     * 신청 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String etrmtInsertPage( String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
    	
    	if(userInfo == null){
    		return CommonUtil.alertException(response, "로그인 후 신청하시기 바랍니다.");
    	}
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/etrmtInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
    
    
    /**
     * 신청등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId ) {

		int ret = 0;
		int hret = 0;

		try {
			// 사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if(userInfo != null){
				commonMap.put("regId", userInfo.get("mberId"));
				commonMap.put("regNm", userInfo.get("mberNm"));
				commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
				
				String seq = (String) commonService.selectObject("sch_er_etrmt.selectSeqNmpr", null);
				commonMap.put("nmprSn",seq);
				
				// 연락처 암호화
				String phone = Objects.toString(commonMap.get("phone"), "");
				if(!phone.equals("")) {
					phone = CommonPcrypto.encrypt(phone);
					commonMap.put("phone", phone);
				}
				commonMap.put("phone1", "");
				commonMap.put("phone2", "");
				commonMap.put("phone3", "");
				
				ret += commonService.insertQuery("sch_er_etrmt.insertEtrmtInfo", commonMap.getMap());
				
				if(ret > 0) {
					//개인정보시스템 접근 이력 등록
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "I");
					accesMap.put("menuNm", "교외체험학습 신청자 정보 등록");
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
				}
				
				commonMap.put("histTy", "I");
				commonMap.put("histId", userInfo.get("mberId"));
				commonMap.put("histNm", userInfo.get("mberNm"));
				commonMap.put("histIp",  CommonUtil.getPublicIpByUser(request));
				hret += commonService.insertQuery("sch_er_etrmt.insertNmprHist", commonMap.getMap());
				
				if(hret > 0) {
					//개인정보시스템 접근 이력 등록
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "I");
					accesMap.put("menuNm", "교외체험학습 신청자 정보 등록이력 등록");
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
				}
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtInsert");
		}

		PrintWriter out = null;
		try {

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtInsert");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}

	
	/**
     * 신청 리스트 페이지 
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String manageListPage( String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	String adminAt ="N";
       	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
       	commonMap.put("sysId",sysId);
		
		try{
			if(userInfo != null){
				String year = CommonUtil.getYear();
		    	String clasYear = getSrchClasYear(year);
		    	userInfo.put("clasYear",clasYear);
				List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
				List etrmtList = new ArrayList<>();
				if(CommonAuth.hasHomeAdminAuth(userInfo, sysId)){
					adminAt = "Y";
					etrmtList = commonService.selectList("sch_er_etrmt.selectEtrmtList", commonMap.getMap());
				}else if(clasAuthor.size()>0){
					adminAt = "C";
					etrmtList = commonService.selectList("sch_er_etrmt.selectEtrmtList", commonMap.getMap());
//						for(int i= 0; i< clasAuthor.size(); i++){
//							Map clasMap = (Map) clasAuthor.get(i); 
//							commonMap.put("clsf", clasMap.get("gradeCode"));
//							commonMap.put("dept", clasMap.get("clasHmpgNm"));
//							List clasEtrmtList = commonService.selectList("sch_er_etrmt.selectEtrmtList", commonMap.getMap());
//							for(int k=0; k<clasEtrmtList.size(); k++){
//								Map etrmtMap =  (Map) clasEtrmtList.get(k);
//								etrmtList.add(etrmtMap);
//							}
//						}
				}
				
				if(etrmtList != null && etrmtList.size() > 0) {
					//개인정보시스템 접근 이력 등록
					Map mbyMap = new HashMap();
					for(int i=0; i < etrmtList.size(); i++) {
						mbyMap = (Map)etrmtList.get(i);
						mbyMap.put("mbyData", mbyMap.get("regId"));
					}
					
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "S");
					accesMap.put("menuNm", "교외체험학습 신청자 관리 목록 조회");
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, etrmtList);
				}
				
				model.addAttribute("etrmtList", etrmtList);
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtListPage");
		}
    	
		model.addAttribute("adminAt",adminAt);
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/etrmtMngList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
    
    
    /**
     * 신청 리스트 페이지 
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String etrmtMyListPage( String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

       	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
       	commonMap.put("sysId",sysId);
       	String adminAt= "N";
		try{
			
			if(userInfo != null){
				String year = CommonUtil.getYear();
		    	String clasYear = getSrchClasYear(year);
		    	userInfo.put("clasYear",clasYear);
				List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
				
				if(CommonAuth.hasHomeAdminAuth(userInfo, sysId)){
					adminAt = "Y";
				}else if(clasAuthor.size()>0){
					adminAt = "C";
				}
				commonMap.put("regId",userInfo.get("mberId"));
				List etrmtList = commonService.selectList("sch_er_etrmt.selectEtrmtList", commonMap.getMap());
				
				if(etrmtList != null) {
					//개인정보시스템 접근 이력 등록
					Map mbyMap = new HashMap();
					for(int i=0; i < etrmtList.size(); i++) {
						mbyMap = (Map)etrmtList.get(i);
						mbyMap.put("mbyData", mbyMap.get("regId"));
					}
					
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "S");
					accesMap.put("menuNm", "교외체험학습 나의 신청 목록 조회");
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, etrmtList);
				}
				
				model.addAttribute("etrmtList",etrmtList);
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtListPage");
		}
    	
		model.addAttribute("adminAt",adminAt);
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/etrmtMyList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
    
    
    // 학교조회년도 보정 *AddonCommon*!!!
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
    

    /**
     * 수정 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String etrmtUpdatePage( String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
    	
    	if(userInfo == null) {
    		return CommonUtil.alertException(response, "잘못된 접근입니다.");
    	}
    	
    	try{
			Map etrmtInfo = commonService.selectMap("sch_er_etrmt.selectEtrmtInfo", commonMap.getMap());
			String userId = Objects.toString(userInfo.get("mberId"), "");
			String regId =  Objects.toString(etrmtInfo.get("regId"), "");
			
			if(etrmtInfo != null) {
				//개인정보시스템 접근 이력 등록
				Map accesMap = new HashMap();
				accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
				accesMap.put("conectTy", "S");
				accesMap.put("menuNm", "교외체험학습 신청자 정보 수정페이지 조회");
				accesMap.put("mbyData", Objects.toString(etrmtInfo.get("nmprSn"), ""));
				
				CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
			}
			
			if(userId.isEmpty() || regId.isEmpty() || !userId.equals(regId)) {
				return CommonUtil.alertException(response, "잘못된 접근입니다.");
			}
			else {
				model.addAttribute("etrmtInfo",etrmtInfo);
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtUpdatePage");
		}
    	
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/etrmtUpdate.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
	
    
    /**
     * 신청수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId ) {

		int ret = 0;
		int hret = 0;
		try {
			// 사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if(userInfo != null){
				Map etrmtInfo = commonService.selectMap("sch_er_etrmt.selectEtrmtInfo", commonMap.getMap());
				String userId = Objects.toString(userInfo.get("mberId"), "");
				String regId =  Objects.toString(etrmtInfo.get("regId"), "");
				
				if(userId.isEmpty() || regId.isEmpty() || !userId.equals(regId)) {
					return;
				} else {
					// 신청자 전화번호 암호화
					String phone = Objects.toString(commonMap.get("phone"), "");
					if(!phone.equals("")) {
						phone = CommonPcrypto.encrypt(phone);
						commonMap.put("phone", phone);
					}
					commonMap.put("phone1", "");
					commonMap.put("phone2", "");
					commonMap.put("phone3", "");
					
					ret += commonService.updateQuery("sch_er_etrmt.updateEtrmtInfo", commonMap.getMap());
					
					if(ret > 0) {
						//개인정보시스템 접근 이력 등록
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
						accesMap.put("conectTy", "U");
						accesMap.put("menuNm", "교외체험학습 신청자 정보 수정");
						accesMap.put("mbyData", Objects.toString(etrmtInfo.get("nmprSn"), ""));
						
						CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					}
					
					commonMap.put("histTy", "U");
					commonMap.put("histId", userInfo.get("mberId"));
					commonMap.put("histNm", userInfo.get("mberNm"));
					commonMap.put("histIp",  CommonUtil.getPublicIpByUser(request));
					hret += commonService.insertQuery("sch_er_etrmt.insertNmprHist", commonMap.getMap());
					
					if(hret > 0) {
						//개인정보시스템 접근 이력 등록
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
						accesMap.put("conectTy", "I");
						accesMap.put("menuNm", "교외체험학습 신청자 정보 수정이력 등록");
						
						CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					}
				}
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtInsert");
		}

		PrintWriter out = null;
		try {

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtInsert");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	
	/**
     * 신청삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void deleteEtrmtInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId ) {

		int ret = 0;
		int hret = 0;
		boolean chk = false;
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			if(userInfo != null){
				Map etrmtInfo = commonService.selectMap("sch_er_etrmt.selectEtrmtInfo", commonMap.getMap());
				String year = CommonUtil.getYear();
		    	String clasYear = getSrchClasYear(year);
		    	userInfo.put("clasYear",clasYear);
				List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
				
				if(CommonAuth.hasHomeAdminAuth(userInfo, sysId) || clasAuthor.size()>0){ // 관리자이거나 담임교사일때
					chk = true;
				}
				else {
					String userId = Objects.toString(userInfo.get("mberId"), "");
					String regId =  Objects.toString(etrmtInfo.get("regId"), "");
					if(userId.isEmpty() || regId.isEmpty() || !userId.equals(regId)) { //타인의 정보 삭제시 
						chk = false;
					}
					else { // 자신의 정보 삭제
						chk = true;
					}
				}
				if(chk) {
					commonMap.put("histTy", "D");
					commonMap.put("histId", userInfo.get("mberId"));
					commonMap.put("histNm", userInfo.get("mberNm"));
					commonMap.put("histIp",  CommonUtil.getPublicIpByUser(request));
					hret += commonService.insertQuery("sch_er_etrmt.insertNmprHist", commonMap.getMap());
					if(hret > 0) {
						//개인정보시스템 접근 이력 등록
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
						accesMap.put("conectTy", "I");
						accesMap.put("menuNm", "교외체험학습 신청자 정보 삭제이력 등록");
						
						CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					}
					
					ret += commonService.deleteQuery("sch_er_etrmt.deleteEtrmtInfo", commonMap.getMap());
					if(ret > 0) {
						//개인정보시스템 접근 이력 등록
						Map accesMap = new HashMap();
						accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
						accesMap.put("conectTy", "D");
						accesMap.put("menuNm", "교외체험학습 신청자 정보 삭제");
						accesMap.put("mbyData", Objects.toString(etrmtInfo.get("nmprSn"), ""));
						
						CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
					}
				}
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteEtrmtInfo");
		}

		PrintWriter out = null;
		try {

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteEtrmtInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	
	/**
     * 조회 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/etrmtInfoPage.do")
    public String etrmtInfoPage( String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
    	
    	if(userInfo == null) {
    		return CommonUtil.alertException(response, "잘못된 접근입니다.");
    	}
    	
    	String adminAt ="N";
    	try{
    		Map etrmtInfo = commonService.selectMap("sch_er_etrmt.selectEtrmtInfo", commonMap.getMap());
    		
    		if(etrmtInfo != null) {
				//개인정보시스템 접근 이력 등록
				Map accesMap = new HashMap();
				accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
				accesMap.put("conectTy", "S");
				accesMap.put("menuNm", "교외체험학습 신청 정보 조회");
				accesMap.put("mbyData", Objects.toString(etrmtInfo.get("nmprSn"), ""));
				
				CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
			}
    		
			String year = CommonUtil.getYear();
	    	String clasYear = getSrchClasYear(year);
	    	userInfo.put("clasYear",clasYear);
			List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
			
			if(CommonAuth.hasHomeAdminAuth(userInfo, sysId) || clasAuthor.size()>0){ // 관리자이거나 담임교사일때
				model.addAttribute("etrmtInfo",etrmtInfo);
			}
			else {
				String userId = Objects.toString(userInfo.get("mberId"), "");
				String regId =  Objects.toString(etrmtInfo.get("regId"), "");
				
				if(userId.isEmpty() || regId.isEmpty() || !userId.equals(regId)) {
					return CommonUtil.alertException(response, "잘못된 접근입니다.");
				}
				else {
					model.addAttribute("etrmtInfo",etrmtInfo);
				}
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtUpdatePage");
		}
    	
    	
        model.addAttribute("getMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/er/etrmtInfo.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysId);
    }
    
    
    /**
     * 신청삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtConfmAtUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId ) {

		int ret = 0;
		int hret = 0;

		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if(userInfo != null) {
				String confmAt = AddonUtil.nvlEmpty(""+commonMap.get("confmAt"));
				
				ret += commonService.updateQuery("sch_er_etrmt.updateConfmAt", commonMap.getMap());
				commonMap.put("histTy", confmAt);
				commonMap.put("histId", userInfo.get("mberId"));
				commonMap.put("histNm", userInfo.get("mberNm"));
				commonMap.put("histIp",  CommonUtil.getPublicIpByUser(request));
				hret += commonService.insertQuery("sch_er_etrmt.insertNmprHist", commonMap.getMap());
				if(hret > 0) {
					//개인정보시스템 접근 이력 등록
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "I");
					accesMap.put("menuNm", "교외체험학습 신청자 정보 삭제이력 등록");
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
				}
				
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtConfmAtUpdate");
		}

		PrintWriter out = null;
		try {

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "etrmtConfmAtUpdate");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	
	/**
     * 보고서 제출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtReportInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId ) {

		int ret = 0;

		try {
			// 사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
			
			if(userInfo != null) {
				Map etrmtInfo = commonService.selectMap("sch_er_etrmt.selectEtrmtInfo", commonMap.getMap());
				String userId = Objects.toString(userInfo.get("mberId"), "");
				String regId =  Objects.toString(etrmtInfo.get("regId"), "");
				
				if(userId.isEmpty() || regId.isEmpty() || !userId.equals(regId)) {
					return;
				}
				else {
					model.addAttribute("etrmtInfo",etrmtInfo);
					
					// 파일 확장 폴더
					commonMap.put("fileExtFolder", "er");
					commonMap.put("fileSavePath", commonMap.get("sysId"));
					
					// 파일업로드
					MultipartRequest multipartReq = (MultipartRequest) request;
					
					// 이미지 파일 수정
					List<Map<String, Object>> fileList = null;
					fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
					
					if(fileList.size()>0){
						commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(0));
						
						// 파일 PATH 세팅
						String fileStreCours = fileList.get(0).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
						
						commonMap.put("fileStreCours", fileStreCours);
						
						// 파일 아이디 조회
						String fileId = (String) commonService.selectObject("sch_cmm_file.selectfileId",commonMap.getMap());
						
						commonMap.put("fileId", fileId);
						
						// 파일 그룹 정보 입력
						commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
						
						// 파일 세부 정보 입력
						commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
						
						ret += commonService.updateQuery("sch_er_etrmt.updateEtrmtReport", commonMap.getMap());
					}
				}
				
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "reportInsert");
		}

		PrintWriter out = null;

		try {

			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "reportInsert");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
    
}
