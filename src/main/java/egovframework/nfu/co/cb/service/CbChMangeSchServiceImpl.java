package egovframework.nfu.co.cb.service;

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
import java.util.ArrayList;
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

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonCompressionUtil;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CbChMangeSchService")
public class CbChMangeSchServiceImpl extends EgovAbstractServiceImpl implements CbChMangeSchService {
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
    		
    		//동아리 아이디 세션 체크
    		HttpSession session = request.getSession();
    		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
    			
    			//동아리 정보 호출
    			Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
    			model.addAttribute("chInfo", clubHmpgInfo);
    			//동아리 아이디 검증 및 입력
       	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlClubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
       	 	    }
    			
    			// 템플릿 아이디 체크
        		if ( clubHmpgInfo.get("clubTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        		} else {
        			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
        		}
    			
    			//학년코드 조회
        		commonMap.put("cmmnCode", "clubGradeCode");
        		List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("gradeList", gradeList);
        		
        		//동아리 템플릿 조회
        		commonMap.put("cmmnCode", "chTmplate");
        		List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("tmplatList", tmplatList);
    			}else{
    				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    			}
    		} else {
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));   			
    			
    		}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectChInfo");
		} 
    	
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgInfo.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChBaseInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		//사용자 정보 호출
    		Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
    		if (mberInfo != null || SSmberInfo_apple != null) {
    			
    			//동아리 타입 처리
    			String hmpgTy = commonMap.get("clubHmpgTy").toString();
    			
    			//링크 인 경우 : L
    			if ( hmpgTy.equals("L") ){
    				
                	String clubHmpgLink = commonMap.get("clubHmpgLink").toString();
                    if(clubHmpgLink != null){
                        //링크 주소 설정
                        String chLink = clubHmpgLink;
                        if(clubHmpgLink.indexOf("http://") < 0 && clubHmpgLink.indexOf("https://") < 0){
                        	chLink = "http://"+clubHmpgLink;
                        }
                        commonMap.put("clubHmpgLink", chLink);
                    }
    				
    			} else { // 동아리 인 경우 : H
    				commonMap.put("clubHmpgLink", "");
    			}
    		    	 //동아리 수정
    		    	 ret += commonService.updateQuery("sch_cb_club.updateClubBaseHmpgInfo", commonMap.getMap());
    				
    		} else {
    			//결과갑 설정
    			ret = 0;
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
    	Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    	Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    	
    	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    		if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
			//동아리 정보 호출
    		Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
   	 	    commonMap.putAll(clubHmpgInfo);
			//동아리 아이디 검증 및 입력
   	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
   	 	    if(!nvlClubHmpgId.equals("")){
   	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
   	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
   	 	    }
   	 	    
    		// 템플릿 아이디 체크
    		String tmplatId = "";
    		if ( clubHmpgInfo.get("clubTmplatId") == null) {
    				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    		} else {
    			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
    		}
    		
	    	 model.addAttribute("cbMap", commonMap.getMap());
	    	 model.addAttribute("content", "nfu/sch/co/cb/cbHmpgOperAt.jsp");
	    	 return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    		}else{
    			return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		}
		} else { 
			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
		}
    }
    
    public void updateChOperAt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		//승인정보 입력
    		Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
    		if (mberInfo != null || SSmberInfo_apple != null) {
    			if(mberInfo == null){
    				mberInfo = SSmberInfo_apple;
    			}
    			//운영여부 조회
        		String operAt = commonMap.get("clubOperAt").toString();
        		if (operAt.equals("I")){//동아리 초기화 ( 콘텐츠 초기화 )
        			
        			// 해당 동아리 게시물 리스트
        			List clubHmpgNttList = commonService.selectList("sch_cb_club.selectClubHmpgNttList", commonMap.getMap());
        			if (!clubHmpgNttList.isEmpty()) {
        				
        				/** 게시물 이력 등록 **/
            			// 이력 번호 조회
            			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
            			
            			HashMap histMap = new HashMap();
            			histMap.put("histTy", "D");
            			histMap.put("histUserId", "" + mberInfo.get("mberId"));
            			histMap.put("histUserNm", "" + mberInfo.get("mberNm"));
            			histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
            			histMap.put("histGroupSeq", histGroupSeq);
            			histMap.put("insertType", "clubHmpg");
            			histMap.put("clubHmpgNttList", clubHmpgNttList);
            			
            			//게시물 이력 등록
                        ret += commonService.insertQuery("sch_fr_system.insertNttHistInfo", histMap);
                        /** 게시물 이력 등록  종료 **/
                        
            			//동아리 게시물 초기화
            			ret += commonService.updateQuery("sch_cb_club.updateClubNttClear", commonMap.getMap());
        				
        			} else {
        				ret += 1;
        			}
        			
        		} else {
        			
        			commonMap.put("clubConfmUsId", ""+mberInfo.get("mberId"));
            		commonMap.put("clubConfmUsnm", ""+mberInfo.get("mberNm"));
            		commonMap.put("clubConfmUsip", CommonUtil.getPublicIpByUser(request));
            		
        			//운영여부 수정
            		ret += commonService.updateQuery("sch_cb_club.updateClubHmpgOperAt", commonMap.getMap());	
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
    		
    		HttpSession session = request.getSession();
    		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			if(SSmberInfo_apple !=null ||(mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
	    			//동아리 조회
	        		Map clubHmpgInfo = commonService.selectMap("sch_cb_club.selectClubHmpgInfo", commonMap.getMap());
	        		
	    			//동아리 정보 호출
	//    			Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
	        		model.addAttribute("chInfo", clubHmpgInfo);
	        		
	    			//동아리 아이디 검증 및 입력
	       	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
	       	 	    if(!nvlClubHmpgId.equals("")){
	       	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
	       	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
	       	 	    }
	       	 	    
	        		// 템플릿 아이디 체크
	        		if ( clubHmpgInfo.get("clubTmplatId") == null) {
	        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
	        		} else {
	        			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
	        		}
	        		
	        		//동아리 게시판  조회
	        		List clubBbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", commonMap.getMap());
	        		model.addAttribute("clubBbsList", clubBbsList);
	        		
	        		//동아리 템플릿 조회
	        		commonMap.put("cmmnCode", "chTmplate");
	        		List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
	        		model.addAttribute("tmplatList", tmplatList);
	        		
	        		//동아리 메인이미지 정보 조회
	        		if (clubHmpgInfo.get("clubImgId") != null){
	        			commonMap.put("fileGrpKey", clubHmpgInfo.get("clubImgId"));
	        			List<Map<String,Object>> chImgList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
	            	    model.addAttribute("chImgInfo", chImgList.get(0));	
	        		}
    			}else{
    				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    			}
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChScrinInfo");
    	} 
    	
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgScrin.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChTmplatInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) { 
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
				
    			//동아리 아이디 검증 및 입력
       	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlClubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
       	 	    }
	   	 	    
				 //동아리 템플릿 수정
				 commonService.updateQuery("sch_cb_clubHmpg.updateChTmplatInfo", commonMap.getMap());
				 commonMap.put("resultAt", "Y");
				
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
			
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
				
    			//동아리 아이디 검증 및 입력
       	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlClubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
       	 	    }
	   	 	    
				//파일업로드
				if (multipartReq.getFiles("imgFile") != null){
					
					//저장 폴더 설정
					commonMap.put("fileSavePath",sysID);
					//저장 하위 폴더 설정
					commonMap.put("fileExtFolder","clubhmpg_"+commonMap.get("clubHmpgId"));
					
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
				    
				    //동아리 메인이미지 수정
		  			commonMap.put("clubImgId", fileId);
					commonService.updateQuery("sch_cb_clubHmpg.updateChImgInfo", commonMap.getMap());
					commonMap.put("resultAt", "Y");
					
				} else {
					commonMap.put("resultAt", "N");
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
			
			HttpSession session = request.getSession();
			
			//파일 정보 수정
			//if(session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null){
			if(session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null){

    			//동아리 아이디 검증 및 입력
       	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlClubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
       	 	    }
	   	 	    
				// 파일 정보 조회
				commonMap.put("fileGrpKey", commonMap.get("clubImgId"));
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
      	  			    commonMap.put("clubImgId", "");
      	  			    
      	  			    //동아리 메인이미지 수정
      					commonService.updateQuery("sch_cb_clubHmpg.updateChImgInfo", commonMap.getMap());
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
			
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			//동아리 아이디 검증 및 입력
       	 	    String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlClubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlClubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlClubHmpgId);
       	 	    }
				//동아리 게시판 위치 ( 미니리스트 위치 ) 수정
				if ( commonMap.get("clubBbsLo") != null ){
					
				   //미니리스트 사용유무
				   String useAt = commonMap.get("useAt").toString();
				   
				   //기존 미니리스트 정보 유무 검사
				   List bbsLoList = commonService.selectList("sch_cb_clubHmpg.selectChBbsLoInfo",commonMap.getMap());
				   
				   //기존 미니리스트 정보가 있을 경우
				   if (bbsLoList.size() > 0 ){
					   
					   for ( int bl = 0 ; bl < bbsLoList.size() ; bl ++){
						   Map preMap = (Map) bbsLoList.get(bl);
						   preMap.put("clubBbsLo", "");
						   preMap.put("bbsId", preMap.get("clubBbsId"));
						   
						   //기존 미니리스트 정보 초기화 처리 
						   commonService.updateQuery("sch_cb_clubHmpg.updateChBbsLoInfo", preMap);   
					   }
					   
					   if (useAt.equals("Y")){ //미니리스트 사용 할 경우.
						   
						   //(게시판위치)미니리스트 정보 업데이트.
						   commonService.updateQuery("sch_cb_clubHmpg.updateChBbsLoInfo", commonMap.getMap());
						   commonMap.put("resultAt", "Y");   
						   
					   } else { //미니리스트 사용 안할 경우, 초기화 처리 완료.
						   commonMap.put("resultAt", "Y");
					   }
					   
				   } else { //기존 미니리스트 정보가 없을 경우
					   
					   if (useAt.equals("Y")){ //미니리스트 사용 할 경우.
						   
						   //(게시판위치)미니리스트 정보 업데이트.
						   commonService.updateQuery("sch_cb_clubHmpg.updateChBbsLoInfo", commonMap.getMap());
						   commonMap.put("resultAt", "Y");   
						   
					   } else { //미니리스트 사용 안할 경우, 초기화 처리 완료.
						   commonMap.put("resultAt", "Y");
					   }
				   }
				   
				} else {
				   commonMap.put("resultAt", "N");				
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
    
    public void deleteClubHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
	
    	try {
    		
    		//승인정보 입력
    		Map SSuserInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		
    		//세션 회원정보 체크
    		if ( SSuserInfo == null ) {
    				commonMap.put("resultAt", "N");
    			   
    		} else {
    				commonMap.put("closeClubHmpgAt", "Y");
    			
    				//동아리 시간표 삭제
    	    		commonService.deleteQuery("sch_cb_clubHmpg.deleteChSchdulInfo", commonMap.getMap());
    	    		
    	    		//동아리 회원 삭제
    	    		commonService.deleteQuery("sch_cb_club.deleteClubAllMberInfo", commonMap.getMap());
    	    		
                    // 해당 동아리 게시물 리스트
        			List clubHmpgNttList = commonService.selectList("sch_cb_club.selectClubHmpgNttList", commonMap.getMap());
        			if (!clubHmpgNttList.isEmpty()) {
        				
        				/** 게시물 이력 등록 **/
            			// 이력 번호 조회
            			String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
            			
            			HashMap histMap = new HashMap();
            			histMap.put("histTy", "D");
            			histMap.put("histUserId", "" + SSuserInfo.get("mberId"));
            			histMap.put("histUserNm", "" + SSuserInfo.get("mberNm"));
            			histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
            			histMap.put("histGroupSeq", histGroupSeq);
            			histMap.put("insertType", "clubHmpg");
            			histMap.put("clubHmpgNttList", clubHmpgNttList);
            			
            			//게시물 이력 등록
                        commonService.insertQuery("sch_fr_system.insertNttHistInfo", histMap);
                        /** 게시물 이력 등록  종료 **/
                        
                        //게시물 삭제
            			commonService.updateQuery("sch_cb_club.updateClubNttClear", commonMap.getMap());
        			}
                    
        			// 해당 동아리 게시판 리스트
        			List clubHmpgBbsList = commonService.selectList("sch_cb_club.selectClubHmpgBbsList", commonMap.getMap());
        			if (!clubHmpgBbsList.isEmpty()) {
        				
        				// 이력 번호 조회
        				String histGroupSeq = (String)commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
        				
        				HashMap histMap = new HashMap();
                        histMap.put("histGroupSeq", histGroupSeq);
                        histMap.put("histUserId", SSuserInfo.get("mberId"));
                        histMap.put("histUserNm", SSuserInfo.get("mberNm"));
                        histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                        histMap.put("histTy", "D");
                        histMap.put("insertType", "clubHmpg");
            			histMap.put("clubHmpgBbsList", clubHmpgBbsList);
            			
            			// 게시판 이력 등록
                        commonService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
                        
                        // 게시판 정보 삭제
            			commonService.updateQuery("sch_cb_club.updateClubBbsClear", commonMap.getMap());
        				
        				//동아리 게시판 정보 삭제
                        commonService.deleteQuery("sch_cb_clubHmpg.deleteChBbsInfo", commonMap.getMap());
        			} 
        			
    	    		//동아리 삭제
    	    		commonService.deleteQuery("sch_cb_club.deleteClubHmpgInfo", commonMap.getMap());
    	    		
    				commonMap.put("resultAt", "Y");
    		}
    			
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateClubHmpgOperAt");
		}		
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(commonMap.getMap());
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateClubHmpgOperAt");
    	} finally {
    		if ( out != null ) {
	             out.flush();
		     out.close();
			}
    	}
    	return;
    }
    
    public void downViewClubHmpgInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException {

    	String clubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId").toString());

		// 동아리 목록 파일명
		String clubHmpgfileName = "(" + clubHmpgId + ")" + "_동아리";
		
		// 동아리 게시물 목록 파일명
		String clubHmpgNttfileName =  "(" + clubHmpgId + ")" + "_동아리 게시물";
		
		try {
			
			String header = request.getHeader("User-Agent");
			String web = "MSIE";
			
			if (header.contains("Chrome"))
				web = "Chrome";
			else if (header.contains("Opera"))
				web = "Opera";
			else if (header.contains("Firefox"))
				web = "Firefox";
			
			//동아리 리스트 파일 명 설정
			String clubHmpg_docName = clubHmpgfileName;
			
			// 동아리 게시물 리스트 파일 명 설정
			String clubHmpgNtt_docName = clubHmpgNttfileName;
			response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(clubHmpg_docName + ".xls", "UTF-8").replaceAll("\\+", "%20") + ";");
			
			if (web.contains("Firefox")) {
				//동아리 리스트 헤더 설정
				clubHmpg_docName = new String(clubHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clubHmpg_docName + ".xls" + "\"");
				
				//동아리 게시물 리스트 헤더 설정
				clubHmpgNtt_docName = new String(clubHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clubHmpgNtt_docName + ".xls" + "\"");
				
			} else if (web.contains("Opera")) {
				//동아리 리스트 헤더 설정
				clubHmpg_docName = new String(clubHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clubHmpg_docName + ".xls" + "\"");
				
				//동아리 게시물 리스트 헤더 설정
				clubHmpgNtt_docName = new String(clubHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clubHmpgNtt_docName + ".xls" + "\"");
				
			} else if (header.contains("Chrome")) {
				//동아리 리스트 헤더 설정
				clubHmpg_docName = new String(clubHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clubHmpg_docName + ".xls" + "\"");
				
				//동아리 게시물 리스트 헤더 설정
				clubHmpgNtt_docName = new String(clubHmpgfileName.getBytes("UTF-8"), "ISO-8859-1");
				response.setHeader("Content-Disposition", "attachment; filename=\"" + clubHmpgNtt_docName + ".xls" + "\"");
			}
			
			String mimetype = "application/vnd.ms-excel";
			
			response.setContentType(mimetype);
			response.reset();
			long curTime = System.currentTimeMillis(); 
			SimpleDateFormat dayTime = new SimpleDateFormat("yyyyMMddkkmmss");
			String downloadTime = dayTime.format(new Date(curTime));
			
			// 파일 경로 설정
			String filePath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/clubHmpg/" + downloadTime.substring(0,6) 
								+ "/" + commonMap.get("sysId").toString() + "/" + downloadTime;
			
			//경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			
			// 동아리 백업 리스트 워크북 생성
			HSSFWorkbook clubHmpgBook = createClubHmpgWorkBook(commonMap);
			
			// 동아리 게시물 리스트 워크북 생성
			HSSFWorkbook clubHmpgNttBook = createClubHmpgNttWorkBook(commonMap, filePath);
			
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
					filePath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/clubHmpg/" + downloadTime.substring(0,6) 
					+ "/" + commonMap.get("sysId").toString() + "/" + downloadTime;
					
					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
				}
				
			}
			
			// 동아리 목록 리스트 파일 처리
			try (FileOutputStream fileOutputStream = new FileOutputStream(exlfile + "/" + clubHmpgfileName + ".xls")) {

				clubHmpgBook.write(fileOutputStream);
	
			} catch (IOException e) {
				log.debug(" CbChMangeController[downViewClubHmpgInfo] fileOutputStream IOException : " + e.getMessage());
			} finally {
			    if (clubHmpgBook != null) {
			        try {
			        	clubHmpgBook.close();
			        } catch (IOException e) {
			        	log.debug(" CbChMangeController[downViewClubHmpgInfo] fileOutputStream IOException : " + e.getMessage());
			        }
			    }
			}
			
			// 동아리 게시물 리스트 파일 처리
			try (FileOutputStream fileOutputStream2 = new FileOutputStream(exlfile + "/" + clubHmpgNttfileName + ".xls")) {

			    clubHmpgNttBook.write(fileOutputStream2);
	
			} catch (IOException e) {
				log.debug(" CbChMangeController[downViewClubHmpgInfo] fileOutputStream2 IOException : " + e.getMessage());
			} finally {
			    if (clubHmpgNttBook != null) {
			        try {
			            clubHmpgNttBook.close();
			        } catch (IOException e) {
			        	log.debug(" CbChMangeController[downViewClubHmpgInfo] fileOutputStream2 IOException : " + e.getMessage());
			        }
			    }
			}
			
			/**  파일 압축 시작  **/
			// zip 파일 경로 설정
			String zipPath = globalsProperties.getProperty("Globals.schFileStorePath")+ "/temp/clubHmpg/" + downloadTime.substring(0,6) + "/" + commonMap.get("sysId").toString() + "/" + downloadTime;
			//경로 필터링
			zipPath = WebFilterUtil.getFilePathFilter(zipPath);
			
			File zipFilePath = new File(zipPath); 
			AddonCompressionUtil acu = new AddonCompressionUtil();
			acu.zip(zipFilePath, "UTF-8", true);
			
		    response.setCharacterEncoding("UTF-8");
		    response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(downloadTime + ".zip", "UTF-8").replaceAll("\\+", "%20") + ";");
		    File zipFileDown = new File(zipPath + ".zip");
		    
		    // zip파일 다운로드
			if (zipFileDown.isFile()){
				try (
				    BufferedInputStream fin = new BufferedInputStream(new FileInputStream(zipFileDown));
				    BufferedOutputStream outs = new BufferedOutputStream(response.getOutputStream())
				) {
					int read = 0;
					byte[] b = new byte[(int) zipFileDown.length()];
					
				    while ((read = fin.read(b)) != -1) {
				        outs.write(b, 0, read);
				    }
				    outs.flush();

				} catch (IOException e) {
				    log.error("File download failed", e);
				    throw e;
				}
			}
			/**  파일 압축 종료  **/
			
		} catch (IOException e) {
				log.debug(" ClClubHmpgController[downClubHmpgInfo] IOException : " + e.getMessage());
		}
	}
    
	/**
	 * 동아리 백업 리스트 워크북 생성
	 * @param commonMap
	 * @return
	 */
    public HSSFWorkbook createClubHmpgWorkBook (CommonMap commonMap) {
		 
	 	// 워크북 생성
		HSSFWorkbook clubHmpgBook = new HSSFWorkbook();
		// 워크시트 생성
		HSSFSheet sheet = clubHmpgBook.createSheet();
		// 행 생성
		HSSFRow row = sheet.createRow(0);
		// 쎌 생성
		HSSFCell cell;
		
		// 스타일
		CellStyle cellStyle0 = clubHmpgBook.createCellStyle();
		cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
		cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
		Font font0 = clubHmpgBook.createFont(); // 글꼴
		font0.setFontName("맑은고딕");
		cellStyle0.setFont(font0);
		cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
		cellStyle0.setBorderLeft(BorderStyle.THIN);
		cellStyle0.setBorderRight(BorderStyle.THIN);
		cellStyle0.setBorderBottom(BorderStyle.THIN);
		// cellStyle0.setWrapText(true); 개행
		
		// 컬럼 넓이
		sheet.setColumnWidth(0, 4000);
		sheet.setColumnWidth(1, 4000);
		sheet.setColumnWidth(2, 8000);
		sheet.setColumnWidth(3, 6000);
		sheet.setColumnWidth(4, 5000);
		sheet.setColumnWidth(5, 5000);
		
		// 헤더 정보 구성
		cell = row.createCell(0);
		cell.setCellValue("학교");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(1);
		cell.setCellValue("동아리 아이디");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(2);
		cell.setCellValue("동아리 템플릿");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(3);
		cell.setCellValue("동아리명");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(4);
		cell.setCellValue("등록일");
		cell.setCellStyle(cellStyle0);
		
		cell = row.createCell(5);
		cell.setCellValue("승인일");
		cell.setCellStyle(cellStyle0);
		
		// 동아리 정보 리스트
		List excelClubHmpgList = null;
		// 학급 홈페이지 게시물 리스트
		List excelclubHmpgNttList = null;
		// 학급 홈페이지 게시물 파일 리스트
		List excelFileNttList = null;
		
		try {
			// 동아리 정보 호출
		Map<String, Object> clubMap = new HashMap();
		Object clubHmpgIdArr = commonMap.get("chkClubHmpg");
		List clubHmpgIdList = new ArrayList();
		
		if(clubHmpgIdArr != null){
			if(clubHmpgIdArr.getClass().isArray()){
				String[] arrObj = (String[])clubHmpgIdArr;
				for(int idx=0; idx<arrObj.length; idx++){
					clubHmpgIdList.add(arrObj[idx].toString());
				}
			} else {
				clubHmpgIdList.add(clubHmpgIdArr.toString());
			}
		}
		clubMap.put("clubHmpgIdList", clubHmpgIdList);
		clubMap.put("clubHmpgId", commonMap.get("clubHmpgId"));
		clubMap.put("viewAt", "Y");
		clubMap.put("sysId", commonMap.get("sysId"));
		excelClubHmpgList = commonService.selectList("sch_cb_club.selectDownClubHmpgInfo", clubMap);
		} catch (IOException | SQLException e) {
			log.debug(" ClClubHmpgController[createClubHmpgWorkBook] IOException | SQLException : " + e.getMessage());
		}
		
		if(!excelClubHmpgList.isEmpty()){
			
			// 리스트의 size 만큼 row를 생성
			for (int i = 0; i < excelClubHmpgList.size(); i++) {
		
				String tempStr = excelClubHmpgList.get(i).toString();
				tempStr = tempStr.replace("{clubHmpgId=", ""); 
				tempStr = tempStr.replace("clubTmplatId=", ""); 
				tempStr = tempStr.replace("clubHmpgNm=", ""); 
				tempStr = tempStr.replace("clubCreatDt=", ""); 
				tempStr = tempStr.replace("clubConfmDt=", "");
				tempStr = tempStr.replace("}", "");
				
				String[] clubHmpgArray = tempStr.split(",");
				
				row = sheet.createRow(i + 1);
			
				// 학교명
				cell = row.createCell(0);
				cell.setCellValue(clubHmpgNullChk(commonMap.get("sysNm")));
				cell.setCellStyle(cellStyle0);
				
				// 동아리 아이디
				cell = row.createCell(1);
				cell.setCellValue(clubHmpgNullChk(clubHmpgArray[0]));
				cell.setCellStyle(cellStyle0);
				
				// 동아리 템플릿 아이디
				cell = row.createCell(2);
				cell.setCellValue(clubHmpgNullChk(clubHmpgArray[1]));
				cell.setCellStyle(cellStyle0);
				
				// 동아리 명
				cell = row.createCell(3);
				cell.setCellValue(clubHmpgNullChk(clubHmpgArray[2]));
				cell.setCellStyle(cellStyle0);
				
				// 동아리 등록일
				cell = row.createCell(4);
				cell.setCellValue(clubHmpgNullChk(clubHmpgArray[4]));
				cell.setCellStyle(cellStyle0);
			
				// 동아리 승인일
				cell = row.createCell(5);
				cell.setCellValue(clubHmpgNullChk(clubHmpgArray[3]));
				cell.setCellStyle(cellStyle0);
			}
		}
		
		return clubHmpgBook;
    }
    
    /**
     * 널값 체크
     * @param paraValue
     * @return
     */
    protected String clubHmpgNullChk(Object paraValue) {
    	String returnValue = "";
    	
		if ( paraValue == null ) {
			returnValue = "";
			 
		} else {
			returnValue = paraValue.toString();
		}
		 
		return returnValue;
    }
    
    /**
	  * 동아리 게시물 리스트 워크북 생성
	  * @param commonMap
	  * 
	  */
	 public HSSFWorkbook createClubHmpgNttWorkBook (CommonMap commonMap, String filePath) {
		 
		 // 워크북 생성
		 HSSFWorkbook clubHmpgNttBook = new HSSFWorkbook();
		 // 워크시트 생성
		 HSSFSheet sheet = clubHmpgNttBook.createSheet();
		 // 행 생성
		 HSSFRow row = sheet.createRow(0);
		 // 쎌 생성
		 HSSFCell cell;
		 
		 // 스타일
		 CellStyle cellStyle0 = clubHmpgNttBook.createCellStyle();
		 cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
		 cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
		 Font font0 = clubHmpgNttBook.createFont(); // 글꼴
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
		 
		 cell = row.createCell(1);
		 cell.setCellValue("동아리 아이디");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(2);
		 cell.setCellValue("게시판 아이디");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(3);
		 cell.setCellValue("게시판 명");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(4);
		 cell.setCellValue("게시물 번호");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(5);
		 cell.setCellValue("게시물 명");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(6);
		 cell.setCellValue("게시물 내용");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(7);
		 cell.setCellValue("게시물 조회수");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(8);
		 cell.setCellValue("등록자 아이디");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(9);
		 cell.setCellValue("등록자 명");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(10);
		 cell.setCellValue("등록자 아이피");
		 cell.setCellStyle(cellStyle0);
		 
		 cell = row.createCell(11);
		 cell.setCellValue("등록일");
		 cell.setCellStyle(cellStyle0);
		 
		 // 학급 홈페이지 게시물 리스트
		 List excelclubHmpgNttList = null;
		 
		 try {
			 
			 // 동아리 정보 호출
			 Map<String, Object> clubMap = new HashMap();
			 Object clubHmpgIdArr = commonMap.get("chkClubHmpg");
			 List clubHmpgIdList = new ArrayList();
			 
			 if(clubHmpgIdArr != null){
				 if(clubHmpgIdArr.getClass().isArray()){
					 String[] arrObj = (String[])clubHmpgIdArr;
					 for(int idx=0; idx<arrObj.length; idx++){
						 clubHmpgIdList.add(arrObj[idx].toString());
					 }
				 } else {
					 clubHmpgIdList.add(clubHmpgIdArr.toString());
				 }
				 clubMap.put("clubHmpgIdList", clubHmpgIdList);
			 }
			 clubMap.put("clubHmpgId", commonMap.get("clubHmpgId"));
			 clubMap.put("sysId", commonMap.get("sysId"));
			 clubMap.put("viewAt", "Y");
			 excelclubHmpgNttList = commonService.selectList("sch_cb_club.selectDownClubHmpgNttInfo", clubMap);
			 
		 } catch (IOException | SQLException e) {
			 log.debug(" ClClubHmpgController[createClubHmpgNttWorkBook] IOException | SQLException : " + e.getMessage());
		 }
		 
		 if(!excelclubHmpgNttList.isEmpty()){
			 
			 // 리스트의 size 만큼 row를 생성
			 for (int i = 0; i < excelclubHmpgNttList.size(); i++) {
				 
				 /** 게시물 정보 엑셀 설정 시작 **/
				 String tempStr = excelclubHmpgNttList.get(i).toString();
				 tempStr = tempStr.replace("clubHmpgId=", ""); 
				 tempStr = tempStr.replace("clubHmpgNm=", "");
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
				 
				 String[] clubHmpgArray = tempStr.split(",");
				 
				 row = sheet.createRow(i + 1);
				 
				 // 동아리 아이디
				 cell = row.createCell(0);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[0]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 동아리 명
				 cell = row.createCell(1);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[1]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시판 아이디
				 cell = row.createCell(2);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[2]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시판 명
				 cell = row.createCell(3);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[3]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 아이디
				 cell = row.createCell(4);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[4]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 명
				 cell = row.createCell(5);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[5]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 내용
				 cell = row.createCell(6);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[6]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 게시물 조회 수
				 cell = row.createCell(7);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[7]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록자 아이디
				 cell = row.createCell(8);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[8]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록자 명
				 cell = row.createCell(9);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[9]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록자 아이피
				 cell = row.createCell(10);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[10]));
				 cell.setCellStyle(cellStyle0);
				 
				 // 등록일
				 cell = row.createCell(11);
				 cell.setCellValue(clubHmpgNullChk(clubHmpgArray[11]));
				 cell.setCellStyle(cellStyle0);
				 
				 /** 게시물 정보 엑셀 설정 종료 **/
				 
				 /** 게시물 파일 정보 설정 시작 **/
				 Map clubMap = (Map)excelclubHmpgNttList.get(i);
				 if ( clubMap.get("fileChk") != null ) {
					 	int clubFileChk = Integer.parseInt(clubMap.get("fileChk").toString());
					 	if ( clubFileChk != 0 ) {
					 		
					 		try {
								 
								 // 동아리 정보 호출
								 Map<String, Object> fileMap = new HashMap();
								 fileMap.put("clubHmpgId", clubMap.get("clubHmpgId"));
								 fileMap.put("nttSn", clubMap.get("nttSn"));
								 fileMap.put("sysId", commonMap.get("sysId"));
								 List nttFileList = commonService.selectList("sch_cb_club.selectDownClubHmpgNttFileInfo", fileMap);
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
									 clubFileCopy(exfilePath, newfilePath);
								 }
								 
							 } catch (IOException | SQLException e) {
								 log.debug(" ClClubHmpgController[createClubHmpgNttWorkBook - selectDownClubHmpgNttInfo ] IOException | SQLException : " + e.getMessage());
							 }
					 		
					}
				 } 
			  /** 게시물 파일 정보 설정 종료 **/
			 }
		 }
		 return clubHmpgNttBook;
	 }
	 
	 /**
	  * 게시물 첨부파일 복사
	  * @param inFileName
	  * @param outFileName
	  * @throws IOException
	  */
	protected void clubFileCopy(String inFileName, String outFileName) throws IOException {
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
