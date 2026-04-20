package egovframework.nfu.co.cv.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CvChCntntsSchService")
public class CvChCntntsSchServiceImpl extends EgovAbstractServiceImpl implements CvChCntntsSchService {
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
    
    @Resource(name = "commonFileService")
	CommonFileService commonFileService;
    
    @Resource(name = "globalsProperties")
	private Properties globalsProperties;
    
    public String selectChBbsList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			 
    			//학급홈페이지 정보 호출
        		//Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
        		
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
    			//학급홈페이지 게시판 리스트 조회
    			Map bbsList  = commonService.selectPageList("sch_cv_clashmpg.selectChBbsList", commonMap.getMap(), 20, request);
    		    model.addAttribute("bbsList", bbsList);
    			
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectChBbsList");
		} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/bm/cvHmpgBbsList.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
    
public String selectChBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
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
    			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
    			paramMap.put("sysId", sysID);
    			paramMap.put("clasHmpgId", nvlClasHmpgId);
    	        //학급홈페이지 회원 여부 및 권한 체크
    			
    	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
                if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
                	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
                }
    			 //학급홈페이지 게시판 조회
        		 Map bbsInfo  = commonService.selectMap("sch_cv_clashmpg.selectChBbsInfo", commonMap.getMap());
        		 //학급홈페이지 게시판 권한 조회
        		 Map bbsAuthor = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", commonMap.getMap());
        	 	
         		 model.addAttribute("bbsInfo", bbsInfo);
         		 model.addAttribute("bbsAuthor", bbsAuthor);
         		 
         		//그룹 조회
         		commonMap.put("sysId", sysID);
 				List groupList = commonService.selectList("sch_gr_group.selectGrouplist", commonMap.getMap());
 				model.addAttribute("groupList",groupList);	
 				
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChBbsInfo");
    	} 
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/bm/cvHmpgBbsInfo.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }

	public String insertChBbsPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
	
		String tmplatId = "";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		try {
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"))  != null ) {
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"))  != null ) {
				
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
	             //기타 권한 조회
	             List authorList = commonService.selectList("sch_au_author.selectAuthorlist", commonMap.getMap());
	             model.addAttribute("authorList",authorList);
	    		 
	    		//그룹 조회
	      		commonMap.put("sysId", sysID);
				List groupList = commonService.selectList("sch_gr_group.selectGrouplist", commonMap.getMap());
				model.addAttribute("groupList",groupList);	
				
	            // 게시판 타입 조회 (공통코드 조회 )
				commonMap.put("cmmnCode", "bbsType");
	            List bbsTyList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", commonMap.getMap());
	            model.addAttribute("bbsTyList", bbsTyList);
	
				model.addAttribute("cvMap",commonMap.getMap());
				model.addAttribute("content", "nfu/sch/co/cv/bm/cvHmpgBbsInsert.jsp");
	
			} else {
				 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertChBbsPage");
		} 
		
		return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
	}
	
	public void insertChBbsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			HttpSession session = request.getSession();
			//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
				boolean chk = false; // 접근 권한 체크용 변수
				// 학급홈페이지 게시판 아이디 설정
				String newBbsId = (String)commonService.selectObject("sch_bm_bbs.selectSeqBbsId", null);
				
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
       	 	    	commonMap.put("resultAt", "N");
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
       	 	    
					// 신규 게시판 아이디 설정
					commonMap.put("bbsId", newBbsId);
					
					// 사용자 정보
					Map userMap = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
					Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
					//총관리자 이상시 해당 정보 수정
		        	if(userMap == null && SSmberInfo_apple !=null){
		        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
		        			userMap = SSmberInfo_apple;
		        		}
		            }
					
					
					if ( userMap == null ){
						commonMap.put("resultAt", "N");
						
					} else {
						// 시스템 아이디 설정
						String sysId = (String)commonMap.get("sysId");
						
						// 사용자 정보 설정
						commonMap.put("regId", userMap.get("mberId"));
						commonMap.put("regNm", userMap.get("mberNm"));
						commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
						
						// 게시판 생성
						commonService.insertQuery("sch_bm_bbs.insertBbsInfo", commonMap.getMap());
						
						// 학급홈페이지 게시판 등록
						commonService.insertQuery("sch_cv_clashmpg.insertChBbsInfo", commonMap.getMap());
						
						/** 게시판 권한설정 시작 **/
						String authorSn = (String) commonService.selectObject("sch_au_author.selectSeqAuthorSn", null);
						commonMap.put("authorSn", authorSn);
		                commonMap.put("authorNm", "[게시판] " + commonMap.get("bbsSj") + "(" + newBbsId + ") 관리자");
		                commonMap.put("manageAuthor", sysId + "=" + authorSn);
		                commonMap.put("updtAuthor", sysId + "=" + authorSn);
		                commonMap.put("deleteAuthor", sysId + "=" + authorSn);
		                commonMap.put("writAuthor", commonMap.getArrToStr("writAuthor"));
		                commonMap.put("readngAuthor", commonMap.getArrToStr("readngAuthor"));
		                commonMap.put("listAuthor", commonMap.getArrToStr("listAuthor"));
		                commonMap.put("answerAuthor", commonMap.getArrToStr("answerAuthor"));
		                commonMap.put("secretAuthor", commonMap.getArrToStr("secretAuthor"));
		                commonMap.put("prntngAuthor", commonMap.getArrToStr("prntngAuthor"));
						
						// 댓글 쓰기권한 부재시 버튼숨김 처리
						if(commonMap.get("answerButtonIndictAt") == null)
							commonMap.put("answerButtonIndictAt", "Y");
						
						// 쓰기권한 부재시 버튼숨김 처리
						if(commonMap.get("writButtonIndictAt") == null)
							commonMap.put("writButtonIndictAt", "Y");
						
		                // 공통게시판 권한 등록시 필수값 설정
						commonMap = AddonUtil.insertBbsAuthorDefaultValueSetting(commonMap);
		                
						//학급홈페이지 게시판 권한 입력
						commonService.insertQuery("sch_bm_bbs.insertBbsAuthor", commonMap.getMap());
						
						/** 게시판 권한설정 끝 **/
						commonMap.put("resultAt", "Y");
					}	
        		}
			} else {
				commonMap.put("resultAt", "N");
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertChBbsInfo");
		}
		
		PrintWriter out = null;
  		Gson gson = new Gson();
  		String json = gson.toJson(commonMap.getMap());
  		
  		try {
  			response.setCharacterEncoding("utf-8");
  			out = response.getWriter();
  			out.print(json);
  		} catch (IOException e) {
  			CommonLog.debug(e, this.getClass(), "insertChBbsInfo");
  		} finally {
  			if ( out != null ) {
	             out.flush();
			     out.close();
			}
  		}
  		return;
  		
	}
	
	public String updateChBbsPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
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
    			 //학급홈페이지 게시판 조회
        		 Map bbsInfo  = commonService.selectMap("sch_cv_clashmpg.selectChBbsInfo", commonMap.getMap());
        		 model.addAttribute("bbsInfo", bbsInfo);
        		 
        		 //학급홈페이지 게시판 권한 조회
        		 Map bbsAuthor = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", commonMap.getMap());
         		 model.addAttribute("bbsAuthor", bbsAuthor);
         		 
                 // 게시판 타입 조회 (공통코드 조회 )
 				 commonMap.put("cmmnCode", "bbsType");
                 List bbsTyList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", commonMap.getMap());
                 model.addAttribute("bbsTyList", bbsTyList);
                 
                 
         		//그룹 조회
          		commonMap.put("sysId", sysID);
  				List groupList = commonService.selectList("sch_gr_group.selectGrouplist", commonMap.getMap());
  				model.addAttribute("groupList",groupList);	
  				

    		} else {
    		    return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChBbsPage");
    	} 
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/bm/cvHmpgBbsUpdate.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
	
	public void updateBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			boolean chk = false; // 접근 권한 체크용 변수
			//학급홈페이지 아이디 검증 및 입력
   	 	    String nvlClasHmpgId2 = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
   	 	    if(!nvlClasHmpgId2.equals("")){
   	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId2);
   	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId2);
   	 	    }else {
   	 	    	commonMap.put("resultAt", "N");
   	 	    	chk = true;
            }
        	CommonMap paramMap = new CommonMap();
			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId2);
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
            	commonMap.put("resultAt", "N");
            	chk = true; ; // 담임 or 관리자가 아닐경우
            }
            if(!chk) {
	    	  //관리자페이지
	    	  if (sysID.equals("help")) {
	    	  	
	           	     // 게시판 정보 수정
		  			 commonService.updateQuery("sch_bm_bbs.updateBbsInfo", commonMap.getMap());
		  			
		  			 // 학급홈페이지 게시판 권한 설정
		  			 commonMap.put("writAuthor", commonMap.getArrToStr("writAuthor"));
		  			 commonMap.put("readngAuthor", commonMap.getArrToStr("readngAuthor"));
		  			 commonMap.put("answerAuthor", commonMap.getArrToStr("answerAuthor"));
		  			 commonMap.put("secretAuthor", commonMap.getArrToStr("secretAuthor"));
		  			 commonMap.put("prntngAuthor", commonMap.getArrToStr("prntngAuthor"));
		  			
		  			 // 학급홈페이지 게시판 권한 수정
		  			 commonService.updateQuery("sch_bm_bbs.updateBbsAuthor", commonMap.getMap());
		  			
		  			// ajax결과값 설정
		  			commonMap.put("resultAt", "Y");
		  			
	          //사용자 페이지
			  } else {
				
				//사용자 페이지 학급홈페이지 세션 체크
				HttpSession session = request.getSession();
			  	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
			  		
			  	     //학급홈페이지 아이디 검증 및 입력
		           	 String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
		           	 if(!nvlClasHmpgId.equals("")){
		           	     commonMap.put("clasHmpgId", nvlClasHmpgId);
		           	     request.setAttribute("clasHmpgId", nvlClasHmpgId);
		           	     
		           	     // 게시판 정보 수정
			  			 commonService.updateQuery("sch_bm_bbs.updateBbsInfo", commonMap.getMap());
			  			
			  			 // 학급홈페이지 게시판 정보 수정
			  			 commonService.updateQuery("sch_cv_clashmpg.updateChBbsInfo", commonMap.getMap());
			  			
			  			 // 학급홈페이지 게시판 권한 설정
			  			 commonMap.put("writAuthor", commonMap.getArrToStr("writAuthor"));
			  			 commonMap.put("readngAuthor", commonMap.getArrToStr("readngAuthor"));
			  			 commonMap.put("answerAuthor", commonMap.getArrToStr("answerAuthor"));
			  			 commonMap.put("secretAuthor", commonMap.getArrToStr("secretAuthor"));
			  			 commonMap.put("prntngAuthor", commonMap.getArrToStr("prntngAuthor"));
			  			
			  			 // 학급홈페이지 게시판 권한 수정
			  			 commonService.updateQuery("sch_bm_bbs.updateBbsAuthor", commonMap.getMap());
			  			
			  			// ajax결과값 설정
			  			commonMap.put("resultAt", "Y");
			  			
		           	 } else {
		           		 // ajax결과값 설정
					  	commonMap.put("resultAt", "N");
		           		 
		           	 }
			  		
			  	} else {
			  		// ajax결과값 설정
			  		commonMap.put("resultAt", "N");
			  	}
			  	
			 }
            }
			
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChBbsInfo");
    	} 
		
		PrintWriter out = null;
  		Gson gson = new Gson();
  		String json = gson.toJson(commonMap.getMap());
  		
  		try {
  			response.setCharacterEncoding("utf-8");
  			out = response.getWriter();
  			out.print(json);
  		} catch (IOException e) {
  			CommonLog.debug(e, this.getClass(), "updateChBbsInfo");
  		} finally {
  			if ( out != null ) {
	             out.flush();
			     out.close();
			}
  		}
  		return;
	}
	
	public void deleteBbsInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
			
			// 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        	//총관리자 이상시 해당 정보 수정
        	if(SSuserInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			SSuserInfo = SSmberInfo_apple;
        		}
            }
            if ( SSuserInfo == null ) {
            	//결과값 설정
            	commonMap.put("resultAt", "N");
            	
            } else {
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
				paramMap.put("clasMberId", SSuserInfo.get("mberId"));
				paramMap.put("sysId", sysID);
				paramMap.put("clasHmpgId", nvlClasHmpgId);
		        //학급홈페이지 회원 여부 및 권한 체크
				
		        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
	            if(!CommonAuth.hasChHmpgAuth(SSuserInfo, sysID, chAuthor)) {
	            	commonMap.put("resultAt", "N");
	            	chk = true; ; // 담임 or 관리자가 아닐경우
	            }
	            if(!chk) {
	            	Map histMap = new HashMap();
	                //게시판 정보 조회
	                Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", commonMap.getMap());
	                if ( bbsInfo == null ) {
	                    //결과값 설정
	                	commonMap.put("resultAt", "N");
	
	                } else {
	                	/** 게시판 이력 등록 시작 */
	                	histMap.putAll(bbsInfo);
	                    String histGroupSeq = (String)commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
	                    histMap.put("histGroupSeq", histGroupSeq);
	                    histMap.put("histUserId", SSuserInfo.get("mberId"));
	                    histMap.put("histUserNm", SSuserInfo.get("mberNm"));
	                    histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
	                    histMap.put("histTy", "D");
	                    commonService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
	                    /** 게시판 이력 등록 종료 */
	                    
	                    // 학급홈페이지 게시판 삭제
	                    commonService.deleteQuery("sch_cv_clashmpg.deleteChBbsInfo", commonMap.getMap());
	                    
	                    // 게시판 삭제
	                    commonService.updateQuery("sch_bm_bbs.deleteBbsInfo", commonMap.getMap());
	        			commonMap.put("resultAt", "Y");
	                }
	            }
            }
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteChBbsInfo");
		}
		
		PrintWriter out = null;
  		Gson gson = new Gson();
  		String json = gson.toJson(commonMap.getMap());
  		
  		try {
  			response.setCharacterEncoding("utf-8");
  			out = response.getWriter();
  			out.print(json);
  		} catch (IOException e) {
  			CommonLog.debug(e, this.getClass(), "deleteChBbsInfo");
  		} finally {
  			if ( out != null ) {
  		         out.flush();
	  			 out.close();
	  		}
  		}
  		return;
	}
	
	public String selectChIrInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		
		String tmplatId = "";
		HttpSession session = request.getSession();
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		//if (session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
		if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
			try {
    		//학급홈페이지 정보 호출
			commonMap.put("sysId", sysID);
     		//Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
			//Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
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
			paramMap.put("clasMberId", AddonUtil.nvlEmpty(""+userInfo.get("mberId")));
			paramMap.put("sysId", sysID);
			paramMap.put("clasHmpgId", nvlClasHmpgId);
	        //학급홈페이지 회원 여부 및 권한 체크
			
	        Map chAuthor = commonService.selectMap("sch_cv_clashmpg.selectChMberInfo", paramMap.getMap());
            if(!CommonAuth.hasChHmpgAuth(userInfo, sysID, chAuthor)) {
            	return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
            }
		     //급훈 태그 처리
		     String clasReprsnt = "";
		 	 if ( clasHmpgInfo.get("clasReprsnt") != null) {
		 		  clasReprsnt = clasHmpgInfo.get("clasReprsnt").toString();
		 		  clasReprsnt = WebFilterUtil.getSecReverseTxt(clasReprsnt);
		 		  model.addAttribute("clasReprsnt", clasReprsnt);
		 	 }
		 	
		 	 //학급소개 태그 처리
		 	 String clasIntrcn  = "";
		 	 if ( clasHmpgInfo.get("clasIntrcn") != null) {
		 		  clasIntrcn = clasHmpgInfo.get("clasIntrcn").toString();
		 		  clasIntrcn = WebFilterUtil.getSecReverseTxt(clasIntrcn);
		 		  model.addAttribute("clasIntrcn", clasIntrcn);
		 	 }
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[selectChIrInfo] " + e.getClass().getName() + " " + e.getMessage());
			}
		} else {
		    return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
		}
		
	
		model.addAttribute("cvMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/co/cv/cvHmpgCntnts.jsp");
		return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
	}
	
	public String selectChIrView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	//학급홈페이지 템플릿 아이디 설정
    	String tmplatId = "";
		HttpSession session = request.getSession();
		//회원 정보 획득
	    Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	    Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    	//총관리자 이상시 해당 정보 수정
    	if(mberInfo == null && SSmberInfo_apple !=null){
    		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
    			mberInfo = SSmberInfo_apple;
    		}
        }
	    
    	if ( mberInfo == null && commonMap.get("clasAccesAt").equals("N") ) {
	    	  return CommonUtil.alertException(response, "로그인 정보가 없습니다\n 로그인을 해주세요.");
	    } else {
	    	
	    	//if (session.getAttribute(session.getId() + "_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null) {
	    	if (session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null) {

				// 학급홈페이지 정보 조회
				//Map clasHmpgInfo = (Map) session.getAttribute(session.getId() + "_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
	    		Map clasHmpgInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
				
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }
       	 	    
				// 학급홈페이지 템플릿 아이디 설정
				tmplatId = clasHmpgInfo.get("clasTmplatId").toString();

				// 학급홈페이지 정보 전달
				model.addAttribute("chInfo", clasHmpgInfo);

				// 급훈 태그 처리
				String clasReprsnt = "";
				if (clasHmpgInfo.get("clasReprsnt") != null) {
					clasReprsnt = clasHmpgInfo.get("clasReprsnt").toString();
					clasReprsnt = WebFilterUtil.getSecReverseTxt(clasReprsnt);
					model.addAttribute("clasReprsnt", clasReprsnt);
				}

				// 학급소개 태그 처리
				String clasIntrcn = "";
				if (clasHmpgInfo.get("clasIntrcn") != null) {
					clasIntrcn = clasHmpgInfo.get("clasIntrcn").toString();
					clasIntrcn = WebFilterUtil.getSecReverseTxt(clasIntrcn);
					model.addAttribute("clasIntrcn", clasIntrcn);
				}

			} else {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
	    	
	    }
	    
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgCntntsView.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
	
	public void updateChIrInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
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
       	 	    
	    			 //급훈 태그 처리
	    		     String clasReprsnt = "";
	    		 	 if ( commonMap.get("clasReprsnt") != null) {
	    		 		 clasReprsnt = commonMap.get("clasReprsnt").toString();
	    		 		 clasReprsnt = WebFilterUtil.getSecReverseTxt(clasReprsnt);
	    		 		 model.addAttribute("clasReprsnt", clasReprsnt);
	    		 	 } 
	    		 	
	    		 	 //학급소개 태그 처리
	    		 	 String clasIntrcn  = "";
	    		 	 if ( commonMap.get("clasIntrcn") != null) {
	    		 		 clasIntrcn = commonMap.get("clasIntrcn").toString();
	    		 		clasIntrcn = WebFilterUtil.getSecReverseTxt(clasIntrcn);
	    		 		  model.addAttribute("clasIntrcn", clasIntrcn);
	    		 	 }
	    		 	
	    		 	 // 학급홈페이지 급훈/학급소개 수정
	            	 ret += commonService.updateQuery("sch_cv_clashmpg.updateChIrInfo", commonMap.getMap());
	            }

    		} else {
    			ret = 0;
    		}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChIrInfo");
		}	
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(ret);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChIrInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
	
	public String selectChSchdulInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			 //학급홈페이지 정보 호출
    			 //Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			 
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
    			//학급홈페이지 시간표  조회
        		commonMap.put("sysId", sysID);
    			List chSchdulList  = commonService.selectList("sch_cv_clashmpg.selectChSchdulList", commonMap.getMap());
    		    model.addAttribute("chSchdulList", chSchdulList);

    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "CvChCntntsController");
		} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgSchdul.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
	
	public String selectChSchdulView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		HttpSession session = request.getSession();
    		//회원 정보 획득
    	    Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	    Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        	//총관리자 이상시 해당 정보 수정
        	if(mberInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			mberInfo = SSmberInfo_apple;
        		}
            }
        	
    	    if ( mberInfo == null && commonMap.get("clasAccesAt").equals("N") ) {
    	    		return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    	    		
    	    } else {
    	    	
    	    	//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    	    	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    	    		
    	    		//학급홈페이지 정보 조회
	    			//Map clasHmpgInfo = (Map) session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    	    		Map clasHmpgInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
	    			
        			//학급홈페이지 아이디 검증 및 입력
           	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
           	 	    if(!nvlClasHmpgId.equals("")){
           	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
           	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
           	 	    }
           	 	    
		    		 /** 학급홈페이지 회원 체크 시작 */
	    			 String authResult = ""; //권한 체크 결과 값
		    		 if(!CommonAuth.hasHomeAdminAuth(mberInfo, sysID) ) {
		    			 	
						// 학급홈페이지 회원 세션 정보
						//Map SSchMberInfo = (Map) session.getAttribute(session.getId() + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
		    			 Map SSchMberInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
						if (SSchMberInfo == null) {
							authResult = "false";

						} else {
							// 학급홈페이지 회원 여부 체크
							if (SSchMberInfo.get("clasConfmAt") == null) {
								authResult = "false";

							} else {
								// 회원 승인 여부
								String clasConfmAt = (String) SSchMberInfo.get("clasConfmAt");
								if (clasConfmAt.equals("N")) {
									authResult = "wait";
									
								} else {
									authResult = "success";	
								}
							}
						}
							
		    		 } else {
		    			 authResult = "success";
		    		 }
		    		 
		    		 /*//학급홈페이지 회원 x
		    		 if ( authResult.equals("false") ) {
							return CommonUtil.alertException(response, "학급홈페이지 회원이 아닙니다.\n 학급홈페이지 가입신청을 먼저해주세요.");
							
					 //학급홈페이지 회원 승인대기
		    		 } else if ( authResult.equals("N") ){
		    			 return CommonUtil.alertException(response, "학급홈페이지 회원 승인 대기중입니다.\n 회원 승인 완료 후, 이용가능합니다.");
		    		
		    		 //학급홈페이지 회원 o
		    		 } else {*/
		    			//학급홈페이지 템플릿 아이디 설정
						tmplatId = commonMap.get("clasTmplatId").toString();

						// 학급홈페이지 시간표 조회
						commonMap.put("sysId", sysID);
						List clasSchdulList = commonService.selectList("sch_cv_clashmpg.selectChSchdulList", commonMap.getMap());
						model.addAttribute("clasSchdulList", clasSchdulList);
		    			 
//		    		 }
		    		 /** 학급홈페이지 회원 체크 종료 */
        			
        		} else {
        			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        		}
    	    	
    	    }
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "CvChCntntsController");
    	} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgSchdulView.jsp");
    	
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
	
	public void insertChSchdulInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
		int insertCnt = 0;
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		try {
				HttpSession session = request.getSession();
				//if 	( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
				if 	( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
					boolean chk = false; // 접근 권한 체크용 변수
	    			//학급홈페이지 아이디 검증 및 입력
	       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
	       	 	    if(!nvlClasHmpgId.equals("")){
	       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
	       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
	       	 	    }else {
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
		            if(!chk) { // chk가 false일 때만 정상 로직 실행
						 //학급홈페이지 시간표 등록
				    	 String scCnt [] = commonMap.get("scCnt").toString().split(":");
					     for ( int sc = 0 ; sc < scCnt.length ; sc++){
					    	
						    	HashMap insertMap = new HashMap();
						    	insertMap.put("clasHmpgId",     commonMap.get("clasHmpgId"));
						    	insertMap.put("clasSchdulPd",   commonMap.get("clasSchdulPd/"+scCnt[sc]));
						    	insertMap.put("clasMonSchdul",  commonMap.get("clasMonSchdul/"+scCnt[sc]));
						    	insertMap.put("clasTuesSchdul", commonMap.get("clasTuesSchdul/"+scCnt[sc]));
						    	insertMap.put("clasWedSchdul",  commonMap.get("clasWedSchdul/"+scCnt[sc]));
						    	insertMap.put("clasThurSchdul", commonMap.get("clasThurSchdul/"+scCnt[sc]));
						    	insertMap.put("clasFriSchdul",  commonMap.get("clasFriSchdul/"+scCnt[sc]));
						    	insertMap.put("clasSatSchdul",  commonMap.get("clasSatSchdul/"+scCnt[sc]));
						    	insertMap.put("clasSunSchdul",  commonMap.get("clasSunSchdul/"+scCnt[sc]));
						    	insertMap.put("clasBeginTime",  commonMap.get("clasBeginTime/"+scCnt[sc]));
						    	insertMap.put("clasBeginMnt",   commonMap.get("clasBeginMnt/"+scCnt[sc]));
						    	insertMap.put("clasEndTime",    commonMap.get("clasEndTime/"+scCnt[sc]));
						    	insertMap.put("clasEndMnt",     commonMap.get("clasEndMnt/"+scCnt[sc]));
						    	insertCnt += commonService.insertQuery("sch_cv_clashmpg.insertChSchdulInfo", insertMap);
					    }
		            }

				} else {
					insertCnt = 0;
				}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertChSchdulInfo");
		}	
		
		PrintWriter out = null;
  		Gson gson = new Gson();
  		String json = gson.toJson(insertCnt);
  		
  		try {
  			response.setCharacterEncoding("utf-8");
  			out = response.getWriter();
  			out.print(json);
  		} catch (IOException e) {
  			CommonLog.debug(e, this.getClass(), "insertChSchdulInfo");
  		} finally {
  			if ( out != null ) {
	             out.flush();
			     out.close();
			}
  		}
  		return;
    }
	
	public void updateChSchdulInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	int ret = 0;
    	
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
	            if(!chk) { // chk가 false일 때만 정상 로직 실행
	       	 	    int cnt = Integer.parseInt(commonMap.get("chCnt").toString());
	       	 	
	       	 	    for(int i = 0; i<cnt; i++){
	       	 	    	Map updateMap = new HashMap<>();
	       	 	    	updateMap.put("clasSchdulSn", commonMap.get("clasSchdulSn"+i));
	       	 	    	updateMap.put("clasMonSchdul", commonMap.get("clasMonSchdul"+i));
	       	 	    	updateMap.put("clasTuesSchdul", commonMap.get("clasTuesSchdul"+i));
	       	 	    	updateMap.put("clasWedSchdul", commonMap.get("clasWedSchdul"+i));
	       	 	    	updateMap.put("clasThurSchdul", commonMap.get("clasThurSchdul"+i));
	       	 	    	updateMap.put("clasFriSchdul", commonMap.get("clasFriSchdul"+i));
	       	 	    	updateMap.put("clasSatSchdul", commonMap.get("clasSatSchdul"+i));
	       	 	    	updateMap.put("clasSunSchdul", commonMap.get("clasSunSchdul"+i));
	       	 	    	updateMap.put("clasBeginTime", commonMap.get("clasBeginTime"+i));
	       	 	    	updateMap.put("clasBeginMnt", commonMap.get("clasBeginMnt"+i));
	       	 	    	updateMap.put("clasEndTime", commonMap.get("clasEndTime"+i));
	       	 	    	updateMap.put("clasEndMnt", commonMap.get("clasEndMnt"+i));
	       	 	    	updateMap.put("clasSchdulPd", commonMap.get("clasSchdulPd"+i));
	       	 	    	ret += commonService.updateQuery("sch_cv_clashmpg.updateChSchdulInfo", updateMap);
	       	 	    }
	    			// 학급홈페이지 시간표 수정
	            }

    		} else {
    			ret = 0;
    		}
    		
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChSchdulInfo");
		}
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(ret);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChSchdulInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
	
	public void deleteChSchdulInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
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
	            if(!chk) { // chk가 false일 때만 정상 로직 실행
	    			// 학급홈페이지 시간표삭제
	        		ret += commonService.deleteQuery("sch_cv_clashmpg.deleteChSchdulInfo", commonMap.getMap());
	            }

    		} else {
    			ret = 0;
    		}
    			

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteChSchdulInfo");
		}	
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(ret);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "deleteChSchdulInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
	
	public String selectChVoteInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, 
    		CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			
    			 //학급홈페이지 정보 호출
    			 //Map clasHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			Map clasHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId"));
    			 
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
    			//학급홈페이지 투표 조회
         		commonMap.put("sysId", commonMap.get("clasHmpgId"));
    			Map chVoteInfo  = commonService.selectMap("sch_vm_vote.selectVoteList", commonMap.getMap());
    		    model.addAttribute("chVoteInfo", chVoteInfo);
    		    
    		    if (chVoteInfo != null ) {
    		    	commonMap.put("voteNm", chVoteInfo.get("voteSn"));
    		    	
    		    	// 투표수 조회
    		    	Map votePrtcpnt = commonService.selectMap("sch_vm_vote.votePrtcpnt", commonMap.getMap());
    		    	model.addAttribute("votePrtcpnt", votePrtcpnt);
    		    	
    		    	//투표항목 조회
    		    	List voteIteminfo = commonService.selectList("sch_vm_vote.viewVoteItemInfo", commonMap.getMap());
    		    	model.addAttribute("voteIteminfo", voteIteminfo);   
    		    	
    		    	HashMap voteCountMap = new HashMap();
    		    	voteCountMap.put("voteNm", commonMap.get("voteNm"));
    		    	
    		    	int total = 0;//투표 전체수
    		    	
    		    	for (int i = 1; i <= voteIteminfo.size(); i++) {
    		    		
    		    		voteCountMap.put("item", ""+i);
    		    		Map chk = commonService.selectMap("voteCount", voteCountMap);
    		    		voteCountMap.put(i+"count", chk.get("cnt"));
    		    		total += Integer.parseInt(chk.get("cnt").toString());
    		    		
    		    	}
    		    	
    		    	voteCountMap.put("total", total);
    		    	model.addAttribute("voteCountMap",voteCountMap);
					
				}
    			
    			

    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "CvChCntntsController");
		} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgVote.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
	
	public void updateChVote(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	int ret = 0;
    	
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			boolean chk = false; // 접근 권한 체크용 변수
    			commonMap.put("sysId", commonMap.get("clasHmpgId"));
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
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
	    			Map chVoteInfo  = commonService.selectMap("sch_vm_vote.selectVoteList", commonMap.getMap());
	    			String newSn = (String)commonService.selectObject("sch_vm_vote.selectSeqVoteSn", null);
	    			if (chVoteInfo != null ) {
	    				// 학급홈페이지 투표 수정
	    				commonMap.put("voteNm", chVoteInfo.get("voteSn"));
	    				//투표이력삭제
	    				ret += commonService.deleteQuery("sch_vm_vote.deleteVoteHist", commonMap.getMap());
	    				//투표항목삭제
	    				ret += commonService.deleteQuery("sch_vm_vote.deleteVoteItem", commonMap.getMap());
	    				
	    				ret += commonService.updateQuery("sch_vm_vote.updateVote", commonMap.getMap());
	    				
					} else {
						commonMap.put("voteSn", newSn);
						// 학급홈페이지 투표 등록
	    				ret += commonService.insertQuery("sch_vm_vote.insertVote", commonMap.getMap());
	    				
					}
	    			
	    			int voteTbCnt = Integer.parseInt(commonMap.get("voteTbCnt").toString());
	    			for (int i = 0; i < voteTbCnt; i++) {
	    				HashMap voteMap = new HashMap();
	    				voteMap.put("itemNo", i+1);
	    				if (chVoteInfo != null ) {
	    					voteMap.put("voteNm", chVoteInfo.get("voteSn"));
	    				}else{
	    					if(newSn != null){
	    						voteMap.put("voteSn", newSn);
	    					}
	    				}
	    				
	    				voteMap.put("qesItm", commonMap.get("itemNm/" + i));
	    				ret = commonService.insertQuery("sch_vm_vote.insertVoteItem", voteMap);
	    			}
        		}

    		} else {
    			ret = 0;
    		}
    		 
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChVote");
		}
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(ret);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChVote");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
	
	public void deleteChVote(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	int ret = 0;
    	
    	try {
    		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		HttpSession session = request.getSession();
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    			boolean chk = false; // 접근 권한 체크용 변수
    			//학급홈페이지 아이디 검증 및 입력
       	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
       	 	    if(!nvlClasHmpgId.equals("")){
       	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
       	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
       	 	    }else {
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
	    			// 투표항목삭제
					ret += commonService.deleteQuery("sch_vm_vote.deleteVoteItem", commonMap.getMap());
					// 투표이력삭제
	    			ret += commonService.deleteQuery("sch_vm_vote.deleteVoteHist", commonMap.getMap());
	    			// 투표삭제
	    			ret += commonService.deleteQuery("sch_vm_vote.deleteVote", commonMap.getMap());
        		} 
    		} else {
    			ret = 0;
    		}
    		 
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteChVote");
		}
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(ret);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "deleteChVote");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
    	}
    	return;
    }
	
	public void voteCompt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	int chk = 0;
    	HttpSession session = request.getSession();
    	
    	try {
    		
    		//사용자 정보 호출
			Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        	//총관리자 이상시 해당 정보 수정
        	if(userInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			userInfo = SSmberInfo_apple;
        		}
            }
			
			//투표대상인지 조회
			if(userInfo != null) {
				
				/** 학급홈페이지 회원 체크 시작 */
				String authResult = ""; //권한 체크 결과 값
	    		 if(!CommonAuth.hasHomeAdminAuth(userInfo, sysID) ) {
	    			 	
					// 학급홈페이지 회원 세션 정보
					//Map SSchMberInfo = (Map) session.getAttribute(session.getId() + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
	    			Map SSchMberInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
					if (SSchMberInfo == null) {
						authResult = "false";

					} else {
						// 학급홈페이지 회원 여부 체크
						if (SSchMberInfo.get("clasConfmAt") == null) {
							authResult = "false";

						} else {
							// 회원 승인 여부
							String clasConfmAt = (String) SSchMberInfo.get("clasConfmAt");
							if (clasConfmAt.equals("N")) {
								authResult = "N";
								
							} else {
								authResult = "success";	
							}
						}
					}
						
	    		 } else {
	    			 authResult = "success";
	    		 }
	    		 
	    		//학급홈페이지 회원 x
	    		 if ( authResult.equals("false") ) {
	    			  //투표대상 아님
	    			  chk = 3;
						
				 //학급홈페이지 회원 승인대기
	    		 } else if ( authResult.equals("N") ){
	    			//투표대상 아님
	    			chk = 3;
	    		
	    		 //학급홈페이지 회원 o
	    		 } else {
	    			 
					/** 투표 시작 */
					commonMap.put("userId", userInfo.get("mberId"));
					commonMap.put("userIp", CommonUtil.getPublicIpByUser(request));

					// 투표여부 조회
					Map comfirm = commonService.selectMap("sch_vm_vote.comfirm", commonMap.getMap());
					if ( comfirm == null ) {
							chk = 4;
						
					} else {
						
						int cnt = Integer.parseInt(comfirm.get("cnt").toString());	
						// 투표안함
						if (cnt == 0) {
							// 투표
							chk = commonService.insertQuery("sch_vm_vote.voteCompt", commonMap.getMap());

						} else {
							// 이미 투표 한 경우
							chk = 2;
						}
					}
					/** 투표 종료 */
	    			 
	    		 }
	    		 /** 학급홈페이지 회원 체크 종료 */
				
			} else { 
				//투표대상 아님
				chk = 3;
			}
			
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChVote");
    	}
    	
    	PrintWriter out = null;
    	Gson gson = new Gson();
    	String json = gson.toJson(chk);
    	
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChVote");
    	} finally {
    		if ( out != null ) {
    			out.flush();
    			out.close();
    		}
    	}
    	return;
    }
	
	public String selectChVoteView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		HttpSession session = request.getSession();
    		//회원 정보 획득
    	    Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	    Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        	//총관리자 이상시 해당 정보 수정
        	if(mberInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			mberInfo = SSmberInfo_apple;
        		}
            }
    	    if ( mberInfo == null ) {
    	    		return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    	    		
    	    } else {
    	    	
    	    	//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    	    	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
					
        			//학급홈페이지 아이디 검증 및 입력
           	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
           	 	    if(!nvlClasHmpgId.equals("")){
           	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
           	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
           	 	    }
           	 	    
					/** 학급홈페이지 회원 체크 시작 */
	    			 String authResult = ""; //권한 체크 결과 값
		    		 if(!CommonAuth.hasHomeAdminAuth(mberInfo, sysID) ) {
		    			 	
						// 학급홈페이지 회원 세션 정보
						//Map SSchMberInfo = (Map) session.getAttribute(session.getId() + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
		    			Map SSchMberInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
						if (SSchMberInfo == null) {
							authResult = "false";

						} else {
							// 학급홈페이지 회원 여부 체크
							if (SSchMberInfo.get("clasConfmAt") == null) {
								authResult = "false";

							} else {
								// 회원 승인 여부
								String clasConfmAt = (String) SSchMberInfo.get("clasConfmAt");
								if (clasConfmAt.equals("N")) {
									authResult = "wait";
									
								} else {
									authResult = "success";	
								}
							}
						}
							
		    		 } else {
		    			 authResult = "success";
		    		 }
		    		 
		    		 //학급홈페이지 회원 x
		    		 if ( authResult.equals("false") ) {
							return CommonUtil.alertException(response, "학급홈페이지 회원이 아닙니다.\n 학급홈페이지 가입신청을 먼저해주세요.");
							
					 //학급홈페이지 회원 승인대기
		    		 } else if ( authResult.equals("N") ){
		    			 return CommonUtil.alertException(response, "학급홈페이지 회원 승인 대기중입니다.\n 회원 승인 완료 후, 이용가능합니다.");
		    		
		    		 //학급홈페이지 회원 o
		    		 } else {
		    			 
		    			/** 투표 조회 시작 */
		    			 Map clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClasHmpgInfo", commonMap.getMap());
		    			 if (clasHmpgInfo != null){
		    				 // 학급홈페이지 템플릿 아이디 설정
		    				 	tmplatId=(String) clasHmpgInfo.get("clasTmplatId");
		    			 }
						// 학급홈페이지 투표 조회
						commonMap.put("sysId", commonMap.get("clasHmpgId"));
						Map chVoteInfo = commonService.selectMap("sch_vm_vote.selectVoteList", commonMap.getMap());
						model.addAttribute("chVoteInfo", chVoteInfo);

						if (chVoteInfo != null) {
							commonMap.put("voteNm", chVoteInfo.get("voteSn"));

							// 투표수 조회
							Map votePrtcpnt = commonService.selectMap("sch_vm_vote.votePrtcpnt", commonMap.getMap());
							model.addAttribute("votePrtcpnt", votePrtcpnt);

							// 투표항목 조회
							List voteIteminfo = commonService.selectList("sch_vm_vote.viewVoteItemInfo",
									commonMap.getMap());
							model.addAttribute("voteIteminfo", voteIteminfo);

							HashMap voteCountMap = new HashMap();
							voteCountMap.put("voteNm", commonMap.get("voteNm"));

							int total = 0;// 투표 전체수

							for (int i = 1; i <= voteIteminfo.size(); i++) {

								voteCountMap.put("item", "" + i);
								Map chk = commonService.selectMap("voteCount", voteCountMap);
								voteCountMap.put(i + "count", chk.get("cnt"));
								total += Integer.parseInt(chk.get("cnt").toString());

							}

							voteCountMap.put("total", total);
							model.addAttribute("voteCountMap", voteCountMap);

						} else {
							return CommonUtil.alertException(response, "등록된 투표가 없습니다.");		
						}
						/** 투표 조회 종 */
		    			 
		    		 }
		    		 /** 학급홈페이지 회원 체크 종료 */
		    		 
        		} else {
        			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        		}
    	    	
    	    }
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "CvChCntntsController");
    	} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgVoteView.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
	
	public String selectChVoteInsert( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		HttpSession session = request.getSession();
    		//회원 정보 획득
    	    Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	    Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        	//총관리자 이상시 해당 정보 수정
        	if(mberInfo == null && SSmberInfo_apple !=null){
        		if(CommonAuth.hasCombineAuth(SSmberInfo_apple)){
        			mberInfo = SSmberInfo_apple;
        		}
            }
    	    if ( mberInfo == null ) {
    	    		return CommonUtil.alertException(response, "로그인 정보가 없습니다.\n로그인을 해주세요.");
    	    		
    	    } else {
    	    	
    	    	//if ( session.getAttribute(session.getId()+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
    	    	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclasHmpgInfo_"+commonMap.get("clasHmpgId")) != null ) {
					
        			//학급홈페이지 아이디 검증 및 입력
           	 	    String nvlClasHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clasHmpgId"));
           	 	    if(!nvlClasHmpgId.equals("")){
           	 	    	commonMap.put("clasHmpgId", nvlClasHmpgId);
           	 	    	request.setAttribute("clasHmpgId", nvlClasHmpgId);
           	 	    }
           	 	    
					/** 학급홈페이지 회원 체크 시작 */
	    			 String authResult = ""; //권한 체크 결과 값
		    		 if(!CommonAuth.hasHomeAdminAuth(mberInfo, sysID) ) {
		    			 	
						// 학급홈페이지 회원 세션 정보
						//Map SSchMberInfo = (Map) session.getAttribute(session.getId() + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
		    			Map SSchMberInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_"+commonMap.get("clasHmpgId"));
						if (SSchMberInfo == null) {
							authResult = "false";

						} else {
							// 학급홈페이지 회원 여부 체크
							if (SSchMberInfo.get("clasConfmAt") == null) {
								authResult = "false";

							} else {
								// 회원 승인 여부
								String clasConfmAt = (String) SSchMberInfo.get("clasConfmAt");
								if (clasConfmAt.equals("N")) {
									authResult = "wait";
									
								} else {
									authResult = "success";	
								}
							}
						}
							
		    		 } else {
		    			 authResult = "success";
		    		 }
		    		 
		    		 //학급홈페이지 회원 x
		    		 if ( authResult.equals("false") ) {
							return CommonUtil.alertException(response, "학급홈페이지 회원이 아닙니다.\n 학급홈페이지 가입신청을 먼저해주세요.");
							
					 //학급홈페이지 회원 승인대기
		    		 } else if ( authResult.equals("N") ){
		    			 return CommonUtil.alertException(response, "학급홈페이지 회원 승인 대기중입니다.\n 회원 승인 완료 후, 이용가능합니다.");
		    		
		    		 //학급홈페이지 회원 o
		    		 } else {
		    			 
		    			/** 투표 조회 시작 */
		    			 
		    			 /** 투표 조회 시작 */
		    			 Map clasHmpgInfo = commonService.selectMap("sch_cl_clas.selectClasHmpgInfo", commonMap.getMap());
		    			 if (clasHmpgInfo != null){
		    				 // 학급홈페이지 템플릿 아이디 설정
		    				 	tmplatId=(String) clasHmpgInfo.get("clasTmplatId");
		    			 }

						// 학급홈페이지 투표 조회
						commonMap.put("sysId", commonMap.get("clasHmpgId"));
						Map chVoteInfo = commonService.selectMap("sch_vm_vote.selectVoteList", commonMap.getMap());
						model.addAttribute("chVoteInfo", chVoteInfo);

						if (chVoteInfo != null) {
							commonMap.put("voteNm", chVoteInfo.get("voteSn"));

							// 투표수 조회
							Map votePrtcpnt = commonService.selectMap("sch_vm_vote.votePrtcpnt", commonMap.getMap());
							model.addAttribute("votePrtcpnt", votePrtcpnt);

							// 투표항목 조회
							List voteIteminfo = commonService.selectList("sch_vm_vote.viewVoteItemInfo",
									commonMap.getMap());
							model.addAttribute("voteIteminfo", voteIteminfo);

							HashMap voteCountMap = new HashMap();
							voteCountMap.put("voteNm", commonMap.get("voteNm"));

							int total = 0;// 투표 전체수

							for (int i = 1; i <= voteIteminfo.size(); i++) {

								voteCountMap.put("item", "" + i);
								Map chk = commonService.selectMap("voteCount", voteCountMap);
								voteCountMap.put(i + "count", chk.get("cnt"));
								total += Integer.parseInt(chk.get("cnt").toString());

							}

							voteCountMap.put("total", total);
							model.addAttribute("voteCountMap", voteCountMap);

						} else {
							return CommonUtil.alertException(response, "등록된 투표가 없습니다.");		
						}
						/** 투표 조회 종 */
		    			 
		    		 }
		    		 /** 학급홈페이지 회원 체크 종료 */
		    		 
        		} else {
        			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
        		}
    	    	
    	    }
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "CvChCntntsController");
    	} 
    	
    	model.addAttribute("cvMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cv/cvHmpgVoteInsert.jsp");
    	return "nfu/sch/co/cv/tmplat/"+tmplatId+"/subLayout";
    }
}
