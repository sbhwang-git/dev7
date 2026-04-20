package egovframework.nfu.co.lo.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import egovframework.nfu.co.lo.service.loLoginSchService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *  Class Name  : loLoginController.java
 *  Description : 로그인 컨트롤러
 *                아이디비밀번호찾기
 */

@Controller
public class loLoginController  {

	@Resource(name = "loLoginSchService")
	private loLoginSchService loLoginSchService;
	
//	 /**
//     * SSO 로그인페이지 처리
//     *
//     * @param request
//     * @param commonmap
//     * @param model
//     * @return
//     * @
//     */
//    @RequestMapping(value="/sso/logout.do")
//    public String ssoLogoutPage(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//    
//    	return loLoginSchService.ssoLogoutPage(request, response, commonMap, model);
//    }
//       
//	 /**
//     * SSO 로그인페이지 처리
//     *
//     * @param request
//     * @param commonmap
//     * @param model
//     * @return
//     * @
//     */
//    @RequestMapping(value="/sso/business.do")
//    public String business(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//
//    	return loLoginSchService.business(request, response, commonMap, model); 
//    }
//    @RequestMapping(value="/sso/checkserver.do")
//    public String checkserver(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//    	// 호출시 SSO대표로그인페이지로 현재 접근한주소를 암호화하여 저장할 수 있게 전달한다.
//        return "nfu/sch/co/lo/bu/checkserver";
//    }
   
    /**
     * 로그인 페이지 
     * - 로그인페이지 및 로그인 로직이 존재하여 웹취약점 진단받음. 로그인 페이지 관련 컨트롤러,jsp 명 변경 및 로컬에서만 접속 가능하도록 수정. Cl : Closure의 약자
     * @param request
     * @param commonmap
     * @param model
     * @return
     * 
     */
    @RequestMapping(value="/{ctx}/lo/login/loginPageCl.do") 
    public String loginPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	//학교 구분 체크
    	HttpSession session = request.getSession();
    	session.setAttribute("path_se","sch");
    	
    	return loLoginSchService.loginPage(sysID, request, response, commonMap, model);
    }
    
    
    /**
     * 본인인증 로그인 처리
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping(value="/{ctx}/lo/login/{certi}Proc.do")
    public String certiProc( @PathVariable("ctx") String sysID, @PathVariable("certi") String certi, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
    	
		return loLoginSchService.certiProc(sysID, certi, request, response, commonMap, model);
    }
    
    /**
     * 본인인증 로그인 처리 후 이동
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping(value="/{ctx}/lo/login/certiSuccess.do")
    public String certiSuccess( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
		
		return loLoginSchService.certiSuccess(sysID, request, response, commonMap, model); 
    }
	
    /**
     * SSO 로그인 처리
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping(value="/{ctx}/lo/login/loginProc.do")
    public String loginProcStandard( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
		
		return loLoginSchService.loginProcStandard(sysID, request, response, commonMap, model);
	}
	
	@RequestMapping(value="/{ctx}/lo/login/null/null/lo/login/loginProc.do")
    public String loginProcException( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
		
		return loLoginSchService.loginProcException(sysID, request, response, commonMap, model);
	}
	
    /**
     * 로그인
     * - 운영서버에 로그인페이지 및 로그인 로직이 존재하여 웹취약점 진단받음. 로그인 관련 컨트롤러 명 변경 및 로컬에서만 접속 가능하도록 수정
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/lo/login/login.do", method = RequestMethod.POST)
    public void loginAdm( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
    	
    	loLoginSchService.loginAdm(sysID, request, response, commonMap, model);
    }
    	
    /**
     * 로그아웃
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/lo/login/logout.do")
    public String logout( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
	    return loLoginSchService.logout(sysID, request, response, commonMap, model);
    }

    /**
     * 아이디찾기 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/{ctx}/lo/login/searchIdPage.do")
//    public String searchIdPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//    	model.addAttribute("content", "nfu/sch/co/lo/searchId.jsp");
//    	model.addAttribute("sysId", sysID);
//        return CommonUtil.getSubLayoutPathBySysID(sysID);
//    }
    
    /**
     * 아이디찾기 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/{ctx}/lo/login/searchId.do")
//    public String searchId( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//    	List idList = null;
//    	try {
//			   idList = commonService.selectList("lo_login.searchMberIdList", commonMap.getMap());
//		} catch (IOException e) {
//    		log.debug(" loLoginController[searchId] IOException : " + e.getMessage());
//    	} catch (SQLException e) {
//    		log.debug(" loLoginController[searchId] SQLException : " + e.getMessage());
//    	}
//    	model.addAttribute("idList",  idList);
//    	model.addAttribute("content", "nfu/sch/co/lo/searchIdResult.jsp");
//    	model.addAttribute("sysId", sysID);
//    	return CommonUtil.getSubLayoutPathBySysID(sysID);
//    }
    
    /**
     * 비밀번호 변경 요청 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/{ctx}/lo/login/updatePasswordAlert.do")
//    public String updatePasswordAlert( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
//    	model.addAttribute("content", "nfu/sch/co/lo/updatePasswordAlert.jsp");
//        return CommonUtil.getSubLayoutPathBySysID(sysID);
//    }
    
    /**
     * 비밀번호 변경 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/{ctx}/lo/login/updatePasswordPage.do")
//    public String updatePasswordPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
//    	
//    	// 사용자 정보 호출
//	    Map userInfo = (Map) SystemSessionInfo.getSessionUserInfo(request, sysID);
//    	model.addAttribute("userInfo", userInfo);
//    	model.addAttribute("content", "nfu/sch/co/lo/updatePassword.jsp");
//    	
//    	return CommonUtil.getSubLayoutPathBySysID(sysID);
//    }
    
    /**
     * 비밀번호찾기 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/{ctx}/lo/login/searchPwPage.do")
//    public String searchPwPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//    	model.addAttribute("content", "nfu/sch/co/lo/searchPw.jsp");
//    	model.addAttribute("sysId", sysID);
//    	return CommonUtil.getSubLayoutPathBySysID(sysID);
//    }
        
    /**
     * 비밀번호 변경 ( 비밀번호 찾기 결과 ) 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/{ctx}/lo/login/searchPw.do")
//    public String searchPwResult( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
//    	
//    	try {
//    		
//    		int retInt = (int)commonService.selectObject("lo_login.searchMberPwCheck", commonMap.getMap());
//    		if(retInt > 0){
//    			model.addAttribute("retCheck",  "Y");
//    		} else {
//    			model.addAttribute("retCheck",  "N");
//    		}
//    		
//		} catch (IOException e) {
//	 		log.debug(" loLoginController[searchId] IOException : " + e.getMessage());
//	 	} catch (SQLException e) {
//	 		log.debug(" loLoginController[searchId] SQLException : " + e.getMessage());
//	 	}
//	 	model.addAttribute("reqMap",  commonMap.getMap());
//    	model.addAttribute("content", "nfu/sch/co/lo/searchPwResult.jsp");
//    	model.addAttribute("sysId", sysID);
//        return CommonUtil.getSubLayoutPathBySysID(sysID);
//    } 
    
    /**
     * 비밀번호 변경 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    
    /**
     * 본인인증 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/lo/login/certiPage.do")
    public String certiPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {

    	return loLoginSchService.certiPage(sysID, request, response, commonMap, model); 
    }
    
    /**
     * 본인인증 결과페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/lo/login/certiResult.do")
    public String certiResult( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {

    	return loLoginSchService.certiResult(sysID, request, response, commonMap, model); 
    }
    
    /**
     * 본인인증 성공시
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/lo/login/certiSucc.do")
    public String certiSucc( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {

    	return loLoginSchService.certiSucc(sysID, request, response, commonMap, model);
    }
    
    /**
     * 데모사이트 로그인 (관리자 시스템 접근)
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
//    @RequestMapping(value="/common/lo/demo/login.do")
//    public void demoLogin( HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model )  {
//    	HttpSession session = request.getSession();
//    	Map<String,Object> mberInfo = null;
//    	String result = "N"; // 로그인 구분값
//    	String sysId = "X"; // 포워딩 경로
//    	Map retMap = new HashMap();
//    	// 회원정보조회
//    	try {
//    		
//    		// 로그인정보 변환
//    		commonMap = loginInfoConverterCommonMap(commonMap);
//    		
//    		// 암호화
//    		commonMap.put("mberPassword", CommonUtil.encryptSha((String)commonMap.get("mberPassword")));
//    		mberInfo = commonService.selectMap("lo_login.selectMberInfo", commonMap.getMap()); 
//    		  
//    		if(mberInfo == null){ // 로그인 실패  
//    			  result = "N";
//    		} else {
//	    		// 가입 승인 여부 확인
//		    	String confmYn = mberInfo.get("confmYn").toString();
//    			
//    			if(confmYn.equals("Y") || confmYn.equals("H")){ // 가입 승인 
//        			// 회원권한세팅
//        			List authList = commonService.selectList("lo_login.selectAllAuthList", commonMap.getMap());
//        			if ( authList != null ){
//        				 mberInfo.put("authList", authList);
//        				 
//        				// 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) : 관리자 시스템 접근권한 체크
//	        			 if ( CommonAuth.hasAppleAuth(mberInfo) ) { 
//	        				  // 최상위 기관 소속 정보 설정
//	        				  commonMap.put("author", "apple");
//	        				  Map bestInsttInfo = commonService.selectMap( "lo_login.selectMberInfo", commonMap.getMap() );
//	        				  
//	        				  // 최상위 소속 정보로 사용자정보 교체
//	        				  if ( bestInsttInfo != null ) {
//	        					   mberInfo = bestInsttInfo;
//	        					   // 회원권한 세팅
//	        					   mberInfo.put("authList", authList);
//	        				  }
//	        				  // 관리자 접속 권한 설정
//	        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
//	   		    		      //session.setAttribute(session.getId()+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
//	        				  session.setAttribute(SystemSessionInfo.getSessionId(request)+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
//	   		    		      
//	        				  // 승인 대기 회원 수 카운트
//		        			  Map mberCntInfo = (Map) commonService.selectObject( "lo_login.selectConfmCount", commonMap.getMap() );
//		        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
//		        			  SystemSessionInfo.setSessionInfo(request, SystemSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysId, retMap);
//	        			 }
//	        			 
//        				// 회원그룹세팅
//            			List grpList = commonService.selectList("lo_login.selectMberGrpList", commonMap.getMap());
//            			if(  grpList != null ){
//            				mberInfo.put("grpList", grpList);
//            			}
//            			// 세션에 데모로그인 정보 세팅
//            			//session.setAttribute(session.getId()+"_SSmberInfo_demoSystem", mberInfo);
//            			//session.setAttribute(session.getId()+"_SSmberInfo_demoSystem", LoginVO.transLoginVO(mberInfo));
//            			session.setAttribute(SystemSessionInfo.getSessionId(request)+"_SSmberInfo_demoSystem", LoginVO.transLoginVO(mberInfo));
//            			
//            			// 세션에 사용자정보 세팅
//            			if(commonMap.get("sysId") != null){
//		    		    	// 해당 소속정보 조회
//		    		    	Map psitnInfo = (Map) commonService.selectObject( "lo_login.selectPsitnInfo", commonMap.getMap() );
//		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
//		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
//		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
//		    		    	}
//            				
//            				//session.setAttribute(session.getId()+"_SSmberInfo_"+commonMap.get("sysId"), mberInfo);
//		    		    	//session.setAttribute(session.getId()+"_SSmberInfo_"+commonMap.get("sysId"), LoginVO.transLoginVO(mberInfo));
//		    		    	SystemSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSessionInfo.getSessionId(request)+"_SSmberInfo_"+commonMap.get("sysId"), LoginVO.transLoginVO(mberInfo));
//            				sysId = commonMap.get("sysId").toString();
//            			}
//            			
//            			// 홈페이지 관리권한 있을경우 관리자 회원정보 세팅( 관리자 시스템 접근권한은 별개 )
//            			/*
//            			if(CommonAuth.hasHomeAdminAuth(mberInfo, mberInfo.get("sysId")==null?"":mberInfo.get("sysId").toString())){
//            				//session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
//	   		    		    //session.setAttribute(session.getId()+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
//	   		    		    session.setAttribute(SystemSessionInfo.getSessionId(request)+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
//            			}
//            			*/
//            			// login jsp 에 보내줄 사용자 정보 세팅
//            			commonMap.put("mberId", mberInfo.get("mberId"));
//            			
//						// 시스템 정보 체크 및 획득
//						Map SSsysInfo = SystemSessionInfo.getSystemInfo(sysId);
//						if(SSsysInfo == null){
//							Map<String,String> paramMap = new HashMap<String,String>();
//							paramMap.put("sysId", sysId);
//							SSsysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
//	            			session.setAttribute(SystemSessionInfo.getSessionId(request)+"_SSsysInfo_"+sysId,SSsysInfo);
//						}
//						
//            			/** 사용자 접근 통계 입력 */
//	        			insertMberAcces(mberInfo, "ID/PW", sysId, request);
//            			
//            			result = "Y";
//            			
//        			} else {
//        				result = "X";
//        			}
//    			} else { // 가입 승인 대기 
//					result = "W";
//				} 
//    		}
//    		
//		} catch (IOException e) {
//    		log.debug(" loLoginController[demoLogin] IOException : " + e.getMessage());
//    	} catch (SQLException e) {
//    		log.debug(" loLoginController[demoLogin] SQLException : " + e.getMessage());
//    	} finally {
//    		retMap.put("result", result);
//    		retMap.put("sysId", sysId);
//    	}
//    	
//	    PrintWriter out = null;
//		try {
//			  response.setCharacterEncoding("utf-8");
//			  Gson gson = new Gson();
//			  String json = gson.toJson(retMap); 
//			  out = response.getWriter();
//			  out.print(json);
//		} catch (IOException e) { 
//			log.debug(" loLoginController[demoLogin] IOException : "+e.getMessage());
//		} finally { 
//			out.flush();
//			out.close();
//		}	
//    	return;
//    }
    
	
	

}