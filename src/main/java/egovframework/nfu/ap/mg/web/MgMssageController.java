package egovframework.nfu.ap.mg.web;

import java.sql.SQLException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.mg.service.MgMssageSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *  Class Name  : MmMberController
 *  Description : 사용자 관리
 *  Modification Information
 *
 *    수정일       수정자       수정내용
 *   -----------   -----------   ---------------------------
 *    2017. 6. 21.     kch     최초 생성
 *
 *
 *  @author kch
 *  @created  2017. 6. 21.
 *  @version 1.0
 */
@Controller
public class MgMssageController {

	@Resource(name = "commonService")
	CommonService commonService;

	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "MgMssageSchService")
	private MgMssageSchService mgMssageSchService;
	
	/**
	 * 쪽지 전송 페이지(홈페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	@RequestMapping(value = "/{ctx}/mg/mssage/mssageInsertPage.do")
	public String mssageInsertPage2(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws SQLException {

		return mgMssageSchService.mssageInsertPage2(request, sysID, response, commonMap, model);
	}
	
	/**
	 * 쪽지 전송 페이지(홈페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	@RequestMapping(value = "/{ctx}/mg/mssage/mssageListPage.do")
	public String mssageListPage2(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws SQLException {

		return mgMssageSchService.mssageListPage2(request, sysID, response, commonMap, model);
	}
	
	/**
     * 쪽지 쓰기
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
    @RequestMapping(value = "/{ctx}/mg/mssage/mssageInsert.do")
    public void mssageInsert(HttpServletRequest request,  @PathVariable("ctx") String sysID ,HttpServletResponse response, CommonMap commonMap,
            ModelMap model) {

        mgMssageSchService.mssageInsert(request, sysID, response, commonMap, model);
    }
	
    
    /**
     * 쪽지 쓰기
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
    @RequestMapping(value = "/{ctx}/mg/mssage/mssageDelete.do")
    public void mssageDelete(HttpServletRequest request,  @PathVariable("ctx") String sysID ,HttpServletResponse response, CommonMap commonMap,
            ModelMap model) {

        mgMssageSchService.mssageDelete(request, sysID, response, commonMap, model);
    }
    
    
    /**
	 * 쪽지 상세 페이지
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	@RequestMapping(value = "/{ctx}/mg/mssage/mssageInfoPage.do")
	public String mssageInfoPage2(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID ,CommonMap commonMap, ModelMap model) throws SQLException {

		return mgMssageSchService.mssageInfoPage2(request, response, sysID, commonMap, model);
	}
	
	
}
