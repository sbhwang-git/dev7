package egovframework.nfu.co.cv.web;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.co.cv.service.CvChViewSchService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;


/**
 *	Class Name	: CvChViewController.java
 *	Description	: 학급 홈페이지 뷰(사용자페이지) 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.01.25.	umy			최초 생성
 *  2018.08.14.	umy			템플릿 추가
 *
 *
 *	@author  umy
 *	@created 2018.01.25.
 *	@version 3.0
 */

@Controller
public class CvChViewController  {

    @Resource(name = "CvChViewSchService")
    private CvChViewSchService cvChViewSchService;

    /** *AddonCommon*
     * 학급홈페이지 리스트 조회 (사용자페이지) - 학년자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/{clas}hmpg/selectAutoGradeViewList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectAutoGradeViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cvChViewSchService.selectAutoGradeViewList(sysId, clas, request, response, commonMap, model);
    }

    /** *AddonCommon*
     * 학급홈페이지 리스트 조회 (사용자페이지) - 학급자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/{clas}hmpg/selectAutoClassViewList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectAutoClassViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cvChViewSchService.selectAutoClassViewList(sysId, clas, request, response, commonMap, model);
    }

    /** *AddonCommon*
     * 학급홈페이지 리스트 조회 (사용자페이지) - 알림장자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/{clas}hmpg/selectAutoChViewList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectAutoChViewList(@PathVariable("ctx") String sysId, @PathVariable("clas") String clas, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cvChViewSchService.selectAutoChViewList(sysId, clas, request, response, commonMap, model);
    }

    // 구분코드 재정렬 *AddonCommon*
    public static String getClasTy(String clasGradeCode){
        // 홈페이지 구분코드입력
        String clasTy = AddonUtil.nvlEmpty(clasGradeCode);
        String returnClasTy = "";
        // 카페
        if (clasTy.equals("moim") || clasTy.equals("51")){
            returnClasTy = "moim";
        }
        // 기본(학급)홈페이지 체크
        else {
            returnClasTy = "school";
        }
        return returnClasTy;
    }

    /**
     * 학급홈페이지 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/{clas}hmpg/selectChViewList.do")
    public String selectChViewList( @PathVariable("ctx") String sysID,@PathVariable("clas") String clas,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cvChViewSchService.selectChViewList(sysID, clas, request, response, commonMap, model);
    }

    /**
     * 학급홈페이지 개설 신청 페이지 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/insertClasHmpgPage.do")
    public String insertClasHmpgPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cvChViewSchService.insertClasHmpgPage(sysID, request, response, commonMap, model);
    }

    /**
     * 학급홈페이지 접속 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectCvHmpgInfo.do")
    public String selectCvHmpgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception  {

        return cvChViewSchService.selectCvHmpgInfo(sysID, request, response, commonMap, model);
    }


    /**
     * 학급홈페이지 관리자 페이지 접속 권한 검사
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChMberAuthor.do")
    public void selectChMberAuthor( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        cvChViewSchService.selectChMberAuthor(sysID, request, response, commonMap, model);
    }

    /**
     * 학급홈페이지 관리자 페이지 조회 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectCvHmpgManage.do")
    public String selectCvHmpgManage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cvChViewSchService.selectCvHmpgManage(sysID, request, response, commonMap, model);
    }

    /**
     * 학급홈페이지 (개설 or 수정 시 ) 반리스트 조회
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectCvClasAjaxList.do")
    public void selectCvClasAjaxList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        cvChViewSchService.selectCvClasAjaxList(sysID, request, response, commonMap, model);
    }

    /**
     * 학급홈페이이지 템플릿 조회(미리보기)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectCvTmplatView.do")
    public String selectCvTmplatView(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return cvChViewSchService.selectCvTmplatView(sysID, request, response, commonMap, model);
    }

    /**
     * 학급홈페이지 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/insertCvClasHmpgInfo.do")
    public void insertCvClasHmpgInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	cvChViewSchService.insertCvClasHmpgInfo(sysID, request, response, commonMap, model);
    }
}