package egovframework.nfu.ad.ce.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.ce.service.CeCommonEtcSchService;

@Controller
public class CeCommonEtcController {
   	@Resource(name = "CeCommonEtcSchService")
	private CeCommonEtcSchService ceCommonEtcSchService;
   	
   	/*
   	* Z_SCHUL_CMMN_SKLL_DETAIL_INFO 이용시 
   	* 공용정보일경우 SYS_ID는 common으로 통일하며,
   	* 해당 SKLL_CODE(=공통코드)에 따른 각컬럼지정값에 대한 코멘트는
   	* SKLL_CODE(=공통코드_COMMENT)에 저장하여 관리한다.
   	*/
    // 홈페이지요청사항 사이트바로가기
   	// 공통코드 : SUPPORT 
    @RequestMapping(value="/{ctx}/common/homepageSupport.do")
    public String HomepageSupportAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
			
    	return ceCommonEtcSchService.HomepageSupportAction(request, response, sysID, model);
    }

    // 정보공개청구
    // 공통코드 : INFOAPPLY
    @RequestMapping(value="/{ctx}/common/infoApply.do")
    public String InfoApplyAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.InfoApplyAction(request, response, sysID, model);
    }
    
    // 서비스준비
    // 공통코드 : COMING
    @RequestMapping(value="/{ctx}/common/coming.do")
    public String ComingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.ComingAction(request, response, sysID, model); 
    }    
    
    // 학교현황
    // 공통코드 : SCHLSTATE
    @RequestMapping(value="/{ctx}/common/schlState.do")
    public String SchlStateAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.SchlStateAction(request, response, sysID, model);
    }  
    
    // 통합로그인안내
    // 공통코드 : COMBLOGIN 
    @RequestMapping(value="/{ctx}/common/combLogin.do")
    public String combLoginAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.combLoginAction(request, response, sysID, model);
    }
    
    // 권한부족 안내페이지
    @RequestMapping(value="/{ctx}/common/comAuthFail.do")
    public String comAuthFailAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    				throws Exception {

    	return ceCommonEtcSchService.comAuthFailAction(request, response, sysID, model);
    }
    
    // 메뉴 미사용 안내페이지
    @RequestMapping(value="/{ctx}/common/comMenuAccessFail.do")
    public String comMenuAccessFailAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    				throws Exception {

    	return ceCommonEtcSchService.comMenuAccessFailAction(request, response, sysID, model);
    }
    
    
    // 정보공개안내
    // 공통코드 : OPENINFOSYS
    @RequestMapping(value="/{ctx}/common/openInfoSys.do")
    public String openInfoSysAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.openInfoSysAction(request, response, sysID, model);
    }

    // 정보공개 이메일무단수집거부
    // 공통코드 : OPENINFOCPREM
    @RequestMapping(value="/{ctx}/common/openInfoCprEm.do")
    public String openInfoCprEmAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.openInfoCprEmAction(request, response, sysID, model); 
    }
    // 정보공개 저작권안내 
    // 공통코드 : OPENINFOCPR
    @RequestMapping(value="/{ctx}/common/openInfoCpr.do")
    public String openInfoCprAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.openInfoCprAction(request, response, sysID, model);
    }
    
    // 전자민원창구안내
    // 공통코드 : INTCIVCOMP
    @RequestMapping(value="/{ctx}/common/intCivComp.do")
    public String intCivCompAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.intCivCompAction(request, response, sysID, model);
    }
    
    // 민원안내
    // 공통코드 : CIVCOMPINFO 
    @RequestMapping(value="/{ctx}/common/civCompInfo.do")
    public String civCompInfoAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.civCompInfoAction(request, response, sysID, model);
    }  
    
    // 이용약관 
    // 공통코드 : COMMONSLICENSE
    @RequestMapping(value="/{ctx}/common/commonsLicense.do")
    public String commonsLicenseAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.commonsLicenseAction(request, response, sysID, model);
    }  
    
    // 카페준비중
    // 공통코드 : CAFECOMING 
    @RequestMapping(value="/{ctx}/common/cafeComing.do")
    public String commonCafeComingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.commonCafeComingAction(request, response, sysID, model);
    }   
    
    // 비회원, 본인확인
    // 공통코드없음 
    @RequestMapping(value="/{ctx}/common/certification.do")
    public String commonCertificationAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.commonCertificationAction(request, response, sysID, model);
    }
    
    //채용 모집공고 
    @RequestMapping(value="/{ctx}/common/rcritPblanc.do")
    public String rcritPblancAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonEtcSchService.rcritPblancAction(request, response, sysID, model);
    }
}
