package egovframework.nfu.ad.mp.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.mp.service.MpMypageSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name : MpMypageController.java Description : 마이페이지 기능 관리(작성게시물, 메뉴스크랩, 게시물스크랩)
 */

@Controller
public class MpMypageController {

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "mpMypageSchService")
    private MpMypageSchService mpMypageSchService;


    /**
     * 작성게시물 리스트 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value = "/{ctx}/mp/ntt/selectMyNttList.do")
    public String selectMyNttList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, @PathVariable("ctx") String sysID, ModelMap model) throws Exception{
    	    	
    	return mpMypageSchService.selectMyNttList(request, response, commonMap, sysID, model);
    	
    }
    
    /**
     * 메뉴 스크랩 리스트 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/menu/selectMenuScrpList.do")
    public String selectMenuScrpList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	return mpMypageSchService.selectMenuScrpList(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 메뉴 스크랩 정보 등록
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/menu/insertMenuScrpInfo.do")
    public void insertMenuScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	mpMypageSchService.insertMenuScrpInfo(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 메뉴 스크랩 정보 삭제
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/menu/deleteMenuScrpInfo.do")
    public void deleteMenuScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	mpMypageSchService.deleteMenuScrpInfo(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 게시물 스크랩 리스트 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/ntt/selectNttScrpList.do")
    public String selectNttScrpList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	return mpMypageSchService.selectNttScrpList(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 게시물 스크랩 정보 등록
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/ntt/insertNttScrpInfo.do")
    public void insertNttScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception {
    	
    	mpMypageSchService.insertNttScrpInfo(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 게시물 스크랩 정보 삭제
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/ntt/deleteNttScrpInfo.do")
    public void deleteNttScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	mpMypageSchService.deleteNttScrpInfo(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 나의 댓글 리스트 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/mp/ntt/selectMyAnswerList.do")
    public String selectMyAnswerList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	return mpMypageSchService.selectMyAnswerList(request, response, commonMap, model, sysID);
    	
    }
    
    /**
     * 나의 예약 내역 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     * @throws Exception 
     */
    @RequestMapping(value="/{ctx}/mp/selectMyRsvList.do")
    public String selectMyRsvList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception {
    	
    	return mpMypageSchService.selectMyRsvList(request, response, commonMap, model, sysID);
    	
    }
}
