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

@Service("CbChMberSchService")
public class CbChMberSchServiceImpl extends EgovAbstractServiceImpl implements CbChMberSchService {
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
    
    @Resource(name = "commonFileService")
	CommonFileService commonFileService;
    
    @Resource(name = "globalsProperties")
	private Properties globalsProperties;
    
    public String selectChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		
    		HttpSession session = request.getSession();
    		Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			if(SSmberInfo_apple !=null || (mberInfo !=null && (mberInfo.get("clubAuthorTy").equals("0")|| mberInfo.get("clubAuthorTy").equals("1")))){
    				
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
    			//목록수 설정
    			if( commonMap.get("pageIndex") == null ){
    				commonMap.put("pageIndex", 20);
    			}
        		
        		//시스템 아이디 설정
        		commonMap.put("sysId", sysID);
        		
        		//기관정보호출
        		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
        		model.addAttribute("sysInfo", sysInfo);
        		
        		//동아리 정보 조회
        		//Map chInfo = (Map)session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
        		Map chInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
        		
        		// 템플릿 아이디 체크
        		if ( chInfo.get("clubTmplatId") == null) {
        				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
        				
        		} else {
        			tmplatId = (String) chInfo.get("clubTmplatId");	
        		}
        		
        		//동아리 회원 리스트 or 학급 회원 리스트  조회
    			Map chMberListPaging  = commonService.selectPageList("sch_cb_clubHmpg.selectClubMberList", commonMap.getMap(), 
    										Integer.parseInt(commonMap.get("pageIndex").toString()), request);
    			
    		    model.addAttribute("chMberListPaging", chMberListPaging);
    		    model.addAttribute("cbMap", commonMap.getMap());
    			}else{
    				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    			}
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    		}
		    
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectChMberList");
		}
    	
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgMberList.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public String selectNoChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try { 
    		
    		HttpSession session = request.getSession();
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			
    			//동아리 아이디 검증 및 입력
    			String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
    			if(!nvlclubHmpgId.equals("")){
    				commonMap.put("clubHmpgId", nvlclubHmpgId);
    				request.setAttribute("clubHmpgId", nvlclubHmpgId);
    			}
    			
    			//목록수 설정
    			if( commonMap.get("pageIndex") == null ){
    				commonMap.put("pageIndex", 20);
    			}
    			
    			//시스템 아이디 설정
    			commonMap.put("sysId", sysID);
    			
    			//기관정보호출
        		Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
        		model.addAttribute("sysInfo", sysInfo);
    			
    			//동아리 정보 조회
    			//Map chInfo = (Map)session.getAttribute(session.getId()+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
    			Map chInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
    			
    			// 템플릿 아이디 체크
    			if ( chInfo.get("clubTmplatId") == null) {
    				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    				
    			} else {
    				tmplatId = (String) chInfo.get("clubTmplatId");	
    			}
    			
    			//동아리 회원 리스트 or 학급 회원 리스트  조회
    			Map chMberListPaging  = commonService.selectPageList("sch_cb_clubHmpg.selectNoChMberList", commonMap.getMap(), 
    					Integer.parseInt(commonMap.get("pageIndex").toString()), request);
    			
    			model.addAttribute("chMberListPaging", chMberListPaging);
    			
    			//학년코드 조회
        		commonMap.put("cmmnCode", "clubGradeCode");
        		List gradeList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
        		model.addAttribute("gradeList", gradeList);
        		
    			model.addAttribute("cbMap", commonMap.getMap());
    			
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectNoChMberList");
    	}
    	
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgNoMberList.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public String selectChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	String tmplatId = "";
    	try {
    		HttpSession session = request.getSession();
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			 
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    
    			//동아리 정보 호출
        		Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
        		// 템플릿 아이디 체크
         		if ( clubHmpgInfo.get("clubTmplatId") == null) {
         				return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
         		} else {
         			tmplatId = (String) clubHmpgInfo.get("clubTmplatId");	
         		}
         		
				 Map chMberInfo = new HashMap();
				 Map mberInfo = new HashMap();
				 if (commonMap.get("clubConfmAt") != null) {
					 String clubConfmAt = (String) commonMap.get("clubConfmAt");
					 if ( clubConfmAt.equals("N") ) {
						
						  if ( commonMap.get("clubMberSn") == null ) {
							  return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");	
							  
						  } else {
							  
							  String clubMberSn = (String) commonMap.get("clubMberSn");
							  if ( clubMberSn.equals("N")) {
								  	// 학생 회원 조회
									commonMap.put("mberId", commonMap.get("clubMberId"));
									chMberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
									model.addAttribute("nonclubMber", "Y");
								  
							  } else {
								  	// 동아리 회원 조회 ( 승인대기 )
								  	chMberInfo = commonService.selectMap("sch_cb_clubHmpg.selectChMberInfo", commonMap.getMap());
									commonMap.put("mberId", chMberInfo.get("mberId")); 
									if(AddonUtil.nvlEmpty(chMberInfo.get("mberTy")+"").equals("6")){
										List chldrnList = commonService.selectList("sch_mm_mber.selectChldrnList", commonMap.getMap());
										if(chldrnList !=null &&chldrnList.size()>0){
											model.addAttribute("chldrnList", chldrnList);
										}
									}
							  }
						  }
						 
					 } else {
						// 동아리 회원 조회 ( 승인완료 )
						 chMberInfo = commonService.selectMap("sch_cb_clubHmpg.selectChMberInfo", commonMap.getMap());
						 
						if(AddonUtil.nvlEmpty(chMberInfo.get("mberTy")+"").equals("6")){
						List chldrnList = commonService.selectList("sch_mm_mber.selectChldrnList", chMberInfo);
							if(chldrnList !=null &&chldrnList.size()>0){
								model.addAttribute("chldrnList", chldrnList);
							}
						}
					 }
					model.addAttribute("mberInfo", chMberInfo);

				 } else {
					 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");	
				 }
				 
    		} else {
    			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
    		}
    		
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChMberInfo");
    	} 
    	
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgMberInfo.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void insertChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			//회원정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			if ( userInfo == null ) {
				//ajax 결과 값 설정
				commonMap.put("resultAt", "N");
				
			} else {
				commonMap.put("mberId", userInfo.get("mberId"));
				Map mberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", commonMap.getMap());
				if(mberInfo !=null){
					
				
				commonMap.put("clubMberId", userInfo.get("mberId"));
				//동아리 회원 가입 여부 조회
				Map chMberInfo = commonService.selectMap("sch_cb_clubHmpg.selectChMberInfo", commonMap.getMap());
				if( chMberInfo != null) {
					
					//동아리 회원가입 승인여부 조회
					commonMap.put("clubConfmAt", chMberInfo.get("clubConfmAt"));
					
					//ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
					
					//가입 여부 결과 값 설정 ( 신규 가입 : N , 가입 정보 유무 시 : Y )
					commonMap.put("insertAt", "Y");
				} else {
					//동아리 회원 가입 신청
					commonMap.put("clubConfmAt", "N"); // 승인여부 : N ( 관리자 혹은 동아리 관리자 승인 필요  )
					commonService.insertQuery("sch_cb_clubHmpg.insertChMberInfo", commonMap.getMap());
					
					//ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
					
					//가입 여부 결과 값 설정 ( 신규 가입 : N , 가입 정보 유무 시 : Y ) 
					commonMap.put("insertAt", "N");
				}
				}else{
					commonMap.put("resultAt", "X");
				}
				
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertChMberInfo");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void insertclubMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//회원정보 호출superAuth
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			if ( userInfo == null && SSmberInfo_apple == null) {
				//ajax 결과 값 설정
				commonMap.put("resultAt", "N");
				
			} else {
				if(userInfo == null && SSmberInfo_apple !=null){
					userInfo = SSmberInfo_apple;
				}

					/** 반학생 학급 홈페이지 회원가입 시작 **/
					//승인자 정보 입력 ( 관리자가 홈페이지 개설 시, 자동 승인)
					commonMap.put("clubConfmUsid", ""+userInfo.get("mberId"));
					commonMap.put("clubConfmUsnm", ""+userInfo.get("mberNm"));
					commonMap.put("clubConfmUsip", CommonUtil.getPublicIpByUser(request));
					
					//승인날짜 입력 (입력 날짜 )
					commonMap.put("clubConfmDt", CommonUtil.getDate());
					
					//동아리 회원 자동 승인
					commonMap.put("clubConfmAt", "Y");
					
					//동아리 회원 가입 
					commonService.insertQuery("sch_cb_clubHmpg.insertChMberInfo", commonMap.getMap());
					
					//ajax 결과 값 설정
					commonMap.put("resultAt", "Y");
					
				}
				/** 반학생 학급 홈페이지 회원가입 종료 **/
				
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());

			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertclubMberInfo");
		}  finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void updateChmConfmAtInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//승인자 정보 입력
			Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			commonMap.put("clubConfmUsid", AddonUtil.nvlEmpty(""+mberInfo.get("mberId")));
			commonMap.put("clubConfmUsnm", AddonUtil.nvlEmpty(""+mberInfo.get("mberNm")));
			commonMap.put("clubConfmUsip", CommonUtil.getPublicIpByUser(request));
			
			//동아리 회원 승인여부 수정
			commonService.updateQuery("sch_cb_clubHmpg.updateChmConfmAtInfo", commonMap.getMap());
			commonMap.put("resultAt", "Y");
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateChmConfmAtInfo");
		}  finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public void deleteChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//동아리 회원 승인거부 시, 동아리 회원 삭제
			commonService.deleteQuery("sch_cb_clubHmpg.deleteChMberInfo", commonMap.getMap());
			commonMap.put("resultAt", "Y");
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectPopupList");
		} finally {
			if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public String selectChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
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
    			 
    			 //동아리 회원 리스트 조회
         		 commonMap.put("sysId", sysID);
         		 commonMap.put("srchConfmAt", "Y");
    			 List chMberList  = commonService.selectList("sch_cb_clubHmpg.selectChMberList", commonMap.getMap());
    		     model.addAttribute("chMberList", chMberList);
    		    
    		     //공통코드 조회 ( 동아리 권한 )
    		     commonMap.put("cmmnCode", "clubAuthorTy");
    			 List authorList  = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", commonMap.getMap());
    		     model.addAttribute("authorList", authorList);
    		    
    		     //동아리 게시판 관리자 권한 조회
    		     commonMap.put("authorNm", "[게시판] 동아리 ("+commonMap.get("clubHmpgId")+")");
    		     List chBbsAuthorList  = commonService.selectList("sch_cb_clubHmpg.selectChbbsAuthorList", commonMap.getMap());
    		     model.addAttribute("chBbsAuthorList", chBbsAuthorList);
    			}else{
    				return CommonUtil.alertException(response, "접속권한이 없습니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));
    			}
    		} else {
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.","/"+sysID+"/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId="+commonMap.get("clubHmpgId"));   			
    			
    		}
    		 
    	} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChAuthorInfo");
    	} 
    	
    	model.addAttribute("cbMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/cbHmpgAuthor.jsp");
    	return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
    }
    
    public void updateChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//권한 수정자 정보 입력
			Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
    		
			if ( mberInfo == null && SSmberInfo_apple == null) {
				 commonMap.put("resultAt", "N");
				 
			} else {
				if(mberInfo == null && SSmberInfo_apple !=null){
					mberInfo = SSmberInfo_apple;
				}
				commonMap.put("clubConfmUsid", ""+mberInfo.get("mberId"));
				commonMap.put("clubConfmUsnm", ""+mberInfo.get("mberNm"));
				commonMap.put("clubConfmUsip", CommonUtil.getPublicIpByUser(request));
				
				if(commonMap.get("clubAuthorTy").toString().equals("")){//권한타입이 없을경우 동아리 회원에서 delete
					commonService.updateQuery("sch_cb_clubHmpg.deleteChAuthorInfo", commonMap.getMap());
					commonMap.put("resultAt", "Y");
				}else{ 
					if(commonService.selectMap("sch_cb_clubHmpg.checkClubMberId", commonMap.getMap()) != null ){//동아리에 가입이 되있는지 체크 후 가입되있다면 해당 정보를 update
						commonService.updateQuery("sch_cb_clubHmpg.updateChAuthorInfo", commonMap.getMap());
						commonMap.put("resultAt", "Y");
					}else{//동아리에 가입이 안되있다면 해당 정보를 insert
						commonService.insertQuery("sch_cb_clubHmpg.insertChAuthorInfo", commonMap.getMap());
						commonMap.put("resultAt", "Y");
					}
				}
				//동아리 권한 부여 (수정)
//				commonService.updateQuery("sch_cb_clubHmpg.updateChAuthorInfo", commonMap.getMap());
//				commonMap.put("resultAt", "Y");
				
			}
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "updateChAuthorInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
    
    public String selectSrchMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	try {   
    		//동아리 아이디 세션 체크
    		HttpSession session = request.getSession();
    		if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) != null ) {
    			
    			//동아리 아이디 검증 및 입력
       	 	    String nvlclubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
       	 	    if(!nvlclubHmpgId.equals("")){
       	 	    	commonMap.put("clubHmpgId", nvlclubHmpgId);
       	 	    	request.setAttribute("clubHmpgId", nvlclubHmpgId);
       	 	    }
       	 	    //commonMap.put("sysId", sysID);
    			//학교 회원 리스트 조회
       	 	    Map chMberListPaging  = commonService.selectPageList("sch_cb_clubHmpg.selectSchMberList", commonMap.getMap(), 10, request);
    			model.addAttribute("chMberListPaging", chMberListPaging);
    			 
    		} else {
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");   			
    			
    		}
		    
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "CbChMberController");
		} 
     
    	model.addAttribute("cbMap", commonMap.getMap());
    	return "nfu/sch/co/cb/viewChMberList";
    }
    
    public void selectChAdminInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		PrintWriter out = null;
		
		try {
			
			//동아리 관리자 유무 검색
			List adminInfo = commonService.selectList("sch_cb_clubHmpg.selectChMberList", commonMap.getMap());
			
			if( adminInfo.size() > 0 ){ //관리자가 이미 있는 경우
				commonMap.put("adminAt", "Y");
				
			}else{
				commonMap.put("adminAt", "N"); //관리자가 없는 경우
				
			}
			commonMap.put("resultAt", "Y"); //ajax 결과값 설정
			
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			Gson gson = new Gson();
			String json = gson.toJson(commonMap.getMap());
			out.print(json);
			
		} catch (SQLException | IOException e) {
    		CommonLog.debug(e, this.getClass(), "selectChAdminInfo");
    	} finally {
    		if ( out != null ) {
	             out.flush();
			     out.close();
			}
		}
	}
}
