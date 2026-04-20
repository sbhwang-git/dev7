package egovframework.nfu.ap.hm.service;

import java.io.File;
import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonGlobals;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("hmHistSchService")
public class HmHistSchServiceImpl implements HmHistSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;


	/**
	 * 연혁 조회
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectHistList(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, Model model, @PathVariable("ctx") String sysId) {
		
		List<Map<String, Object>> histList = null;
		List<Map<String, Object>> histCodeList = null;
		List<Map<String, Object>> histSortCodeList = null;
		List<Map<String, Object>> histSortList = null;
		try {
			commonMap.put("sysId", sysId);
			
			
			
			//시스템정보 연혁조회
			Map sysHistInfo = commonService.selectMap("sch_sm_sys.selectSysHistInfo", commonMap.getMap());
			
			if (sysHistInfo == null) {
			    sysHistInfo = new HashMap<>();
			}
			
			model.addAttribute("sysHistInfo",sysHistInfo);
			
			histSortList = commonService.selectList("sch_hm_hist.selectHistSort", commonMap.getMap());
			//연혁 조회
			if(histSortList.isEmpty() || histSortList.size() <=0){
				histList = commonService.selectList("sch_hm_hist.selectHistListNotSort", commonMap.getMap());
			}else{										   
				histList = commonService.selectList("sch_hm_hist.selectHistList", commonMap.getMap());
			}
			//현재 적용된 학교 정렬코드
			histSortCodeList = commonService.selectList("sch_hm_hist.selectSortCode",commonMap.getMap() );

			//연혁타입 조회
			histCodeList = commonService.selectList("sch_hm_hist.selectHistCodeList", commonMap.getMap());
			
			String a = histSortCodeList.toString();
			if(a.matches(".*NORMAL,CPR.*")){
				model.addAttribute("histSortCodeList","NORMAL,CPR");
			}else {
				model.addAttribute("histSortCodeList","CPR,NORMAL");
			}
			Map cntntsView = new HashMap<>();
			String cntntsCn = "";
			String histCntntsId =  AddonUtil.nvlEmpty(""+sysHistInfo.get("histCntntsId"));
			if(!histCntntsId.equals("")){
				commonMap.put("cntntsId", histCntntsId);

				cntntsView = commonService.selectMap("sch_cm_cntnts.selectCntntsInfo", commonMap.getMap());
				if(cntntsView!=null && cntntsView.get("cntntsCn")!=null){
					cntntsCn = WebFilterUtil.getSecReverseTxt(""+cntntsView.get("cntntsCn"));
				}
			}
			model.addAttribute("cntntsView", cntntsView);
			model.addAttribute("histList", histList);
			
			String targetPageInfo = "/sub/sch/web/"+sysId+"/"+sysHistInfo.get("histCntntsId")+".jsp";			
			File topFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+targetPageInfo));
			String cntntsViewPageCheckAt = "N";
			boolean isExists = topFile.exists(); 
			if(isExists) { 
				cntntsViewPageCheckAt = "Y";
			}

			request.setAttribute("targetPageInfo",targetPageInfo); // 페이지정보
			request.setAttribute("cntntsViewPageCheckAt",cntntsViewPageCheckAt); // 페이지사용유무

		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[selectHistList] " + e.getClass().getName() + " " + e.getMessage());
		}

		model.addAttribute("content", "nfu/sch/ap/hm/histList.jsp");

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}




	/**
	 * 브라우저 세팅
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException {

		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("IE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();

			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);

				if (c > '~') {
					sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();

		} else {
			throw new IOException("Not supported browser");
		}

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
	
}
