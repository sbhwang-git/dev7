package egovframework.nfu.ap.er.web;

import java.io.FileNotFoundException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.er.service.ErEtrmtSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class ErEtrmtController {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "erEtrmtSchService")
	ErEtrmtSchService erEtrmtSchService;
    
	/**
     * 신청안내페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping(value="/{ctx}/er/etrmt/selectErView.do")
	public String selectErView(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

		 return erEtrmtSchService.selectErView(sysId, request, response, commonMap, model);
		 
	}

	
	/**
     * 보고서 첨부파일 등록 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	 @RequestMapping(value="/{ctx}/er/etrmt/reportInsertPage.do")
	 public String reportInsertPage(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

		 return erEtrmtSchService.reportInsertPage(sysId, request, response, commonMap, model);
		 
	 }
	 
	 
 	/**
     * 보고서 첨부파일 등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping("/{ctx}/er/etrmt/reportInsert.do")
	public void reportInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysId) {

		erEtrmtSchService.reportInsert(request, response, commonMap, model, sysId);
		
	}
		
		
	/**
	 * 보고서 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	@RequestMapping(value = "/{ctx}/er/etrmt/downloadReportFile.do")
    public void fileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {

		erEtrmtSchService.fileDownload(paramMap, request, response);

	}
	 
	
    /**
     * 신청 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/etrmtInsertPage.do")
    public String etrmtInsertPage(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return erEtrmtSchService.etrmtInsertPage(sysId, request, response, commonMap, model);
    	
    }
    
    
    /**
     * 신청등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping("/{ctx}/er/etrmt/etrmtInsert.do")
	public void etrmtInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysId) {

		erEtrmtSchService.etrmtInsert(request, response, commonMap, model, sysId);
		
	}

	/**
     * 신청 리스트 페이지 
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/manageListPage.do")
    public String manageListPage(@PathVariable("ctx") String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return erEtrmtSchService.manageListPage(sysId, request, response, commonMap, model);
    	
    }
    
    
    /**
     * 신청 리스트 페이지 
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/etrmtMyListPage.do")
    public String etrmtMyListPage(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return erEtrmtSchService.etrmtMyListPage(sysId, request, response, commonMap, model);
    	
    }
    
    
    /**
     * 수정 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/etrmtUpdatePage.do")
    public String etrmtUpdatePage(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return erEtrmtSchService.etrmtUpdatePage(sysId, request, response, commonMap, model);
    	
    }
	
    
    /**
     * 신청수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping("/{ctx}/er/etrmt/etrmtUpdate.do")
	public void etrmtUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysId) {

		erEtrmtSchService.etrmtUpdate(request, response, commonMap, model, sysId);
		
	}
	
	
	/**
     * 신청삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping("/{ctx}/er/etrmt/deleteEtrmtInfo.do")
	public void deleteEtrmtInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysId) {

		erEtrmtSchService.deleteEtrmtInfo(request, response, commonMap, model, sysId);
		
	}
	
	
	/**
     * 조회 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/etrmtInfoPage.do")
    public String etrmtInfoPage(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return erEtrmtSchService.etrmtInfoPage(sysId, request, response, commonMap, model);
    	
    }
    
    
    /**
     * 신청삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping("/{ctx}/er/etrmt/etrmtConfmAtUpdate.do")
	public void etrmtConfmAtUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,@PathVariable("ctx") String sysId) {

		erEtrmtSchService.etrmtConfmAtUpdate(request, response, commonMap, model, sysId);
		
	}
	
	
	/**
     * 보고서 제출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping("/{ctx}/er/etrmt/etrmtReportInsert.do")
	public void etrmtReportInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysId) {

		erEtrmtSchService.etrmtReportInsert(request, response, commonMap, model, sysId);
		
	}
		
}
