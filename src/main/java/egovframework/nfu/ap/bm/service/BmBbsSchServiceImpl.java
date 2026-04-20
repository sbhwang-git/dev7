package egovframework.nfu.ap.bm.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;
import com.google.gson.JsonObject;

import egovframework.nfu.com.service.CommonSchService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@SuppressWarnings({"unchecked", "rawtypes"})
@Service("BmBbsSchService")
public class BmBbsSchServiceImpl extends EgovAbstractServiceImpl implements BmBbsSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonSchService")
    private CommonSchService commonSchService;
    
	public String selectBbsList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        Object mberId = (userInfo != null) ? userInfo.get("mberId") : null;
        List sysList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();
        List<Map<String, Object>> manageList = (mberId != null) ? (List<Map<String, Object>>) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();


        // 통합운영자 이상 권한 체크
        if (!CommonAuth.hasCombineAuth(userInfo)) {
            model.addAttribute("returnUrl", "/apple/bm/bbs/selectBbsView.do");
            model.addAttribute("mi", paramMap.get("mi"));
            return "nfu/sch/ap/am/returnUrl";

        } else {
            // 목록 건수
            int pageList = 0;

            if (paramMap.get("pageList") != null) {
                pageList = Integer.parseInt(paramMap.get("pageList") + "");
            } else {
                pageList = 10;
            }

            model.addAttribute("pageList", pageList);

            // 검색어
            String srchSj = "";

            if (paramMap.get("srchSj") != null) {
                srchSj = (String) paramMap.get("srchSj");
            }

            model.addAttribute("srchSj", srchSj);

            // 게시판 목록
            paramMap = AddonUtil.selectInsttInQryExceptionSetting(paramMap, manageList, "sysList");

            try {
                Map<String, Object> sysListPaging = commonSchService.selectPageList("sch_sm_sys.selectBbsSysList",
                        paramMap.getMap(), pageList, request);
                model.addAttribute("sysListPaging", sysListPaging);
            } catch (IOException | SQLException e) {
                log.debug(this.getClass().getName() + "[selectBbsList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            }
        }

        model.addAttribute("content", "nfu/sch/ap/bm/bbsList.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public String capacityManage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {


        // 사용자 정보 호출
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

        // 총관리자 체크
        if (!CommonAuth.hasAdminAuth(userInfo)) {
            return CommonUtil.alertException(response, "접근 권한이 없습니다.");

        } else {
            String goPage="L";

            try {
                //공통코드중 게시판만 조회하기위함
                paramMap.put("cmmnCode", "bbsType");

                // 공통상세코드 리스트조회
                Map cmmnDetailcodeListPaging = commonSchService.selectPageList("sch_cd_cmmncode.selectCmmnDetailcodeList",paramMap.getMap(), 50, request);
                model.addAttribute("cmmnDetailcodeListPaging", cmmnDetailcodeListPaging);

                // 공통코드 리스트조회
                List cmmncodeList = commonSchService.selectList("sch_cd_cmmncode.selectCmmncodeList", paramMap.getMap());
                model.addAttribute("cmmncodeList", cmmncodeList);

                // 맵 전달
                model.addAttribute("serachMap", paramMap.getMap());


                // 저장된 모든 파일사이즈
                List fileSize = commonSchService.selectList("sch_cd_cmmncode.fileSizeInfo", paramMap.getMap());
                model.addAttribute("fileSize", fileSize);



                //저장으로 들어온경우
                String checkType = AddonUtil.nvlEmpty((String)paramMap.get("checkType"), "N");
                if(checkType.equals("V")){ //상세보기

                    //한건 상세보기
                    paramMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                    Map bbsfileSize = commonSchService.selectMap("sch_cd_cmmncode.bbsfileSizeInfo", paramMap.getMap());
                    model.addAttribute("bbsfileSize", bbsfileSize);
                    goPage="V";


                }else if(checkType.equals("U")){  //수정
                    paramMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                    Map bbsfileSize = commonSchService.selectMap("sch_cd_cmmncode.bbsfileSizeInfo", paramMap.getMap());
                    model.addAttribute("bbsfileSize", bbsfileSize);
                    model.addAttribute("bbsType", paramMap.get("bbsType"));
                    model.addAttribute("bbsTypeNm", paramMap.get("bbsTypeNm"));
                    goPage="U";
                }

            } catch (IOException e) {
                log.debug(this.getClass().getName() + "[selectCmmnDetailcodeList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            } catch (SQLException e) {
                log.debug(this.getClass().getName() + "[selectCmmnDetailcodeList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            }


            //콘텐츠에 보여줄 페이지
            if (goPage.equals("V")) {
                model.addAttribute("content", "nfu/sch/ap/bm/bbsFileSizeInfo.jsp");
            }else if(goPage.equals("U")){
                model.addAttribute("content", "nfu/sch/ap/bm/bbsFileSizeUpdate.jsp");
            }else{
                model.addAttribute("content", "nfu/sch/ap/bm/bbsFileSizeList.jsp");
            }

            return CommonUtil.getSubLayoutPathBySysID(request, "apple");

        }
    }
	
	public String capacityUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {


        // 사용자 정보 호출
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

        // 총관리자 체크
        if (!CommonAuth.hasAdminAuth(userInfo)) {
            return CommonUtil.alertException(response, "접근 권한이 없습니다.");

        } else {


            try {

                //한건 상세보기
                paramMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                Map bbsfileSize = commonSchService.selectMap("sch_cd_cmmncode.bbsfileSizeInfo", paramMap.getMap());
                if (bbsfileSize ==null) {

                    Map basicMap = new HashMap();
                    basicMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                    basicMap.put("cmmnBbsCodeNm", paramMap.get("bbsTypeNm"));

                    basicMap.put("fileIndvdlzSize", paramMap.get("fileIndvdlzSize"));
                    basicMap.put("fileIndvdlzNtcn", paramMap.get("fileIndvdlzNtcn"));
                    basicMap.put("fileIndvdlzMssage", paramMap.get("fileIndvdlzMssage"));

                    basicMap.put("fileTotSize", paramMap.get("fileTotSize"));
                    basicMap.put("fileTotNtcn", paramMap.get("fileTotNtcn"));
                    basicMap.put("fileTotMssage", paramMap.get("fileTotMssage"));

                    basicMap.put("fileLmttSize", paramMap.get("fileLmttSize"));
                    basicMap.put("fileLmttNtcn", paramMap.get("fileLmttNtcn"));
                    basicMap.put("fileLmttMssage", paramMap.get("fileLmttMssage"));

                    commonSchService.insertQuery("sch_cd_cmmncode.insertBbsfileSizeInfo", basicMap);
                    //한건 상세보기
                    paramMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                    Map bbsfileSize_I = commonSchService.selectMap("sch_cd_cmmncode.bbsfileSizeInfo", paramMap.getMap());
                    model.addAttribute("bbsType", paramMap.get("bbsType"));
                    model.addAttribute("bbsTypeNm", paramMap.get("bbsTypeNm"));
                    model.addAttribute("bbsfileSize", bbsfileSize_I);
                    model.addAttribute("content", "nfu/sch/ap/bm/bbsFileSizeUpdate.jsp");
                }else{
                    commonSchService.updateQuery("sch_cd_cmmncode.updateBbsfileSizeInfo", paramMap.getMap());
                    //한건 상세보기
                    paramMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                    Map bbsfileSize_U = commonSchService.selectMap("sch_cd_cmmncode.bbsfileSizeInfo", paramMap.getMap());
                    model.addAttribute("bbsType", paramMap.get("bbsType"));
                    model.addAttribute("bbsTypeNm", paramMap.get("bbsTypeNm"));
                    model.addAttribute("bbsfileSize", bbsfileSize_U);
                    model.addAttribute("content", "nfu/sch/ap/bm/bbsFileSizeUpdate.jsp");
                }


            } catch (IOException e) {
                log.debug(this.getClass().getName() + "[selectCmmnDetailcodeList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            } catch (SQLException e) {
                log.debug(this.getClass().getName() + "[selectCmmnDetailcodeList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            }




            return CommonUtil.getSubLayoutPathBySysID(request, "apple");

        }
    }
	
	public String capacityDelete(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        // 사용자 정보 호출
        Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        // 총관리자 체크
        if (!CommonAuth.hasAdminAuth(userInfo)) {
            return CommonUtil.alertException(response, "접근 권한이 없습니다.");
        } else {
            try {
                commonSchService.deleteQuery("sch_cd_cmmncode.deleteBbsfileSizeInfo", paramMap.getMap());
                //한건 상세보기
                paramMap.put("cmmnBbsCode", paramMap.get("bbsType"));
                Map bbsfileSize_U = commonSchService.selectMap("sch_cd_cmmncode.bbsfileSizeInfo", paramMap.getMap());
                model.addAttribute("bbsType", paramMap.get("bbsType"));
                model.addAttribute("bbsTypeNm", paramMap.get("bbsTypeNm"));
                model.addAttribute("bbsfileSize", bbsfileSize_U);
                model.addAttribute("content", "nfu/sch/ap/bm/bbsFileSizeUpdate.jsp");
            } catch (IOException e) {
                log.debug(this.getClass().getName() + "[selectCmmnDetailcodeList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            } catch (SQLException e) {
                log.debug(this.getClass().getName() + "[selectCmmnDetailcodeList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            }

            return CommonUtil.getSubLayoutPathBySysID(request, "apple");

        }
    }
	
	public String bbsCapacitySize(CommonMap paramMap, ModelMap model, HttpServletRequest request,
            HttpServletResponse response) {
		
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		Object mberId = (userInfo != null) ? userInfo.get("mberId") : null;

        List<Map<String, Object>> manageList = (mberId != null) ? (List<Map<String, Object>>) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

        // 통합운영자 이상 권한 체크
        if (!CommonAuth.hasCombineAuth(userInfo)) {
            model.addAttribute("returnUrl", "/apple/bm/bbs/selectBbsView.do");
            return "nfu/sch/ap/am/returnUrl";

        } else {
            // 현재 게시판가져오는것 해야 함

            // 현재 게시판에 파일 용량 가져와야함

            // model.addAttribute("srchSj", srchSj);

        }

        model.addAttribute("content", "nfu/sch/ap/bm/bbsCapacityManage.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public String selectHighSpeedMenuList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        Object mberId = (userInfo != null) ? userInfo.get("mberId") : null;
        List<Map<String, Object>> manageList = (mberId != null) ? (List<Map<String, Object>>) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

        // 통합운영자 이상 권한 체크
        if (!CommonAuth.hasCombineAuth(userInfo)) {
            model.addAttribute("returnUrl", "/apple/bm/bbs/selectBbsView.do");
            return "nfu/sch/ap/am/returnUrl";

        } else {
            // 목록 건수
            int pageList = 0;

            if (paramMap.get("pageList") != null) {
                pageList = Integer.parseInt(paramMap.get("pageList") + "");
            } else {
                pageList = 10;
            }

            model.addAttribute("pageList", pageList);

            // 검색어
            String srchSj = "";

            if (paramMap.get("srchSj") != null) {
                srchSj = (String) paramMap.get("srchSj");
            }

            model.addAttribute("srchSj", srchSj);

            // 게시판 목록
            paramMap = AddonUtil.selectInsttInQryExceptionSetting(paramMap, manageList, "sysList");

            try {
                //				Map<String, Object> sysListPaging = commonSchService.selectPageList("sch_sm_sys.selectHighSpeedMenuList",
                //				paramMap.getMap(), pageList, request);
                //				model.addAttribute("sysListPaging", sysListPaging);

                // 공통상세코드 리스트조회
                Map sysListPaging = commonSchService.selectPageList("sch_sm_sys.selectHighSpeedMenuList",paramMap.getMap(), 50, request);
                model.addAttribute("sysListPaging", sysListPaging);


            } catch (IOException | SQLException e) {
                log.debug(this.getClass().getName() + "[selectBbsList] " + e.getClass().getName() + " : "
                        + e.getMessage());
            }
        }
        model.addAttribute("content", "nfu/sch/ap/bm/highSpeedMenuList.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public String selectBbsView(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        // 시스템 아이디 설정
		String sysId = "";
		if ( paramMap.get("sysId") != null ) {
			sysId = (String) paramMap.get("sysId");
			model.addAttribute("listBtn", "Y");
		} else {
			//관리 시스템 정보 호출
			Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
			// 관리시스템정보가 없을 경우 차단
			if(SSmanageSysInfo == null){
				return "forward:/apple/system/limitAccess.do";
			}
			sysId = (String) SSmanageSysInfo.get("sysId");
			paramMap.put("sysNm", SSmanageSysInfo.get("sysNm"));
		}
		
        paramMap.put("sysId", sysId);

        // 사용자 정보 호출
        Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

        // 관리 시스템 리스트 호출
        List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

        // 권한체크
        if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
            return "nfu/sch/ap/am/invalidReq";

        } else {
        	
        	if(CommonAuth.hasMasterAuth(SSuserInfo)){
        		request.setAttribute("MasterAuth", "Y");
        	}
        	
            // 목록 건수
            int pageList = 0;
            String pageBbsTy="";
            String srchGradeCode ="";

            if (paramMap.get("pageList") != null) {
                pageList = Integer.parseInt(paramMap.get("pageList") + "");
            } else {
                pageList = 20;
            }
            
            if (paramMap.get("pageBbsTy") != null) {
            	pageBbsTy = (String) paramMap.get("pageBbsTy");
            }
            
            if (paramMap.get("srchGradeCode") != null) {
            	srchGradeCode = (String) paramMap.get("srchGradeCode");
            }
            
            model.addAttribute("pageBbsTy", pageBbsTy);
            model.addAttribute("pageList", pageList);

            try {
            	if(!srchGradeCode.equals("")){
            	 List clasNmList = commonSchService.selectList("sch_bm_bbs.selectClasNmList", paramMap.getMap());
            	 model.addAttribute("clasNmList", clasNmList);
            	 
            	}
                paramMap.put("bbsNttSttus", "Y"); // 진행상태 체크
                Map<String, Object> bbsList = commonSchService.selectPageList("sch_bm_bbs.selectBbsList", paramMap.getMap(),
                        pageList, request);
                //학년코드 조회
                paramMap.put("cmmnCode", "clasGradeCode");
    		    List gradeList = commonSchService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeUseListByCmmnCode", paramMap.getMap());
    		    model.addAttribute("gradeList", gradeList);

                model.addAttribute("RSbbsList", bbsList);
                model.addAttribute("RSsearchMap", paramMap.getMap());
            } catch (SQLException e) {
                log.debug(" BmBbsController[selectBbsList] SQLException : " + e.getMessage());
            } catch (IOException e) {
                log.debug(" BmBbsController[selectBbsList] IOException : " + e.getMessage());
            }

            model.addAttribute("content", "nfu/sch/ap/bm/bbsView.jsp");

        }

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public String selectBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        try {

            // 게시판 정보 조회
            Map bbsInfo = commonSchService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
            model.addAttribute("RSbbsInfo", bbsInfo);

            // 시스템 아이디 설정
            Map<String, String> sysMap = new HashMap<String, String>();
            sysMap.put("sysId", bbsInfo.get("sysId").toString());
            Map sysInfo = commonSchService.selectMap("sch_sm_sys.selectSysInfo", sysMap);
            model.addAttribute("RSsysInfo", sysInfo);

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

            // 권한체크
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, bbsInfo.get("sysId").toString(), SSmanageList)) {
                return "nfu/sch/ap/am/invalidReq";

            } else {

                // 게시판 권한 조회
                Map bbsAuthor = commonSchService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
                model.addAttribute("RSbbsAuthor", bbsAuthor);

                // 게시판 추가항목 리스트 조회
                List bbsAditList = commonSchService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
                model.addAttribute("RSbbsAditList", bbsAditList);

                // 게시판 타입 조회 (공통코드 조회 )
                paramMap.put("cmmnCode", "bbsType");
                List bbsTyList = commonSchService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", paramMap.getMap());
                model.addAttribute("bbsTyList", bbsTyList);

                //그룹 조회
                List groupList = commonSchService.selectList("sch_gr_group.selectGrouplist", paramMap.getMap());
                model.addAttribute("groupList",groupList);

                //권한 조회
                List authorList = commonSchService.selectList("sch_au_author.selectAuthorlist", paramMap.getMap());
                model.addAttribute("authorList",authorList);
                
                if (bbsInfo.get("bbsPrpos").equals("CLASHMPG")) {
					model.addAttribute("content", "nfu/sch/co/cv/bm/cvHmpgBbsInfo.jsp");
					bbsInfo  = commonSchService.selectMap("sch_cv_clashmpg.selectChBbsInfo", paramMap.getMap());
					model.addAttribute("bbsInfo",bbsInfo);
					model.addAttribute("bbsAuthor",bbsAuthor);
					
				} else if(bbsInfo.get("bbsPrpos").equals("CLUBHMPG")){
					model.addAttribute("content", "nfu/sch/co/cb/bm/cbHmpgBbsInfo.jsp");
					bbsInfo  = commonSchService.selectMap("sch_cb_clubHmpg.selectChBbsInfo", paramMap.getMap());
					model.addAttribute("bbsInfo",bbsInfo);
					model.addAttribute("bbsAuthor",bbsAuthor);
				}else {
					model.addAttribute("content", "nfu/sch/ap/bm/bbsInfo.jsp");
					model.addAttribute("RSbbsInfo",bbsInfo);
					model.addAttribute("RSbbsAuthor",bbsAuthor);

				}

            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[selectBbsInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[selectBbsInfo] IOException : " + e.getMessage());
        }

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public String insertBbsPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        try {

            // 게시판 타입 조회 (공통코드 조회 )
            paramMap.put("cmmnCode", "bbsType");
            List bbsTyList = commonSchService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", paramMap.getMap());
            model.addAttribute("bbsTyList", bbsTyList);

            //그룹 조회
            List groupList = commonSchService.selectList("sch_gr_group.selectGrouplist", paramMap.getMap());
            model.addAttribute("groupList",groupList);

            //권한 조회
            List authorList = commonSchService.selectList("sch_au_author.selectAuthorlist", paramMap.getMap());
            model.addAttribute("authorList",authorList);

        } catch (SQLException e) {
            log.debug(" BmBbsController[selectBbsInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[selectBbsInfo] IOException : " + e.getMessage());
        }

        model.addAttribute("RSsearchMap", paramMap.getMap());
        model.addAttribute("content", "nfu/sch/ap/bm/bbsInsert.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public void insertBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        PrintWriter out = null;

        try {

            paramMap.put("resultAt", "N");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();

            // 신규 게시판 아이디 설정
            String newBbsId = (String) commonSchService.selectObject("sch_bm_bbs.selectSeqBbsId", null);
            paramMap.put("bbsId", newBbsId);

            // 머리말
            if (paramMap.containsKey("prfaceUseAt") && paramMap.get("prfaceUseAt").equals("Y")) {
                String prfaceCn = (String) paramMap.get("prfaceCn");
                paramMap.put("prfaceCn", WebFilterUtil.getSecReverseTxt(prfaceCn));
            }

            // 사용자 정보
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

            // 시스템 아이디 설정
            String sysId = "";
            if (paramMap.get("sysId") != null) {
                sysId = (String) paramMap.get("sysId");

            } else {
                paramMap.put("resultAt", "N");
            }

            // 권한체크
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
                paramMap.put("resultAt", "N");

            } else {

                // 사용자 정보 설정
                paramMap.put("regId", SSuserInfo.get("mberId"));
                paramMap.put("regNm", SSuserInfo.get("mberNm"));
                paramMap.put("regIp", CommonUtil.getPublicIpByUser(request));

                // 공통게시판 등록시 필수값 설정
                paramMap = AddonUtil.insertBbsInfoDefaultValueSetting(paramMap);

                // 게시판 생성
                commonSchService.insertQuery("sch_bm_bbs.insertBbsInfo", paramMap.getMap());

                /** 게시판 권한설정 시작 **/
                // 관리/수정/삭제 권한은 신규 게시판 권한 생성 후 설정
                String authorSn = (String) commonSchService.selectObject("sch_au_author.selectSeqAuthorSn", null);
                paramMap.put("authorSn", authorSn);
                paramMap.put("authorNm", "[게시판] " + paramMap.get("bbsSj") + "(" + newBbsId + ") 관리자");

                // 권한정보 등록
                commonSchService.insertQuery("sch_au_author.insertBbsAuthorInfo", paramMap.getMap());

                // 게시판 권한 정보 설정
                paramMap.put("manageAuthor", sysId + "=" + authorSn);
                paramMap.put("updtAuthor", sysId + "=" + authorSn);
                paramMap.put("deleteAuthor", sysId + "=" + authorSn);
                paramMap.put("writAuthor", paramMap.getArrToStr("writAuthor"));
                paramMap.put("readngAuthor", paramMap.getArrToStr("readngAuthor"));
                paramMap.put("listAuthor", paramMap.getArrToStr("listAuthor"));
                paramMap.put("answerAuthor", paramMap.getArrToStr("answerAuthor"));
                paramMap.put("secretAuthor", paramMap.getArrToStr("secretAuthor"));
                paramMap.put("prntngAuthor", paramMap.getArrToStr("listAuthor"));

                // 댓글 쓰기권한 부재시 버튼보임 처리
                if (paramMap.get("answerButtonIndictAt") == null) {
                    paramMap.put("answerButtonIndictAt", "N");
                }

                // 쓰기권한 부재시 버튼보임 처리
                if (paramMap.get("writButtonIndictAt") == null) {
                    paramMap.put("writButtonIndictAt", "N");
                }

                // 공통게시판 권한 등록시 필수값 설정
                paramMap = AddonUtil.insertBbsAuthorDefaultValueSetting(paramMap);

                // 게시판 권한 관리 등록
                commonSchService.insertQuery("sch_bm_bbs.insertBbsAuthor", paramMap.getMap());

                /** 게시판 권한설정 끝 **/

                /** 게시판 이력 등록 */
                String histGroupSeq = (String)commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                paramMap.put("histGroupSeq", histGroupSeq);
                paramMap.put("histUserId", SSuserInfo.get("mberId"));
                paramMap.put("histUserNm", SSuserInfo.get("mberNm"));
                paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                paramMap.put("histTy", "I");
                commonSchService.insertQuery("sch_fr_system.insertBbsHistInfo", paramMap.getMap());
                /** 게시판 이력 등록 종료 */


                /*** 주제별 게시판 일경우 주제별 관리 테이블에도 등록해야 함 ***/
                //시퀀스 조회
                String subjectId = (String) commonSchService.selectObject("sch_bm_bbs_subject.selectSeqBbsSubjectId", null);
                paramMap.put("bbsId", newBbsId);
                paramMap.put("sysId", paramMap.get("sysId"));
                paramMap.put("subjectTy", paramMap.get("bbsTy"));
                paramMap.put("subjectId", subjectId);
                paramMap.put("subjectSj", paramMap.get("bbsSj"));
                paramMap.put("schoolCode", paramMap.get("insttCode"));
                paramMap.put("regId", SSuserInfo.get("mberId"));
                paramMap.put("regNm", SSuserInfo.get("mberNm"));
                paramMap.put("regIp", CommonUtil.getPublicIpByUser(request));

                commonSchService.insertQuery("sch_bm_bbs_subject.selectBbsSubjectInsert", paramMap.getMap());
                /*** 주제별 게시판 일경우 주제별 관리 테이블에도 등록해야 함 ***/

                //결과값 설정
                paramMap.put("resultAt", "Y");

                String json = gson.toJson(paramMap.getMap());
                out.print(json);

            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[insertBbsInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[insertBbsInfo] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public String updateBbsPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        try {

            // 게시판 정보 조회
            Map bbsInfo = commonSchService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

			Object sysId = (bbsInfo != null) ? bbsInfo.get("sysId") : null;
			String sysIdStr = (sysId != null) ? String.valueOf(sysId) : "";
			
            // 권한체크
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysIdStr, SSmanageList)) {
                return "nfu/sch/ap/am/invalidReq";

            } else {

                Map<String, String> sysMap = new HashMap<String, String>();
                sysMap.put("sysId", bbsInfo.get("sysId").toString());
                Map sysInfo = commonSchService.selectMap("sch_sm_sys.selectSysInfo", sysMap);
                Map bbsAuthor = commonSchService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
                List bbsAditList = commonSchService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
                model.addAttribute("RSsysInfo", sysInfo);
                model.addAttribute("RSbbsInfo", bbsInfo);
                model.addAttribute("RSbbsAuthor", bbsAuthor);
                model.addAttribute("RSbbsAditList", bbsAditList);

                // 게시판 타입 조회 (공통코드 조회 )
                paramMap.put("cmmnCode", "bbsType");
                List bbsTyList = commonSchService.selectList("sch_cd_cmmncode.selectCmmnDetailcodeList", paramMap.getMap());
                model.addAttribute("bbsTyList", bbsTyList);

                //그룹 조회
                List groupList = commonSchService.selectList("sch_gr_group.selectGrouplist", paramMap.getMap());
                model.addAttribute("groupList",groupList);

                //권한 조회
                List authorList = commonSchService.selectList("sch_au_author.selectAuthorlist", paramMap.getMap());
                model.addAttribute("authorList",authorList);
                
                //학급홈페이지 게시판
                if (bbsInfo.get("bbsPrpos").equals("CLASHMPG")) {
					model.addAttribute("content", "nfu/sch/co/cv/bm/cvHmpgBbsUpdate.jsp");
					bbsInfo  = commonSchService.selectMap("sch_cv_clashmpg.selectChBbsInfo", paramMap.getMap());
					model.addAttribute("bbsInfo",bbsInfo);
					model.addAttribute("bbsAuthor",bbsAuthor);
					
					//구분값주기
					model.addAttribute("appleChk","Y");
					
				//학교 게시판
				} else if(bbsInfo.get("bbsPrpos").equals("CLUBHMPG")){
					model.addAttribute("content", "nfu/sch/co/cb/bm/cbHmpgBbsUpdate.jsp");
					bbsInfo  = commonSchService.selectMap("sch_cb_clubHmpg.selectChBbsInfo", paramMap.getMap());
					model.addAttribute("bbsInfo",bbsInfo);
					model.addAttribute("bbsAuthor",bbsAuthor);
					
					//구분값주기
					model.addAttribute("appleChk","Y");
				}else {
					model.addAttribute("content", "nfu/sch/ap/bm/bbsUpdate.jsp");
					model.addAttribute("RSbbsInfo",bbsInfo);
					model.addAttribute("RSbbsAuthor",bbsAuthor);
				}

            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[updateBbsPage] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[updateBbsPage] IOException : " + e.getMessage());
        }

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public void updateBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        PrintWriter out = null;

        try {
            paramMap.put("resultAt", "N");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();

            // 시스템 아이디 설정
            String sysId = "";
            if (paramMap.get("sysId") != null) {
                sysId = (String) paramMap.get("sysId");
            } else {
                paramMap.put("resultAt", "N");
            }

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

            // 권한체크
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
                paramMap.put("resultAt", "N");

            } else {

                // 머리말
                if (paramMap.containsKey("prfaceUseAt") && paramMap.get("prfaceUseAt").equals("Y")) {
                    String prfaceCn = (String) paramMap.get("prfaceCn");
                    paramMap.put("prfaceCn", WebFilterUtil.getSecReverseTxt(prfaceCn));
                }
                // 총괄관리자권한체크
                //마스터 권한 체크 : 전체 시스템 관리 , 총관리자&운영자
                Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
                if( CommonAuth.hasMasterAuth(userInfo) ||  CommonAuth.hasAdminAuth(userInfo)){
                	paramMap.put("masterAuth","Y");
                }else{
                	paramMap.put("masterAuth",null);
                }
                // 게시판 수정
                commonSchService.updateQuery("sch_bm_bbs.updateBbsInfo", paramMap.getMap());
                String annymtyUseAt = AddonUtil.nvlEmpty(""+paramMap.get("annymtyUseAt"));
                if(annymtyUseAt.equals("Y")){
	                commonSchService.updateQuery("sch_bm_bbs.updateBbsAnnymty", paramMap.getMap());
                }
                String confmUseAtCk = AddonUtil.nvlEmpty(""+paramMap.get("confmUseAtCk"));
                if(confmUseAtCk.equals("Y")){
                	commonSchService.updateQuery("sch_na_ntt.updateConfmDate", paramMap.getMap());
                }
                paramMap.put("writAuthor", paramMap.getArrToStr("writAuthor"));
                paramMap.put("readngAuthor", paramMap.getArrToStr("readngAuthor"));
                paramMap.put("listAuthor", paramMap.getArrToStr("listAuthor"));
                paramMap.put("answerAuthor", paramMap.getArrToStr("answerAuthor"));
                paramMap.put("secretAuthor", paramMap.getArrToStr("secretAuthor"));
                paramMap.put("prntngAuthor", paramMap.getArrToStr("listAuthor"));
                
                commonSchService.updateQuery("sch_bm_bbs.updateBbsAuthor", paramMap.getMap());
                /** 게시판 이력 등록 */
                String histGroupSeq = (String)commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                paramMap.put("histGroupSeq", histGroupSeq);
                paramMap.put("histUserId", SSuserInfo.get("mberId"));
                paramMap.put("histUserNm", SSuserInfo.get("mberNm"));
                paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                paramMap.put("histTy", "U");
                commonSchService.insertQuery("sch_fr_system.insertBbsHistInfo", paramMap.getMap());
                /** 게시판 이력 등록 종료 */
                
                if( paramMap.get("bbsTy").toString().contains("SUBJECT")){
                	Map subJectBbsMap = commonSchService.selectMap("sch_bm_bbs_subject.selectBbsSubjectView2",paramMap.getMap());
                	if(AddonUtil.nvlEmpty(subJectBbsMap+"").equals("")){
			            String newSubJectId = (String) commonSchService.selectObject("sch_bm_bbs_subject.selectSeqBbsSubjectId", null);//시퀀스
			            paramMap.put("subjectSj",paramMap.get("bbsSj"));
			            paramMap.put("subjectTy", paramMap.get("bbsTy"));		            
			            paramMap.put("regId", SSuserInfo.get("mberId"));
			            paramMap.put("regNm", SSuserInfo.get("mberNm"));
			            paramMap.put("regIp", CommonUtil.getPublicIpByUser(request));
			            paramMap.put("schoolCode",paramMap.get("insttCode"));
			            paramMap.put("subjectId", newSubJectId);
			            paramMap.put("bbsId", ""+paramMap.get("bbsId"));
						commonSchService.insertQuery("sch_bm_bbs_subject.selectBbsSubjectInsert", paramMap.getMap());
                	}
					
				}
                //결과값 설정
                paramMap.put("resultAt", "Y");

                String json = gson.toJson(paramMap.getMap());
                out.print(json);

            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[updateBbsInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[updateBbsInfo] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public void updateSttemntInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {

        PrintWriter out = null;

        try {
            paramMap.put("resultAt", "N");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();

            // 시스템 아이디 설정
            String sysId = "";
            if (paramMap.get("sysId") != null) {
                sysId = (String) paramMap.get("sysId");
            } else {
                paramMap.put("resultAt", "N");
            }

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

                // 게시판 수정
                commonSchService.updateQuery("sch_bm_bbs.updateSttInfo", paramMap.getMap());
                //결과값 설정
                paramMap.put("resultAt", "Y");

                String json = gson.toJson(paramMap.getMap());
                out.print(json);


        } catch (SQLException e) {
            log.debug(" BmBbsController[updateBbsInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[updateBbsInfo] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public void updateBbsAuthor(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {

        PrintWriter out = null;

        try {
            // 게시판 권한수정
            commonSchService.updateQuery("sch_bm_bbs.updateBbsAuthor", paramMap.getMap());
            paramMap.put("resultAt", "Y");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();
            String json = gson.toJson(paramMap.getMap());
            out.print(json);

        } catch (SQLException e) {
            log.debug(" BmBbsController[updateBbsAuthor] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[updateBbsAuthor] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public void deleteBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {

        PrintWriter out = null;

        try {
            // 시스템 아이디 설정
            String sysId = "";
            if (paramMap.get("sysId") != null) {
                sysId = (String) paramMap.get("sysId");

            } else {
                paramMap.put("resultAt", "N");
            }

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object _mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (_mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, _mberId + "_manageSysList") : java.util.Collections.emptyList();

            // 권한체크
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
                paramMap.put("resultAt", "N");

            } else {

                response.setCharacterEncoding("utf-8");
                out = response.getWriter();
                Gson gson = new Gson();

                /** 게시판 이력 등록 */
                Map histMap = new HashMap();
                Map bbsMap = new HashMap();
                String bbsId = java.util.Objects.toString( (paramMap != null ? paramMap.getArrToStr("bbsId") : null), "");
                if (bbsId.indexOf(",") != -1) {
                	String[] bbsID = bbsId.split(",");
					if(bbsID !=null && bbsID.length > 0 ){
						for(int ch=1; ch< bbsID.length; ch++){
							bbsId = bbsID[ch];
							bbsMap.put("bbsId",bbsId);
                	  //게시판 정보 조회
					
                    Map bbsInfo = commonSchService.selectMap("sch_bm_bbs.selectBbsInfo", bbsMap);
                    if ( bbsInfo == null ) {
                        //결과값 설정
                        paramMap.put("resultAt", "N");

                    } else {
                    	
                        if ( bbsInfo.get("bbsPrpos") == null ) {
                        	//결과값 설정
                            paramMap.put("resultAt", "N");	
                            
                        } else {
                        	
                        	// 게시판 용도 체크 : 학급홈페이지, 사용자페이지
                        	String bbsPrpos = (String) bbsInfo.get("bbsPrpos");
                        	if ( bbsPrpos.equals("CLASHMPG") ) {
                        		
                        		histMap.putAll(bbsInfo);
                                String histGroupSeq = (String)commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                                histMap.put("histGroupSeq", histGroupSeq);
                                histMap.put("histUserId", SSuserInfo.get("mberId"));
                                histMap.put("histUserNm", SSuserInfo.get("mberNm"));
                                histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                                histMap.put("histTy", "D");
                                commonSchService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
                                /** 게시판 이력 등록 종료 */
                                List<?> nttList = commonSchService.selectList("sch_na_ntt.selectBbsNttList", bbsInfo);
                            	if(nttList.size() > 0){
                            		bbsInfo.put("nttDtrn","게시판 삭제");
                            		commonSchService.updateQuery("sch_na_ntt.deleteBbsNttInfo", bbsInfo);
                            		
                                	String nttHistGroupSeq = (String) commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                                    
                                    HashMap<String, Object> nttHistMap = new HashMap<String, Object>();
                                    nttHistMap.put("histTy", "D");
                                    nttHistMap.put("histUserId", "" + SSuserInfo.get("mberId"));
                                    nttHistMap.put("histUserNm", "" + SSuserInfo.get("mberNm"));
                                    nttHistMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                                    nttHistMap.put("histGroupSeq", histGroupSeq);
                                    nttHistMap.put("insertType", "NttList");
                                    nttHistMap.put("nttList", nttList);
                        			
                        			//게시물 이력 등록
                                    commonSchService.insertQuery("sch_fr_system.insertNttHistInfo", nttHistMap);

                            	}
                                
                                // 게시판 삭제
                                commonSchService.updateQuery("sch_bm_bbs.deleteBbsInfo", bbsInfo);
                                
                        		// 학급홈페이지 게시판 삭제
                                commonSchService.updateQuery("sch_cv_clashmpg.deleteChBbsInfo", bbsInfo);
                        		
                        	} else {
                        		
                        		histMap.putAll(bbsInfo);
                                String histGroupSeq = (String)commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                                histMap.put("histGroupSeq", histGroupSeq);
                                histMap.put("histUserId", SSuserInfo.get("mberId"));
                                histMap.put("histUserNm", SSuserInfo.get("mberNm"));
                                histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                                histMap.put("histTy", "D");
                                commonSchService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
                                /** 게시판 이력 등록 종료 */
                                
                                List<?> nttList = commonSchService.selectList("sch_na_ntt.selectBbsNttList", bbsInfo);
                            	if(nttList.size() > 0){
                            		bbsInfo.put("nttDtrn","게시판 삭제");
                            		commonSchService.updateQuery("sch_na_ntt.deleteBbsNttInfo", bbsInfo);
                            		
                                	String nttHistGroupSeq = (String) commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                                    
                                    HashMap<String, Object> nttHistMap = new HashMap<String, Object>();
                                    nttHistMap.put("histTy", "D");
                                    nttHistMap.put("histUserId", "" + SSuserInfo.get("mberId"));
                                    nttHistMap.put("histUserNm", "" + SSuserInfo.get("mberNm"));
                                    nttHistMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                                    nttHistMap.put("histGroupSeq", histGroupSeq);
                                    nttHistMap.put("insertType", "NttList");
                                    nttHistMap.put("nttList", nttList);
                        			
                        			//게시물 이력 등록
                                    commonSchService.insertQuery("sch_fr_system.insertNttHistInfo", nttHistMap);

                            	}
                                // 게시판 삭제
                                commonSchService.updateQuery("sch_bm_bbs.deleteBbsInfo",bbsInfo);
                        	}
                        }
                        //결과값 설정
                        paramMap.put("resultAt", "Y");
                    }
						}
					}
                
                }else{
                //게시판 정보 조회
                Map bbsInfo = commonSchService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());
                if ( bbsInfo == null ) {
                    //결과값 설정
                    paramMap.put("resultAt", "N");

                } else {
                	
                    if ( bbsInfo.get("bbsPrpos") == null ) {
                    	//결과값 설정
                        paramMap.put("resultAt", "N");	
                        
                    } else {
                    	
                    	// 게시판 용도 체크 : 학급홈페이지, 사용자페이지
                    	String bbsPrpos = (String) bbsInfo.get("bbsPrpos");
                    	if ( bbsPrpos.equals("CLASHMPG") ) {
                    		
                    		histMap.putAll(bbsInfo);
                            String histGroupSeq = (String)commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                            histMap.put("histGroupSeq", histGroupSeq);
                            histMap.put("histUserId", SSuserInfo.get("mberId"));
                            histMap.put("histUserNm", SSuserInfo.get("mberNm"));
                            histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                            histMap.put("histTy", "D");
                            commonSchService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
                            /** 게시판 이력 등록 종료 */
                            
                            List<?> nttList = commonSchService.selectList("sch_na_ntt.selectBbsNttList", paramMap.getMap());
                        	if(nttList.size() > 0){
                        		paramMap.put("nttDtrn","게시판 삭제");
                        		commonSchService.updateQuery("sch_na_ntt.deleteBbsNttInfo", paramMap.getMap());
                        		
                            	String nttHistGroupSeq = (String) commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                                
                                HashMap<String, Object> nttHistMap = new HashMap<String, Object>();
                                nttHistMap.put("histTy", "D");
                    			nttHistMap.put("histUserId", "" + SSuserInfo.get("mberId"));
                    			nttHistMap.put("histUserNm", "" + SSuserInfo.get("mberNm"));
                    			nttHistMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                    			nttHistMap.put("histGroupSeq", histGroupSeq);
                    			nttHistMap.put("insertType", "NttList");
                    			nttHistMap.put("nttList", nttList);
                    			
                    			//게시물 이력 등록
                                commonSchService.insertQuery("sch_fr_system.insertNttHistInfo", nttHistMap);

                        	}
                            // 게시판 삭제
                            commonSchService.updateQuery("sch_bm_bbs.deleteBbsInfo", paramMap.getMap());
                            
                    		// 학급홈페이지 게시판 삭제
                            commonSchService.updateQuery("sch_cv_clashmpg.deleteChBbsInfo", paramMap.getMap());
                    		
                    	} else {
                    		
                    		histMap.putAll(bbsInfo);
                            String histGroupSeq = (String)commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                            histMap.put("histGroupSeq", histGroupSeq);
                            histMap.put("histUserId", SSuserInfo.get("mberId"));
                            histMap.put("histUserNm", SSuserInfo.get("mberNm"));
                            histMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                            histMap.put("histTy", "D");
                            commonSchService.insertQuery("sch_fr_system.insertBbsHistInfo", histMap);
                            /** 게시판 이력 등록 종료 */
                            
                            
                            List<?> nttList = commonSchService.selectList("sch_na_ntt.selectBbsNttList", paramMap.getMap());
                        	if(nttList.size() > 0){
                        		paramMap.put("nttDtrn","게시판 삭제");
                        		commonSchService.updateQuery("sch_na_ntt.deleteBbsNttInfo", paramMap.getMap());
                        		
                            	String nttHistGroupSeq = (String) commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                                
                                HashMap<String, Object> nttHistMap = new HashMap<String, Object>();
                    			nttHistMap.put("histTy", "D");
                    			
                    			nttHistMap.put("histUserId", "" + SSuserInfo.get("mberId"));
                    			nttHistMap.put("histUserNm", "" + SSuserInfo.get("mberNm"));
                    			nttHistMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
                    			nttHistMap.put("histGroupSeq", histGroupSeq);
                    			nttHistMap.put("insertType", "NttList");
                    			nttHistMap.put("nttList", nttList);
                    			
                    			//게시물 이력 등록
                                commonSchService.insertQuery("sch_fr_system.insertNttHistInfo", nttHistMap);

                        	}
                            // 게시판 삭제
                            commonSchService.updateQuery("sch_bm_bbs.deleteBbsInfo", paramMap.getMap());
                    	}
                    }
                }
                }
                paramMap.put("resultAt", "Y");
                String json = gson.toJson(paramMap.getMap());
                out.print(json);

            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[deleteBbsInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[deleteBbsInfo] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public String selectBbsAditManage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {

        try {
            // 게시판 조회
            Map bbsInfo = commonSchService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

            Object sysId = (bbsInfo != null) ? bbsInfo.get("sysId") : null;
            String sysIdStr = (sysId != null) ? String.valueOf(sysId) : "";
            // 권한체크
            if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysIdStr, SSmanageList)) {
                return "nfu/sch/ap/am/invalidReq";

            } else {

                Map<String, String> sysMap = new HashMap<String, String>();
                sysMap.put("sysId", bbsInfo.get("sysId").toString());
                Map sysInfo = commonSchService.selectMap("sch_sm_sys.selectSysInfo", sysMap);
                List bbsAditList = commonSchService.selectList("sch_bm_bbs.selectBbsAditList", paramMap.getMap());
                model.addAttribute("RSsysInfo", sysInfo);
                model.addAttribute("RSbbsInfo", bbsInfo);
                model.addAttribute("RSbbsAditList", bbsAditList);

                String nextColNm = "1";
                int aditCnt = (int) commonSchService.selectObject("sch_bm_bbs.selectBbsAditCnt", paramMap.getMap());
                if (aditCnt > 0) {
                    nextColNm = (String) commonSchService.selectObject("sch_bm_bbs.selectBbsAditNum", paramMap.getMap());
                    if (Integer.parseInt(nextColNm) > 10) {
                        HashMap<String, String> iMap = new HashMap<String, String>();
                        for (int i = 0; i < 10; i++) {
                            String inStr = "" + (i + 1);
                            iMap.put(inStr, inStr);
                        }
                        for (int idx = 0; idx < bbsAditList.size(); idx++) {
                            Map bbsAdit = (Map) bbsAditList.get(idx);
                            if (!bbsAdit.get("aditTy").equals("DEFAULT")) {
                                iMap.remove(bbsAdit.get("colNm"));
                            }
                        }
                        if (!iMap.isEmpty() && iMap.size() > 0) {
                            nextColNm = iMap.values().iterator().next();
                        } else {
                            nextColNm = "0";
                        }
                    }
                }
                model.addAttribute("nextColNm", nextColNm);

            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[selectBbsAditManage] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[selectBbsAditManage] IOException : " + e.getMessage());
        }

        model.addAttribute("content", "nfu/sch/ap/bm/bbsAditManage.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
	
	public void actionBbsAditInfo(@PathVariable("action") String action, HttpServletRequest request,
            HttpServletResponse response, CommonMap paramMap, ModelMap model) {

        PrintWriter out = null;
        String json = null;
        try {

            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();
            json = gson.toJson("N");

            // 시스템 아이디 설정

            // 사용자 정보 호출
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
            String sysId = AddonUtil.nvlEmpty(String.valueOf(paramMap != null ? paramMap.get("sysId") : null));
            Object mberId = (SSuserInfo != null) ? SSuserInfo.get("mberId") : null;

            // 관리 시스템 리스트 호출
            List SSmanageList = (mberId != null) ? (List) SystemSchSessionInfo.getSessionInfo(request, mberId + "_manageSysList") : java.util.Collections.emptyList();

            // 확장컬럼 등록
            if (action.equals("insert")) {

                // 권한체크
                if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
                    json = gson.toJson("X");

                } else {

                    // 기본컬럼값 존재유무 확인( 확장컬럼이 한개라도 있을때 기본컬럼값을 확장컬럼값에 추가한다. )
                    int aditCnt = (int) commonSchService.selectObject("sch_bm_bbs.selectBbsAditCnt", paramMap.getMap());

                    // 확장컬럼 등록시 기본컬럼
                    if (aditCnt == 0) {
                        // 기본속성
                        Map basicMap = new HashMap();
                        basicMap.put("bbsId", (paramMap != null && paramMap.get("bbsId") != null) ? paramMap.get("bbsId").toString() : "");
                        String[] addNm = { "번호", "제목", "작성자", "등록일", "조회수", "내용" };
                        String[] colNm = { "nttSn", "nttSj", "regNm", "regDt", "nttRdcnt", "nttCn" };
                        String[] aditValue = { "X", "Y", "X", "X", "X", "X" };
                        String[] listUseAt = { "Y", "Y", "Y", "Y", "Y", "X" };
                        String[] essntlAt = { "X", "Y", "X", "X", "X", "X" };
                        String[] ctgryUseAt = { "X", "Y", "Y", "X", "X", "Y" };
                        int[] addWidth = { 10, 40, 12, 13, 10, 0 };
                        int[] addOrdr = { 1, 2, 3, 4, 5, 20 };
                        for (int idx = 0; idx < 6; idx++) {
                            basicMap.put("aditNm", addNm[idx]);
                            basicMap.put("colNm", colNm[idx]);
                            basicMap.put("listAditAr", addWidth[idx]);
                            basicMap.put("aditOrdr", addOrdr[idx]);
                            basicMap.put("aditValue", aditValue[idx]);
                            basicMap.put("listUseAt", listUseAt[idx]);
                            basicMap.put("essntlAt", essntlAt[idx]);
                            basicMap.put("ctgryUseAt", ctgryUseAt[idx]);
                            commonSchService.insertQuery("sch_bm_bbs.insertBbsAditBasicInfo", basicMap);
                        }
                    }

                    commonSchService.insertQuery("sch_bm_bbs.insertBbsAditInfo", paramMap.getMap());
                    json = gson.toJson("I");

                }

                // 확장컬럼 수정
            } else if (action.equals("update")) {
                commonSchService.updateQuery("sch_bm_bbs.updateBbsAditInfo", paramMap.getMap());
                json = gson.toJson("U");

                // 확장컬럼 삭제
            } else if (action.equals("delete")) {
                // 권한체크
                if (!CommonAuth.hasAuthForCrud(SSuserInfo, sysId, SSmanageList)) {
                    json = gson.toJson("X");

                } else {
                    commonSchService.deleteQuery("sch_bm_bbs.deleteBbsAditInfo", paramMap.getMap());
                    int aditCnt = (int) commonSchService.selectObject("sch_bm_bbs.selectBbsAditCnt", paramMap.getMap());
                    // 확장컬럼 존재하지 않는 경우 기본컬럼 모두 삭제
                    if (aditCnt == 0) {
                        commonSchService.deleteQuery("sch_bm_bbs.deleteBbsAditBasicList", paramMap.getMap());
                    }
                    json = gson.toJson("D");
                }

                // 순서변경
            } else if (action.equals("updateOrder")) {
                String orderList = (paramMap != null && paramMap.get("orderList") != null) ? "" : paramMap.get("orderList").toString();
                String[] ordr = orderList.split(":");
                for (int idx = 0; ordr != null && idx < ordr.length; idx++) {
                    paramMap.put("aditOrdr", (idx + 1));
                    paramMap.put("aditSn", ordr[idx]);
                    commonSchService.updateQuery("sch_bm_bbs.updateOrderBbsAditInfo", paramMap.getMap());
                }
                json = gson.toJson("O");

                // 오류처리
            } else {
                json = gson.toJson("X");
            }

        } catch (SQLException e) {
            log.debug(" BmBbsController[" + action + "BbsAditInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[" + action + "BbsAditInfo] IOException : " + e.getMessage());
        } finally {
            out.print(json);
            out.flush();
            out.close();
        }
    }
	
	public void bbsInfoAccess(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		
		Gson gson = new Gson();
		JsonObject jsonObj = new JsonObject();
		String accessFlag = "N";
		
		// 사용자 정보 조회
		Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);

		// 시스템 정보조회
		Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysId);

		try {
			String bbsId = AddonUtil.nvlEmpty(""+paramMap.get("bbsId"));
			if(!bbsId.equals("")){
				String authReturnMenuUrl = "";
				// 게시판 권한정보조회
				Map bbsAuth = commonSchService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
				// 메뉴 정보
				String listAuthor = AddonUtil.nvlEmpty(bbsAuth.get("readngAuthor")+"");
				String subjectId = AddonUtil.nvlEmpty(""+paramMap.get("subjectId"));
				String menuId = AddonUtil.nvlEmpty(""+paramMap.get("menuId"));
				String nttSn = AddonUtil.nvlEmpty(""+paramMap.get("nttSn"));
				// 게시물접근URL
				String bbsInfoUrl = "/"+sysId+"/na/ntt/selectNttCnInfo.do?nttSn="+nttSn;
				if(!subjectId.equals("") && !menuId.equals("")){
					bbsInfoUrl = "/"+sysId+"/na/ntt/selectNttList.do?mi="+menuId+"&bbsId="+bbsId+"&subjectId="+subjectId;
				}else{
					if(!menuId.equals("")){
						bbsInfoUrl += "&mi="+menuId;
					}
				}
				authReturnMenuUrl = bbsInfoUrl;
				//게시판 리스트 권한이 전체일경우 x 
				if(!listAuthor.equals("") && listAuthor.indexOf("common=0") == -1){
					
					if(userInfo == null){
						//본인인증 안내페이지
						if(listAuthor.indexOf("common=1")>-1){
							accessFlag = "C";
							bbsInfoUrl = "/"+sysId+"/common/certification.do";
						}else{
							//통합로그인 안내페이지
							accessFlag = "I";
							bbsInfoUrl = "/"+sysId+"/common/combLogin.do";
						}
					}else if (CommonAuth.hasAuthForBbs(userInfo, (String) bbsAuth.get("readngAuthor"), sysInfo)) {
						accessFlag = "Y";
					}else{
						accessFlag = "F";
						bbsInfoUrl = "/"+sysId+"/common/comAuthFail.do";
					}
					jsonObj.addProperty("menuUrl", gson.toJson(bbsInfoUrl));
				}else{
					jsonObj.addProperty("menuUrl", gson.toJson(bbsInfoUrl));
					accessFlag = "Y";
				}
				if(!accessFlag.equals("Y")){
					// 권한체크페이지에서 로그인 이동 후에 로그인 성공할 경우 리턴할 페이지정보저장
	            	HttpSession session = request.getSession();
	            	session.setAttribute("authReturnUrl",authReturnMenuUrl);
				}
			}
			jsonObj.addProperty("accessVal", gson.toJson(accessFlag));
		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[bbsInfoAccess] " + e.getClass().getName() + " " + e.getMessage());
		}
		
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(jsonObj);
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[bbsInfoAccess] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
	}	
	
	public void selectBbsClasNm( HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		
		PrintWriter out = null;

        try {

            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();
            
            List clasNmList = commonSchService.selectList("sch_bm_bbs.selectClasNmList", paramMap.getMap());
            
            paramMap.put("resultAt", "Y");
            paramMap.put("clasNmList", clasNmList);
            String json = gson.toJson(paramMap.getMap());
            out.print(json);

        } catch (SQLException e) {
            log.debug(" BmBbsController[selectBbsClasNm] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" BmBbsController[selectBbsClasNm] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }

}
