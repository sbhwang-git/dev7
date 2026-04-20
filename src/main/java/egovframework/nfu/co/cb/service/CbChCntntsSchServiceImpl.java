package egovframework.nfu.co.cb.service;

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
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CbChCntntsSchService")
public class CbChCntntsSchServiceImpl extends EgovAbstractServiceImpl implements CbChCntntsSchService {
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
    		
    		HttpSession session = request.getSession();
    		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
    			//동아리 정보 호출
    			Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
        		
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
        		// 템플릿 아이디 체크
        		if ( clubHmpgInfo.get("clubTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        		} else {
        			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
        		}
        		
    			//동아리 게시판 리스트 조회
    			Map bbsList  = commonService.selectPageList("sch_cb_clubHmpg.selectChBbsList", commonMap.getMap(), 20, request);
    		    model.addAttribute("bbsList", bbsList);
    			}else{
    		    	return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		    }
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		}
    		
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectChBbsList");
		} 
    	
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/bm/cbHmpgBbsList.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public String selectChBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		
    		HttpSession session = request.getSession();
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
    				
    			
    			//동아리 정보 호출
       	 	    //Map clubHmpgInfo = (Map)session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
    			Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
       	 	    commonMap.putAll(clubHmpgInfo);
       	 	    
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
        		// 템플릿 아이디 체크
         		if ( clubHmpgInfo.get("clubTmplatId") == null) {
         				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
         		} else {
         			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
         		}
    			 
    			 //동아리 게시판 조회
        		 Map bbsInfo  = commonService.selectMap("sch_cb_clubHmpg.selectChBbsInfo", commonMap.getMap());
        		 //동아리 게시판 권한 조회
        		 Map bbsAuthor = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", commonMap.getMap());
        	 	
         		 model.addAttribute("bbsInfo", bbsInfo);
         		 model.addAttribute("bbsAuthor", bbsAuthor);
         		 
         		//그룹 조회
         		commonMap.put("sysId", sysID);
 				List groupList = commonService.selectList("sch_gr_group.selectGrouplist", commonMap.getMap());
 				model.addAttribute("groupList",groupList);	
    			}else{
    				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    			}
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChBbsInfo");
    	} 
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/bm/cbHmpgBbsInfo.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public String insertChBbsPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		String tmplatId = "";
		try {
			HttpSession session = request.getSession();
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"))  != null ) {
				Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
				Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
				if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
					
				
				
				 //동아리 정보 호출
				 Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
	    	 	 commonMap.putAll(clubHmpgInfo);
	    	 	 
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
	    	 	 // 템플릿 아이디 체크
	    		 if ( clubHmpgInfo.get("clubTmplatId") == null) {
	    				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
	    		 } else {
	    			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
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

				model.addAttribute("cbMap",commonMap.getMap());
				model.addAttribute("content", "nfu/sch/co/cb/bm/cbHmpgBbsInsert.jsp");
				}else{
					return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
				}
			} else {
				 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
			}
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "insertChBbsPage");
    	} 
		
		return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
	}
    
    public void insertChBbsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
			
			HttpSession session = request.getSession();
			if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
				
				// 동아리 게시판 아이디 설정
				String newBbsId = (String)commonService.selectObject("sch_bm_bbs.selectSeqBbsId", null);
				
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
				// 신규 게시판 아이디 설정
				commonMap.put("bbsId", newBbsId);
				
				// 사용자 정보
				Map userMap = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
				Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
				
				if ( userMap == null && SSmberInfo_apple == null){
					commonMap.put("resultAt", "N");
					
				} else {
					if(userMap == null){
						userMap = SSmberInfo_apple;
					}
					// 시스템 아이디 설정
					String sysId = (String)commonMap.get("sysId");
					
					// 사용자 정보 설정
					commonMap.put("regId", userMap.get("mberId"));
					commonMap.put("regNm", userMap.get("mberNm"));
					commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
					
					// 게시판 생성
					commonService.insertQuery("sch_bm_bbs.insertBbsInfo", commonMap.getMap());
					
					// 동아리 게시판 등록
					commonService.insertQuery("sch_cb_clubHmpg.insertChBbsInfo", commonMap.getMap());
					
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
	                
					//동아리 게시판 권한 입력
					commonService.insertQuery("sch_bm_bbs.insertBbsAuthor", commonMap.getMap());
					
					/** 게시판 권한설정 끝 **/
					commonMap.put("resultAt", "Y");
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
    		
    		HttpSession session = request.getSession();
    		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
    				
    			
    			//동아리 정보 호출
    			Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
        		commonMap.putAll(clubHmpgInfo);
        		
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
        		// 템플릿 아이디 체크
        		if ( clubHmpgInfo.get("clubTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        		} else {
        			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
        		}
    			 
    			 //동아리 게시판 조회
        		 Map bbsInfo  = commonService.selectMap("sch_cb_clubHmpg.selectChBbsInfo", commonMap.getMap());
        		 model.addAttribute("bbsInfo", bbsInfo);
        		 
        		 //동아리 게시판 권한 조회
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
    			}else{
    				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    			}
    		} else {
    		    return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChBbsPage");
    	} 
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/bm/cbHmpgBbsUpdate.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
			  
	    	  //관리자페이지
	    	  if (sysID.equals("help")) {
	    	  	
	           	     // 게시판 정보 수정
		  			 commonService.updateQuery("sch_bm_bbs.updateBbsInfo", commonMap.getMap());
		  			
		  			 // 동아리 게시판 권한 설정
		  			 commonMap.put("writAuthor", commonMap.getArrToStr("writAuthor"));
		  			 commonMap.put("readngAuthor", commonMap.getArrToStr("readngAuthor"));
		  			 commonMap.put("answerAuthor", commonMap.getArrToStr("answerAuthor"));
		  			 commonMap.put("secretAuthor", commonMap.getArrToStr("secretAuthor"));
		  			 commonMap.put("prntngAuthor", commonMap.getArrToStr("prntngAuthor"));
		  			
		  			 // 동아리 게시판 권한 수정
		  			 commonService.updateQuery("sch_bm_bbs.updateBbsAuthor", commonMap.getMap());
		  			
		  			// ajax결과값 설정
		  			commonMap.put("resultAt", "Y");
		  			
	          //사용자 페이지
			  } else {
				
				//사용자 페이지 동아리 세션 체크
				HttpSession session = request.getSession();
			  	if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
			  		
			  	     //동아리 아이디 검증 및 입력
		           	 String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
		           	 if(!nvlclubHmpgId.equals("")){
		           	     commonMap.put("clubHmpgId", nvlclubHmpgId);
		           	     request.setAttribute("clubHmpgId", nvlclubHmpgId);
		           	     
		           	     // 게시판 정보 수정
			  			 commonService.updateQuery("sch_bm_bbs.updateBbsInfo", commonMap.getMap());
			  			
			  			 // 동아리 게시판 정보 수정
			  			 commonService.updateQuery("sch_cb_clubHmpg.updateChBbsInfo", commonMap.getMap());
			  			
			  			 // 동아리 게시판 권한 설정
			  			 commonMap.put("writAuthor", commonMap.getArrToStr("writAuthor"));
			  			 commonMap.put("readngAuthor", commonMap.getArrToStr("readngAuthor"));
			  			 commonMap.put("answerAuthor", commonMap.getArrToStr("answerAuthor"));
			  			 commonMap.put("secretAuthor", commonMap.getArrToStr("secretAuthor"));
			  			 commonMap.put("prntngAuthor", commonMap.getArrToStr("prntngAuthor"));
			  			
			  			 // 동아리 게시판 권한 수정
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
            
            if ( SSuserInfo == null && SSmberInfo_apple == null) {
            	//결과값 설정
            	commonMap.put("resultAt", "N");
            	
            } else {
            	if(SSuserInfo == null && SSmberInfo_apple !=null){
            		SSuserInfo = SSmberInfo_apple;
            	}
            	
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
                    
                    // 동아리 게시판 삭제
                    commonService.deleteQuery("sch_cb_clubHmpg.deleteChBbsInfo", commonMap.getMap());
                    
                    // 게시판 삭제
                    commonService.updateQuery("sch_bm_bbs.deleteBbsInfo", commonMap.getMap());
        			commonMap.put("resultAt", "Y");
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
		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
			if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
				try {
	    			//동아리 정보 호출
	    			commonMap.put("sysId", sysID);
	    			//Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
	     			
	    			//동아리 조회
	        		Map clubHmpgInfo = commonService.selectMap("sch_cb_club.selectClubHmpgInfo", commonMap.getMap());
	    			model.addAttribute("chInfo", clubHmpgInfo);
	     			
	    			//동아리 아이디 검증 및 입력
	       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
	       	 	    if(!nvlclubHmpgId.equals("")){
	       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
	       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
	       	 	    }
	     			
	     			// 템플릿 아이디 체크
	        		if ( clubHmpgInfo.get("clubTmplatId") == null) {
	        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
	        		} else {
	        			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
	        		}
	    		    
	    		     //급훈 태그 처리
	    		     String clubReprsnt = "";
	    		 	 if ( clubHmpgInfo.get("clubReprsnt") != null) {
	    		 		  clubReprsnt = clubHmpgInfo.get("clubReprsnt").toString();
	    		 		  clubReprsnt = WebFilterUtil.getSecReverseTxt(clubReprsnt);
	    		 		  model.addAttribute("clubReprsnt", clubReprsnt);
	    		 	 }
	    		 	
	    		 	 //학급소개 태그 처리
	    		 	 String clubIntrcn  = "";
	    		 	 if ( clubHmpgInfo.get("clubIntrcn") != null) {
	    		 		  clubIntrcn = clubHmpgInfo.get("clubIntrcn").toString();
	    		 		  clubIntrcn = WebFilterUtil.getSecReverseTxt(clubIntrcn);
	    		 		  model.addAttribute("clubIntrcn", clubIntrcn);
	    		 	}
				} catch (IOException | SQLException e) {
					log.debug(this.getClass().getName() + "[selectChIrInfo] " + e.getClass().getName() + " " + e.getMessage());
				}
			}else{
				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
			}
		} else {
		    return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
		}
		
		model.addAttribute("cbMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/co/cb/cbHmpgCntnts.jsp");
		return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
	}
    
    public String selectChIrView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	//동아리 템플릿 아이디 설정
    	String tmplatId = "";
		HttpSession session = request.getSession();
		//회원 정보 획득
	    Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	    Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	    if ((mberInfo == null && (SSmberInfo_apple == null && mberInfo == null))) {
	    	  return CommonUtil.alertException(response, "로그인 정보가 없습니다\n 로그인을 해주세요.");
	    } else {
	    	
	    	if (session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null) {

				// 동아리 정보 조회
	    		Map clubHmpgInfo = (Map) session.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
				
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
				// 동아리 템플릿 아이디 설정
				tmplatId = clubHmpgInfo.get("clubTmplatId").toString();

				// 동아리 정보 전달
				model.addAttribute("chInfo", clubHmpgInfo);

				// 급훈 태그 처리
				String clubReprsnt = "";
				if (clubHmpgInfo.get("clubReprsnt") != null) {
					clubReprsnt = clubHmpgInfo.get("clubReprsnt").toString();
					clubReprsnt = WebFilterUtil.getSecReverseTxt(clubReprsnt);
					model.addAttribute("clubReprsnt", clubReprsnt);
				}

				// 학급소개 태그 처리
				String clubIntrcn = "";
				if (clubHmpgInfo.get("clubIntrcn") != null) {
					clubIntrcn = clubHmpgInfo.get("clubIntrcn").toString();
					clubIntrcn = WebFilterUtil.getSecReverseTxt(clubIntrcn);
					model.addAttribute("clubIntrcn", clubIntrcn);
				}

			} else {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
	    	
	    }
	    
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgCntntsView.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChIrInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	int ret = 0;
    	
    	try {
    		
    		HttpSession session = request.getSession();
    		//if ( session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) { 
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
    			 //급훈 태그 처리
    		     String clubReprsnt = "";
    		 	 if ( commonMap.get("clubReprsnt") != null) {
    		 		 clubReprsnt = commonMap.get("clubReprsnt").toString();
    		 		 clubReprsnt = WebFilterUtil.getSecReverseTxt(clubReprsnt);
    		 		 model.addAttribute("clubReprsnt", clubReprsnt);
    		 	 } 
    		 	
    		 	 //학급소개 태그 처리
    		 	 String clubIntrcn  = "";
    		 	 if ( commonMap.get("clubIntrcn") != null) {
    		 		 clubIntrcn = commonMap.get("clubIntrcn").toString();
    		 		clubIntrcn = WebFilterUtil.getSecReverseTxt(clubIntrcn);
    		 		  model.addAttribute("clubIntrcn", clubIntrcn);
    		 	 }
    		 	
    		 	 // 동아리 급훈/학급소개 수정
            	 ret += commonService.updateQuery("sch_cb_clubHmpg.updateChIrInfo", commonMap.getMap());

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
}
