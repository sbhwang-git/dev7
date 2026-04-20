package egovframework.nfu.co.cb.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.co.lo.web.loLoginVO;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonMenuAccess;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("CbChViewSchService")
public class CbChViewSchServiceImpl extends EgovAbstractServiceImpl implements CbChViewSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;

    @Autowired
    private CommonMenuAccess commonMenuAccess;


    private static String accessMenuTy = "clubHMPG";

    public List selectAutoGradeViewList(@PathVariable("ctx") String sysId, @PathVariable("club") String club, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List result=null;
        try {
            // 홈페이지아이디 입력
            commonMap.put("sysId", sysId);
            // 동아리리스트(학년자동조회시사용) 획득
            result = commonService.selectList("sch_cb_club.selectAutoClubHmpgGradeList", commonMap.getMap());
        } catch (IOException | SQLException e) {
        	log.debug(this.getClass().getName() + "[selectAutoGradeViewList] " + e.getClass().getName() + " " + e.getMessage());
        }
        return result;
    }
    
    public List selectAutoclassViewList(@PathVariable("ctx") String sysId, @PathVariable("club") String club, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List result=null;
        try {
            // 홈페이지아이디 입력
            commonMap.put("sysId", sysId);
            // 학급구분코드 입력
            commonMap.put("srchGradeCode", AddonUtil.nvlEmpty(""+commonMap.get("srchGradeCode")));
            // 동아리리스트(학급자동조회시사용) 획득
            result = commonService.selectList("sch_cb_club.selectAutoClubHmpgclassList", commonMap.getMap());
        } catch (IOException | SQLException e) {
        	log.debug(this.getClass().getName() + "[selectAutoclassViewList] " + e.getClass().getName() + " " + e.getMessage());
        }
        return result;
    }
    
    public String insertClubHmpgPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            //회원 정보 획득
            Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

            if ( mberInfo != null ) {

                //동아리 템플릿 조회
                commonMap.put("cmmnCode", "chTmplate");
                List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
                model.addAttribute("tmplatList", tmplatList);

            } else {
                return CommonUtil.alertException(response, "로그인 정보가 없습니다\n로그인을 해주세요.");
            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "insertClubHmpgPage");
        }

        model.addAttribute("cbMap", commonMap.getMap());
        model.addAttribute("content", "nfu/sch/co/cb/cbHmpgInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String selectCbHmpgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception  {

        String tmplatId = "";

        try {

            // 동아리 아이디  체크
            if ( commonMap.get("clubHmpgId") != null ) {

                //회원 정보 획득 ( 가입 여부 및 권한 체크 목적 )
                Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

                //동아리 조회
                Map clubHmpgInfo = commonService.selectMap("sch_cb_club.selectClubHmpgInfo", commonMap.getMap());
                
                if(clubHmpgInfo == null) {
                	return CommonUtil.alertException(response, "동아리 정보를 찾을 수 없습니다.");
                }

                //비회원 접속 여부체크
                if ( clubHmpgInfo.get("clubAccesAt") == null ) {
                    return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");

                } else {
                    String clubAccesAt = (String)clubHmpgInfo.get("clubAccesAt");
                    // 학교 홈페이지 비회원 접속 x
                    if ( clubAccesAt.equals("N") ) {
                        if ( mberInfo == null && ( mberInfo != null && mberInfo.get("mberTy") == null )) {
                            return "nfu/sch/co/cb/notClubAuth";
                        }
                    }
                }
                model.addAttribute("clubHmpgInfo", clubHmpgInfo);
                model.addAttribute("cbMap", commonMap.getMap());

                //동아리 정보 저장
                HttpSession session = request.getSession();
                session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"), null );
                session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"), clubHmpgInfo );
                //동아리 아이디 검증 및 입력
                String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
                if(!nvlClubHmpgId.equals("")){
                    commonMap.put("clubHmpgId", nvlClubHmpgId);
                    request.setAttribute("clubHmpgId", nvlClubHmpgId);
                }

                //관리자 페이지 접속 여부 초기화
                session.setAttribute("clubAdminAt", null);

                //동아리 회원 여부 및 권한 체크
                commonMap.put("sysId", sysID);
                String mberId = "HOMEPAGE(ANY)";
                if(mberInfo != null){
                    mberId = AddonUtil.nvlEmpty(""+mberInfo.get("mberId"));
                }
                commonMap.put("clubMberId", mberId);
                Map chMberInfo = commonService.selectMap("sch_cb_clubHmpg.selectChMberInfo", commonMap.getMap());
                if ( chMberInfo != null){
                    model.addAttribute("chMberInfo", chMberInfo);
                    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"), null);
                    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"), chMberInfo);

                } else {
                    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"), null);
                    model.addAttribute("chMberInfo", null);
                }

                //동아리 타입 조회 ( 템플릿 아이디 조회 목적 )
                String hmpgTy = clubHmpgInfo.get("clubHmpgTy").toString();
                //학교홈페이지 관리권한자는 링크로 변경한 학급도 관리목적을 위해 접근가능하도록 허용
                loLoginVO mberInfo_admin = (loLoginVO)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch");
                //홈페이지 관리자 권한 체크
                if ( hmpgTy.equals("H") || (mberInfo_admin != null && CommonAuth.hasHomeAdminAuth(loLoginVO.transLoginVO(mberInfo_admin), sysID))){

                    //동아리 템플릿 아이디 추출
                    tmplatId = clubHmpgInfo.get("clubTmplatId").toString();

                    //동아리 게시판 조회
                    List chBbsList = commonService.selectList("sch_cb_clubHmpg.selectChBbsList", commonMap.getMap());
                    if ( chBbsList.size() > 0 ){
                        // 동아리 카테고리 ( 메뉴  )
                        model.addAttribute("chBbsList", chBbsList);
                        // 동아리 게시판 리스트 세션 저장 : LEFT 메뉴 호출  목적
                        session.setAttribute("chBbsList", chBbsList);

                        /**게시물 미니리스트 설정*/
                        for ( int cb = 0 ; cb < chBbsList.size() ; cb++ ) {
                            Map chBbsMap = (Map) chBbsList.get(cb);
                            if ( chBbsMap.get("clubBbsLo") != null ) {
                                String clubBbsLo = chBbsMap.get("clubBbsLo").toString();
                                // 미니리스트 1
                                if ( clubBbsLo.equals("1") ) {
                                    model.addAttribute("firstMiniNm", chBbsMap.get("bbsSj"));
                                    model.addAttribute("firstBbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("bbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("rowCo", 6);
                                    List firstMiniList = commonService.selectList("sch_na_ntt.selectNttNormalMiniList", commonMap.getMap());
                                    model.addAttribute("firstMiniList", firstMiniList);

                                    // 미니리스트 2
                                } else if ( clubBbsLo.equals("2") ) {
                                    model.addAttribute("secondMiniNm", chBbsMap.get("bbsSj"));
                                    model.addAttribute("secondBbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("bbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("rowCo", 6);
                                    List secondMiniList = commonService.selectList("sch_na_ntt.selectNttNormalMiniList", commonMap.getMap());
                                    model.addAttribute("secondMiniList", secondMiniList);

                                    // 미니리스트 3 ( 포토 갤러리 )
                                } else if ( clubBbsLo.equals("3") ) {
                                    commonMap.put("bbsId", chBbsMap.get("bbsId"));
                                    commonMap.put("rowCo", 4);

                                    // 갤러리
                                    List thirdMiniList = null;
                                    if (chBbsMap.get("bbsTy").equals("GAL")) {
                                        thirdMiniList = commonService.selectList("sch_na_ntt.selectNttGalMiniList", commonMap.getMap());
                                        // 포토
                                    } else {
                                        thirdMiniList = commonService.selectList("sch_na_ntt.selectNttPicMiniList", commonMap.getMap());
                                    }
                                    model.addAttribute("thirdBbsId", chBbsMap.get("bbsId"));
                                    model.addAttribute("thirdMiniNm", chBbsMap.get("bbsSj"));
                                    model.addAttribute("thirdMiniList", thirdMiniList);

                                }
                            }

                        } /**게시물 미니리스트 설정 종료*/
                    }else{
                        //게시판이 삭제되었을경우 세션을 지워야 메뉴에서 안보인다.
                        session.removeAttribute("chBbsList");
                    }

                    //동아리 이미지 아이디 추출
                    if ( clubHmpgInfo.get("clubImgId") != null) {
                        //메인이미지 정보 호출
                        commonMap.put("fileGrpKey", clubHmpgInfo.get("clubImgId"));
                        List clubImgInfo = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
                        if(clubImgInfo.size()>0){
                            clubHmpgInfo.put("clubImgInfo", clubImgInfo.get(0));
                        }
                    } 

                    //급훈 필터 처리
                    String clubIntrcn = "";
                    if ( clubHmpgInfo.get("clubIntrcn") != null ) {
                    	clubIntrcn = WebFilterUtil.getSecReverseTxt(clubHmpgInfo.get("clubIntrcn").toString());
                    }
                    clubHmpgInfo.put("clubIntrcn", clubIntrcn);

                    // 동아리 승인대기자
                    CommonMap reqMap = new CommonMap();
                    reqMap.put("sysId",sysID);
                    reqMap.put("clubHmpgId",commonMap.get("clubHmpgId"));
      				Map clubCntInfo = commonService.selectMap("sch_lo_login.selectConfClubCnt", reqMap.getMap());
      				model.addAttribute("clubCntInfo", clubCntInfo);
      				 
                }else{
                	return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
                }

            } else {
                return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
            }

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectCbHmpgInfo");
        }
        return "nfu/sch/co/cb/tmplat/"+tmplatId+"/mainLayout";
    }
    
    public void selectChMberAuthor( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        try {

            //동아리 정보 호출
            HttpSession session = request.getSession();
            Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
            if ( clubHmpgInfo != null ) {
                commonMap.put("sysId", clubHmpgInfo.get("sysId"));

                //동아리 아이디 검증 및 입력
                String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
                if(!nvlClubHmpgId.equals("")){
                    commonMap.put("clubHmpgId", nvlClubHmpgId);
                    request.setAttribute("clubHmpgId", nvlClubHmpgId);
                }

                //회원 정보 획득 ( 가입 여부 및 권한 체크 목적 )
                Map mberInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSchMberInfo_"+commonMap.get("clubHmpgId"));
                loLoginVO mberInfo_admin = (loLoginVO)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_apple_sch");
                //홈페이지 관리자 권한 체크
                if (mberInfo_admin != null && CommonAuth.hasHomeAdminAuth(loLoginVO.transLoginVO(mberInfo_admin), sysID) ){
                    commonMap.put("accesAt","Y");
                    commonMap.put("resultAt", "Y");
                }else if( mberInfo != null ) {

                    commonMap.put("clubMberId", mberInfo.get("mberId"));
                    //동아리 회원 여부 및 권한 체크
                    Map chAuthor = commonService.selectMap("sch_cb_clubHmpg.selectChMberInfo", commonMap.getMap());

                    if ( chAuthor != null){

                        //동아리 회원 소유 권한 체크
                        if ( chAuthor.get("clubAuthorTy") != null){
                            String authorTy = chAuthor.get("clubAuthorTy").toString();

                            //동아리 관리자 or 운영자 접속 허용
                            if ( authorTy.equals("0") || authorTy.equals("1") ){
                                commonMap.put("accesAt","Y");

                            } else {
                                commonMap.put("accesAt","N");
                            }
                        }

                    } else { //동아리 회원정보가 없는 경우.
                        commonMap.put("accesAt","N");
                    }

                    //ajax 결과값 설정
                    commonMap.put("resultAt", "Y");

                } else {
                    // 비회원 접속 여부 체크
                    if ( clubHmpgInfo.get("clubAccesAt").equals("Y") ) {
                        commonMap.put("accesAt","N");

                    } else {
                        //ajax 결과값 설정
                        commonMap.put("resultAt", "Y");
                        commonMap.put("accesAt","N");
                    }
                }

            } else {
                //ajax 결과값 설정
                commonMap.put("resultAt", "N");
            }



        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectChMberAuthor");
        }

        PrintWriter out = null;
        Gson gson = new Gson();
        String json = gson.toJson(commonMap.getMap());

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "selectChMberAuthor");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }
    
    public String selectCbHmpgManage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        HttpSession session = request.getSession();
        if ( session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId")) == null ) {
            return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");

        } else {

            //동아리 아이디 검증 및 입력
            String nvlClubHmpgId = AddonUtil.nvlEmpty(""+commonMap.get("clubHmpgId"));
            if(!nvlClubHmpgId.equals("")){
                commonMap.put("clubHmpgId", nvlClubHmpgId);
                request.setAttribute("clubHmpgId", nvlClubHmpgId);
            }

            //동아리 정보 호출
            Map clubHmpgInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSclubHmpgInfo_"+commonMap.get("clubHmpgId"));
            model.addAttribute("chInfo", clubHmpgInfo);

            // 템플릿 아이디 체크
            String tmplatId = "";
            if ( clubHmpgInfo.get("clubTmplatId") == null) {
                return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");

            } else {
                tmplatId = (String) clubHmpgInfo.get("clubTmplatId");
            }

            try {
                //동아리 템플릿 조회
                commonMap.put("cmmnCode", "chTmplate");
                List tmplatList = commonService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", commonMap.getMap());
                model.addAttribute("tmplatList", tmplatList);
                
            } catch (SQLException | IOException e) {
                CommonLog.debug(e, this.getClass(), "selectCbHmpgManage");
            }

            session.setAttribute("clubAdminAt", null);
            session.setAttribute("clubAdminAt", "Y");
            model.addAttribute("cbMap", commonMap.getMap());
            model.addAttribute("content", "nfu/sch/co/cb/cbHmpgInfo.jsp");
            return "nfu/sch/co/cb/tmplat/"+tmplatId+"/subLayout";
        }
    }
    
    public void selectCbClubAjaxList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

        List clubList = null;

        try {

            //학급리스트 조회 ( 학년 코드로 )
            clubList = commonService.selectList("sch_cb_club.selectClubList", commonMap.getMap());
            commonMap.put("clubList", clubList);
    		commonMap.put("resultAt", "Y");

        } catch (SQLException | IOException e) {
            CommonLog.debug(e, this.getClass(), "selectCbClubAjaxList");
        }

        PrintWriter out = null;
        Gson gson = new Gson();
        String json = gson.toJson(commonMap.getMap());

        try {
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            out.print(json);
        } catch (IOException e) {
            CommonLog.debug(e, this.getClass(), "selectCbClubAjaxList");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
        return;
    }
    
    public String selectCvTmplatView(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
        model.addAttribute("tmMap", commonMap.getMap());
        return "nfu/sch/ap/cb/viewTmplat";
    }
    
    public String selectCbHmpgList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception  {
    	
    	
		try {
				
			/** 홈페이지 관리자 : 관리자 시스템 시스템 아이디 체크  */
			
			 // 페이지당 출력 게시물 갯수
            int listCo = 10;
            if ( commonMap.get("listCo") != null ) {
            	listCo = Integer.parseInt(commonMap.get("listCo").toString());
            }
			commonMap.put("sysId", sysID);
			commonMap.put("srchOperAt", "O");
			String srchClub = AddonUtil.nvlEmpty(commonMap.get("srchClub")+"");
			if(!srchClub.equals("")){
				commonMap.put("srchClub",srchClub);
			}
    		String menuId = AddonUtil.nvlEmpty(request.getParameter("mi")+"");
			List clubHmpgMenuList = commonService.selectList("sch_cb_club.selectMenuClubList", commonMap.getMap());
			if(clubHmpgMenuList.size() >1){
				commonMap.put("srchClubSe", menuId);
			}
			//동아리 리스트 조회
			Map clubHmpgListPaging = commonService.selectPageList("sch_cb_club.selectClubHmpgList", commonMap.getMap(), listCo, request);
		    model.addAttribute("clubHmpgListPaging", clubHmpgListPaging);
			    
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectClubHmpgList");
		}
		
    	model.addAttribute("caMap", commonMap.getMap());
    	model.addAttribute("content", "nfu/sch/co/cb/clubSysHmpgList.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    	
    }
}
