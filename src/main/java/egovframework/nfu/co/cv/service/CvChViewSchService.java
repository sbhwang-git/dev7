package egovframework.nfu.co.cv.service;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CvChViewSchService {
	/** *AddonCommon*
     * 학급홈페이지 리스트 조회 (사용자페이지) - 학년자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public List selectAutoGradeViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /** *AddonCommon*
     * 학급홈페이지 리스트 조회 (사용자페이지) - 학급자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public List selectAutoClassViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /** *AddonCommon*
     * 학급홈페이지 리스트 조회 (사용자페이지) - 알림장자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public List selectAutoChViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public String selectChViewList( @PathVariable("ctx") String sysID,@PathVariable("clas") String clas,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 개설 신청 페이지 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public String insertClasHmpgPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 접속 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public String selectCvHmpgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
    
    /**
     * 학급홈페이지 관리자 페이지 접속 권한 검사
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    public void selectChMberAuthor( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 관리자 페이지 조회 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public String selectCvHmpgManage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 (개설 or 수정 시 ) 반리스트 조회
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    public void selectCvClasAjaxList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이이지 템플릿 조회(미리보기)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    public String selectCvTmplatView(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    public void insertCvClasHmpgInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
}
