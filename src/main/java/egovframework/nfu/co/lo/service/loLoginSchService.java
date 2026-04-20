package egovframework.nfu.co.lo.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface loLoginSchService {
	
    /**
     * 로그인 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String loginPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
    
    /**
     * 본인인증 로그인 처리
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String certiProc( @PathVariable("ctx") String sysID, @PathVariable("certi") String certi, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model );
    
    /**
     * 본인인증 로그인 처리 후 이동
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String certiSuccess( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model );
    
    /**
     * SSO 로그인 처리
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String loginProcStandard( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model );
    
    public String loginProcException( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model );
    
    /**
     * 로그인
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public void loginAdm( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model );
    
    /**
     * 로그아웃
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String logout( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
    
    /**
     * 본인인증 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String certiPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
    
    /**
     * 본인인증 결과페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String certiResult( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
    
    /**
     * 본인인증 성공시
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String certiSucc( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
}
