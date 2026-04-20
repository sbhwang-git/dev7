package egovframework.nfu.co.cv.service;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.channels.FileChannel;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.co.cv.web.CvChViewController;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonCompressionUtil;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CvChMangeSchService")
public class CvChMangeSchServiceImpl extends EgovAbstractServiceImpl implements CvChMangeSchService {
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
    
    @Resource(name = "commonFileService")
	CommonFileService commonFileService;
    
    @Resource(name = "globalsProperties")
	private Properties globalsProperties;
    
    public String selectChInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		
    		//학급홈페이지 아이디 세션 체크
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			//학급홈페이지 정보 호출
        		//Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			model.addAttribute("chInfo", clasHmpgInfo);
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }
    			
    			// 템플릿 아이디 체크
        		if ( clasHmpgInfo.get("clasTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        		} else {
        			tmplatId = (String) clasHmpgInfo.get("clasTmplatId");	
        		}
    			
    			//학년코드 조회
        		commonMap.put("cmmnCode", "clasGradeCode");
        		List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("gradeList", gradeList);
        		
        		//학급홈페이지 템플릿 조회
        		commonMap.put("cmmnCode", "chTmplate");
        		List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("tmplatList", tmplatList);
        		
    		} else {
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");   			
    			
    		}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectChInfo");
		} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgInfo.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChBaseInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		//사용자 정보 호출
    		Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

        	//총관리자 이상시 해당 정보 수정
        	if(mberInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			mberInfo = SSmberInfo_apple;
        		}
            }
        	
        	boolean chk = false; // 접근 권한 체크용 변수
            //학급홈페이지 아이디 검증 및 입력
            String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
            if(!nvlClasHmpgId.equals("")){
                commonMap.put("clasHmpgId", nvlClasHmpgId);
                request.setAttribute("clasHmpgId", nvlClasHmpgId);
            }
            else {
            	chk = true; // clasHmpgId 파라미터가 없는 경우
            }

        	CommonMap paramMap = new CommonMap();
			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+mberInfo.get("mberId")));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId);
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
            if(!CommonAuth.hasChHmpgAuth(mberInfo, sysID, chAuthor)) {
            	chk = true; ; // 담임 or 관리자가 아닐경우
            }
            if(!chk) { // chk가 false일 때만 정상 로직 실행
	    		if ( mberInfo != null ) {
	    			
	    			//학급홈페이지 타입 처리
	    			String hmpgTy = commonMap.get("clasHmpgTy").toString();
	    			
	    			//링크 인 경우 : L
	    			if ( hmpgTy.equals("L") ){
	    				
	                	String clasHmpgLink = commonMap.get("clasHmpgLink").toString();
	                    if(clasHmpgLink != null){
	                        //링크 주소 설정
	                        String chLink = clasHmpgLink;
	                        if(clasHmpgLink.indexOf("http://") < 0 && clasHmpgLink.indexOf("https://") < 0){
	                        	chLink = "http://"+clasHmpgLink;
	                        }
	                        commonMap.put("clasHmpgLink", chLink);
	                    }
	    				
	    			} else { // 학급홈페이지 인 경우 : H
	    				commonMap.put("clasHmpgLink", "");
	    			}
	    			
	        		//학년(유치원,특수학급,1~6학년) 선택 후, 반 직접입력 시 학급관리에 정보 등록
	    			if ( !commonMap.get("clasGradeCode").toString().equals("99")  && commonMap.get("clasCode").toString().equals("etc") ){
	    				 
	    				 //최초 생성자 정보 입력
	    				 commonMap.put("clasCreatUsid", ""+mberInfo.get("mberId"));
	    				 commonMap.put("clasCreatUsnm", ""+mberInfo.get("mberNm"));
	    				 commonMap.put("clasCreatUsip", CommonUtil.getPublicIpByUser(request));
	    				
	    				 //학급 번호 조회
	    		    	 Map clasNoInfo = commonService.selectMap("sch_cl_clas.selectClasNoInfo", commonMap.getMap());
	    		    	 commonMap.put("clasNo",clasNoInfo.get("clasNo"));
	    		    	
	    		    	 //학급 코드 조합 ( 시스템 아이디_학년코드_학급번호 )
	    				 String clasCode = commonMap.get("sysId").toString()+"_"+commonMap.get("clasGradeCode").toString()+"_"+clasNoInfo.get("clasNo");
	    				 commonMap.put("clasCode", clasCode);
	    				 
	    				 String clasTy = CvChViewController.getClasTy(""+commonMap.get("clasGradeCode"));
	    				 /*
	    				 String clasTy = "";
	    				 
	    				 if (commonMap.get("clasGradeCode").toString().equals("0")){
	    					clasTy = "kndrgr";
	    					
	    				 } else if (commonMap.get("clasGradeCode").toString().equals("7")){
	    					clasTy = "special";
	    					
	    				 } else {
	    					clasTy = "school";
	    				 }*/
	    				 
	    				 commonMap.put("clasTy", clasTy);
	    				 commonMap.put("clasNm",commonMap.get("clasHmpgNm"));
	    				 
	    				 //학급관리 등록
	    				 ret += commonService.insertQuery("sch_cl_clas.insertClasInfo", commonMap.getMap());
	    				 
	    		    	 //학급홈페이지 수정
	    		    	 ret += commonService.updateQuery("sch_cl_clas.updateClasBaseHmpgInfo", commonMap.getMap());
	    				
	    			} else {
	    				
	    				//학급홈페이지 수정
	    				if (commonMap.get("clasGradeCode").toString().equals("99")){//기타(소모임) 등록인 경우
	    					commonMap.put("clasCode","etc");
	    				}
	    				ret += commonService.updateQuery("sch_cl_clas.updateClasBaseHmpgInfo", commonMap.getMap());
	    			}
	    			
	    		} else {
	    			//결과갑 설정
	    			ret = 0;
	    		}
            }
			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChBaseInfo");
		}
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(ret);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChBaseInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
    
    public String selectChOperPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	HttpSession session = request.getSession();
		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {  
    	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
			
			//학급홈페이지 정보 호출
   	 	    //Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    		Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
   	 	    commonMap.putAll(clasHmpgInfo);
			//학급홈페이지 아이디 검증 및 입력
   	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
   	 	    if(!nvlClasHmpgId.equals("")){
   	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
   	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
   	 	    }
	   	 	else {
	        	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
	        }
	   	 	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
   	 	
    		// 템플릿 아이디 체크
    		String tmplatId = "";
    		if ( clasHmpgInfo.get("clasTmplatId") == null) {
    				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    		} else {
    			tmplatId = (String) clasHmpgInfo.get("clasTmplatId");	
    		}

    		try {
            	
    			CommonMap paramMap = new CommonMap();
    			paramMap.put("clasMberId", userInfo.get("mberId"));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
    		}
    		catch(IOException | SQLException e) {
    			CommonLog.debug(e, this.getClass(), "selectChOperPage");
    		}
	    	 model.addAttribute("cvMap", commonMap.getMap());
	    	 model.addAttribute("content", "nfu/sch/co/cv/cvHmpgOperAt.jsp");
	    	 return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
			
		} else { 
			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
		}
    }
    
    public void updateChOperAt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        	boolean chk = false; // 접근 권한 체크용 변수
            //학급홈페이지 아이디 검증 및 입력
            String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
            if(!nvlClasHmpgId.equals("")){
                commonMap.put("clasHmpgId", nvlClasHmpgId);
                request.setAttribute("clasHmpgId", nvlClasHmpgId);
            }
            else {
            	chk = true; // clasHmpgId 파라미터가 없는 경우
            }

        	CommonMap paramMap = new CommonMap();
			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId);
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
            	chk = true; ; // 담임 or 관리자가 아닐경우
            }
    		if(!chk) {
	    		//승인정보 입력
	    		Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	    		
	        	//총관리자 이상시 해당 정보 수정
	        	if(mberInfo == null && SSmberInfo_apple !=null){
	        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
	        			mberInfo = SSmberInfo_apple;
	        		}
	            }
	    		if ( mberInfo != null ) {
	    			
	    			//운영여부 조회
	        		String operAt = commonMap.get("clasOperAt").toString();
  	        		if (operAt.equals("I")){//학급홈페이지 초기화 ( 콘텐츠 초기화 )
	        			
	        			// 해당 학급홈페이지 게시물 리스트
	        			List clasHmpgNttList = commonService.selectList("sch_cl_clas.selectClasHmpgNttList", commonMap.getMap());
	        			if (!clasHmpgNttList.isEmpty()) {
	        				
	        				/** 게시물 이력 등록 **/
	            			// 이력 번호 조회
	            			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
	            			
	            			HashMap histMap = new HashMap();
	            			histMap.put("histTy", "D");
	            			histMap.put("histUserId", "" + mberInfo.get("mberId"));
	            			histMap.put("histUserNm", "" + mberInfo.get("mberNm"));
	            			histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
	            			histMap.put("histGroupSeq", histGroupSeq);
	            			histMap.put("insertType", "clasHmpg");
	            			histMap.put("clasHmpgNttList", clasHmpgNttList);
	            			
	            			//게시물 이력 등록
	                        ret += commonService.insertQuery("sch_fr_system.insertNttHistInfo", histMap);
	                        /** 게시물 이력 등록  종료 **/
	                        
	            			//학급홈페이지 게시물 초기화
	            			ret += commonService.updateQuery("sch_cl_clas.updateClasNttClear", commonMap.getMap());
	        				
	        			} else {
	        				ret += 1;
	        			}
	        			
	        		} else {
	        			
	        			commonMap.put("clasConfmUsId", ""+mberInfo.get("mberId"));
	            		commonMap.put("clasConfmUsnm", ""+mberInfo.get("mberNm"));
	            		commonMap.put("clasConfmUsip", CommonUtil.getPublicIpByUser(request));
	            		
	        			//운영여부 수정
	            		ret += commonService.updateQuery("sch_cl_clas.updateClasHmpgOperAt", commonMap.getMap());	
	        		}
	    			
	    		} else {
	    			//결과값 설정
	    			ret = 0;
	    		}
	    		
	    		// 결과값 처리
	    		if ( ret == 0 ) {
	    				commonMap.put("resultAt", "N");
	    		} else {
	    			commonMap.put("resultAt", "Y");
	    		}
	    	}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChOperAt");
		}	
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(commonMap.getMap());
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChOperAt");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
    
    public String selectChScrinInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null) {
    			
    			//학급홈페이지 정보 호출
        		//Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			//Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			//동아리 조회
        		Map clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClasHmpgInfo", commonMap.getMap());
        		
    			model.addAttribute("chInfo", clasHmpgInfo);
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
       	 	    
        		// 템플릿 아이디 체크
        		if ( clasHmpgInfo.get("clasTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        		} else {
        			tmplatId = (String) clasHmpgInfo.get("clasTmplatId");	
        		}
        		CommonMap paramMap = new CommonMap();
    			paramMap.put("clasMberId", userInfo.get("mberId"));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
        		//학급홈페이지 게시판  조회
        		List clasBbsList = commonService.selectList("sch_cv_clashmpg.selectChBbsList", commonMap.getMap());
        		model.addAttribute("clasBbsList", clasBbsList);
        		
        		//학급홈페이지 템플릿 조회
        		commonMap.put("cmmnCode", "chTmplate");
        		List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("tmplatList", tmplatList);
        		
        		//학급홈페이지 메인이미지 정보 조회
        		if (clasHmpgInfo.get("clasImgId") != null){
        			commonMap.put("fileGrpKey", clasHmpgInfo.get("clasImgId"));
        			List<Map<String,Object>> chImgList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
        			if(chImgList.size()>0){
        				model.addAttribute("chImgInfo", chImgList.get(0));	
        			}
        		}
    			
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    		
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChScrinInfo");
    	} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgScrin.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChTmplatInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) { 
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
				boolean chk = false; // 접근 권한 체크용 변수
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
       	 	    	commonMap.put("resultAt", "N");
       	 	    	chk = true;
                }
	        	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) {
					//학급홈페이지 템플릿 수정
					commonService.updateQuery("sch_cv_clashmpg.updateChTmplatInfo", commonMap.getMap());
					commonMap.put("resultAt", "Y");
	            }
				
			} else {
				
				commonMap.put("resultAt", "N");
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChTmplatInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void updateChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		MultipartRequest multipartReq = (MultipartRequest) request;
		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
				boolean chk = false; // 접근 권한 체크용 변수
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
       	 	    	commonMap.put("resultAt", "N");
       	 	    	chk = true;
                }
	       	 	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) {
					//파일업로드
					if (multipartReq.getFiles("imgFile") != null){
						
						//저장 폴더 설정
						commonMap.put("fileSavePath",sysID);
						//저장 하위 폴더 설정
						commonMap.put("fileExtFolder","clashmpg_"+commonMap.get("clasHmpgId"));
						
						//파일 업로드 이후 파일 정보 호출
						List<Map<String,Object>> fileList  = commonFileService.fileUpload(request, multipartReq.getFiles("imgFile"), commonMap.getMap());
						
						//파일 아이디  조회
					    Object fileId = commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
					    commonMap.putAll(fileList.get(0));
					    String fileStreCours = fileList.get(0).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
					    
					    //파일 PATH 세팅
					    commonMap.put("fileStreCours",fileStreCours);
					    
						// 파일 그룹 등록
					    commonMap.put("fileId", fileId); // 파일 아이디
			  			commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
			  			
			  			// 파일 디테일 등록
			  			commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
					    
					    //학급홈페이지 메인이미지 수정
			  			commonMap.put("clasImgId", fileId);
						commonService.updateQuery("sch_cv_clashmpg.updateChImgInfo", commonMap.getMap());
						commonMap.put("resultAt", "Y");
						
					} else {
						commonMap.put("resultAt", "N");
					}
	            }
				
			} else {
				commonMap.put("resultAt", "N");
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChImgInfo");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void deleteChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			HttpSession session = request.getSession();
			
			//파일 정보 수정
			//if(session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null){
			if(session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null){
				boolean chk = false; // 접근 권한 체크용 변수
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
       	 	    	commonMap.put("resultAt", "N");
       	 	    	chk = true;
                }
	       	 	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) {
					// 파일 정보 조회
					commonMap.put("fileGrpKey", commonMap.get("clasImgId"));
	    			List<Map<String,Object>> chImgList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
	    			
	        		for(int ci = 0 ; ci < chImgList.size() ; ci ++){
	        			
	        			if (chImgList.size() > 0){
	        				Map chImgInfo = chImgList.get(ci);
	      					String filePath = chImgInfo.get("filePath").toString();
	      					commonMap.put("fileKey", chImgInfo.get("fileKey").toString());
	      					
	      					//경로 필터링
	      					filePath = WebFilterUtil.getFilePathFilter(filePath);
	      					
	      	  				//파일삭제
	      	  			    commonFileService.fileDelete(filePath);
	      	  			    
	      	  			    //파일 사용여부 업데이트
	      	  			    commonService.updateQuery("sch_cmm_file.fileDelete", commonMap.getMap());
	      	  			    commonService.updateQuery("sch_cmm_file.fileDeleteAll", commonMap.getMap());	
	      	  			    commonMap.put("clasImgId", "");
	      	  			    
	      	  			    //학급홈페이지 메인이미지 수정
	      					commonService.updateQuery("sch_cv_clashmpg.updateChImgInfo", commonMap.getMap());
	      					commonMap.put("resultAt", "Y");
	      					
	      				} else {
	      					commonMap.put("resultAt", "N");
	      				}
	        		}
	            }
        		
			} else {
				commonMap.put("resultAt", "N");
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteChImgInfo");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void updateChBbsLoInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
  			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
				boolean chk = false; // 접근 권한 체크용 변수
				//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
       	 	    	commonMap.put("resultAt", "N");
       	 	    	chk = true;
                }
	       	 	CommonMap paramMap = new CommonMap();
				paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) {
					//학급홈페이지 게시판 위치 ( 미니리스트 위치 ) 수정
					if ( commonMap.get("clasBbsLo") != null ){
						
					   //미니리스트 사용유무
					   String useAt = commonMap.get("useAt").toString();
					   
					   //기존 미니리스트 정보 유무 검사
					   List bbsLoList = commonService.selectList("sch_cv_clashmpg.selectChBbsLoInfo",commonMap.getMap());
					   
					   //기존 미니리스트 정보가 있을 경우
 					   if (bbsLoList.size() > 0 ){
						   
						   for ( int bl = 0 ; bl < bbsLoList.size() ; bl ++){
							   Map preMap = (Map) bbsLoList.get(bl);
							   preMap.put("clasBbsLo", "");
							   preMap.put("bbsId", preMap.get("clasBbsId"));
							   
							   //기존 미니리스트 정보 초기화 처리 
							   commonService.updateQuery("sch_cv_clashmpg.updateChBbsLoInfo", preMap);   
						   }
						   
						   if (useAt.equals("Y")){ //미니리스트 사용 할 경우.
							   
							   //(게시판위치)미니리스트 정보 업데이트.
							   commonService.updateQuery("sch_cv_clashmpg.updateChBbsLoInfo", commonMap.getMap());
							   commonMap.put("resultAt", "Y");   
							   
						   } else { //미니리스트 사용 안할 경우, 초기화 처리 완료.
							   commonMap.put("resultAt", "Y");
						   }
						   
					   } else { //기존 미니리스트 정보가 없을 경우
						   
						   if (useAt.equals("Y")){ //미니리스트 사용 할 경우.
							   
							   //(게시판위치)미니리스트 정보 업데이트.
							   commonService.updateQuery("sch_cv_clashmpg.updateChBbsLoInfo", commonMap.getMap());
							   commonMap.put("resultAt", "Y");   
							   
						   } else { //미니리스트 사용 안할 경우, 초기화 처리 완료.
							   commonMap.put("resultAt", "Y");
						   }
					   }
					   
					} else {
					   commonMap.put("resultAt", "N");				
					}
	            }
				
			} else {
				commonMap.put("resultAt", "N");			
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChBbsLoInfo");
		} finally {
			if ( out != null ) {
		         out.flush();
			     out.close();
			}
		}
	}
    
    public void deleteClasHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	try {
    		
    		//승인정보 입력
    		Map SSuserInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
        	//총관리자 이상시 해당 정보 수정
        	if(SSuserInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			SSuserInfo = SSmberInfo_apple;
        		}
            }
    		
    		//세션 회원정보 체크
    		if ( SSuserInfo == null ) {
    				commonMap.put("resultAt", "N");
    			   
    		} else {
    				commonMap.put("closeClasHmpgAt", "Y");
    			
    				//학급홈페이지 시간표 삭제
    	    		commonService.deleteQuery("sch_cv_clashmpg.deleteChSchdulInfo", commonMap.getMap());
    	    		
    	    		//학급홈페이지 회원 삭제
    	    		commonService.deleteQuery("sch_cl_clas.deleteClasAllMberInfo", commonMap.getMap());
    	    		
                    // 해당 학급홈페이지 게시물 리스트
        			List clasHmpgNttList = commonService.selectList("sch_cl_clas.selectClasHmpgNttList", commonMap.getMap());
        			if (!clasHmpgNttList.isEmpty()) {
        				
        				/** 게시물 이력 등록 **/
            			// 이력 번호 조회
            			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
            			
            			HashMap histMap = new HashMap();
            			histMap.put("histTy", "D");
            			histMap.put("histUserId", "" + SSuserInfo.get("mberId"));
            			histMap.put("histUserNm", "" + SSuserInfo.get("mberNm"));
            			histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
            			histMap.put("histGroupSeq", histGroupSeq);
            			histMap.put("insertType", "clasHmpg");
            			histMap.put("clasHmpgNttList", clasHmpgNttList);
            			
            			//게시물 이력 등록
                        commonService.insertQuery("sch_fr_system.insertNttHistInfo", histMap);
                        /** 게시물 이력 등록  종료 **/
                        
                        //게시물 삭제
            			commonService.updateQuery("sch_cl_clas.updateClasNttClear", commonMap.getMap());
        			}
                    
        			// 해당 학급홈페이지 게시판 리스트
        			List clasHmpgBbsList = commonService.selectList("sch_cl_clas.selectClasHmpgBbsList", commonMap.getMap());
        			if (!clasHmpgBbsList.isEmpty()) {
        				
        				// 이력 번호 조회
        				String histGroupSeq = (String)commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
        				
        				HashMap histMap = new HashMap();
                        histMap.put("histGroupSeq", histGroupSeq);
                        histMap.put("histUserId", SSuserInfo.get("mberId"));
                        histMap.put("histUserNm", SSuserInfo.get("mberNm"));
                        histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                        histMap.put("histTy", "D");
                        histMap.put("insertType", "clasHmpg");
            			histMap.put("clasHmpgBbsList", clasHmpgBbsList);
            			
            			// 게시판 이력 등록
                        commonService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
                        
                        // 게시판 정보 삭제
            			commonService.updateQuery("sch_cl_clas.updateClasBbsClear", commonMap.getMap());
        				
        				//학급홈페이지 게시판 정보 삭제
                        commonService.deleteQuery("sch_cv_clashmpg.deleteChBbsInfo", commonMap.getMap());
        			} 
        			
    	    		//학급홈페이지 삭제
    	    		commonService.deleteQuery("sch_cl_clas.deleteClasHmpgInfo", commonMap.getMap());
    	    		
    				commonMap.put("resultAt", "Y");
    		}
    			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateClasHmpgOperAt");
		}		
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(commonMap.getMap());
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateClasHmpgOperAt");
    	} finally {
    		if ( out != null ) {
	             out.flush();
		     out.close();
			}
    	}
    	return;
    }
    
    public void downViewClasHmpgInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException {

    	String clasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId").toString());
    	
		// 학급홈페이지 목록 파일명
		String clasHmpgfileName = "(" + clasHmpgId + ")" + "_학급홈페이지";
		
		// 학급홈페이지 게시물 목록 파일명
		String clasHmpgNttfileName =  "(" + clasHmpgId + ")" + "_학급홈페이지 게시물";
		
		try {
			
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			//학급홈페이지 아이디 검증 및 입력
			String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
			if(!nvlClasHmpgId.equals("")){
				commonMap.put("clasHmpgId", nvlClasHmpgId);
				request.setAttribute("clasHmpgId", nvlClasHmpgId);
			}
			else {
				return ;
			}
			CommonMap paramMap = new CommonMap();
			paramMap.put("clasMberId", userInfo.get("mberId"));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId);
			//학급홈페이지 회원 여부 및 권한 체크
			
			Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
			if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
				return ;
			}
			
			String header = request.getHeader("User-Agent");
			String web = "MSIE";
			
			if (header.contains("Chrome"))
				web = "Chrome";
			else if (header.contains("Opera"))
				web = "Opera";
			else if (header.contains("Firefox"))
				web = "Firefox";
			
			//학급홈페이지 리스트 파일 명 설정
			String clasHmpg_docName = clasHmpgfileName;
			
			// 학급홈페이지 게시물 리스트 파일 명 설정
			String clasHmpgNtt_docName = clasHmpgNttfileName;
			response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(clasHmpg_docName + ".xls", "UTF-8").replaceAll("\\+", "%20") + ";");
			
			if (web.contains("Firefox")) {
				//학급홈페이지 리스트 헤더 설정
				clasHmpg_docName = new String(clasHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clasHmpg_docName + ".xls" + "\"");
				
				//학급홈페이지 게시물 리스트 헤더 설정
				clasHmpgNtt_docName = new String(clasHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clasHmpgNtt_docName + ".xls" + "\"");
				
			} else if (web.contains("Opera")) {
				//학급홈페이지 리스트 헤더 설정
				clasHmpg_docName = new String(clasHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clasHmpg_docName + ".xls" + "\"");
				
				//학급홈페이지 게시물 리스트 헤더 설정
				clasHmpgNtt_docName = new String(clasHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clasHmpgNtt_docName + ".xls" + "\"");
				
			} else if (header.contains("Chrome")) {
				//학급홈페이지 리스트 헤더 설정
				clasHmpg_docName = new String(clasHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clasHmpg_docName + ".xls" + "\"");
				
				//학급홈페이지 게시물 리스트 헤더 설정
				clasHmpgNtt_docName = new String(clasHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clasHmpgNtt_docName + ".xls" + "\"");
			}
			
			String mimetype = "application/vnd.ms-excel";
			
			response.setContentType(mimetype);
			response.reset();
			long curTime = System.currentTimeMillis(); 
			SimpleDateFormat dayTime = new SimpleDateFormat("yyyyMMddkkmmss");
			String downloadTime = dayTime.format(new Date(curTime));
			
			// 파일 경로 설정
			String filePath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/clasHmpg/" + downloadTime.substring(0,6) 
								+ "/" + commonMap.get("sysId").toString() + "/" + downloadTime;
			
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
			// 학급홈페이지 백업 리스트 워크북 생성
			HSSFWorkbook clasHmpgBook = createClasHmpgWorkBook(commonMap);
			
			// 학급홈페이지 게시물 리스트 워크북 생성
			HSSFWorkbook clasHmpgNttBook = createClasHmpgNttWorkBook(commonMap, filePath);
			
			// 엑셀파일 서버에 저장( 현재시간의 이름을 가진 폴더가 없을경우에만 생성 )
			File exlfile = new File(filePath);
			while(true){
				
				if(!exlfile.mkdirs()){
					exlfile.mkdirs();
					break;
					
				} else {
					curTime = System.currentTimeMillis(); 
					dayTime = new SimpleDateFormat("yyyyMMddkkmmss");
					downloadTime = dayTime.format(new Date(curTime));
					filePath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/clasHmpg/" + downloadTime.substring(0,6) 
					+ "/" + commonMap.get("sysId").toString() + "/" + downloadTime;
					
					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
				}
				
			}
			
			// 학급홈페이지 목록 리스트 파일 처리
			try (FileOutputStream fileOutputStream = new FileOutputStream(exlfile + "/" + clasHmpgfileName + ".xls")) {

				clasHmpgBook.write(fileOutputStream);
	
			} catch (IOException e) {
				log.debug(" CvChMangeController[downViewClasHmpgInfo] fileOutputStream IOException : " + e.getMessage());
			} finally {
			    if (clasHmpgBook != null) {
			        try {
			        	clasHmpgBook.close();
			        } catch (IOException e) {
			        	log.debug(" CvChMangeController[downViewClasHmpgInfo] fileOutputStream IOException : " + e.getMessage());
			        }
			    }
			}
			
			// 학급홈페이지 게시물 리스트 파일 처리
			try (FileOutputStream fileOutputStream2 = new FileOutputStream(exlfile + "/" + clasHmpgNttfileName + ".xls")) {

				clasHmpgNttBook.write(fileOutputStream2);
	
			} catch (IOException e) {
				log.debug(" CvChMangeController[downViewClasHmpgInfo] fileOutputStream IOException : " + e.getMessage());
			} finally {
			    if (clasHmpgNttBook != null) {
			        try {
			        	clasHmpgNttBook.close();
			        } catch (IOException e) {
			        	log.debug(" CvChMangeController[downViewClasHmpgInfo] fileOutputStream IOException : " + e.getMessage());
			        }
			    }
			}
			
			
			/**  파일 압축 시작  **/
			// zip 파일 경로 설정
			String zipPath = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/clasHmpg/" + downloadTime.substring(0,6) + "/" + commonMap.get("sysId").toString() + "/" + downloadTime);
			File zipFilePath = new File(zipPath); 
			AddonCompressionUtil acu = new AddonCompressionUtil();
			acu.zip(zipFilePath, "UTF-8", true);
			
		    response.setCharacterEncoding("UTF-8");
		    response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(downloadTime + ".zip", "UTF-8").replaceAll("\\+", "%20") + ";");
		    File zipFileDown = new File(zipPath + ".zip");
		    
		    // zip파일 다운로드
			if (zipFileDown.isFile()){
				try (BufferedInputStream fin = new BufferedInputStream(new FileInputStream(zipFileDown));
					 BufferedOutputStream outs = new BufferedOutputStream(response.getOutputStream())) {

					int read = 0;
					byte[] b = new byte[(int) zipFileDown.length()];
					
					while((read=fin.read(b)) != -1){
					  outs.write(b, 0, read);
					}
					
					outs.flush();
				}
			}
			/**  파일 압축 종료  **/
			
		} catch (IOException | SQLException e) {
				log.debug(" ClClasHmpgController[downClasHmpgInfo] IOException : " + e.getMessage());
		}
	}
    
    /**
     * 학급홈페이지 백업 리스트 워크북 생성
     * @param commonMap
     * @return
     */
    protected HSSFWorkbook createClasHmpgWorkBook (CommonMap commonMap) {
		 
	 	// 워크북 생성
		HSSFWorkbook clasHmpgBook = new HSSFWorkbook();
		// 워크시트 생성
		HSSFSheet sheet = clasHmpgBook.createSheet();
		// 행 생성
		HSSFRow row = sheet.createRow(0);
		// 쎌 생성
		HSSFCell cell;
	
		// 스타일
		CellStyle cellStyle0 = clasHmpgBook.createCellStyle();
		cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
		cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
		Font font0 = clasHmpgBook.createFont(); // 글꼴
		font0.setFontName("맑은고딕");
		cellStyle0.setFont(font0);
		cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
		cellStyle0.setBorderLeft(BorderStyle.THIN);
		cellStyle0.setBorderRight(BorderStyle.THIN);
		cellStyle0.setBorderBottom(BorderStyle.THIN);
		// cellStyle0.setWrapText(true); 개행
		
		// 컬럼 넓이
		sheet.setColumnWidth(0, 4000);
		sheet.setColumnWidth(1, 8000);
		sheet.setColumnWidth(2, 8000);
		sheet.setColumnWidth(3, 6000);
		sheet.setColumnWidth(4, 4000);
		sheet.setColumnWidth(5, 8000);
		sheet.setColumnWidth(6, 8000);
		sheet.setColumnWidth(7, 7000);
		sheet.setColumnWidth(8, 7000);
	
		// 헤더 정보 구성
		cell = row.createCell(0);
		cell.setCellValue("운영년도");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(1);
		cell.setCellValue("학급홈페이지 아이디");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(2);
		cell.setCellValue("학급코드");
		cell.setCellStyle(cellStyle0);
	
		cell = row.createCell(3);
		cell.setCellValue("학년");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(4);
		cell.setCellValue("반");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(5);
		cell.setCellValue("학급홈페이지 템플릿");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(6);
		cell.setCellValue("등록일");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(7);
		cell.setCellValue("승인일");
		cell.setCellStyle(cellStyle0);
		
		// 학급홈페이지 정보 리스트
		List excelClasHmpgList = null;
		// 학급 홈페이지 게시물 리스트
		List excelclasHmpgNttList = null;
		// 학급 홈페이지 게시물 파일 리스트
		List excelFileNttList = null;
		
		try {
			HashMap clasMap = new HashMap();
			clasMap.put("clasHmpgId", commonMap.get("clasHmpgId"));
			clasMap.put("sysId", commonMap.get("sysId"));
			clasMap.put("viewAt", "Y");
			excelClasHmpgList = commonService.selectList("sch_cl_clas.selectDownClasHmpgInfo", clasMap);
		} catch (IOException | SQLException e) {
			log.debug(" CvChMangeController[createClasHmpgWorkBook] IOException | SQLException : " + e.getMessage());
		}
	
		if(!excelClasHmpgList.isEmpty()){
			
			// 리스트의 size 만큼 row를 생성
			for (int i = 0; i < excelClasHmpgList.size(); i++) {
		
				String tempStr = excelClasHmpgList.get(i).toString();
				tempStr = tempStr.replace("{clasHmpgId=", ""); 
				tempStr = tempStr.replace("clasCode=", "");
				tempStr = tempStr.replace("clasGrade=", ""); 
				tempStr = tempStr.replace("clasTmplatId=", ""); 
				tempStr = tempStr.replace("clasHmpgNm=", ""); 
				tempStr = tempStr.replace("clasYear=", ""); 
				tempStr = tempStr.replace("clasCreatDt=", ""); 
				tempStr = tempStr.replace("clasConfmDt=", "");
				tempStr = tempStr.replace("}", "");
		
				String[] clasHmpgArray = tempStr.split(",");
		
				row = sheet.createRow(i + 1);
				
				// 운영년도
				cell = row.createCell(0);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[5]));
				cell.setCellStyle(cellStyle0);
				
				// 학급홈페이지 아이디
				cell = row.createCell(1);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[0]));
				cell.setCellStyle(cellStyle0);
				
				// 학급코드
				cell = row.createCell(2);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[1]));
				cell.setCellStyle(cellStyle0);
				
				// 학년
				cell = row.createCell(3);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[2]));
				cell.setCellStyle(cellStyle0);
		
				// 학급홈페이지 명
				cell = row.createCell(4);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[4]));
				cell.setCellStyle(cellStyle0);
				
				// 학급홈페이지 템플릿
				cell = row.createCell(5);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[3]));
				cell.setCellStyle(cellStyle0);
		
				// 학급홈페이지 등록일
				cell = row.createCell(6);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[6]));
				cell.setCellStyle(cellStyle0);
		
				// 학급홈페이지 승인일
				cell = row.createCell(7);
				cell.setCellValue(clasHmpgNullChk(clasHmpgArray[7]));
				cell.setCellStyle(cellStyle0);
			}
		}
		
		return clasHmpgBook;
	 }
    
    /**
	  * 학급홈페이지 게시물 리스트 워크북 생성
	  * @param commonMap
	  * 
	  */
    protected HSSFWorkbook createClasHmpgNttWorkBook (CommonMap commonMap, String filePath) {
		 
		 // 워크북 생성
		 HSSFWorkbook clasHmpgNttBook = new HSSFWorkbook();
		 // 워크시트 생성
		 HSSFSheet sheet = clasHmpgNttBook.createSheet();
		 // 행 생성
		 HSSFRow row = sheet.createRow(0);
		 // 쎌 생성
		 HSSFCell cell;
		 
		 // 스타일
		 CellStyle cellStyle0 = clasHmpgNttBook.createCellStyle();
		 cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
		 cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
		 Font font0 = clasHmpgNttBook.createFont(); // 글꼴
		 font0.setFontName("맑은고딕");
		 cellStyle0.setFont(font0);
		 cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
		 cellStyle0.setBorderLeft(BorderStyle.THIN);
		 cellStyle0.setBorderRight(BorderStyle.THIN);
		 cellStyle0.setBorderBottom(BorderStyle.THIN);
		 // cellStyle0.setWrapText(true); 개행
		 
		 // 컬럼 넓이
		 sheet.setColumnWidth(0, 4000);
		 sheet.setColumnWidth(1, 6500);
		 sheet.setColumnWidth(2, 4000);
		 sheet.setColumnWidth(3, 6500);
		 sheet.setColumnWidth(4, 6500);
		 sheet.setColumnWidth(5, 6500);
		 sheet.setColumnWidth(6, 5000);
		 sheet.setColumnWidth(7, 6500);
		 sheet.setColumnWidth(8, 6500);
		 sheet.setColumnWidth(9, 4000);
		 sheet.setColumnWidth(10, 6500);
		 sheet.setColumnWidth(11, 5000);
		 sheet.setColumnWidth(12, 7000);
		 sheet.setColumnWidth(13, 7000);
		 
		 // 헤더 정보 구성
		 cell = row.createCell(0);
		 cell.setCellValue("운영년도");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(1);
		 cell.setCellValue("학급홈페이지 아이디");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(2);
		 cell.setCellValue("학년");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(3);
		 cell.setCellValue("반");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(4);
		 cell.setCellValue("게시판 아이디");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(5);
		 cell.setCellValue("게시판 명");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(6);
		 cell.setCellValue("게시물 번호");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(7);
		 cell.setCellValue("게시물 명");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(8);
		 cell.setCellValue("게시물 내용");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(9);
		 cell.setCellValue("게시물 조회수");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(10);
		 cell.setCellValue("등록자 아이디");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(11);
		 cell.setCellValue("등록자 명");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(12);
		 cell.setCellValue("등록자 아이피");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(13);
		 cell.setCellValue("등록일");
		 cell.setCellStyle(cellStyle0);
		 
		 // 학급 홈페이지 게시물 리스트
		 List excelclasHmpgNttList = null;
		 
		 try {
			 HashMap clasMap = new HashMap();
			 clasMap.put("clasHmpgId", commonMap.get("clasHmpgId"));
			 clasMap.put("sysId", commonMap.get("sysId"));
			 clasMap.put("viewAt", "Y");
			 excelclasHmpgNttList = commonService.selectList("sch_cl_clas.selectDownClasHmpgNttInfo", clasMap);
			 
		 } catch (IOException | SQLException e) {
			 log.debug(" CvChMangeController[createClasHmpgNttWorkBook] IOException | SQLException : " + e.getMessage());
		 }
		 
		 if(!excelclasHmpgNttList.isEmpty()){
			 
			 // 리스트의 size 만큼 row를 생성
			 for (int i = 0; i < excelclasHmpgNttList.size(); i++) {
				 
				 /** 게시물 정보 엑셀 설정 시작 **/
				 String tempStr = excelclasHmpgNttList.get(i).toString();
				 tempStr = tempStr.replace("{clasYear=", ""); 
				 tempStr = tempStr.replace("clasHmpgId=", ""); 
				 tempStr = tempStr.replace("clasGrade=", ""); 
				 tempStr = tempStr.replace("clasHmpgNm=", "");
				 tempStr = tempStr.replace("bbsId=", ""); 
				 tempStr = tempStr.replace("bbsSj=", ""); 
				 tempStr = tempStr.replace("nttSn=", ""); 
				 tempStr = tempStr.replace("nttSj=", ""); 
				 tempStr = tempStr.replace("nttRdcnt=", "");
				 tempStr = tempStr.replace("regId=", "");
				 tempStr = tempStr.replace("regNm=", "");
				 tempStr = tempStr.replace("regIp=", "");
				 tempStr = tempStr.replace("regDt=", "");
				 tempStr = tempStr.replace("fileChk=", "");
				 tempStr = tempStr.replace("nttCn=", "");
				 tempStr = tempStr.replace("}", "");
				 
				 String[] clasHmpgArray = tempStr.split(",");
				 
				 row = sheet.createRow(i + 1);
				 
				 // 학급홈페이지 운영년도
				 cell = row.createCell(0);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[0]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 학급홈페이지 아이디
				 cell = row.createCell(1);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[1]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 학급홈페이지 학년
				 cell = row.createCell(2);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[2]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 학급홈페이지 명
				 cell = row.createCell(3);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[3]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시판 아이디
				 cell = row.createCell(4);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[4]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시판 명
				 cell = row.createCell(5);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[5]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 아이디
				 cell = row.createCell(6);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[6]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 명
				 cell = row.createCell(7);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[7]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 내용
				 cell = row.createCell(8);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[14]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 조회 수
				 cell = row.createCell(9);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[8]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록자 아이디
				 cell = row.createCell(10);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[9]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록자 명
				 cell = row.createCell(11);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[10]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록자 아이피
				 cell = row.createCell(12);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[11]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록일
				 cell = row.createCell(13);
				 cell.setCellValue(clasHmpgNullChk(clasHmpgArray[12]));
				 cell.setCellStyle(cellStyle0);
				 /** 게시물 정보 엑셀 설정 종료 **/
				 
				 /** 게시물 파일 정보 설정 시작 **/
				 Map clasMap = (Map)excelclasHmpgNttList.get(i);
				 if ( clasMap.get("fileChk") != null ) {
					 	int clasFileChk = Integer.parseInt(clasMap.get("fileChk").toString());
					 	if ( clasFileChk != 0 ) {
					 		
					 		try {
								 
								 // 학급홈페이지 정보 호출
								 Map<String, Object> fileMap = new HashMap();
								 fileMap.put("clasHmpgId", clasMap.get("clasHmpgId"));
								 fileMap.put("nttSn", clasMap.get("nttSn"));
								 fileMap.put("sysId", commonMap.get("sysId"));
								 List nttFileList = commonService.selectList("sch_cl_clas.selectDownClasHmpgNttFileInfo", fileMap);
								 for ( int nt = 0 ; nt < nttFileList.size() ; nt++ ) {
									 Map nttFileInfo = (Map) nttFileList.get(nt);
									 
									 // 복사 폴더 경로
									 String newfileDir = filePath + "/" +nttFileInfo.get("nttSn");
									 
									//경로 필터링
									 newfileDir = WebFilterUtil.getFilePathFilter(newfileDir);
									
									 // 복사 폴더 유무 체크 
									 File file = new File(newfileDir);
									 if(!file.mkdirs()){
										file.mkdirs();
									 }
									 
									 // 게시물 파일 경로
									 String flpth = commonFileService.replaceFlpthIfOldFilePath((String) nttFileInfo.get("flpth"));
									 String exfilePath = WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + flpth);
									 // 복사 파일 경로
									 String newfilePath = newfileDir + "/"+ nttFileInfo.get("fileNm");
									 
									 // 파일 복사
									 clasFileCopy(exfilePath, newfilePath);
								 }
								 
							 } catch (IOException | SQLException e) {
								 log.debug(" CvChMangeController[createClasHmpgNttWorkBook - selectDownClasHmpgNttInfo ] IOException | SQLException : " + e.getMessage());
							 }
					 		
					}
				 } 
			  /** 게시물 파일 정보 설정 종료 **/
			 }
		 }
		 return clasHmpgNttBook;
	 }
    
    /**
     * 널값 체크
     * @param paraValue
     * @return
     */
    protected String clasHmpgNullChk(Object paraValue) {
 		 String returnValue = "";
 		 if ( paraValue == null ) {
 			 returnValue = "";
 			 
 		 } else {
 			 returnValue = paraValue.toString();
 		 }
 		 
 		 return returnValue;
 	 }
    
    /**
	 * 게시물 첨부파일 복사
	 * 
	 * @param paraFromFile(원본파일),
	 * @param paraCopyFile (복사파일)
	 * @return
	 */
    protected void clasFileCopy(String inFileName, String outFileName) throws IOException {
    	try (
			// 파일 복사
			FileInputStream inputStream = new FileInputStream(inFileName);
			FileOutputStream outputStream = new FileOutputStream(outFileName);
	
			FileChannel fcin = inputStream.getChannel();
			FileChannel fcout = outputStream.getChannel();
    	){
			long size = fcin.size();
			fcin.transferTo(0, size, fcout);
    	}
	}
}
