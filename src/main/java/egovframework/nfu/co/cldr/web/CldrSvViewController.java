package egovframework.nfu.co.cldr.web;

import java.io.IOException;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.mybatis.spring.MyBatisSystemException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonMenuAccess;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

/**
 * Class Name : CldrSvViewController.java Description : 일정관리 뷰 컨트롤러 Modification
 * Information
 *
 * 수정일 수정자 수정내용 ----------- ---------- --------------------------- 2019.06.03.
 * kmy 최초 생성
 *
 *
 * @author kmy
 * @created 2019.06.03
 * @version 1.0
 */

@Controller
public class CldrSvViewController {

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Autowired
	private CommonMenuAccess commonMenuAccess;


	/**
	 * 일정관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/sv/cldr/webSelectSvCalendarView.do")
	public String webSelectSvCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String str = "0,1,2,11,12,13";
		String item[] = str.split(",");
		boolean isAuth = false;
		
		/*사용가능한 권한 체크*/
		if (loginInfo != null) {
			if(item.length > 0){
				for(int i=0; i<item.length; i++){
					if(CommonAuth.hasAuth(loginInfo,sysID,item[i])){
						isAuth = true;
					}
				}
			}
		}
		
		model.addAttribute("isAuth",isAuth);
		model.addAttribute("content", "nfu/sch/co/sv/webSchdulCalendarView.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	/**
	 * 일정수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sv/cldr/webSchdulUpdatePage.do")
	public String schdulUpdatePage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {


		// 사용가능한 권한 체크
		Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		boolean isAuth = false;

		if (loginInfo != null) {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
			}
		}
		if(isAuth){
			try{

				//일정 상세 조회
				Map schdulInfo = commonService.selectMap("sch_sc_schdul.selectSchdulInfo", commonMap.getMap());

				if ( schdulInfo != null ) {
					String schdulCn = "";
					//일정내용 체크
					if ( schdulInfo.get("schdulCn") != null ) {
						schdulCn = WebFilterUtil.getSecReverseTxt(schdulInfo.get("schdulCn").toString());
						schdulCn = schdulCn.replaceAll("<br />", "\n");
						schdulInfo.put("schdulCn",schdulCn);
					}

				}
				model.addAttribute("schdulInfo", schdulInfo);

				model.addAttribute("content", "nfu/sch/co/sv/webSchdulModifyView.jsp");
				model.addAttribute("scMap", commonMap.getMap());
			}catch (IOException e) {
				log.debug(" webSvSchedulViewController[schdulUpdatePage] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" webSvSchedulViewController[schdulUpdatePage] SQLException : " + e.getMessage());
			}	
		}else{
			return CommonUtil.alertException(response, "접근 권한이 없습니다.");
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	/**
	 * 일정상세보기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sv/cldr/webSchdulDetailView.do")
	public String schdulDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		String monthFirst = null;
		String monthEnmt = null;		
	
		
			Map schdulInfo = null;

			try {
					//일정 상세조회
					schdulInfo = commonService.selectMap("sch_sc_schdul.selectSchdulInfo", commonMap.getMap());
					
					model.addAttribute("mi", request.getAttribute("currMenuId"));
					
					if ( schdulInfo != null ) {
						
						//일정 내용 체크
						if ( schdulInfo.get("schdulCn") != null ) {
							schdulInfo.put("schdulCn", CommonUtil.getTextareaPrint(schdulInfo.get("schdulCn").toString()) );
						}
						
					}
					
					// 사용가능한 권한 체크
					Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
					boolean isAuth = false;
					
					if (loginInfo != null) {
						
						for(int idx = 0; idx < useCrawAuthor.length; idx++) {
							isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
						}
					}
					
					model.addAttribute("isAuth",isAuth);
					model.addAttribute("schdulInfo", schdulInfo);     
					model.addAttribute("monthFirst",commonMap.get("momthFrist"));
					model.addAttribute("monthEnmt",commonMap.get("momthEnmt"));
					

			} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "selectPopupList");
			}
			model.addAttribute("content", "nfu/sch/co/sv/webSchdulDetailView.jsp");
			model.addAttribute("scMap", commonMap.getMap());
		
		return  CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 일정달력
	 * 
	 * @param model
	 * @param commonMap
	 * @return jsp
	 */		
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/sv/cldr/webSchdulCalendar.do")
	public String webSchdulCalendar(CommonMap commonMap, Model model, @PathVariable("ctx") String sysId) {
		
		commonMap.put("sysId", sysId);
		model.addAttribute("sysId", sysId);

		String date = (String) commonMap.get("date");

		Calendar calendar = Calendar.getInstance();

		if (date != null && !"".equalsIgnoreCase(date)) {
			String[] arrDate = date.split("/");
			calendar.set(Integer.parseInt(arrDate[0]), Integer.parseInt(arrDate[1]) - 1, Integer.parseInt(arrDate[2]));
		} else {
			SimpleDateFormat sdFormat = new SimpleDateFormat("yyyy/MM/dd");
			date = sdFormat.format(calendar.getTime());
		}
		
		commonMap.put("dateFirst", date.substring(0, 7) + "/01");
		commonMap.put("dateEnmt", date.substring(0, 7) + "/31");
		

		try {
			List<Map<String, Object>> scList = commonService.selectList("sch_sc_schdul.selectSchduList", commonMap.getMap());
			model.addAttribute("scList", scList);
			
			List<Map<String, Object>> lectList = commonService.selectList("lm_appl.selectLectListToCal", commonMap.getMap());
			model.addAttribute("lectList", lectList);
		} catch (SQLException | IOException | MyBatisSystemException e) {
			CommonLog.debug(e, this.getClass(), "calendar");
		}

		model.addAttribute("date", date);

		return "nfu/sch/co/sv/webSvCalendar";
	}

	/**
	 * 일정입력페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sv/cldr/webSchdulInsertPage.do")
	public String webSchdulInsertPage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		// 사용가능한 권한 체크
		Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		boolean isAuth = false;

		if (loginInfo != null) {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				
			}
		}
		if(isAuth){
			//오늘날짜
			commonMap.put("today", CommonUtil.getDate());
			commonMap.put("sysId", sysID);
			//월말날짜 
			commonMap.put("endDt", CommonUtil.getMonthEnmt());

			model.addAttribute("content", "nfu/sch/co/sv/webSchdulInsert.jsp");
			model.addAttribute("scMap", commonMap.getMap());
		}else{
			return CommonUtil.alertException(response, "접근 권한이 없습니다.");
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	
	private static final String[] useCrawAuthor = new String[]{"0", "1", "2", "11", "13"};
	
	
	
}



