package egovframework.nfu.co.lo.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.co.lo.web.loLoginVO;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.GetAccesAddrsInfo;
import egovframework.nfu.utlsch.OrgApiUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;;

@SuppressWarnings({"unchecked", "rawtypes"})
@Service("loLoginSchService")
public class loLoginSchServiceImpl extends EgovAbstractServiceImpl implements loLoginSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;
    
    @Resource(name = "globalsProperties")
	private Properties globalsProperties;
    
    @Autowired
    private OrgApiUtil orgApiUtil;
	
	public String loginPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	String urlStr= Objects.toString(request.getServerName(),"");
//    	if(!urlStr.equals("localhost") && !(urlStr.startsWith("192."))) {
//    		 return CommonUtil.alertException(response, "잘못된 접근입니다.");
//    	}
    	// 사용자 정보 호출
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	if ( userInfo != null ){
			 return CommonUtil.alertException(response, "이미 로그인이 된 상태입니다.");
		}
		String menuNm = "";
        String menuId = request.getParameter("mi");
        
		if(menuId == null){
            menuId = "";
            request.setAttribute("menuTitle", menuNm);
            request.setAttribute("currMenuId", menuId);
        }
    	
    	model.addAttribute("content", "nfu/sch/co/lo/loginCl.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
	
	public String certiProc( @PathVariable("ctx") String sysID, @PathVariable("certi") String certi, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
    	HttpSession session = request.getSession();
    	Map<String,Object> mberInfo = null;
    	//String result = ""; // 로그인 구분값
    	Map retMap = new HashMap();
    	commonMap.put("sysId", sysID);
    	
    	try {
    		
        	if(!certi.equals("certi") && !certi.equals("pCerti")){
        		return CommonUtil.alertException(response, "사용자 인증에 실패하였습니다.", "/"+sysID+"/main.do");    
        	}
        	
        	// 이름
        	String encMberNm = AddonUtil.nvlEmpty((String)request.getParameter("ntx"));
        	// 인증키
        	String encMberId = AddonUtil.nvlEmpty((String)request.getParameter("ntp"));
        	// 생일
        	String encMberBirth = AddonUtil.nvlEmpty((String)request.getParameter("ntl"));
        	
        	String mberNm = "";// 이름
        	String mberId = "";// 인증키
        	String mberBirth = "";// 생일
        	if(!encMberNm.equals("")){
        		mberNm = CommonUtil.decryptAes(encMberNm);
        	}
        	if(!encMberId.equals("")){
        		mberId = CommonUtil.decryptAes(encMberId);
        	}
        	if(!encMberBirth.equals("")){
        		mberBirth = CommonUtil.decryptAes(encMberBirth);
        	}

        	// 인증성공
        	if(!mberNm.equals("") && !mberId.equals("")){
        		//성공일경우
    			mberInfo = new HashMap<String,Object>();
    			mberInfo.put("mberId",mberId);
    			mberInfo.put("mberNm",mberNm);
    			mberInfo.put("mberBirth",mberBirth);
    			mberInfo.put("joinInfo", "N");
    			
   				// 회원 권한 설정
   				List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
        		if ( authList != null ){
        			 mberInfo.put("authList", authList);
        		} 
       			
       			// 회원그룹세팅
       			List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", commonMap.getMap());
       			if(  grpList != null ){
       				mberInfo.put("grpList", grpList);
       			}
       			
       			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트*/
       			// 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
       			// 추가획득정보 : 관리 홈페이지 시스템 정보 설정, 학급홈페이지 승인대기자, 학급관리공통코드
       			if ( CommonAuth.hasHomeAdminAuth( mberInfo, sysID ) || CommonAuth.hasCombineAuth(mberInfo)) {
       				  // 최상위 기관 소속 정보 설정
       				  commonMap.put("author", "apple");
       				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap());
       				  
       				  // 최상위 소속 정보로 사용자정보 교체
       				  if ( bestInsttInfo != null ) {
       					   mberInfo = bestInsttInfo;
       					   
       					   // 회원권한 세팅
       					   mberInfo.put("authList", authList);
       				  }
       				  
       				 // 관리자 접속 설정
       				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
       				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
       				 session.setAttribute("path_se","sch");
       				 session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
       				 
        			 // 관리 홈페이지 시스템 정보 설정
       				 commonMap.put("sysId", sysID);
        			 Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
        			 
        			 // 승인 대기 회원 수 카운트
       				 Map mberCntInfo = (Map) commonService.selectObject("sch_lo_login.selectConfmCount", commonMap.getMap() );
       				retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
       				 
       				 // 학급홈페이지 승인대기자
       				 List clasCntInfo = commonService.selectList("sch_lo_login.selectConfClasCnt", mberInfo );
       				retMap.put("clasCntInfo", clasCntInfo);
       				 
       				 // 학급관리공통코드
       				 commonMap.put("cmmnCode", "clasGradeCode");
       				 List clasGradeCode = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
       				retMap.put("clasGradeCode", clasGradeCode);
       				 
       				SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
        			 SystemSchSessionInfo.setSessionInfo(request, "SSmanageSysInfo", sysInfo);
       				 
       				
       			}
       			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트 종료*/
       			// 사용자 접속이력 본인인증로그인시 공통적용
       			String authName = "CERTI/PHONE";
       			if(certi.equals("certi")){
       				authName = "CERTI/IPIN";
       			}
        		insertMberAcces(mberInfo, authName, sysID, request);
        		
        		// 세션에 사용자정보 세팅
   		        mberInfo.put("result", authName);
        		SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));
        		session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   			 	session.setAttribute("CERTI_loginMsg",authName);
        		return "redirect:/" + sysID + "/lo/login/certiSuccess.do";
        	}
        		
		} catch (IOException e) {
    		log.debug(" loLoginController[login] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" loLoginController[login] SQLException : " + e.getMessage());
    	}
    	
		return CommonUtil.alertException(response, "사용자 인증에 실패하였습니다.", "/"+sysID+"/main.do");    
		
    }
	
	/**
	 * 사용자 접근 통계 입력
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	protected void insertMberAcces(Map mberInfo, String connectTy, String sysId, HttpServletRequest request) {

		try {

			Map insertMap = new HashMap();
			
			// 공용IP
			String cmnuseIp = CommonUtil.getPublicIpByUser(request);
			insertMap.put("cmnuseIp", cmnuseIp);

			// MAC주소가져오기
			String macAdrs = GetAccesAddrsInfo.getMacAddrs();
			insertMap.put("macAdrs", macAdrs);

			// 개인 IP 가져오기
			String pvtesblIp = GetAccesAddrsInfo.getPvtesblIp();
			insertMap.put("pvtesblIp", pvtesblIp);

			// URL 가져오기
			String conect_url = request.getRequestURL().toString();
			insertMap.put("conectUrl", conect_url);

			// 접근 타입 입력
			insertMap.put("conectTy", connectTy);

			// 단말기 입력
			String trmnl = CommonUtil.getTrmnl(request);
			insertMap.put("accesTrmnl", trmnl);

			// 접속 OS 입력
			String os = CommonUtil.getOs(request);
			insertMap.put("accesOs", os);

			// 접속 OS 버전 입력
			String osVer = CommonUtil.getOsVer(request);
			insertMap.put("accesOsVer", osVer);

			// 브라우저 입력
			String brwsr = CommonUtil.getBrwsr(request);
			insertMap.put("accesBrwsr", brwsr);

			// 브라우저 버전
			String brwsrVer = CommonUtil.getBrwsrVer(request);
			insertMap.put("accesBrwsrVer", brwsrVer);
			
			// 시스템 정보 호출
			Map SSsysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);

			// 접속 기관 코드 입력
			insertMap.put("insttCode", SSsysInfo.get("insttCode"));
			
			// 접속 기관 명 입력
			insertMap.put("insttNm", SSsysInfo.get("sysNm"));

			// 사용자 정보 입력
			insertMap.putAll(mberInfo);
			
			HttpSession session = request.getSession();
			insertMap.put("sessionId", session.getId());
			
			//기존소스에선 주석처리 -> 마이페이지 최근접속시간 널 값으로 인한 주석 해제(25.08.05)
			if(!connectTy.equals("logout")) {
				Date now = new Date();
				session.setAttribute("lastAccessTime", now);
			}
			// 접근통계 입력
			commonService.insertQuery("sch_st_mberacces.insertMberAccesInfo", insertMap);

		} catch (IOException e) {
			log.debug(" loLoginController[insertMberAcces] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" loLoginController[insertMberAcces] SQLException : " + e.getMessage());
		}

	}
	
	public String certiSuccess( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
		model.addAttribute("content", "nfu/sch/co/lo/certi/certiResult.jsp");
    	model.addAttribute("sysId", sysID);
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);    
    }
	
	public String loginProcStandard( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
		return loginProc( sysID, request, response, commonMap, model );
	}
	
	/**
     * SSO 로그인 처리
     */
	protected String loginProc( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
    	HttpSession session = request.getSession();
    	Map<String,Object> mberInfo = null;
    	String result = ""; // 로그인 구분값
    	Map retMap = new HashMap();
    	
    	session.setAttribute("REFERER_SYSID", sysID);

    	try {
			// ID,NAME_KOR,NAME_ENG,NAME_CHN,DEPARTCODE
	    	// 아이디, 성명(부서), 기관/분원, 기관(분원일 경우), 부서코드,
			String SUCCESS_CODE = session.getAttribute("SUCCESS_CODE") == null ? "" : session.getAttribute("SUCCESS_CODE").toString();
    		if (SUCCESS_CODE.equals("1")) {
	    		session.setAttribute("authReturnUrl",null);
	    		commonMap.put("sysId", sysID);
	    		mberInfo = new HashMap<String,Object>();
	    	
	    		// 로그인체크정보
	    		String ID = AddonUtil.nvlEmpty(""+session.getAttribute("ID"));
	    		String NAME_KOR = AddonUtil.nvlEmpty(""+session.getAttribute("NAME_KOR"));
	    		
	    		// 테스트중(일반인 - 4)
				String deptCode = AddonUtil.nvlEmpty(""+session.getAttribute("DEPARTCODE"));
				
				// 일반인일 경우 본인인증 값 있음
				String mberDupInfo = AddonUtil.nvlEmpty(""+session.getAttribute("DI"));
				
				// 재직중인 경상남도교육청 교직원: 'Y’, 교직원 아님: 'null'
				String pkiDn = AddonUtil.nvlEmpty(""+session.getAttribute("PKIDN"));
				
	    		// 타사이트 로그인용 암호화세션정보체크
	    		String sso_sessionID =  AddonUtil.nvlEmpty(""+session.getAttribute("sso_sessionID"));
	    		String sso_sessionNM = AddonUtil.nvlEmpty(""+session.getAttribute("sso_sessionNM"));
	    		String sso_successCode = AddonUtil.nvlEmpty(""+session.getAttribute("sso_successCode"));
	    		// 암호화세션이 없을 경우 기존 로그인체크정보를 암호화하여 다시 세션에 저장한다.
	    		if(!ID.equals("") && !NAME_KOR.equals("") && !SUCCESS_CODE.equals("")){
		    		if(sso_sessionID.equals("") || sso_sessionNM.equals("") || sso_successCode.equals("")){
		    			sso_sessionID = CommonUtil.encryptAes(ID);
		    			sso_sessionNM = CommonUtil.encryptAes(NAME_KOR);
		    			sso_successCode = CommonUtil.encryptAes(SUCCESS_CODE);
		    			session.setAttribute("sso_sessionID",sso_sessionID);
		    			session.setAttribute("sso_sessionNM",sso_sessionNM);
		    			session.setAttribute("sso_successCode",sso_successCode);
		    		}
    			}
	    		// 지원센터 홈페이지일 경우에만 해당하도록 제한
	    		String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	    		if(serverName.equals("helpsc.cne.go.kr")){
	    			// 로그인용암호화 파라미터가 존재할 경우 복호화성공유무를 체크하여 해당정보로 교체
		    		String param_sso_sessionID =  AddonUtil.nvlEmpty(""+request.getParameter("ntx"));
		    		String param_sso_sessionNM = AddonUtil.nvlEmpty(""+request.getParameter("ntp"));
		    		String param_sso_successCode = AddonUtil.nvlEmpty(""+request.getParameter("ntl"));
		    		if(!param_sso_sessionID.equals("") && !param_sso_sessionNM.equals("") && !param_sso_successCode.equals("")){
		    			if(AddonUtil.decryptAesChecker(param_sso_sessionID) 
		    					&& AddonUtil.decryptAesChecker(param_sso_sessionNM) 
		    					&& AddonUtil.decryptAesChecker(param_sso_successCode)){
		    				ID = CommonUtil.decryptAes(param_sso_sessionID);
		    				NAME_KOR = CommonUtil.decryptAes(param_sso_sessionNM);
		    				SUCCESS_CODE = CommonUtil.decryptAes(param_sso_successCode);
		        			session.setAttribute("ID", ID);
		        			session.setAttribute("NAME_KOR", NAME_KOR);
		        			session.setAttribute("SUCCESS_CODE", SUCCESS_CODE);
		    			}
		    		}
	    		}
    			
	    		// 시스템 정보 체크 및 획득
				Map SSsysInfo = SystemSchSessionInfo.getSystemInfo(sysID);
				if(SSsysInfo == null){
					Map<String,String> paramMap = new HashMap<String,String>();
					paramMap.put("sysId", sysID);
					SSsysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
	    			session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+sysID,SSsysInfo);
				} else {
					session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+sysID,SSsysInfo);
				}
				
				if(sysID != null && sysID.equals("help")) {
					//m_ 지원센터 로그인 시 그룹 가입 여부 확인 후 추가
					boolean mSchoolManage = false;
					if(ID.startsWith("t_")) {
						int SchoolManageAuthor = (Integer) commonService.selectObject("sch_lo_login.selectSchoolManageAuthor", commonMap.getMap());
						if(SchoolManageAuthor != 0) {
							int SchoolManageGroup = (Integer) commonService.selectObject("sch_lo_login.selectSchoolManageGroup", commonMap.getMap());
							if(SchoolManageGroup == 0) {
								mSchoolManage = true;
							}
						}
					}
		    		if(ID.startsWith("m_") || (ID.startsWith("t_") && mSchoolManage)) {
		    			commonMap.put("mberId", ID);
		    			commonMap.put("mberNm", NAME_KOR);
		    			commonMap.put("mberPassword", "");
		    			int helpGroupCount = 1;
		    			if(ID.startsWith("m_")) {
		    				helpGroupCount = (Integer) commonService.selectObject("sch_lo_login.selectHelpGroup", commonMap.getMap());
		    			}
		    			if(ID.startsWith("t_")) {
		    				helpGroupCount = (Integer) commonService.selectObject("sch_lo_login.selectSchoolManageGroup", commonMap.getMap());
		    			}
		    			if(helpGroupCount == 0) {
			    			CommonMap chkMap = new CommonMap();
							chkMap.put("banId", commonMap.get("mberId"));
							chkMap.put("sysId", sysID);
							int banMberCo = (int)commonService.selectObject( "sch_mm_mber.selectBanMberCo", chkMap.getMap());
							if(banMberCo < 1) {
			    			Map<String,Object> chkMberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", commonMap.getMap());
			    			commonMap.put("mberPassword", CommonUtil.encryptSha((String)commonMap.get("mberPassword")));
			    			commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
			    				//사용자 정보 등록
			    			if(chkMberInfo == null) {
			    				commonService.insertQuery("sch_sb_sbscrb.insertMberInfo", commonMap.getMap());
			    			}
			    			//개인정보 제공동의 설정
							commonMap.put("agreAt", "Y");
							//회원 승인 여부 설정 : 관리자 승인 필요
							commonMap.put("mberTy", "8");
							commonMap.put("confmYn", "Y");
							commonMap.put("confmMberNm", "SYSTEM");
							commonMap.put("confmMberId", "SYSTEM");
							commonMap.put("insttTy", "S");
							commonMap.put("insttNm", "지원센터");
							commonMap.put("insttCode", "GNS10000000");
							commonMap.put("sklstfTy", "1");
							Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfos",commonMap.getMap());
							if ( mberTyInfo == null ){
								//사용자 구분 등록
								commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", commonMap.getMap());
								
								/** 이력등록 시작 */
								//이력정보 설정
								commonMap.put("histUsid", commonMap.get("mberId"));
								commonMap.put("histUsnm", commonMap.get("mberNm"));
								commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
								commonMap.put("agreAt", "Y");
								commonMap.put("histTy", "I");
								commonMap.put("conectIp", commonMap.get("histUsip"));
								
								//회원 접속이력 ip 조회
								//오늘날짜로 조회
								Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
								
								//오늘 접속이력이 없을시 사용자접속통계조회
								if(loginInfo == null){
									loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
								}
								
								if(loginInfo != null){
									String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
									commonMap.put("conectDt", conectDt);
								}
								
								//사용자 관리 이력 등록
								commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
								
								//개인정보동의 내역 이력 등록
								commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
								
								commonMap.put("resultAt", "Y");
							}
							}
							if(ID.startsWith("m_")) {
		    				commonService.insertQuery("sch_lo_login.insertHelpGroup", commonMap.getMap());
							}
		    				if(ID.startsWith("t_")) {
		    				commonService.insertQuery("sch_lo_login.insertSchoolManageGroup", commonMap.getMap());
		    				}
		    			}
		    		}
		    		if((!ID.startsWith("m_") && !ID.startsWith("t_")) && session.getAttribute("hmpgMngYn") == null) {
						Map<String, Object> resultMap = null;
						try {
	        		    	//행정관리자인지 여부 체크 API
	        	         	String mberId = "";
	        	         	String mberNm = "";
	        	         	if(ID != null & NAME_KOR != null) {
	        	         	mberId = ID;
	        	         	mberNm = NAME_KOR;
	        	         	String action = request.getRequestURI();
	        	         	resultMap = orgApiUtil.chkHmpgMng(action, mberId);
	        	         	String resultAt = Objects.toString(resultMap.get("hmpgMngYn"), "N");
	        	         	session.setAttribute("hmpgMngYn", resultAt);
	        	         	if("Y".equals(resultAt)) {
	        	         		commonMap.put("mberId", mberId);
	        	         		commonMap.put("mberNm", mberNm);
	        	         		commonMap.put("mberPassword", "");
	    		    			int helpGroupCount = (Integer) commonService.selectObject("sch_lo_login.selectHelpGroup", commonMap.getMap());
	    		    			if(helpGroupCount == 0) {
	    			    			CommonMap chkMap = new CommonMap();
	    							chkMap.put("banId", commonMap.get("mberId"));
	    							chkMap.put("sysId", "help");
	    							int banMberCo = (int)commonService.selectObject("sch_mm_mber.selectBanMberCo", chkMap.getMap());
	    							if(banMberCo < 1) {
	    			    			Map<String,Object> chkMberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", commonMap.getMap());
	    			    			commonMap.put("mberPassword", CommonUtil.encryptSha((String)commonMap.get("mberPassword")));
	    			    			commonMap.put("creatUsip", CommonUtil.getPublicIpByUser(request));
	    			    				//사용자 정보 등록
	    			    			if(chkMberInfo == null) {
	    			    				commonService.insertQuery("sch_sb_sbscrb.insertMberInfo", commonMap.getMap());
	    			    			}
	    			    			//개인정보 제공동의 설정
	    			    			commonMap.put("agreAt", "Y");
	    							//회원 승인 여부 설정 : 관리자 승인 필요
	    			    			commonMap.put("mberTy", "8");
	    			    			commonMap.put("confmYn", "Y");
	    			    			commonMap.put("confmMberNm", "SYSTEM");
	    			    			commonMap.put("confmMberId", "SYSTEM");
	    			    			commonMap.put("insttTy", "S");
	    			    			commonMap.put("insttNm", "지원센터");
	    			    			commonMap.put("insttCode", "GNS10000000");
	    			    			commonMap.put("sklstfTy", "1");
	    							Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfos",commonMap.getMap());
	    							if ( mberTyInfo == null ){
	    								//사용자 구분 등록
	    								commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", commonMap.getMap());
	    								
	    								/** 이력등록 시작 */
	    								//이력정보 설정
	    								commonMap.put("histUsid", commonMap.get("mberId"));
	    								commonMap.put("histUsnm", commonMap.get("mberNm"));
	    								commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
	    								commonMap.put("agreAt", "Y");
	    								commonMap.put("histTy", "I");
	    								commonMap.put("conectIp", CommonUtil.getPublicIpByUser(request));
	    								
	    								//회원 접속이력 ip 조회
	    								//오늘날짜로 조회
	    								Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
	    								
	    								//오늘 접속이력이 없을시 사용자접속통계조회
	    								if(loginInfo == null){
	    									loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
	    								}
	    								
	    								if(loginInfo != null){
	    									String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
	    									commonMap.put("conectDt", conectDt);
	    								}
	    								
	    								//사용자 관리 이력 등록
	    								commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
	    								
	    								//개인정보동의 내역 이력 등록
	    								commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
	    								
	    								commonMap.put("resultAt", "Y");
	    							}
	    							}
	    		    				commonService.insertQuery("sch_lo_login.insertHelpGroup", commonMap.getMap());
	    		    			}
	    		    			if(helpGroupCount == 1) {
	    		    				Map mberTyInfo = commonService.selectMap("sch_mm_mber.selectMberInfos",commonMap.getMap());
	    		    				if ( mberTyInfo == null ){
	    		    					//개인정보 제공동의 설정
	    		    					commonMap.put("agreAt", "Y");
	        							//회원 승인 여부 설정 : 관리자 승인 필요
	    		    					commonMap.put("mberTy", "8");
	    		    					commonMap.put("confmYn", "Y");
	    		    					commonMap.put("confmMberNm", "SYSTEM");
	    		    					commonMap.put("confmMberId", "SYSTEM");
	    		    					commonMap.put("insttTy", "S");
	    		    					commonMap.put("insttNm", "지원센터");
	    		    					commonMap.put("insttCode", "GNS10000000");
	    		    					commonMap.put("sklstfTy", "1");
	    								//사용자 구분 등록
	    								commonService.insertQuery("sch_sb_sbscrb.insertMberTyInfo", commonMap.getMap());
	    								
	    								/** 이력등록 시작 */
	    								//이력정보 설정
	    								commonMap.put("histUsid", commonMap.get("mberId"));
	    								commonMap.put("histUsnm", commonMap.get("mberNm"));
	    								commonMap.put("histUsip", CommonUtil.getPublicIpByUser(request));
	    								commonMap.put("agreAt", "Y");
	    								commonMap.put("histTy", "I");
	    								commonMap.put("conectIp", commonMap.get("histUsip"));
	    								
	    								//회원 접속이력 ip 조회
	    								//오늘날짜로 조회
	    								Map loginInfo = commonService.selectMap("sch_mm_mber.selectTodayLoginInfo", commonMap.getMap());
	    								
	    								//오늘 접속이력이 없을시 사용자접속통계조회
	    								if(loginInfo == null){
	    									loginInfo = commonService.selectMap("sch_mm_mber.selectLoginInfo", commonMap.getMap());
	    								}
	    								
	    								if(loginInfo != null){
	    									String conectDt = AddonUtil.nvlEmpty(loginInfo.get("conectDate")+"");
	    									commonMap.put("conectDt", conectDt);
	    								}
	    								
	    								//사용자 관리 이력 등록
	    								commonService.insertQuery("sch_mb_mberhist.insertMberHist", commonMap.getMap());
	    								
	    								//개인정보동의 내역 이력 등록
	    								commonService.insertQuery("sch_ag_agrehist.insertAgreHistInfo", commonMap.getMap());
	    								
	    								commonMap.put("resultAt", "Y");
	    							}
	    		    			}
	    		    		}
	        	         	}
	                 	} catch (NullPointerException e) {
	                 		CommonLog.debug(e, this.getClass(), "hmpgMngYn");
	                 	} catch (Exception e) {
	                 		CommonLog.debug(e, this.getClass(), "hmpgMngYn");
	                 	}
					}
		    		if(ID != null & NAME_KOR != null) {
		    			Map<String, Object> resultMap = null;
		    			try {
		    			String mberId = ID;
		    			commonMap.put("mberId", mberId);
		    			int helpGroupCount = (Integer) commonService.selectObject("sch_lo_login.selectHelpGroup", commonMap.getMap());
		    			if(helpGroupCount == 1) {
		    				String action = request.getRequestURI();
	        	         	resultMap = orgApiUtil.chkHmpgMng(action, mberId);
	        	         	String resultAt = Objects.toString(resultMap.get("hmpgMngYn"), "N");
	        	         	if("N".equals(resultAt)) {
	        	         		commonService.deleteQuery("sch_lo_login.deleteHelpGroup", commonMap.getMap());
	        	         	}
		    			}
		    		} catch (NullPointerException e) {
                 		CommonLog.debug(e, this.getClass(), "hmpgMngYn");
                 	} catch (Exception e) {
                 		CommonLog.debug(e, this.getClass(), "hmpgMngYn");
                 	}
		    		}
				}
				
				//현재 지원센터 로그인 조회 부분 적용
    			// 일반 로그인 체크
    			// 사용자 정보 조회 ( 아이디, 비밀번호, 시스템아이디 조회 )
				commonMap.put("mberId", ID);
				if(sysID != null && sysID.equals("dreameon")) {
					List mberList = commonService.selectList("sch_lo_login.selectMberInfo", commonMap.getMap());
					for(int i=0; i<mberList.size(); i++) {
						Map info = (Map) mberList.get(i);
						//없으면 첫번째 sysId 적용
						if(i == 0) {
							mberInfo = info;
						}
						// 즐겨찾기 설정된 sysId 적용
						if(info.get("bookmrkYn") != null && "Y".equals(info.get("bookmrkYn").toString())) {
							mberInfo = info;
						}
					}
				} else {
					mberInfo = commonService.selectMap("sch_lo_login.selectMberInfo", commonMap.getMap());
				}

				// 해당 홈페이지에 대한 가입 정보 없을 경우(일반회원일 경우)
        		if ( mberInfo == null ) {
        			// 회원 정보 조회 ( 아이디, 비밀번호 조회 )
        			mberInfo = commonService.selectMap("sch_lo_login.selectMberBaseInfo", commonMap.getMap());
         			// 회원가입정보없음으로 체크
         			if(mberInfo != null){
         				mberInfo.put("joinInfo", "N");
         			}
        		} // 해당 홈페이지에 대한 가입 정보 없을 경우 종료
        		// 일반 로그인 체크 종료
	        		
        		// 회원명 비교 및 동기화
        		if( mberInfo != null ){
        			String mberNm = AddonUtil.nvlEmpty(""+mberInfo.get("mberNm"));
        			String mberId = AddonUtil.nvlEmpty(""+mberInfo.get("mberId"));
        			if(!mberNm.equals("") && !mberNm.equals(NAME_KOR) && NAME_KOR.indexOf("?") < 0 && NAME_KOR.indexOf("？") < 0)
        			{
        				// 사용자이름변경
        				mberInfo.put("mberNm", NAME_KOR);
        				commonService.updateQuery("sch_lo_login.updateMberNmInfo", mberInfo);
        				
        	    		//이력정보 설정
        				mberInfo.put("histUsid", "SYSTEM");
        				mberInfo.put("histUsnm", "회원명 자동동기화 (기존:"+mberNm+", 변경:"+NAME_KOR+")");
        				mberInfo.put("histUsip", CommonUtil.getPublicIpByUser(request));
        				mberInfo.put("histTy", "U");
        				
        				//사용자 관리 이력 등록
        				commonService.insertQuery("sch_mb_mberhist.insertMberHist", mberInfo);
        			}
        		}
        		
        		//mberInfo != null && mberInfo.get("mberTy").equals("2")
        		// 로그인 실패
        		if(mberInfo == null) {
        			result= "N";
       			 	//SSO로그인 상태로 변경
        			mberInfo = new HashMap<String,Object>();
        			mberInfo.put("mberId", ID);
        			mberInfo.put("mberNm", NAME_KOR);
        			
       			 	mberInfo.put("sysId", sysID);
       			 	Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
    			    //시스템명 설정
    			    commonMap.put("sysNm", sysInfo.get("sysNm"));
    			    
       			 	mberInfo.put("pkiDn", pkiDn);
       			 	mberInfo.put("deptCode", deptCode);
       			 	mberInfo.put("mberDupInfo", mberDupInfo);
       			 	
    				mberInfo.put("insttTy", "");
    				mberInfo.put("pstinst", "");
    				mberInfo.put("deptNm", "");
    				mberInfo.put("upperDeptNm", "");
    				// 재직중인 경상남도교육청 교직원 일 경우 교직원 타입 추가
    				if(pkiDn != null && pkiDn.equals("Y")) {
    					mberInfo.put("mberTy", "10"); // 임의번호(10) - 교직원
    				} else {
    					mberInfo.put("mberTy", "2"); // 일반
    				}
    				
    				SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));
       			    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
       			 	//result : N
       			 	session.setAttribute("loginMsg",result);
    				
       			// 회원 정보 존재
	        	} else {
	        		// 일반인일 경우
	        		if (deptCode == null 
	        		        || "NULL".equalsIgnoreCase(deptCode) 
	        		        || "0000000004".equals(deptCode)) {  // 일반
	        			mberInfo.put("mberId", ID);
	        			mberInfo.put("mberNm", NAME_KOR);
	       			 	mberInfo.put("deptCode", deptCode);
	       			 	mberInfo.put("mberDupInfo", mberDupInfo);
	    				mberInfo.put("pkiDn", pkiDn);
	    				
	    				mberInfo.put("insttTy", "");
	    				mberInfo.put("pstinst", "");
	    				mberInfo.put("deptNm", "");
	    				mberInfo.put("upperDeptNm", "");
	    				if(mberInfo.get("mberTy") == null || mberInfo.get("mberTy").equals("")) {
	    					mberInfo.put("mberTy", "2");
	    				}
		    				
		    		} else { // 기관
		    			mberInfo.put("mberId", ID);
	        			mberInfo.put("mberNm", NAME_KOR);
		    			mberInfo.put("deptCode", deptCode);
	       			 	mberInfo.put("mberDupInfo", mberDupInfo);
	    				mberInfo.put("pkiDn", pkiDn);
	    				mberInfo.put("pstinst", "");
	    				
	    				// 예전 ID의 경우 NAME_ENG 존재하지 않음
	    				// 기관/분원
	        			if((session.getAttribute("NAME_ENG") != null) && (!session.getAttribute("NAME_ENG").toString().toUpperCase().equals("NULL"))) {
	        				mberInfo.put("deptNm", session.getAttribute("NAME_ENG").toString());
	        			} else {
	        				mberInfo.put("deptNm", AddonUtil.nvlEmpty(""+mberInfo.get("sysNm")));
	        			}
	        			// 분원일 경우  upperDeptNm 존재함
	        			// 기관(분원일 경우)
	        			if((session.getAttribute("NAME_CHN") != null) && (!session.getAttribute("NAME_CHN").toString().toUpperCase().equals("NULL"))) {
	        				mberInfo.put("upperDeptNm", session.getAttribute("NAME_CHN").toString());	
	        			} else {
	        				mberInfo.put("upperDeptNm", "");
	        			}
	        			
	        			//mberInfo.put("mberTy", "4");
	    			}
	        		// 멤버타입은 디비에서 조회 한번 더 돌려서 값 담기.
	        		// 기관은 멤버타입 필요없음. 학교만 띄워줄것!
	        		
	        		
 	   		    	// 본인인증 확인 후 인증정보가 없는경우 인증등록 페이지로 이동 !!!!제외 
           			// login jsp 에 보내줄 사용자 정보 세팅
           		
   		    		// 해당 홈페이지 소속 회원정보가 없음 ( 승인정보  NULL, 기본 가입 시 승인정보는 'N' )
   		    		if ( mberInfo.get("confmYn") == null ) {
   		    			mberInfo.put("loginResult", "NM");
   		    			result = "NM";
   		    			 
   		    			// 회원 권한 체크
   		        		List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
   		        		if ( authList != null ){
   		        			 mberInfo.put("authList", authList);
   		        				 
   		        			 // 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
   		        			 if ( CommonAuth.hasCombineAuth(mberInfo) ) { 
   		        					  
   		        				  // 최상위 기관 소속 정보 설정
   		        				  commonMap.put("author", "apple");
   		        				  
   		        				  Map bestInsttInfo = commonService.selectMap("sch_lo_login.selectMberInfo", commonMap.getMap());
   		        				  
   		        				  // 최상위 소속 정보로 사용자정보 교체
   		        				  if ( bestInsttInfo != null ) {
   		        					  mberInfo = bestInsttInfo;
   		        					  
   		        					  mberInfo.put("deptCode", deptCode);
   		        					  mberInfo.put("mberDupInfo", mberDupInfo);
   		        					  mberInfo.put("pkiDn", pkiDn);
   		        					  mberInfo.put("pstinst", "");
									
   		        					  // 예전 ID의 경우 NAME_ENG 존재하지 않음
   		        					  // 기관/분원
   		        					  if((session.getAttribute("NAME_ENG") != null) && (!session.getAttribute("NAME_ENG").toString().toUpperCase().equals("NULL"))) {
   		        						  mberInfo.put("deptNm", session.getAttribute("NAME_ENG").toString());
   		        					  } else {
										mberInfo.put("deptNm", AddonUtil.nvlEmpty(""+mberInfo.get("sysNm")));
   		        					  }
   		        					  // 분원일 경우  upperDeptNm 존재함
   		        					  // 기관(분원일 경우)
   		        					  if((session.getAttribute("NAME_CHN") != null) && (!session.getAttribute("NAME_CHN").toString().toUpperCase().equals("NULL"))) {
   		        						  mberInfo.put("upperDeptNm", session.getAttribute("NAME_CHN").toString());	
   		        					  } else {
   		        						  mberInfo.put("upperDeptNm", "");
   		        					  }
   		        					   
   		        					   // 회원권한 세팅
   		        					   mberInfo.put("authList", authList);
   		        				  }
   		        				  
   		        				  // 관리자 접속 권한 설정
   		        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
   		        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
   		        				  session.setAttribute("path_se","sch");
   		        				  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
   		        				  
   		        				  // 승인 대기 회원 수 카운트
   			        			  Map mberCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectConfmCount", commonMap.getMap() );
   			        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
   			        			  SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
   			        			  
   		        			 }
   		        				
   		        			}
   		        			// 회원 권한 체크 종료
   		    		    	// 해당 소속정보 조회
   		        		
   		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
   		    		    	if(psitnInfo !=null){
   		    		    		mberInfo.put("info3", ""+psitnInfo.get("info3"));
   		    		    		mberInfo.put("info7", ""+psitnInfo.get("info7"));
   		    		    	}
   		    		      //mberInfo.put("result", result);
   		    		      session.setAttribute("loginMsg", result);
   		    			  // 세션에 사용자정보 세팅
   	        			  //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
   		    		      //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		    		      SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));
   		    		      session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		    		   
   	        			  //NM 개인정보동의(/시스템ID/sb/sbscrb/indvdlinfoAgerPage.do), 비밀번호 변경주기 체크 불필요 (/시스템ID/lo/login/updatePasswordAlert.do)
   	        			  //response.sendRedirect("/" + sysID + "/main.do");
   		    		      
   		    		// 해당 홈페이지 소속 회원정보 존재
   		    		} else {
   		    			
   		    			String confmYn = mberInfo.get("confmYn").toString();
   		    			
   		    			// 가입 승인 대기
   						if( confmYn.equals("N") ){  
   							result = "W";
   							
   							/* 
   							// 회원 권한 설정
   			        		List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
   			        		if ( authList != null ){
   			        			 // 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
   			        			 if ( CommonAuth.hasCombineAuth(mberInfo) ) { 
   			        					  
   			        				  // 최상위 기관 소속 정보 설정
   			        				  commonMap.put("author", "apple");
   			        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
   			        				  
   			        				  // 최상위 소속 정보로 사용자정보 교체
   			        				  if ( bestInsttInfo != null ) {
   			        					   mberInfo = bestInsttInfo;
   			        					   
   			        					   // 회원권한 세팅
   			        					   mberInfo.put("authList", authList);
   			        				  }
   			        				  
   			        				  // 관리자 접속 권한 설정
   			        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
   		    		      			  //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
   		    		      			  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
   			        				  
   			        				  // 승인 대기 회원 수 카운트
   				        			  Map mberCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectConfmCount", commonMap.getMap() );
   				        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
   			        			 } 
   			        				
   			        		} // 회원 권한 설정 종료
   			        		
   							
   		    		    	// 해당 소속정보 조회
   		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
   		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
   		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
   		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
   		    		    	}
   		    		    	
   							// 세션에 사용자정보 세팅
   		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
   		    		      	//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		    		      	SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   							*/

   							//기본정보설정
   		       			    //mberInfo.put("result", result);
   		       			    session.setAttribute("loginMsg", result);
   		       			 	//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
	   		    		    //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		       			    SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));
   		       			    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		       			 	// W
   		       			 	//return CommonUtil.alertException(response, "가입 승인대기 중입니다.", "/"+sysID+"/main.do"); 
   		       			    //response.sendRedirect("/" + sysID + "/main.do");
   		       			    mberInfo.put("joinInfo", "H");
   		       			    
   		        		// 가입 승인
   						} else if( confmYn.equals("Y") || confmYn.equals("H") ){
   							mberInfo.put("joinInfo", "Y");
   		    				result ="Y";
   		    				
   		        			// 회원그룹세팅
   		        			List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", commonMap.getMap());
   		        			if(  grpList != null ){
   		        				mberInfo.put("grpList", grpList);
   		        			}
   		        			
   		    		    	// 해당 소속정보 조회
   		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
   		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
   		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
   		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
   		    		    	}
   		    		    	
   		        			// 세션에 사용자정보 세팅
   		    		        mberInfo.put("result", result);
   		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
	   		    		    //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		    		        SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));
   		    		        session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
   		        			
   		    			}
   						
   						/**개인정보 제공 동의 주기 체크*/
   			    		//개인정보 동의 주기 체크 제외
   	        			/**개인정보 제공 동의 주기 체크 종료*/
   						
   						// 회원 권한 설정
	    				List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
		        		if ( authList != null ){
		        			 mberInfo.put("authList", authList);
		        		} 
			        	
   						/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트*/
	        			// 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
	        			// 추가획득정보 : 관리 홈페이지 시스템 정보 설정, 학급홈페이지 승인대기자, 학급관리공통코드
	        			if ( CommonAuth.hasHomeAdminAuth( mberInfo, sysID ) || CommonAuth.hasCombineAuth(mberInfo)) {
	        				  // 최상위 기관 소속 정보 설정
	        				  commonMap.put("author", "apple");
	        				  Map bestInsttInfo = commonService.selectMap("sch_lo_login.selectMberInfo", commonMap.getMap());
	        				  
	        				  // 최상위 소속 정보로 사용자정보 교체
	        				  if ( bestInsttInfo != null ) {
	        					  mberInfo = bestInsttInfo;
	        					   
	        					  mberInfo.put("deptCode", deptCode);
	        					  mberInfo.put("mberDupInfo", mberDupInfo);
	        					  mberInfo.put("pkiDn", pkiDn);
	        					  mberInfo.put("pstinst", "");
							
	        					  // 예전 ID의 경우 NAME_ENG 존재하지 않음
	        					  // 기관/분원
	        					  if((session.getAttribute("NAME_ENG") != null) && (!session.getAttribute("NAME_ENG").toString().toUpperCase().equals("NULL"))) {
	        						  mberInfo.put("deptNm", session.getAttribute("NAME_ENG").toString());
	        					  } else {
	        						  mberInfo.put("deptNm", AddonUtil.nvlEmpty(""+mberInfo.get("sysNm")));
	        					  }
	        					  // 분원일 경우  upperDeptNm 존재함
	        					  // 기관(분원일 경우)
	        					  if((session.getAttribute("NAME_CHN") != null) && (!session.getAttribute("NAME_CHN").toString().toUpperCase().equals("NULL"))) {
	        						  mberInfo.put("upperDeptNm", session.getAttribute("NAME_CHN").toString());	
	        					  } else {
	        						  mberInfo.put("upperDeptNm", "");
	        					  }
	        					  
	        					   // 회원권한 세팅
	        					   mberInfo.put("authList", authList);
	        				  }
	        				  
	        				 // 관리자 접속 설정
	        				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
	        				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
	        				 session.setAttribute("path_se","sch");
	        				 session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
	        				 
		        			 // 관리 홈페이지 시스템 정보 설정
	        				 commonMap.put("sysId", sysID);
		        			 Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
		        			
		        			 // 승인 대기 회원 수 카운트
	        				 Map mberCntInfo = (Map) commonService.selectObject("sch_lo_login.selectConfmCount", commonMap.getMap() );
	        				retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
		        			 
	        				 // 학급홈페이지 승인대기자
	        				 List clasCntInfo = commonService.selectList("sch_lo_login.selectConfClasCnt", mberInfo );
	        				retMap.put("clasCntInfo", clasCntInfo);
	        				 
	        				 // 학급관리공통코드
	        				 commonMap.put("cmmnCode", "clasGradeCode");
	        				 List clasGradeCode = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
	        				retMap.put("clasGradeCode", clasGradeCode);
	        				
		        			// 개인정보 제공 동의 설정
		        			int agreCycle = Integer.parseInt( globalsProperties.getProperty("Globals.indvdlInfoAgreCycle") );
		        			commonMap.put("agreCycle", agreCycle);
		        			
		        			// 기관코드 설정
		        			commonMap.put("insttCode", mberInfo.get("insttCode"));
	        				
	        				// 개인정보 제공 동의 주기  조회
		        			int agreCntInfo = (int) commonService.selectObject( "sch_lo_login.selectMberAgreAt", commonMap.getMap() );
		        			retMap.put("agreCnt", agreCntInfo);
		        			
		        			SystemSchSessionInfo.setSessionInfo(request, "SSmanageSysInfo", sysInfo);
	        				 
	        			}
	        			
	        			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트 종료*/
	        			if(mberInfo != null){
	        				String mberTy =AddonUtil.nvlEmpty(""+mberInfo.get("mberTy"));
	        				if(mberTy.equals("8") || mberTy.equals("3")){
	        					Map selectMap = new HashMap<>();
	        					selectMap.put("sysId",sysID);
	        					String year = CommonUtil.getYear();
	        					year = getSrchClasYear(year);
	        					selectMap.put("clasYear", year);
	        					selectMap.put("mberId", mberInfo.get("mberId"));
	        					List mberClas = commonService.selectList("sch_ms_sbscrb.selectMberClas", selectMap);
	        					if(mberClas.size() > 0){
	        						Map countMap = new HashMap<>();
	        						int clasCnt = 0;
	        						for(int i=0; i<mberClas.size(); i++){
	        							Map clasMap = (Map) mberClas.get(i);
	        							String clasCode= AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
	        							countMap.put("clasCode", clasCode);
	        							countMap.put("sysId", sysID);
   		        					int clasSsoCnt = (int) commonService.selectObject("sch_ms_sbscrb.selectCntClasSso", countMap);
   		        					clasCnt = clasCnt+clasSsoCnt;
	        						}
	        						retMap.put("clasCnt",clasCnt);
	        						
	        					}
	        					
	        				}
	        				Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
	        				List bbsAuthList = commonService.selectList("sch_lo_login.selectSttNttBbs", commonMap.getMap());
	        				List bbsList = new ArrayList<>(); 
	        				int k = 0;
	        				if(bbsAuthList.size()>0){
	        					for(int i=0;i<bbsAuthList.size(); i++){
	        						Map bbsAuth = (Map) bbsAuthList.get(i);
	        						String bbsPrpos = (String) bbsAuth.get("bbsPrpos");
	        						String bbsId =  bbsAuth.get("bbsId").toString() ;
	        						if(CommonAuth.hasManageBbsAuth(mberInfo, bbsAuth, sysInfo, bbsPrpos)){
	        							bbsList.add(k, bbsId);
	        							k++;
	        						}
	        					}
	        					commonMap.put("bbsList", bbsList);
	        					if(bbsList.size()>0){
	        						//신고센터 게시물 카운트
	        						List sttNtt = (List) commonService.selectList( "sch_lo_login.selectSttNttCount", commonMap.getMap() );
	        						retMap.put("sttNtt", sttNtt);
	        						int sttCnt = sttNtt.size();
	        						retMap.put("sttCnt", sttCnt);
	        					}
	        					
	        				}
	        			}
	        			SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
   						
   	        			
   		    		} // 해당 홈페이지 소속 회원정보 존재 종료
	   		    		
	   		    	// 본인인증 확인 종료
	   		    	
	   		    	/**비밀번호 변경 주기 체크*/
       			    //비밀번호 체크 제외
	       			/**비밀번호 변경 주기 체크 종료*/

        			} // 회원 정보 존재 종료
	
	        		//사용자 접속이력 SSO로그인시 공통적용
	        		insertMberAcces(mberInfo, "SSO", sysID, request);
	        		
	        		// SSO SNS_ID 배치텡이블 등록 
	    			
	    			String kakaoId = session.getAttribute("K_ID").toString();
	    			String googleId = session.getAttribute("G_ID").toString();
	    			String naverId = session.getAttribute("N_ID").toString();
	    			String italkId = session.getAttribute("I_ID").toString();
	    			int nullCnt = 0;
	    			
	    			if(kakaoId.toUpperCase().equals("NULL")) {
	    				nullCnt++;
	    			}
	    			
	    			if(googleId.toUpperCase().equals("NULL")) {
	    				nullCnt++;
	    			}
	    			
	    			if(naverId.toUpperCase().equals("NULL")) {
	    				nullCnt++;
	    			}
	    			
	    			if(italkId.toUpperCase().equals("NULL")) {
	    				nullCnt++;
	    			}
	    			
	    			if(!kakaoId.toUpperCase().equals("NULL") || !googleId.toUpperCase().equals("NULL") || !naverId.toUpperCase().equals("NULL") || !italkId.toUpperCase().equals("NULL")) {
	    				Map bachMap = new HashMap<>();
	    				String mberId = Objects.toString(mberInfo.get("mberId"),"");
	    				
	    				bachMap.put("mberId", mberId);
	    				bachMap.put("kakaoId", kakaoId);
	    				bachMap.put("googleId", googleId);
	    				bachMap.put("naverId", naverId);
	    				bachMap.put("italkId", italkId);
	    				
	    				// 배치테이블 존재여부 체크
	    				Map chkExistBachInfo = commonService.selectMap("sch_mm_mber.selectBachInfo", bachMap);
	    				if(chkExistBachInfo != null) {
	    					// SNS_ID UPDATE 및 배치여부 N처리
	    					
	    					String bKakaoId = Objects.toString(chkExistBachInfo.get("kakaoId"),"");
	    	    			String bGoogleId = Objects.toString(chkExistBachInfo.get("googleId"),"");
	    	    			String bNaverId = Objects.toString(chkExistBachInfo.get("naverId"),"");
	    	    			String bItalkId = Objects.toString(chkExistBachInfo.get("italkId"),"");
	    	    			int bNullNct = 0;
	    	    			
	    	    			if(bKakaoId.equals("")) {
	    	    				bNullNct++;
	    	    			}
	    	    			
	    	    			if(bGoogleId.equals("")) {
	    	    				bNullNct++;
	    	    			}
	    	    			
	    	    			if(bNaverId.equals("")) {
	    	    				bNullNct++;
	    	    			}
	    	    			
	    	    			if(bItalkId.equals("")) {
	    	    				bNullNct++;
	    	    			}
	    	    			
	    	    			// 로그인 시점의 SNS_ID 개수와 bacth테이블에 등록된 SNS_ID의 개수가 다르면 업데이트
	    	    			if(nullCnt != bNullNct) {
	    	    				commonService.updateQuery("sch_mm_mber.updateMberBachInfo", bachMap);
	    	    			}
	    					
	    				}else {
	    					// 배치테이블에 정보 등록
	    					commonService.insertQuery("sch_mm_mber.insertMberBachInfo", bachMap);
	    				}
	    				
	    			}
	    			
	    			// SSO SNS_ID 배치텡이블 등록 끝
	        		
	        		String url = session.getAttribute("CERTI_CALLURL") == null ? "/" + sysID + "/main.do" : WebFilterUtil.getFilePathFilter(session.getAttribute("CERTI_CALLURL").toString());
	        		//SSO로그인시 공통 페이지 이동
	        		response.sendRedirect(url);
	        		
    			}
    		} catch (IOException e) {
        		log.debug(" loLoginController[login] IOException : " + e.getMessage());
        	} catch (SQLException e) {
        		log.debug(" loLoginController[login] SQLException : " + e.getMessage());
        	}
        	
		return CommonUtil.alertException(response, "사용자 인증에 실패하였습니다.", "/"+sysID+"/main.do");    		
    }
	

//	protected String loginProc( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
//    	HttpSession session = request.getSession();
//    	Map<String,Object> mberInfo = null;
//    	String result = ""; // 로그인 구분값
//    	Map retMap = new HashMap();
//    	
//    	session.setAttribute("REFERER_SYSID", sysID);
//    	System.out.println("@@@login sysID :: "+sysID);
//    	
//    	try {
//    		/*
//    		// 세션에 저장된 이전접속정보
//    		String session_realReturnUrlInfo = "";
//    		// 이전도메인정보 획득
//    		String sso_realReturnPage = AddonUtil.nvlEmpty((String)session.getAttribute("sso_realReturnDomnInfo"));
//    		// 이전시스템정보 획득
//    		String sso_realReqSysId = AddonUtil.nvlEmpty((String)session.getAttribute("sso_realReqSysId"));
//    		// 대표도메인이 아닌경우 이전 도메인정보로 이동한다.
//    		if(!sso_realReturnPage.equals("") && !sso_realReqSysId.equals("")){
//    			String sso_sessionID = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("ID").toString()));
//    			String sso_sessionNM = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("NAME_KOR").toString()));
//    			String sso_successCode = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("SUCCESS_CODE").toString()));
//    			String r_sso_realReturnDomnInfo = CommonUtil.encryptAes(sso_realReturnPage);
//    			String r_sso_realReqSysId = CommonUtil.encryptAes(sso_realReqSysId);
//    			session.setAttribute("sso_realReturnDomnInfo",null);
//    			session.setAttribute("sso_realReqSysId",null);
//    			//response.sendRedirect(sso_realReturnPage+"/"+sso_realReqSysId+"/lo/login/loginProc.do?ntx="+sso_sessionID+"&ntp="+sso_sessionNM+"&ntl="+sso_successCode);
//    			//response.sendRedirect("/"+sysID+"/lo/login/loginProcs.do?ntx="+sso_sessionID+"&ntp="+sso_sessionNM+"&ntl="+sso_successCode+"&ntm="+r_sso_realReturnDomnInfo+"&ntn="+r_sso_realReqSysId);
//    			return "forward:/"+sysID+"/lo/login/loginProcs.do?ntx="+sso_sessionID+"&ntp="+sso_sessionNM+"&ntl="+sso_successCode+"&ntm="+r_sso_realReturnDomnInfo+"&ntn="+r_sso_realReqSysId; 
//    		}
//    		else{
//    			// "/lo/login/loginProcs.do"을 수행하지 않은 경우 체크하여 반드시 수행하도록 보정
//    			String actionCheck = AddonUtil.nvlEmpty((String)request.getParameter("ntf"),"N");
//    			if(actionCheck.equals("N")){
//        			String sso_sessionID = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("ID").toString()));
//        			String sso_sessionNM = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("NAME_KOR").toString()));
//        			String sso_successCode = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("SUCCESS_CODE").toString()));
//        			String r_sso_realReturnDomnInfo = CommonUtil.encryptAes(sso_realReturnPage);
//        			String r_sso_realReqSysId = CommonUtil.encryptAes(sso_realReqSysId);
//    				return "forward:/"+sysID+"/lo/login/loginProcs.do?ntx="+sso_sessionID+"&ntp="+sso_sessionNM+"&ntl="+sso_successCode+"&ntm="+r_sso_realReturnDomnInfo+"&ntn="+r_sso_realReqSysId;
//    			}
//    			// 대표도메인이 아닌 도메인으로 접속하여 리턴정보가 있을 경우 해당 정보로 로그인정보를 설정한다.
//    			String sso_sessionID = AddonUtil.nvlEmpty(""+request.getParameter("ntx"));
//    			if(!sso_sessionID.equals("")){
//    				sso_sessionID = CommonUtil.decryptAes(sso_sessionID);
//    			}
//    			String sso_sessionNM = AddonUtil.nvlEmpty(""+request.getParameter("ntp"));
//    			if(!sso_sessionNM.equals("")){
//    				sso_sessionNM = CommonUtil.decryptAes(sso_sessionNM);
//    			}
//    			String sso_successCode = AddonUtil.nvlEmpty(""+request.getParameter("ntl"));
//    			if(!sso_successCode.equals("")){
//    				sso_successCode = CommonUtil.decryptAes(sso_successCode);
//    			}
//    			if(!sso_sessionID.equals("") && !sso_sessionNM.equals("") && !sso_successCode.equals("")){
//	    			session.setAttribute("ID", sso_sessionID);
//	    			session.setAttribute("NAME_KOR", sso_sessionNM);
//	    			session.setAttribute("SUCCESS_CODE", sso_successCode);
//	    			session_realReturnUrlInfo = AddonUtil.nvlEmpty(""+session.getAttribute("realReturnUrlInfo"));
//	    			session.setAttribute("realReturnUrlInfo",null);
//    			}
//	    		
//	    		//log.debug("SSO id: "+session.getAttribute("ID").toString());
//	        	//log.debug("SSO nm: "+session.getAttribute("NAME_KOR").toString());
//	        	
//	    		// 인증성공후 이동할 리턴URL설정
//	    		String realReturnUrl = "/" + sysID + "/main.do";
//	    		if(!session_realReturnUrlInfo.equals("")){
//	    			realReturnUrl = session_realReturnUrlInfo;
//	    		}
//	    		String authReturnUrl = AddonUtil.nvlEmpty(""+session.getAttribute("authReturnUrl"));
//	    		if(!authReturnUrl.equals("")){
//	    			realReturnUrl = authReturnUrl;
//	    		}
//	    		session.setAttribute("authReturnUrl",null);
//	    		commonMap.put("sysId", sysID);
//    		 	*/
//    		
//    		    // 직접호출방식으로 변경
//	    		// 인증성공후 이동할 리턴URL설정
//	    		String realReturnUrl = "/" + sysID + "/main.do";
//	    		String authReturnUrl = AddonUtil.nvlEmpty(""+session.getAttribute("authReturnUrl"));
//	    		if(!authReturnUrl.equals("")){
//	    			realReturnUrl = authReturnUrl;
//	    		}
//	    		session.setAttribute("authReturnUrl",null);
//	    		commonMap.put("sysId", sysID);
//	    	
//	    		// 로그인체크정보
//	    		String ID = AddonUtil.nvlEmpty(""+session.getAttribute("ID"));
//	    		String NAME_KOR = AddonUtil.nvlEmpty(""+session.getAttribute("NAME_KOR"));
//	    		String SUCCESS_CODE =  AddonUtil.nvlEmpty(""+session.getAttribute("SUCCESS_CODE"));
//	    		
//	    		// 타사이트 로그인용 암호화세션정보체크
//	    		String sso_sessionID =  AddonUtil.nvlEmpty(""+session.getAttribute("sso_sessionID"));
//	    		String sso_sessionNM = AddonUtil.nvlEmpty(""+session.getAttribute("sso_sessionNM"));
//	    		String sso_successCode = AddonUtil.nvlEmpty(""+session.getAttribute("sso_successCode"));
//	    		// 암호화세션이 없을 경우 기존 로그인체크정보를 암호화하여 다시 세션에 저장한다.
//	    		if(!ID.equals("") && !NAME_KOR.equals("") && !SUCCESS_CODE.equals("")){
//		    		if(sso_sessionID.equals("") || sso_sessionNM.equals("") || sso_successCode.equals("")){
//		    			sso_sessionID = CommonUtil.encryptAes(ID);
//		    			sso_sessionNM = CommonUtil.encryptAes(NAME_KOR);
//		    			sso_successCode = CommonUtil.encryptAes(SUCCESS_CODE);
//		    			session.setAttribute("sso_sessionID",sso_sessionID);
//		    			session.setAttribute("sso_sessionNM",sso_sessionNM);
//		    			session.setAttribute("sso_successCode",sso_successCode);
//		    		}
//    			}
//	    		// 지원센터 홈페이지일 경우에만 해당하도록 제한
//	    		String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
//	    		if(serverName.equals("helpsc.cne.go.kr")){
//	    			// 로그인용암호화 파라미터가 존재할 경우 복호화성공유무를 체크하여 해당정보로 교체
//		    		String param_sso_sessionID =  AddonUtil.nvlEmpty(""+request.getParameter("ntx"));
//		    		String param_sso_sessionNM = AddonUtil.nvlEmpty(""+request.getParameter("ntp"));
//		    		String param_sso_successCode = AddonUtil.nvlEmpty(""+request.getParameter("ntl"));
//		    		if(!param_sso_sessionID.equals("") && !param_sso_sessionNM.equals("") && !param_sso_successCode.equals("")){
//		    			if(AddonUtil.decryptAesChecker(param_sso_sessionID) 
//		    					&& AddonUtil.decryptAesChecker(param_sso_sessionNM) 
//		    					&& AddonUtil.decryptAesChecker(param_sso_successCode)){
//		    				ID = CommonUtil.decryptAes(param_sso_sessionID);
//		    				NAME_KOR = CommonUtil.decryptAes(param_sso_sessionNM);
//		    				SUCCESS_CODE = CommonUtil.decryptAes(param_sso_successCode);
//		        			session.setAttribute("ID", ID);
//		        			session.setAttribute("NAME_KOR", NAME_KOR);
//		        			session.setAttribute("SUCCESS_CODE", SUCCESS_CODE);
//		    			}
//		    		}
//	    		}
//    			
//	    		// 시스템 정보 체크 및 획득
//				Map SSsysInfo = SystemSchSessionInfo.getSystemInfo(sysID);
//				if(SSsysInfo == null){
//					Map<String,String> paramMap = new HashMap<String,String>();
//					paramMap.put("sysId", sysID);
//					SSsysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
//	    			session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+sysID,SSsysInfo);
//				} else {
//					session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+sysID,SSsysInfo);
//				}
//				
//	    		// ID,NAME_KOR,NAME_ENG,NAME_CHN,DEPARTCODE
//	    		// 아이디, 성명(부서), 기관/분원, 기관(분원일 경우), 부서코드,
//	    		//String SUCCESS_CODE = session.getAttribute("SUCCESS_CODE")==null ? "" : session.getAttribute("SUCCESS_CODE").toString();
//	    		
//	    		if (SUCCESS_CODE.equals("1")) {
//	    			//성공일경우
//	    			mberInfo = new HashMap<String,Object>();
//	    			
//	    			//commonMap.put("mberId", session.getAttribute("ID").toString());
//	    			commonMap.put("mberId", ID);
//	    			//회원id로 회원값 조회
//	
//	    			//현재 지원센터 로그인 조회 부분 적용
//	    			// 일반 로그인 체크
//	    			// 사용자 정보 조회 ( 아이디, 비밀번호, 시스템아이디 조회 )
//	        		mberInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap());
//	        		// 해당 홈페이지에 대한 가입 정보 없을 경우
//	        		if ( mberInfo == null ) {
//	        			// 회원 정보 조회 ( 아이디, 비밀번호 조회 )
//	         			mberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", commonMap.getMap());
//	         			// 회원가입정보없음으로 체크
//	         			if(mberInfo != null){
//	         				mberInfo.put("joinInfo", "N");
//	         			}
//	        		} // 해당 홈페이지에 대한 가입 정보 없을 경우 종료
//	        		// 일반 로그인 체크 종료
//	        		
//	        		// 회원명 비교 및 동기화
//	        		if( mberInfo != null ){
//	        			String mberNm = AddonUtil.nvlEmpty(""+mberInfo.get("mberNm"));
//	        			//String NAME_KOR = AddonUtil.nvlEmpty(""+session.getAttribute("NAME_KOR").toString());
//	        			String mberId = AddonUtil.nvlEmpty(""+mberInfo.get("mberId"));
//	        			if(!mberNm.equals("") && !mberNm.equals(NAME_KOR) && NAME_KOR.indexOf("?") < 0 && NAME_KOR.indexOf("？") < 0
//	        				&& !mberId.equals("webmaster1") && !mberId.equals("webmaster2") && !mberId.equals("webmaster3")
//	        				&& !mberId.equals("webmaster4") && !mberId.equals("webmaster5") && !mberId.equals("webmaster6")
//	        				&& !mberId.equals("webmaster7") && !mberId.equals("webmaster8") && !mberId.equals("webmaster9"))
//	        			{
//	        				// 사용자이름변경
//	        				mberInfo.put("mberNm",NAME_KOR);
//	        				commonService.updateQuery("sch_lo_login.updateMberNmInfo", mberInfo);
//	        				
//	        	    		//** 이력등록 시작 *//
//	        	    		//이력정보 설정
//	        				mberInfo.put("histUsid", "SYSTEM");
//	        				mberInfo.put("histUsnm", "회원명 자동동기화 (기존:"+mberNm+", 변경:"+NAME_KOR+")");
//	        				mberInfo.put("histUsip", CommonUtil.getPublicIpByUser(request));
//	        				mberInfo.put("histTy", "U");
//	        				
//	        				//사용자 관리 이력 등록
//	        				commonService.insertQuery("sch_mb_mberhist.insertMberHist", mberInfo);
//	        				//** 이력 등록 종료 *//
//	        			}
//	        			
//	        			//예약 api 테스트중
//	        			String mberDupInfo = session.getAttribute("DI").toString();
//	        			if((mberDupInfo != null) && (!mberDupInfo.toUpperCase().equals("NULL"))) {
//	        				mberInfo.put("mberDupInfo", mberDupInfo);
//	        			} else {
//	        				mberInfo.put("mberDupInfo", "");
//	        			}
//	        		}
//	        		
//	        		if(  mberInfo == null ) { // 로그인 실패  
//	        			result= "N";
//	       			 	//SSO로그인 상태로 변경
//	        			mberInfo = new HashMap<String,Object>();
//	       			 	//mberInfo.put("mberId", session.getAttribute("ID").toString());
//	        			mberInfo.put("mberId", ID);
//	       			 	//mberInfo.put("mberNm", session.getAttribute("NAME_KOR").toString());
//	        			mberInfo.put("mberNm", NAME_KOR);
//	       			 	mberInfo.put("sysId", sysID);
//	       			 	//시스템 이름 조회
//	       			    commonMap.put("sysId", sysID);
//	       			    Map sysInfo = commonService.selectMap("sch_sm_sys.selectInstSmInfo", commonMap.getMap());
//	       			    //시스템명 설정
//	       			    commonMap.put("sysNm", sysInfo.get("sysNm"));
//	
//	       			    //mberInfo.put("result", result);
//	       			 	//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
//	       			    //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, LoginVO.transLoginVO(mberInfo));
//	       			    SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//	       			 	//result : N
//	       			 	session.setAttribute("loginMsg",result);
//	       			 	
//	       			 	//회원정보가 없는경우 접속로그 쌓을지 여부 확인 필요.
//	       			    //response.sendRedirect("/" + sysID + "/main.do");
//	       			    //return "forward:/"+sysID+"/main.do";
//	       			 	//return CommonUtil.alertException(response, sysInfo.get("sysNm")+" 가입정보가 없습니다.", "/"+sysID+"/main.do"); 
//	       			 
//		       		// 회원 정보 존재
//		       		} else {
//	 	   		    	// 본인인증 확인 후 인증정보가 없는경우 인증등록 페이지로 이동 !!!!제외 
//	
//		           			// login jsp 에 보내줄 사용자 정보 세팅
//		           			commonMap.put("mberId", mberInfo.get("mberId"));
//		           		
//		   		    		// 해당 홈페이지 소속 회원정보가 없음 ( 승인정보  NULL, 기본 가입 시 승인정보는 'N' )
//		   		    		if ( mberInfo.get("confmYn") == null ) {
//		   		    			  mberInfo.put("loginResult", "NM");
//		   		    			  result = "NM";
//		   		    			 
//		   		    			// 회원 권한 체크
//		   		        		List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
//		   		        		if ( authList != null ){
//		   		        			 mberInfo.put("authList", authList);
//		   		        				 
//		   		        			 // 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
//		   		        			 if ( CommonAuth.hasCombineAuth(mberInfo) ) { 
//		   		        					  
//		   		        				  // 최상위 기관 소속 정보 설정
//		   		        				  commonMap.put("author", "apple");
//		   		        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
//		   		        				  
//		   		        				  // 최상위 소속 정보로 사용자정보 교체
//		   		        				  if ( bestInsttInfo != null ) {
//		   		        					   mberInfo = bestInsttInfo;
//		   		        					   
//		   		        					   // 회원권한 세팅
//		   		        					   mberInfo.put("authList", authList);
//		   		        				  }
//		   		        				  
//		   		        				  // 관리자 접속 권한 설정
//		   		        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
//		   		        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
//		   		        				  session.setAttribute("path_se","sch");
//		   		        				  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
//		   		        				  
//		   		        				  // 승인 대기 회원 수 카운트
//		   			        			  Map mberCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectConfmCount", commonMap.getMap() );
//		   			        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
//		   			        		 	 SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
//		   			        			  
//		   		        			 }else{
//		   		        				  // 기관 소속 정보 설정
//		   		        				  //Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
//		   		        			 }
//		   		        				
//		   		        			}
//			   		        		else{
//			   		        			// 기관 소속 정보 설정
//		   		        				//Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
//			   		        		}
//		   		        			// 회원 권한 체크 종료
//		   		    		    	// 해당 소속정보 조회
//		   		        		
//		   		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
//		   		    		    	if(psitnInfo !=null){
//		   		    		    		mberInfo.put("info3", ""+psitnInfo.get("info3"));
//		   		    		    		mberInfo.put("info7", ""+psitnInfo.get("info7"));
//		   		    		    	}
//		   		    		      //mberInfo.put("result", result);
//		   		    		      session.setAttribute("loginMsg",result);
//		   		    			  // 세션에 사용자정보 세팅
//		   	        			  //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
//		   		    		      //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		    		      SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		    		   
//		   	        			  //NM 개인정보동의(/시스템ID/sb/sbscrb/indvdlinfoAgerPage.do), 비밀번호 변경주기 체크 불필요 (/시스템ID/lo/login/updatePasswordAlert.do)
//		   	        			  //response.sendRedirect("/" + sysID + "/main.do");
//		   		    		// 해당 홈페이지 소속 회원정보 존재
//		   		    		} else {
//		   		    			
//		   		    			String confmYn = mberInfo.get("confmYn").toString();
//		   		    			
//		   		    			// 가입 승인 대기
//		   						if( confmYn.equals("N") ){  
//		   							result = "W";
//		   							
//		   							/* 
//		   							// 회원 권한 설정
//		   			        		List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
//		   			        		if ( authList != null ){
//		   			        			 // 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
//		   			        			 if ( CommonAuth.hasCombineAuth(mberInfo) ) { 
//		   			        					  
//		   			        				  // 최상위 기관 소속 정보 설정
//		   			        				  commonMap.put("author", "apple");
//		   			        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
//		   			        				  
//		   			        				  // 최상위 소속 정보로 사용자정보 교체
//		   			        				  if ( bestInsttInfo != null ) {
//		   			        					   mberInfo = bestInsttInfo;
//		   			        					   
//		   			        					   // 회원권한 세팅
//		   			        					   mberInfo.put("authList", authList);
//		   			        				  }
//		   			        				  
//		   			        				  // 관리자 접속 권한 설정
//		   			        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
//		   		    		      			  //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
//		   		    		      			  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
//		   			        				  
//		   			        				  // 승인 대기 회원 수 카운트
//		   				        			  Map mberCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectConfmCount", commonMap.getMap() );
//		   				        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
//		   			        			 } 
//		   			        				
//		   			        		} // 회원 권한 설정 종료
//		   			        		
//		   							
//		   		    		    	// 해당 소속정보 조회
//		   		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
//		   		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
//		   		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
//		   		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
//		   		    		    	}
//		   		    		    	
//		   							// 세션에 사용자정보 세팅
//		   		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
//		   		    		      	//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		    		      	SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   							*/
//	
//		   							//기본정보설정
//		   		       			    //mberInfo.put("result", result);
//		   		       			    session.setAttribute("loginMsg",result);
//		   		       			 	//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
//			   		    		    //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		       			    SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		       			 	// W
//		   		       			 	//return CommonUtil.alertException(response, "가입 승인대기 중입니다.", "/"+sysID+"/main.do"); 
//		   		       			    //response.sendRedirect("/" + sysID + "/main.do");
//		   		       			    mberInfo.put("joinInfo", "H");
//		   		        		// 가입 승인
//		   						} else if( confmYn.equals("Y") || confmYn.equals("H") ){ 
//		   							mberInfo.put("joinInfo", "Y");
//		   		    				result ="Y";
//		   		    				
//		   		    				// 회원 권한 설정
//		   		    				List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
//		   			        		if ( authList != null ){
//		   			        			 mberInfo.put("authList", authList);
//		   			        		} 
//		   		        			
//		   		        			// 회원그룹세팅
//		   		        			List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", commonMap.getMap());
//		   		        			if(  grpList != null ){
//		   		        				mberInfo.put("grpList", grpList);
//		   		        			}
//		   		        			
//		   		    		    	// 해당 소속정보 조회
//		   		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
//		   		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
//		   		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
//		   		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
//		   		    		    	}
//		   		    		    	
//		   		        			// 세션에 사용자정보 세팅
//		   		    		        mberInfo.put("result", result);
//		   		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
//			   		    		    //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		    		        SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
//		   		        			
//		   		        			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트*/
//		   		        			// 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
//		   		        			// 추가획득정보 : 관리 홈페이지 시스템 정보 설정, 학급홈페이지 승인대기자, 학급관리공통코드
//		   		        			if ( CommonAuth.hasHomeAdminAuth( mberInfo, sysID ) || CommonAuth.hasCombineAuth(mberInfo)) {
//		   		        				  // 최상위 기관 소속 정보 설정
//		   		        				  commonMap.put("author", "apple");
//		   		        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap());
//		   		        				  
//		   		        				  // 최상위 소속 정보로 사용자정보 교체
//		   		        				  if ( bestInsttInfo != null ) {
//		   		        					   mberInfo = bestInsttInfo;
//		   		        					   
//		   		        					   // 회원권한 세팅
//		   		        					   mberInfo.put("authList", authList);
//		   		        				  }
//		   		        				  
//		   		        				 // 관리자 접속 설정
//		   		        				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
//		   		        				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
//		   		        				  session.setAttribute("path_se","sch");
//		   		        				 session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
//		   		        				 
//		   			        			 // 관리 홈페이지 시스템 정보 설정
//		   		        				 commonMap.put("sysId", sysID);
//		   			        			 Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
//		   			        			
//		   			        			 // 승인 대기 회원 수 카운트
//		   		        				 Map mberCntInfo = (Map) commonService.selectObject("sch_lo_login.selectConfmCount", commonMap.getMap() );
//		   		        				retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
//		   			        			 
//		   		        				 // 학급홈페이지 승인대기자
//		   		        				 List clasCntInfo = commonService.selectList("sch_lo_login.selectConfClasCnt", mberInfo );
//		   		        				retMap.put("clasCntInfo", clasCntInfo);
//		   		        				 
//		   		        				 // 학급관리공통코드
//		   		        				 commonMap.put("cmmnCode", "clasGradeCode");
//		   		        				 List clasGradeCode = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
//		   		        				retMap.put("clasGradeCode", clasGradeCode);
//		   		        				
//		   			        			// 개인정보 제공 동의 설정
//		   			        			int agreCycle = Integer.parseInt( globalsProperties.getProperty("Globals.indvdlInfoAgreCycle") );
//		   			        			commonMap.put("agreCycle", agreCycle);
//		   			        			
//		   			        			// 기관코드 설정
//		   			        			commonMap.put("insttCode", mberInfo.get("insttCode"));
//		   		        				
//		   		        				// 개인정보 제공 동의 주기  조회
//		   			        			int agreCntInfo = (int) commonService.selectObject( "sch_lo_login.selectMberAgreAt", commonMap.getMap() );
//		   			        			retMap.put("agreCnt", agreCntInfo);
//		   			        			
//		   			        			SystemSchSessionInfo.setSessionInfo(request, "SSmanageSysInfo", sysInfo);
//		   		        				 
//		   		        				
//		   		        				 
//		   		        				 
//		   		        			}
//		   		        			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트 종료*/
//		   		        			if(mberInfo != null){
//		   		        				String mberTy =AddonUtil.nvlEmpty(""+mberInfo.get("mberTy"));
//		   		        				if(mberTy.equals("8") || mberTy.equals("3")){
//		   		        					Map selectMap = new HashMap<>();
//		   		        					selectMap.put("sysId",sysID);
//		   		        					String year = CommonUtil.getYear();
//		   		        					year = getSrchClasYear(year);
//		   		        					selectMap.put("clasYear", year);
//		   		        					selectMap.put("mberId", mberInfo.get("mberId"));
//		   		        					List mberClas = commonService.selectList("sch_ms_sbscrb.selectMberClas", selectMap);
//		   		        					if(mberClas.size() > 0){
//		   		        						Map countMap = new HashMap<>();
//		   		        						int clasCnt = 0;
//		   		        						for(int i=0; i<mberClas.size(); i++){
//		   		        							Map clasMap = (Map) mberClas.get(i);
//		   		        							String clasCode= AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
//		   		        							countMap.put("clasCode", clasCode);
//		   		        							countMap.put("sysId", sysID);
//				   		        					int clasSsoCnt = (int) commonService.selectObject("sch_ms_sbscrb.selectCntClasSso", countMap);
//				   		        					clasCnt = clasCnt+clasSsoCnt;
//		   		        						}
//		   		        						retMap.put("clasCnt",clasCnt);
//		   		        						
//		   		        					}
//		   		        					
//		   		        				}
//		   		        				Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
//				        				List bbsAuthList = commonService.selectList("sch_lo_login.selectSttNttBbs", commonMap.getMap());
//				        				List bbsList = new ArrayList<>(); 
//				        				int k = 0;
//		   		        				if(bbsAuthList.size()>0){
//		   		        					for(int i=0;i<bbsAuthList.size(); i++){
//		   		        						Map bbsAuth = (Map) bbsAuthList.get(i);
//		   		        						String bbsPrpos = (String) bbsAuth.get("bbsPrpos");
//		   		        						String bbsId =  bbsAuth.get("bbsId").toString() ;
//		   		        						if(CommonAuth.hasManageBbsAuth(mberInfo, bbsAuth, sysInfo, bbsPrpos)){
//		   		        							bbsList.add(k, bbsId);
//		   		        							k++;
//		   		        						}
//		   		        					}
//		   		        					commonMap.put("bbsList", bbsList);
//		   		        					if(bbsList.size()>0){
//		   		        						//신고센터 게시물 카운트
//		   		        						List sttNtt = (List) commonService.selectList( "sch_lo_login.selectSttNttCount", commonMap.getMap() );
//		   		        						retMap.put("sttNtt", sttNtt);
//		   		        						int sttCnt = sttNtt.size();
//		   		        						retMap.put("sttCnt", sttCnt);
//		   		        					}
//		   		        					
//		   		        			}
//		   		        			}
//		   		        			SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
//		   		        			
//		   		    			}
//		   						
//		   						/**개인정보 제공 동의 주기 체크*/
//		   			    		//개인정보 동의 주기 체크 제외
//		   	        			/**개인정보 제공 동의 주기 체크 종료*/
//		   	        			
//		   		    		} // 해당 홈페이지 소속 회원정보 존재 종료
//		   		    		
//		   		    	// 본인인증 확인 종료
//		   		    	
//		   		    	/**비밀번호 변경 주기 체크*/
//	       			    //비밀번호 체크 제외
//		       			/**비밀번호 변경 주기 체크 종료*/
//	
//	        			} // 회원 정보 존재 종료
//	
//	        		//사용자 접속이력 SSO로그인시 공통적용
//	        		insertMberAcces(mberInfo, "SSO", sysID, request);
//	        		
//	        		//SSO로그인시 공통 페이지 이동
//	        		response.sendRedirect(realReturnUrl);
//	        		
//	    			} 
//    			//}
//    		//SSO성공인 경우 
//    		} catch (IOException e) {
//        		log.debug(" loLoginController[login] IOException : " + e.getMessage());
//        	} catch (SQLException e) {
//        		log.debug(" loLoginController[login] SQLException : " + e.getMessage());
//        	}
//        	
//		return CommonUtil.alertException(response, "사용자 인증에 실패하였습니다.", "/"+sysID+"/main.do");    		
//    }
	
	/**
	 * 학교조회년도 보정 *AddonCommon*
	 * @param srchClasYear
	 * @return
	 */
    protected String getSrchClasYear(String srchClasYear)  {
        // 현재 년도 입력
        String year = CommonUtil.getYear();
        // 매해 1,2월의 경우 지난년도의 학급이 유지됨으로 자동변경
        if(AddonUtil.find(CommonUtil.getMonth(),"/01") || AddonUtil.find(CommonUtil.getMonth(),"/02")){
            year = ""+(Integer.parseInt(year)-1);
        }
        srchClasYear =  year;
            
        return srchClasYear;
    }
    
    public String loginProcException( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  {
		return loginProc( sysID,request, response, commonMap, model );
	}
    
    public void loginAdm( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model )  { 
    	HttpSession session = request.getSession();
    	Map<String,Object> mberInfo = null;
    	String result = ""; // 로그인 구분값
    	Map retMap = new HashMap();
    	
    	// 시스템아이디 입력
    	commonMap.put("sysId", sysID);
    	
    	try {
    		// 로그인정보 변환
    		commonMap = loginInfoConverterCommonMap(commonMap);
    		if(commonMap != null) {
	    		/** 회원 기본 정보 조회 시작 */
	    		// 교직원 인증 로그인
	    		if(commonMap.get("loginType")!=null && commonMap.get("loginType").equals("1")){
	    			// 암호화
	        		mberInfo = commonService.selectMap("sch_lo_login.selectMberInfoForCertiKey", commonMap.getMap());
	        	// 일반 로그인 체크
	    		} else {
	    			
	    			// 암호화
	        		commonMap.put("mberPassword", CommonUtil.encryptSha((String)commonMap.get("mberPassword")));
	        		
	        		// 사용자 정보 조회 ( 아이디, 비밀번호, 시스템아이디 조회 )
	        		if(sysID.equals("dreameon")) {
						List mberList = commonService.selectList( "sch_lo_login.selectMberInfo", commonMap.getMap());
						for(int i=0; i<mberList.size(); i++) {
							Map info = (Map) mberList.get(i);
							//없으면 첫번째 sysId 적용
							if(i == 0) {
								mberInfo = info;
							}
							// 즐겨찾기 설정된 sysId 적용
							if(info.get("bookmrkYn") != null && "Y".equals(info.get("bookmrkYn").toString())) {
								mberInfo = info;
							}
						}
					} else {
						mberInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap());
					}
	        		
	        		// 해당 홈페이지에 대한 가입 정보 없을 경우
	        		if ( mberInfo == null ) {
	        			
	        			// 회원 정보 조회 ( 아이디, 비밀번호 조회 )
	         			mberInfo = commonService.selectMap( "sch_lo_login.selectMberBaseInfo", commonMap.getMap() );
	         			// 회원가입정보없음으로 체크
	         			if(mberInfo != null){
	         				mberInfo.put("joinInfo", "N");                                                                                                                                                                                                                                                                                                                                           
	         			}
	        		} // 해당 홈페이지에 대한 가입 정보 없을 경우 종료
	        	
	    		} // 일반 로그인 체크 종료                                                                                                                                                                
    		}
    		
    		/** 회원 기본 정보 조회 종료 */
    		if(  mberInfo == null ) { // 로그인 실패  
    			 result = "N";
    			 
    		// 회원 정보 존재
    		} else {
		    	// 본인인증 확인 후 인증정보가 없는경우 인증등록 페이지로 이동
		    	//if( mberInfo.get("ciKey") == null || mberInfo.get("ciKey").equals("") ){
		    	//	retMap.put("checkStr", CommonUtil.encryptAes(""+mberInfo.get("mberId") ) );
		    	//	result = "C";
		    		 
		    	//} else {
        			//@@@@@@@@@@@@@@@@@@@@@여기부터 다시 봥
	    			/** 통합포탈 - 소속 홈페이지 조회*/
					if(sysID.equals("dreameon")) {
						mberInfo.put("markYn", "Y");
						Map usrSysInfo = commonService.selectMap("sch_sb_sbscrb.selectMberSysList", mberInfo);

						// 선택된 소속 학교가 없는 경우
						if ( usrSysInfo == null ) {
							mberInfo.put("markYn", "N");
							usrSysInfo = commonService.selectMap("sch_sb_sbscrb.selectMberSysList", mberInfo);
						}

						session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_usrSysInfo_sch", usrSysInfo);
						mberInfo.remove("markYn");
					}
    			
        			// login jsp 에 보내줄 사용자 정보 세팅
        			commonMap.put("mberId", mberInfo.get("mberId"));
		    		// 해당 홈페이지 소속 회원정보가 없음 ( 승인정보  NULL, 기본 가입 시 승인정보는 'N' )
		    		if ( mberInfo.get("confmYn") == null ) {
		    			  mberInfo.put("loginResult", "NM");
		    			  result = "NM";
		    			 
		    			// 회원 권한 체크
		        		List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
		        		if ( authList != null ){
		        			 mberInfo.put("authList", authList);
		        				 
		        			 // 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
		        			 if ( CommonAuth.hasCombineAuth(mberInfo) ) { 
		        					  
		        				  // 최상위 기관 소속 정보 설정
		        				  commonMap.put("author", "apple");
		        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
		        				  
		        				  // 최상위 소속 정보로 사용자정보 교체
		        				  if ( bestInsttInfo != null ) {
		        					   mberInfo = bestInsttInfo;
		        					   
		        					   // 회원권한 세팅
		        					   mberInfo.put("authList", authList);
		        				  }
		        				  
		        				  // 관리자 접속 권한 설정
		        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
		   		    		      //session.setAttribute(session.getId()+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
		        				  session.setAttribute("path_se","sch");
		        				  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
		        				  
		        				  // 승인 대기 회원 수 카운트
			        			  Map mberCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectConfmCount", commonMap.getMap() );
			        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
			        			  SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
		        			 }else{
		        				// 기관 소속 정보 설정
   		        				//Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
		        			 }
		        				
		        			}else{
		        				// 기관 소속 정보 설정
   		        				//Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
		        			}
		        		
		        			// 회원 권한 체크 종료
		        		
		    		    	// 해당 소속정보 조회
		        		
		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
		    		    	if(psitnInfo !=null){
		    		    		mberInfo.put("info3", ""+psitnInfo.get("info3"));
		    		    		mberInfo.put("info7", ""+psitnInfo.get("info7"));
		    		    	}
		    		    	
		    			  // 세션에 사용자정보 세팅
	        			  //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
   		    		      //session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, LoginVO.transLoginVO(mberInfo));
	    		    	  SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
	    		    	
		    		// 해당 홈페이지 소속 회원정보 존재
		    		} else {
		    			String confmYn = mberInfo.get("confmYn").toString();
		    			// 가입 승인 대기
						if( confmYn.equals("N") ){  
							mberInfo.put("joinInfo", "H");
							result = "W";
							
							
							// 회원 권한 설정
			        		List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
			        		if ( authList != null ){
			        			 // 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
			        			 if ( CommonAuth.hasCombineAuth(mberInfo) ) { 
			        					  
			        				  // 최상위 기관 소속 정보 설정
			        				  commonMap.put("author", "apple");
			        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap() );
			        				  
			        				  // 최상위 소속 정보로 사용자정보 교체
			        				  if ( bestInsttInfo != null ) {
			        					   mberInfo = bestInsttInfo;
			        					   
			        					   // 회원권한 세팅
			        					   mberInfo.put("authList", authList);
			        				  }
			        				  
			        				  // 관리자 접속 권한 설정
			        				  //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
	   		    		      		  //session.setAttribute(session.getId()+"_SSmberInfo_apple", LoginVO.transLoginVO(mberInfo));
			        				  session.setAttribute("path_se","sch");
	   		    		      		  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
			        				  
			        				  // 승인 대기 회원 수 카운트
				        			  Map mberCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectConfmCount", commonMap.getMap() );
				        			  retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
				        			  SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
			        			 } 
			        				
			        		} // 회원 권한 설정 종료
			        		
							
		    		    	// 해당 소속정보 조회
		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
		    		    	}
		    		    	
							// 세션에 사용자정보 세팅
		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
		        			SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
							
							
		        		// 가입 승인
						} else if( confmYn.equals("Y") || confmYn.equals("H")){ 
							mberInfo.put("joinInfo", "Y");
		    				result ="Y";
		    				// 회원 권한 설정
		    				List authList = commonService.selectList("sch_lo_login.selectAllAuthList", commonMap.getMap());
			        		if ( authList != null ){
			        			 mberInfo.put("authList", authList);
			        		} 
		        			// 회원그룹세팅
		        			List grpList = commonService.selectList("sch_lo_login.selectMberGrpList", commonMap.getMap());
		        			if(  grpList != null ){
		        				mberInfo.put("grpList", grpList);
		        			}
		    		    	// 해당 소속정보 조회
		    		    	Map psitnInfo = (Map) commonService.selectObject( "sch_lo_login.selectPsitnInfo", commonMap.getMap() );
		    		    	if(psitnInfo !=null && !AddonUtil.nvlEmpty((String)psitnInfo.get("info3")).equals("") && !AddonUtil.nvlEmpty((String)psitnInfo.get("info7")).equals("")){
		    		    		mberInfo.put("info3", psitnInfo.get("info3"));
		    		    		mberInfo.put("info7", psitnInfo.get("info7"));
		    		    	}
		    		    	mberInfo.put("pathSe", "sch");
		        			// 세션에 사용자정보 세팅
		        			//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, mberInfo);
   		    		      	//session.setAttribute(session.getId()+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
							SystemSchSessionInfo.setDupMemberId(request,""+mberInfo.get("mberId"));  
							session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+sysID, loLoginVO.transLoginVO(mberInfo));
		        				 
		        			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트*/
		        			// 총관리자( 시스템운영자, 통합관리자, 총관리자, 마스터 ) 체크
		        			// 추가획득정보 : 관리 홈페이지 시스템 정보 설정, 학급홈페이지 승인대기자, 학급관리공통코드
		        			if ( CommonAuth.hasHomeAdminAuth( mberInfo, sysID ) || CommonAuth.hasCombineAuth(mberInfo)) {
		        				  // 최상위 기관 소속 정보 설정
		        				  commonMap.put("author", "apple");
		        				  Map bestInsttInfo = commonService.selectMap( "sch_lo_login.selectMberInfo", commonMap.getMap());
		        				  // 최상위 소속 정보로 사용자정보 교체
		        				  if ( bestInsttInfo != null ) {
		        					   mberInfo = bestInsttInfo;
		        					   
		        					   // 회원권한 세팅
		        					   mberInfo.put("authList", authList);
		        				  }
		        				 // 관리자 접속 설정
		        				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", mberInfo);
		        				 //session.setAttribute(session.getId()+"_SSmberInfo_apple", loLoginVO.transLoginVO(mberInfo));
		        				 mberInfo.put("path_se", "sch");
		        				 session.setAttribute("path_se","sch");
		        				 session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch", loLoginVO.transLoginVO(mberInfo));
			        			 // 관리 홈페이지 시스템 정보 설정
		        				 commonMap.put("sysId", sysID);
		        				 
		        				 // 승인 대기 회원 수 카운트
		        				 Map mberCntInfo = (Map) commonService.selectObject("sch_lo_login.selectConfmCount", commonMap.getMap() );
		        				 retMap.put("mberCnt", mberCntInfo.get("confmCnt"));
	   		        				
		        				 // 학급홈페이지 승인대기자
		        				 List clasCntInfo = commonService.selectList("sch_lo_login.selectConfClasCnt", mberInfo );
		        				 retMap.put("clasCntInfo", clasCntInfo);
		        				 // 학급관리공통코드
		        				 commonMap.put("cmmnCode", "clasGradeCode");
		        				 List clasGradeCode = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
		        				 retMap.put("clasGradeCode", clasGradeCode);
			        			 Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
			        			// 개인정보 제공 동의 설정
			        			int agreCycle = Integer.parseInt( globalsProperties.getProperty("Globals.indvdlInfoAgreCycle") );
			        			commonMap.put("agreCycle", agreCycle);
			        			// 기관코드 설정
			        			commonMap.put("insttCode", mberInfo.get("insttCode"));
			        			// 개인정보 제공 동의 주기  조회
			        			int agreCntInfo = (int) commonService.selectObject( "sch_lo_login.selectMberAgreAt", commonMap.getMap() );
			        			retMap.put("agreCnt", agreCntInfo);
			        			SystemSchSessionInfo.setSessionInfo(request, "SSmanageSysInfo", sysInfo);
		        			}
		        			/**홈페이지 관리자 로그인 시, 승인대기 인원 카운트 종료*/
		        			if(mberInfo != null){
   		        				String mberTy =AddonUtil.nvlEmpty(""+mberInfo.get("mberTy"));
   		        				if(mberTy.equals("8") || mberTy.equals("3")){
   		        					Map selectMap = new HashMap<>();
   		        					selectMap.put("sysId",sysID);
   		        					String year = CommonUtil.getYear();
   		        					year = getSrchClasYear(year);
   		        					selectMap.put("clasYear", year);
   		        					selectMap.put("mberId", mberInfo.get("mberId"));
   		        					List mberClas = commonService.selectList("sch_ms_sbscrb.selectMberClas", selectMap);
   		        					if(mberClas.size() > 0){
   		        						Map countMap = new HashMap<>();
   		        						int clasCnt = 0;
   		        						for(int i=0; i<mberClas.size(); i++){
   		        							
   		        							Map clasMap = (Map) mberClas.get(i);
   		        							String clasCode= AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
   		        							countMap.put("clasCode", clasCode);
   		        							countMap.put("sysId", sysID);
		   		        					int clasSsoCnt = (int) commonService.selectObject("sch_ms_sbscrb.selectCntClasSso", countMap);
		   		        					clasCnt = clasCnt+clasSsoCnt;
   		        						}
   		        						retMap.put("clasCnt",clasCnt);
   		        						
   		        					}
   		        					
   		        				}
   		        				
   		        				Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
		        				List bbsAuthList = commonService.selectList("sch_lo_login.selectSttNttBbs", commonMap.getMap());
		        				List bbsList = new ArrayList<>(); 
		        				int k = 0;
   		        				if(bbsAuthList.size()>0){
   		        					for(int i=0;i<bbsAuthList.size(); i++){
   		        						Map bbsAuth = (Map) bbsAuthList.get(i);
   		        						String bbsPrpos = (String) bbsAuth.get("bbsPrpos");
   		        						String bbsId =  bbsAuth.get("bbsId").toString() ;
   		        						if(CommonAuth.hasManageBbsAuth(mberInfo, bbsAuth, sysInfo, bbsPrpos)){
   		        							bbsList.add(k, bbsId);
   		        							k++;
   		        						}
   		        					}
   		        					commonMap.put("bbsList", bbsList);
   		        					if(bbsList.size()>0){
   		        						//신고센터 게시물 카운트
   		        						List sttNtt = (List) commonService.selectList( "sch_lo_login.selectSttNttCount", commonMap.getMap() );
   		        						retMap.put("sttNtt", sttNtt);
   		        						int sttCnt = sttNtt.size();
   		        						retMap.put("sttCnt", sttCnt);
   		        					}
   		        					
   		        			}
		        			}
   		        			SystemSchSessionInfo.setSessionInfo(request, SystemSchSessionInfo.getSessionId(request)+"_SSmanageMberWait_"+sysID, retMap);
		    			}
						
						/**개인정보 제공 동의 주기 체크*/
			    		
	        			// 개인정보 제공 동의 설정
	        			int agreCycle = Integer.parseInt( globalsProperties.getProperty("Globals.indvdlInfoAgreCycle") );
	        			commonMap.put("agreCycle", agreCycle);
	        			
	        			// 기관코드 설정
	        			commonMap.put("insttCode", mberInfo.get("insttCode"));
	        			
	        			// 개인정보 제공 동의 주기  조회
	        			int agreCntInfo = (int) commonService.selectObject( "sch_lo_login.selectMberAgreAt", commonMap.getMap() );
	        			retMap.put("agreCnt", agreCntInfo);
	        			
	        			/**개인정보 제공 동의 주기 체크 종료*/
	        			
		    		} // 해당 홈페이지 소속 회원정보 존재 종료
		    		
		    	//} // 본인인증 확인 종료
		    	
		    	/**비밀번호 변경 주기 체크
    			// 비밀번호 변경주기 체크 불필요 (통합로그인에서 체크)
	    		// 비밀번호 변경주기 설정
    			int changeCycle = Integer.parseInt( globalsProperties.getProperty("Globals.PasswordChangeCycle") );
    			commonMap.put("changeCycle", changeCycle);
    			
    			Date today = null;
    			Date chagneDt = null;
    			
    			// 최초 가입일 날짜
    			String creatDt = (String) mberInfo.get("creatDt");
    				
    			try {
						
					SimpleDateFormat format = new SimpleDateFormat("yyyy/MM/dd");
						
					// 오늘날짜
					today = format.parse(CommonUtil.getDate());
						
					// 가입일로부터 6개월 후 날짜
					chagneDt = format.parse(CommonUtil.getAddMonth(creatDt, changeCycle));
						
				} catch (ParseException e) {
					log.debug(" loLoginController[login] SQLException : " + e.getMessage());
				}
					
				// 가입일로 부터 변경 주기 체크
				if ( today.compareTo(chagneDt) > 0 ) {
						
					// 사용자 비밀번호 변경 주기 조회
	        		Map changeCntInfo = (Map) commonService.selectObject( "sch_lo_login.selectCpmInfo", commonMap.getMap() );
	        		retMap.put("cpmCnt", changeCntInfo.get("changeCnt"));
						
				} else {
					retMap.put("cpmCnt", "N");
				}
    			
    			/**비밀번호 변경 주기 체크 종료*/
    			
				// 사용자 접속 이력 등록
    			insertMberAcces(mberInfo, "ID/PW", sysID, request);
    			
    			// 로그인결과정보 전달
    			session.setAttribute("loginMsg",result);
    			
    		} // 회원 정보 존재 종료
		    
		}catch (IOException e) {
    		log.debug(" loLoginController[login] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" loLoginController[login] SQLException : " + e.getMessage());
    	}
    	
		PrintWriter out = null;
		try {
			
			String authReturnUrl = AddonUtil.nvlEmpty(""+session.getAttribute("authReturnUrl"));
    		if(!authReturnUrl.equals("")){
    			retMap.put("authReturnUrl", authReturnUrl); 
    		}
    		session.setAttribute("authReturnUrl",null);
    		
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			retMap.put("result", result);
			retMap.put("authReturnUrl", authReturnUrl);
			result = gson.toJson(retMap);
			out = response.getWriter();
			out.print(result);
			
		} catch (IOException e) {
			log.debug(" loLoginController[login] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
    	return;
    }
    
    /**
	 * 로그인정보 변환(정책에 따라 보정)
	 *
	 * @param commonmap
	 * @return commonmap
	 */
	protected CommonMap loginInfoConverterCommonMap(CommonMap commonMap) {
		//commonMap.put("mberId", loginInfoConverterString(""+commonMap.get("mberId")));
		if(commonMap.containsKey("mberPassword") && !Objects.toString(commonMap.get("mberPassword"),"").replaceAll(" ", "").isEmpty()) {
			commonMap.put("mberPassword", loginInfoConverterString(""+commonMap.get("mberPassword")));
			commonMap.put("newPassword", loginInfoConverterString(""+commonMap.get("newPassword")));
			commonMap.put("oriPassword", loginInfoConverterString(""+commonMap.get("oriPassword")));
			return commonMap;
		}
		else {
			return null;
		}
	}
	

	/**
	 * 로그인정보 변환 (정책에 따라 보정)
	 *
	 * @param string
	 * @return string
	 */
	protected String loginInfoConverterString(String loginStr) {
		return loginStr = loginStr.toUpperCase();
		//return loginStr = loginStr;
	}
	
	public String logout( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
	    // 사용자 정보 호출
	    Map mberInfo = (Map) SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	    
	    if ( mberInfo == null ) {
	    	return "nfu/sch/co/lo/logout";
	    	 
	    } else {
		     /** 사용자 접속 통계 입력 */
			 insertMberAcces(mberInfo, "logout", sysID, request);
	    }
	    
	    // 세션종료
		HttpSession session = request.getSession();
		if ( session == null ) {
			 model.addAttribute("logoutSysId", sysID);
			
		} else {
			//세션종료 SSO 파일에서 에서 처리
    		/*session.invalidate();*/
			model.addAttribute("logoutSysId", sysID);
		}
	    
    	return "nfu/sch/co/lo/logout";
    }
	
	public String certiPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	model.addAttribute("commonMap", commonMap.getMap());
    	model.addAttribute("sysId", sysID);
    	return "nfu/sch/co/lo/certi/certiPage";
    }
	
	public String certiResult( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	model.addAttribute("sysId", sysID);
    	return "nfu/sch/co/lo/certi/certiResult";
    }
	
	public String certiSucc( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	model.addAttribute("sysId", sysID);
    	return "nfu/sch/co/lo/certi/certiSucc";
    }
}
