package egovframework.nfu.ad.ce.service;

import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CeCommonEtcSchService")
public class CeCommonEtcSchServiceImpl extends EgovAbstractServiceImpl implements CeCommonEtcSchService {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonService")
	private CommonService commonService;
   	
   	public String HomepageSupportAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/homepageSupport.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String InfoApplyAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/infoApply.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String ComingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/coming.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    } 
   	
   	public String SchlStateAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/schlState.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    } 
   	
   	public String combLoginAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/combLogin.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String comAuthFailAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    				throws Exception {
    	model.addAttribute("content", "nfu/sch/ad/ce/jsp/comAuthFail.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String comMenuAccessFailAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    				throws Exception {
    	model.addAttribute("content", "nfu/sch/ad/ce/jsp/comMenuAccessFail.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String openInfoSysAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "OPENINFOSYS");
    	
    	Map selectInsttCode = commonService.selectMap("sch_sm_sys.selectInsttCode", paramMap.getMap());
    	Map schulCmmnSkllDetailInfo = commonService.selectMap("sch_ce_common_etc.selectSchulCmmnSkllDetailInfo", paramMap.getMap());
    	
    	if(schulCmmnSkllDetailInfo == null) {
    		return CommonUtil.alertException(response, "학교 공통 기능 상세 정보를 찾을 수 없습니다.");    		
    	}
    	
    	// 콘텐츠정보 사용정보
		String cntntsUseInfo = AddonUtil.nvlEmpty(""+schulCmmnSkllDetailInfo.get("detailInfo08"));
		if(cntntsUseInfo.equals("C")){
			// 콘텐츠정보조회
			String getCntntsInfo = AddonUtil.nvlEmpty(""+schulCmmnSkllDetailInfo.get("detailInfo09"),"0");
			if(!getCntntsInfo.equals("0")){
				String cntntsCn = "";
				Object cntntsIdObj = getCntntsInfo;
				if(cntntsIdObj != null && !cntntsIdObj.equals("")){
					paramMap.put("cntntsId",cntntsIdObj);
					Map cntntsView = commonService.selectMap("sch_cm_cntnts.selectCntntsInfo", paramMap.getMap());
					if(cntntsView!=null && cntntsView.get("cntntsCn")!=null){
						cntntsCn = WebFilterUtil.getSecReverseTxt(""+cntntsView.get("cntntsCn"));
					}
				}
				model.addAttribute("cntntsView", cntntsCn);
			}
		}
    	model.addAttribute("schulCmmnSkllDetailInfo", schulCmmnSkllDetailInfo);
    	model.addAttribute("selectInsttCode", selectInsttCode);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/openInfoSys/openInfoSys.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String openInfoCprEmAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "OPENINFOCPREM");
    	Map schulCmmnSkllDetailInfo = commonService.selectMap("sch_ce_common_etc.selectSchulCmmnSkllDetailInfo", paramMap.getMap());
    	model.addAttribute("schulCmmnSkllDetailInfo", schulCmmnSkllDetailInfo);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/openInfoCpr/operInfoCprEm.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String openInfoCprAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "OPENINFOCPR");
    	Map schulCmmnSkllDetailInfo = commonService.selectMap("sch_ce_common_etc.selectSchulCmmnSkllDetailInfo", paramMap.getMap());
    	model.addAttribute("schulCmmnSkllDetailInfo", schulCmmnSkllDetailInfo);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/openInfoCpr/openInfoCpr.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String intCivCompAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "INTCIVCOMP");
    	
		// 시스템 정보조회
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
		model.addAttribute("sysInfo",sysInfo);
    	Map schulCmmnSkllDetailInfo = commonService.selectMap("sch_ce_common_etc.selectSchulCmmnSkllDetailInfo", paramMap.getMap());
    	model.addAttribute("schulCmmnSkllDetailInfo", schulCmmnSkllDetailInfo);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/intCivComP/intCivComp.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String civCompInfoAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "CIVCOMPINFO");
    	Map schulCmmnSkllDetailInfo = commonService.selectMap("sch_ce_common_etc.selectSchulCmmnSkllDetailInfo", paramMap.getMap());
    	model.addAttribute("schulCmmnSkllDetailInfo", schulCmmnSkllDetailInfo);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/civCompInfo/civCompInfo.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    } 
   	
   	public String commonsLicenseAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "COMMONSLICENSE");
    	Map schulCmmnSkllDetailInfo = commonService.selectMap("sch_ce_common_etc.selectSchulCmmnSkllDetailInfo", paramMap.getMap());
    	model.addAttribute("schulCmmnSkllDetailInfo", schulCmmnSkllDetailInfo);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/commonsLicenseInfo/commonsLicenseInfo.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    } 
   	
   	public String commonCafeComingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);

    	model.addAttribute("content", "nfu/sch/ad/ce/jsp/cafe/cafeComing.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }  
   	
   	public String commonCertificationAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	
    	model.addAttribute("content", "nfu/sch/ad/ce/jsp/certification.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String rcritPblancAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
    	CommonMap paramMap = new CommonMap();
    	paramMap.put("sysId", sysID);
    	paramMap.put("skllCode", "OPENINFOSYS");
    	
    	Map selectInsttCode = commonService.selectMap("sch_sm_sys.selectInsttCode", paramMap.getMap());
    	
    	model.addAttribute("selectInsttCode", selectInsttCode);
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/rcritPblanc.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
}
