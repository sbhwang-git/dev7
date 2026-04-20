package egovframework.nfu.ad.lm.service;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonGlobals;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("lMLocationMapSchService")
public class LMLocationMapSchServiceImpl implements LMLocationMapSchService{
	
	Logger log = Logger.getLogger(this.getClass());
   	
	@Resource(name="commonService")
	CommonService commonService;

   	// 오시는길 (공통) 
	public String LocationMain(HttpServletRequest request, HttpServletResponse response,  CommonMap commonMap, ModelMap model, String sysID) throws Exception{
   		
		try {
			
			commonMap.put("sysId", sysID);
			Map sysLocationInfo = commonService.selectMap("sch_sm_sys.selectSysLocationInfo", commonMap.getMap());
			model.addAttribute("sysLocationInfo", sysLocationInfo);
			
			String cntntsCn = "";
			Object cntntsIdObj = sysLocationInfo.get("locationCntntsId");
			if(cntntsIdObj != null && !cntntsIdObj.equals("")){
				commonMap.put("cntntsId",cntntsIdObj);
				Map cntntsView = commonService.selectMap("sch_cm_cntnts.selectCntntsInfo", commonMap.getMap());
				if(cntntsView!=null && cntntsView.get("cntntsCn")!=null){
					cntntsCn = WebFilterUtil.getSecReverseTxt(""+cntntsView.get("cntntsCn"));
				}
			}
			model.addAttribute("cntntsView", cntntsCn);
			
			String reqSysId = sysID;
			String targetPageInfo = "/sub/sch/web/"+reqSysId+"/"+sysLocationInfo.get("locationCntntsId")+".jsp";
			File topFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+targetPageInfo));
			String cntntsViewPageCheckAt = "N";
			boolean isExists = topFile.exists(); 
			if(isExists) { 
				cntntsViewPageCheckAt = "Y";
			}
			request.setAttribute("reqSysId",sysID); // 시스템아이디
			request.setAttribute("targetPageInfo",targetPageInfo); // 페이지정보
			request.setAttribute("cntntsViewPageCheckAt",cntntsViewPageCheckAt); // 페이지사용유무
			
		} catch (SQLException e) {
			log.debug(" SmSysController[LocationMain] SQLException : "+e.getMessage());
		} catch (IOException e) {
			log.debug(" SmSysController[LocationMain] IOException : "+e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/lm/locationView.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		
	}
}

