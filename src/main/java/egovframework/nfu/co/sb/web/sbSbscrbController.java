package egovframework.nfu.co.sb.web;


import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.co.sb.service.sbSbscrbSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *  Class Name  : sbSbscrbController
 *  Description : 회원가입
 *  Modification Information
 *
 *    수정일      	     수정자                  수정내용
 *   -----------   -----------   ---------------------------
 *    2017. 8.     umy     최초 생성
 *
 *
 *  @author umy
 *  @created  2017. 6. 21.
 *  @version 3.0
 */

@Controller
public class sbSbscrbController  {


    @Resource(name = "commonService")
    private CommonService commonService;
    @Resource(name = "sbSbscrbSchService")
    private sbSbscrbSchService sbSbscrbSchService;
    
    /**
     * 회원가입 페이지 01
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbInfo01.do")
    public String insertSbscrbInfo01(HttpServletRequest request, @PathVariable("ctx") String sysID, ModelMap model)  {
    	return sbSbscrbSchService.insertSbscrbInfo01(request, sysID, model);
    }
    
    /**
     * 회원가입 페이지 02 - 미사용
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    /*
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbInfo02.do")
    public String insertSbscrbInfo02( @PathVariable("ctx") String sysID, ModelMap model)  {
		return sbSbscrbSchService.000000000000(request, response, commonMap, model);
    }
    */
    
    /**
     * 통합로그인 회원가입시 시스템 정보 호출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/sso/sb/sbscrb/selectSysList.do")
    public void selectSysList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	sbSbscrbSchService.selectSysList(request, response, commonMap);
    }	
    
    
    
    /**
     * 통합로그인 회원가입시 중복검사
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/sso/sb/sbscrb/selectSysMberCk.do")
    public void selectSysMberCk(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	sbSbscrbSchService.selectSysMberCk(request, response, commonMap);
    }	
    
    
    
    /**
     * 회원가입 페이지 02
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbInfo02.do")
    public String insertSbscrbInfo02( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	return sbSbscrbSchService.insertSbscrbInfo02(sysID, request, response, commonMap, model);
    }
    
    /**
     * 중복검사
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectMberIdInfo.do")
    public void selectMberIdInfo(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	sbSbscrbSchService.selectMberIdInfo(sysID, request, response, commonMap);
    }
    
    /**
     * 나의 학급 바로가기
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectMbClasHmpgInfo.do")
    public void selectMbClasHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	sbSbscrbSchService.selectMbClasHmpgInfo(sysID, request, response, commonMap);
    }	
    
    /**
     * 회원가입 페이지 03
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbInfo03.do")
    public String insertSbscrbInfo03( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	return sbSbscrbSchService. insertSbscrbInfo03(sysID, request, response, commonMap, model);
    }
    
	/**
	 * 회원가입
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbInfo.do")
	public void insertSbscrbInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		sbSbscrbSchService.insertSbscrbInfo(sysID, request, response, commonMap, model);
	}
	
    
    
    /**
     * 통합로그인 회원가입
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    
    @RequestMapping(value="/sso/sb/sbscrb/insertSbscrbInfo.do")
    public void ssoInsertSbscrbInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.ssoInsertSbscrbInfo(request, response, commonMap, model);
    }
    
    /**
     * 회원정보 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectSbscrbInfo.do")
    public String selectSbscrbInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	return sbSbscrbSchService.selectSbscrbInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 회원정보수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/updateSbscrbInfo.do")
    public void updateSbscrbInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.updateSbscrbInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 자녀정보수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/updateChldrnInfo.do")
    public void updateChldrnInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.updateChldrnInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 소속 홈페이지 선택 탈퇴
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/deleteMberSysInfo.do")
    public void deleteMberSysInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.deleteMberSysInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 자녀정보삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/deleteChldrnInfo.do")
    public void deleteChldrnInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.deleteChldrnInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 자녀정보저장
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertChldrnInfo.do")
    public void insertChldrnInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.insertChldrnInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 회원탈퇴
     *      
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/secsnMberInfo.do")
    public void secsnMberInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.secsnMberInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 소속기관 선택 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectSbscrbInstt.do")
    public String selectSbscrbInstt( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	return sbSbscrbSchService.selectSbscrbInstt(sysID, request, response, commonMap, model);
    }
    
    /**
     * 개인정보 동의 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/indvdlinfoAgerPage.do")
    public String indvdlinfoAgerPage( @PathVariable("ctx") String sysID, ModelMap model, CommonMap paramap, HttpServletRequest request, HttpServletResponse response)  {
    	return sbSbscrbSchService.indvdlinfoAgerPage(sysID, request, response, paramap, model);
    }
    
    /**
     * 개인정보 재동의 여부 등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertAgreAt.do")
    public void insertAgreAt( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.insertAgreAt(sysID, request, response, commonMap, model);
    }
    
    /**
     * 타기관 가입신청 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertMberTyPage.do")
    public String insertMberTyPage( @PathVariable("ctx") String sysID, ModelMap model, CommonMap paramap, HttpServletRequest request, HttpServletResponse response)  {
    	return sbSbscrbSchService.insertMberTyPage(sysID, request, response, paramap, model);
    }
    
    /**
     * 타기관 회원가입
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertMberTy.do")
    public void insertMberTy( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.insertMberTy(sysID, request, response, commonMap, model);
    }
    
    /**
     * 직급/학년 리스트 호출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectClsfList.do")
    public void selectClsfList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.selectClsfList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급리스트 호출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectSysClasList.do")
    public void selectSysClasList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.selectSysClasList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 본인인증 등록페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbPinPage.do")
    public String insertSbscrbPinPage(HttpServletRequest request,  @PathVariable("ctx") String sysID, ModelMap model, CommonMap paramap)  {
    	return sbSbscrbSchService.insertSbscrbPinPage(request, sysID, model, paramap);
    }
    
    /**
     * 본인인증 등록 및 로그인 처리
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertSbscrbPin.do")
    public String insertSbscrbPin( @PathVariable("ctx") String sysID, ModelMap model, HttpServletResponse response, CommonMap paramMap, HttpServletRequest request)  {
    	return sbSbscrbSchService.insertSbscrbPin(sysID, request, response, paramMap, model);
    }
    
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectClasCodeList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectAutoClassViewList(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	return sbSbscrbSchService.selectAutoClassViewList(sysId, request, response, commonMap, model);
    }
    
    @RequestMapping(value="/{ctx}/sb/sbscrb/selectDplctCheckInfo.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public void selectDplctCheckInfo(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.selectDplctCheckInfo(sysId, request, response, commonMap, model);
    }
    
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertAddChldrn.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public void insertAddChldrn(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.insertAddChldrn(sysId, request, response, commonMap, model);
    }
    
    
	@RequestMapping(value = "/{ctx}/sb/sbscrb/selectAddChldInfoCheck.do")
	public void selectAddChldInfoCheck(@PathVariable("ctx") String sysId,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {
		sbSbscrbSchService.selectAddChldInfoCheck(sysId, request, response, commonMap);
	}
	
	/**
	 * 회원이 작성한 게시글 통합조회 
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sb/sbscrb/selectNttListByMber.do")
	public String selectNttListByMber( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		return sbSbscrbSchService.selectNttListByMber(sysID, request, response, commonMap, model);
	}
	
    /**
     * 즐겨찾기 추가
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/insertBookmrkList.do")
    public synchronized void insertBookmrkList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.insertBookmrkList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 나의 소속 선택(즐겨찾기) 추가
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/sb/sbscrb/updateBookmrkList.do")
    public synchronized void updateBookmrkList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	sbSbscrbSchService.updateBookmrkList(sysID, request, response, commonMap, model);
    }
    
}
