package egovframework.nfu.co.cb.web;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.co.cb.service.CbChViewSchService;
import egovframework.nfu.utlsch.CommonMap;


@Controller
public class CbChViewController  {

    @Resource(name = "CbChViewSchService")
    private CbChViewSchService cbChViewSchService;

    /** *AddonCommon*
     * 동아리 리스트 조회 (사용자페이지) - 학년자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/{club}hmpg/selectAutoGradeViewList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectAutoGradeViewList(@PathVariable("ctx") String sysId, @PathVariable("club") String club, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cbChViewSchService.selectAutoGradeViewList(sysId, club, request, response, commonMap, model);
    }

    /** *AddonCommon*
     * 동아리 리스트 조회 (사용자페이지) - 학급자동조회시사용
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/{club}hmpg/selectAutoclassViewList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectAutoclassViewList(@PathVariable("ctx") String sysId, @PathVariable("club") String club, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cbChViewSchService.selectAutoclassViewList(sysId, club, request, response, commonMap, model);
    }


    /**
     * 동아리 개설 신청 페이지 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/insertClubHmpgPage.do")
    public String insertClubHmpgPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cbChViewSchService.insertClubHmpgPage(sysID, request, response, commonMap, model);
    }

    /**
     * 동아리 접속 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectCbHmpgInfo.do")
    public String selectCbHmpgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception  {

    	return cbChViewSchService.selectCbHmpgInfo(sysID, request, response, commonMap, model);
    }


    /**
     * 동아리 관리자 페이지 접속 권한 검사
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChMberAuthor.do")
    public void selectChMberAuthor( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        cbChViewSchService.selectChMberAuthor(sysID, request, response, commonMap, model);
    }

    /**
     * 동아리 관리자 페이지 조회 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectCbHmpgManage.do")
    public String selectCbHmpgManage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        return cbChViewSchService.selectCbHmpgManage(sysID, request, response, commonMap, model);
    }

    /**
     * 동아리 (개설 or 수정 시 ) 반리스트 조회
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectCbClubAjaxList.do")
    public void selectCbClubAjaxList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        cbChViewSchService.selectCbClubAjaxList(sysID, request, response, commonMap, model);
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
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectCvTmplatView.do")
    public String selectCvTmplatView(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return cbChViewSchService.selectCvTmplatView(sysID, request, response, commonMap, model);
    }
/*
    
    *//**
     * 동아리 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return
     *//*
    @RequestMapping(value="/{ctx}/cb/clubHmpg/insertCbClubHmpgInfo.do")
    public void insertCbClubHmpgInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            //회원정보 설정
            Map mberInfo = SystemSessionInfo.getSessionUserInfo(request, sysID);

            if ( mberInfo != null ) {

                //최초 생성자 정보 입력
                commonMap.put("clubCreatUsid", ""+mberInfo.get("mberId"));
                commonMap.put("clubCreatUsnm", ""+mberInfo.get("mberNm"));
                commonMap.put("clubCreatUsip", CommonUtil.getPublicIpByUser(request));

                //비회원 접속여부 설정 ( 기본 : N )
                commonMap.put("clubAccesAt", "N");

                //동아리 운영상태 설정 ( 승인대기 상태 )
                commonMap.put("clubOperAt", "W");

                //동아리 타입 처리
                String hmpgTy = commonMap.get("clubHmpgTy").toString();

                //링크 인 경우 : L
                if ( hmpgTy.equals("L") ){
                	
                	String clubHmpgLink = commonMap.get("clubHmpgLink").toString();
                    if(clubHmpgLink != null){
                        //링크 주소 설정
                        String chLink = clubHmpgLink;
                        if(clubHmpgLink.indexOf("http://") < 0 && clubHmpgLink.indexOf("https://") < 0){
                        	chLink = "http://"+clubHmpgLink;
                        }
                        commonMap.put("clubHmpgLink", chLink);
                    }

                } else {
                    // 동아리 인 경우 : H
                    commonMap.put("clubHmpgLink", "");
                }

                //동아리 아이디 조회
                Map chIdInfo = commonService.selectMap("sch_cb_club.selectChIdInfo", commonMap.getMap());

                //동아리 아이디 입력
                commonMap.put("clubHmpgId", chIdInfo.get("clubHmpgId"));

                //동아리 등록
                commonService.insertQuery("sch_cb_club.insertClubHmpgInfo", commonMap.getMap());

                //동아리 관리자 아이디 입력 ( 개설자가 동아리 관리자 )
                commonMap.put("clubMberId", mberInfo.get("mberId"));

                //동아리 회원 자동 승인
                commonMap.put("clubConfmAt", "Y");

                //동아리 관리자 Flag 등록 ( 0 : 관리자 )
                commonMap.put("clubAuthorTy",0);

                //승인자 정보 입력 ( 홈페이지 개설 시, 자동 승인)
                commonMap.put("clubConfmUsid", ""+mberInfo.get("mberId"));
                commonMap.put("clubConfmUsnm", ""+mberInfo.get("mberNm"));
                commonMap.put("clubConfmUsip", CommonUtil.getPublicIpByUser(request));

                //승인날짜 입력 (입력 날짜 )
                String date = CommonUtil.getDate();
                commonMap.put("clubConfmDt", date);

                //동아리 관리자(회원) 등록
                commonService.insertQuery("sch_cb_clubHmpg.insertChMberInfo", commonMap.getMap());

                //ajax 결과 값 설정
                commonMap.put("resultAt", "Y");

            } else {

                //ajax 결과 값 설정
                commonMap.put("resultAt", "N");

            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "insertChMberInfo");
        }

        PrintWriter out = null;
        Gson gson = new Gson();
        String json = gson.toJson(commonMap.getMap());

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "insertChMberInfo");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }
    */
    
    
    /**
     * 동아리 리스트 접속 ( 사용자페이지 )
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectCbHmpgList.do")
    public String selectCbHmpgList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception  {
    	
    	return cbChViewSchService.selectCbHmpgList(sysID, request, response, commonMap, model);
    }

}