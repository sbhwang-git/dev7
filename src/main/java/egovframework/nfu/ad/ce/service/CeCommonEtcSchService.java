package egovframework.nfu.ad.ce.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

public interface CeCommonEtcSchService {
	/*
   	* Z_SCHUL_CMMN_SKLL_DETAIL_INFO 이용시 
   	* 공용정보일경우 SYS_ID는 common으로 통일하며,
   	* 해당 SKLL_CODE(=공통코드)에 따른 각컬럼지정값에 대한 코멘트는
   	* SKLL_CODE(=공통코드_COMMENT)에 저장하여 관리한다.
   	*/
    // 홈페이지요청사항 사이트바로가기
   	// 공통코드 : SUPPORT 
    public String HomepageSupportAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 정보공개청구
    // 공통코드 : INFOAPPLY
    public String InfoApplyAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 서비스준비
    // 공통코드 : COMING
    public String ComingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 학교현황
    // 공통코드 : SCHLSTATE
    public String SchlStateAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 통합로그인안내
    // 공통코드 : COMBLOGIN 
    public String combLoginAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 권한부족 안내페이지
    public String comAuthFailAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    				throws Exception;
    
	// 메뉴 미사용 안내페이지
    public String comMenuAccessFailAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    				throws Exception;
    
    // 정보공개안내
    // 공통코드 : OPENINFOSYS
    public String openInfoSysAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 정보공개 이메일무단수집거부
    // 공통코드 : OPENINFOCPREM
    public String openInfoCprEmAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 정보공개 저작권안내 
    // 공통코드 : OPENINFOCPR
    public String openInfoCprAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 전자민원창구안내
    // 공통코드 : INTCIVCOMP
    public String intCivCompAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 민원안내
    // 공통코드 : CIVCOMPINFO 
    public String civCompInfoAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 이용약관 
    // 공통코드 : COMMONSLICENSE
    public String commonsLicenseAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 카페준비중
    // 공통코드 : CAFECOMING 
    public String commonCafeComingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 비회원, 본인확인
    // 공통코드없음 
    public String commonCertificationAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    //채용 모집공고 
    public String rcritPblancAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
}
