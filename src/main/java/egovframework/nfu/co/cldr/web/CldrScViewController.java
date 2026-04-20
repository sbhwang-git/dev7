package egovframework.nfu.co.cldr.web;

import java.io.IOException;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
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
 * Class Name : CldrScViewController.java Description : 자체일정관리 뷰 컨트롤러 Modification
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
public class CldrScViewController {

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
	 * 자체일정관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/sc/cldr/webCalList.do")
	public String webcalList(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		String dataId = (String)commonmap.get("mi");
		commonmap.put("sysId", sysID);
		commonmap.put("dataId", dataId);
        model.addAttribute("dataId", dataId);
		   // 시스템 정보조회
        Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
        
        // 사용자 정보 조회
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo))) {
    		model.addAttribute("writAuthor", "Y");
    	} else {
    		model.addAttribute("writAuthor", "N");
    	}

		model.addAttribute("content", "nfu/sch/ad/sc/webCalList.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 자체일정달력
	 * 
	 * @param model
	 * @param commonMap
	 * @return jsp
	 */		
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/sc/cldr/webScCalendar.do")
	public String webScCalendar(CommonMap commonMap, Model model, @PathVariable("ctx") String sysId) {
		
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
		
		String dataId = (String)commonMap.get("mi");
        commonMap.put("sysId", sysId);
        commonMap.put("dataId", dataId);
        model.addAttribute("dataId", dataId);
		
		List schdulList = new ArrayList();
        try {
            //일정 데이터 호출
            List scList = commonService.selectList("sch_sc_data.selectScDataManage", commonMap.getMap());
            if ( scList != null ) {

                //일정 제목 태그 체크
                for ( int sc = 0 ; sc < scList.size() ; sc++ ){
                    Map schdul = (Map) scList.get(sc);
                    if ( schdul.get("dataSj") != null ) {
                        schdul.put("dataSj", WebFilterUtil.getSecReverseTxt(schdul.get("dataSj").toString()) );
                    }
                    schdulList.add(schdul);
                }
            }
		} catch (SQLException | IOException | MyBatisSystemException e) {
			CommonLog.debug(e, this.getClass(), "calendar");
		}
        

		model.addAttribute("date", date);
		model.addAttribute("scList", schdulList);
		return "nfu/sch/ad/sc/webScCalendar";
	}
	
	
	
	/**
	 * 자체일정 등록 페이지 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	
	@RequestMapping(value = "/{ctx}/sc/cldr/insPage.do")
    public String FinsertAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	
    	// 시스템 정보조회
        Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
        
        // 사용자 정보 조회
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo)) ) {
    	
	        String dataId = (String)commonMap.get("mi");
	        commonMap.put("sysId", sysID);
	        commonMap.put("dataId", commonMap.get("dataId"));
	        model.addAttribute("dataId", dataId);
	
	        String dataSeq = (String) commonService.selectObject("sch_sc_data.selectSeqCcDataSn", commonMap.getMap());
	        commonMap.put("dataSeq", dataSeq);
	        model.addAttribute("dataSeq", dataSeq);
	        } else {
	        	return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
	    	}
        model.addAttribute("content", "nfu/sch/ad/sc/webInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }
	
	/**
	 * 자체 일정 내용보기 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/sc/cldr/webView.do")
    public String ViewAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{

        String dataId = (String)commonMap.get("mi");
        commonMap.put("sysId", sysID);
        commonMap.put("dataId", commonMap.get("dataId"));
        model.addAttribute("dataId", dataId);

        Map ViewInfo = null;
        
        // 시스템 정보조회
        Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
        
        // 사용자 정보 조회
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        //내용가져오기
        ViewInfo = commonService.selectMap("sch_sc_data.selectScDataView", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);
        if ( ViewInfo.get("dataCn") != null ) {
            ViewInfo.put("dataCn", WebFilterUtil.getSecReverseTxt(ViewInfo.get("dataCn").toString()) );
        }
        model.addAttribute("dataCn", ViewInfo.get("dataCn"));
        commonService.updateQuery("sch_sc_data.updateCount", commonMap.getMap());

        //첨부파일 가져오기
        List ViewFile = commonService.selectList("sch_sc_data.selectTapScDataFile2", commonMap.getMap());
        model.addAttribute("ViewFile", ViewFile);

        //댓글리스트
        List answeList = commonService.selectList("sch_sc_data.selectScAnswerDataManage", commonMap.getMap());
        model.addAttribute("answeList", answeList);

        
        if (userInfo != null && sysInfo !=null && (CommonAuth.hasAuthForBbs(userInfo, "common=8", sysInfo) || CommonAuth.hasAuthForBbs(userInfo, "common=3", sysInfo)) ) {
        	model.addAttribute("userInfo", userInfo);
        	if(CommonAuth.hasHomeAdminAuth(userInfo,sysID)){
        		model.addAttribute("manageYn", "Y");
        	}
    	} 
        

        model.addAttribute("content", "nfu/sch/ad/sc/webView.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }
    
    
	/**
	 * 자체 일정 수정화면(사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
  
    @RequestMapping(value = "/{ctx}/sc/cldr/webFmodify.do")
    public String FmodifyAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{

        String dataId = (String)commonMap.get("mi");
        commonMap.put("sysId", sysID);
        commonMap.put("dataId", commonMap.get("dataId"));
        model.addAttribute("dataId", dataId);

        Map ViewInfo = null;

        //내용가져오기
        ViewInfo = commonService.selectMap("sch_sc_data.selectScDataView", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);
        if ( ViewInfo.get("dataCn") != null ) {
            ViewInfo.put("dataCn", WebFilterUtil.getSecReverseTxt(ViewInfo.get("dataCn").toString()) );
        }
        model.addAttribute("dataCn", ViewInfo.get("dataCn"));
        commonService.updateQuery("sch_sc_data.updateCount", commonMap.getMap());

        //첨부파일 가져오기
        List ViewFile = commonService.selectList("sch_sc_data.selectTapScDataFile2", commonMap.getMap());
        model.addAttribute("ViewFile", ViewFile);

        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        model.addAttribute("userInfo", userInfo);


        model.addAttribute("content", "nfu/sch/ad/sc/webModify.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }
    
}



