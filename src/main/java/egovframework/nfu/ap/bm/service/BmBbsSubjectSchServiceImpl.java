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

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonSchService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@SuppressWarnings({"unchecked", "rawtypes"})
@Service("BmBbsSubjectSchService")
public class BmBbsSubjectSchServiceImpl extends EgovAbstractServiceImpl implements BmBbsSubjectSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonSchService")
    private CommonSchService commonSchService;
    
    public String selectBbsList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {
        /*
        Map<String, Object> userInfo = SystemSessionInfo.getSessionUserInfo(request, "apple");
        List<Map<String, Object>> manageList = (List<Map<String, Object>>) SystemSessionInfo.getSessionInfo(request,
                userInfo.get("mberId") + "_manageSysList");
         */
        try {
        	
        	//사용자 정보 설정
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			
			if ( userInfo == null ) {
				 return CommonUtil.alertException(response, "로그인 정보가 없습니다.");
			
			} else {
				// 해당 관리사이트 리스트 조회 ( 통합운영권한 체크 )
				if(!CommonAuth.hasCombineAuth(userInfo) ){
					//시스템 아이디 설정
					String sysId = "";
					if ( paramMap.get("sysId") != null ) {
						sysId = (String) paramMap.get("sysId");
					} else {
						//관리 시스템 정보 호출
						Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
						// 관리시스템정보가 없을 경우 차단
						if(SSmanageSysInfo == null){
							return "forward:/apple/system/limitAccess.do";
						}
						sysId = (String) SSmanageSysInfo.get("sysId");
						paramMap.put("sysId", sysId);	
						paramMap.put("srchTy", sysId);
						paramMap.put("sysNm", SSmanageSysInfo.get("sysNm"));
					}
					
				}
			}
            int listCo = 10;
            Map subjectBbsList = commonSchService.selectPageList("sch_bm_bbs_subject.subjectBBSId", paramMap.getMap(),listCo,request);
            model.addAttribute("subjectBbsList", subjectBbsList);

            model.addAttribute("searchValue", paramMap.get("searchValue"));
        } catch (IOException | SQLException e) {
            log.debug(this.getClass().getName() + "[selectBbsList] " + e.getClass().getName() + " : "
                    + e.getMessage());
        }

        model.addAttribute("content", "nfu/sch/ap/bm/subjectBbsList.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
    
    public String selectBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {
        /*
        Map<String, Object> userInfo = SystemSessionInfo.getSessionUserInfo(request, "apple");
        List<Map<String, Object>> manageList = (List<Map<String, Object>>) SystemSessionInfo.getSessionInfo(request,
                userInfo.get("mberId") + "_manageSysList");
         */
        try {
            int listCo = 10;

            //내용가져오기
            Map ViewInfo = commonSchService.selectMap("sch_bm_bbs_subject.selectBbsSubjectView2", paramMap.getMap());
            model.addAttribute("ViewInfo", ViewInfo);

            Map subjectBbsList = commonSchService.selectPageList("sch_bm_bbs_subject.selectBbsSubjectListSql", paramMap.getMap(),listCo,request);
            model.addAttribute("subjectBbsList", subjectBbsList);

            model.addAttribute("searchValue2", paramMap.get("searchValue2"));


        } catch (IOException | SQLException e) {
            log.debug(this.getClass().getName() + "[selectBbsList] " + e.getClass().getName() + " : "
                    + e.getMessage());
        }

        model.addAttribute("content", "nfu/sch/ap/bm/subjectBbsInfo.jsp");

        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
    }
    
    public String ViewAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model) throws Exception{

        Map ViewInfo = null;
        //내용가져오기
        ViewInfo = commonSchService.selectMap("sch_bm_bbs_subject.selectBbsSubjectView", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);

        model.addAttribute("content", "nfu/sch/ap/bm/subjectBbsView.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, "apple");

    }
    
    public void UpdateAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();

        retMap.put("resultAt" , "N");
        try{
            //제목만 수정한다.
            commonSchService.updateQuery("sch_bm_bbs_subject.selectBbsSubjectUpdate", commonMap.getMap());

            response.setCharacterEncoding("utf-8");
            retMap.put("resultAt" , "Y");

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }
    
    public void DeleteAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        Map<String, Object> mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        retMap.put("resultAt" , "N");
        
        
        try{
        	
        	commonSchService.updateQuery("sch_bm_bbs_subject.selectBbsSubjectDelete", commonMap.getMap());
        	List<?> nttList = commonSchService.selectList("sch_na_ntt.selectSubjectNttList", commonMap.getMap());
        	if(nttList.size() > 0){
        		commonMap.put("nttDtrn","주제게시판 주제 삭제");
        		commonSchService.updateQuery("sch_na_ntt.deleteSubjectNttInfo", commonMap.getMap());
        		
            	String histGroupSeq = (String) commonSchService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
                
                HashMap<String, Object> histMap = new HashMap<String, Object>();
                java.util.Map mi = (mberInfo != null) ? mberInfo : java.util.Collections.emptyMap();

    			histMap.put("histTy", "D");
    			histMap.put("histUserId",  java.util.Objects.toString(mi.get("mberId"), ""));
    			histMap.put("histUserNm",  java.util.Objects.toString(mi.get("mberNm"), ""));
    			histMap.put("histUserIp", java.util.Objects.toString(CommonUtil.getPublicIpByUser(request), ""));
    			histMap.put("histGroupSeq", java.util.Objects.toString(histGroupSeq, ""));
    			histMap.put("insertType", "NttList");
    			histMap.put("nttList", nttList);
    			//게시물 이력 등록
                commonSchService.insertQuery("sch_fr_system.insertNttHistInfo", histMap);

        	}
        	response.setCharacterEncoding("utf-8");
            retMap.put("resultAt" , "Y");

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "DeleteAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
            
        }
    }
    
    public String FInsertAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model) throws Exception{

        Map ViewInfo = null;

        //내용가져오기
        ViewInfo = commonSchService.selectMap("sch_bm_bbs_subject.selectBbsSubjectView2", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);

        model.addAttribute("content", "nfu/sch/ap/bm/subjectBbsInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, "apple");

    }
    
    public void InsertAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();

        // 사용자 정보
        Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

        retMap.put("resultAt" , "N");
        try{

            String newSubJectId = java.util.Objects.toString(commonSchService.selectObject("sch_bm_bbs_subject.selectSeqBbsSubjectId", null), "");
            commonMap.put("subjectId", newSubJectId);
            
            java.util.Map si = (SSuserInfo != null) ? SSuserInfo : java.util.Collections.emptyMap();
            commonMap.put("regId", java.util.Objects.toString(si.get("mberId"), ""));
            commonMap.put("regNm", java.util.Objects.toString(si.get("mberNm"), ""));
            commonMap.put("regIp", java.util.Objects.toString(CommonUtil.getPublicIpByUser(request), ""));

            retMap.put("subjectId", newSubJectId);
            retMap.put("bbsId", ""+commonMap.get("bbsId"));


            //제목만 수정한다.
            commonSchService.updateQuery("sch_bm_bbs_subject.selectBbsSubjectInsert", commonMap.getMap());

            response.setCharacterEncoding("utf-8");
            retMap.put("resultAt" , "Y");

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }
    
    public String selectUserBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,@PathVariable("ctx") String sysID,
            ModelMap model) throws Exception{
        /*
        Map<String, Object> userInfo = SystemSessionInfo.getSessionUserInfo(request, "apple");
        List<Map<String, Object>> manageList = (List<Map<String, Object>>) SystemSessionInfo.getSessionInfo(request,
                userInfo.get("mberId") + "_manageSysList");
         */
        try {
            int listCo = 10;
            paramMap.put("sysId", sysID);
            paramMap.put("bbsId", paramMap.get("bbsId"));
            Map subjectBbsList = commonSchService.selectPageList("sch_bm_bbs_subject.selectBbsSubjectListSql2", paramMap.getMap(),listCo,request);
            model.addAttribute("subjectBbsList", subjectBbsList);

            model.addAttribute("mi", paramMap.get("mi"));

        } catch (IOException | SQLException e) {
            log.debug(this.getClass().getName() + "[subjectNttList] " + e.getClass().getName() + " : "
                    + e.getMessage());
        }

        model.addAttribute("content", "nfu/sch/co/na/subjectNttList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String selectSubjectFinsert(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception{

        Map ViewInfo = null;

        //내용가져오기
        ViewInfo = commonSchService.selectMap("sch_bm_bbs_subject.selectBbsSubjectView2", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);

        model.addAttribute("content", "nfu/sch/co/na/subjectNttInsert.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }
    
    public void selectSubjectIns(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();

        // 사용자 정보
        Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request,sysID);

        retMap.put("resultAt" , "N");
        try{
        	String newSubJectId = java.util.Objects.toString(commonSchService.selectObject("sch_bm_bbs_subject.selectSeqBbsSubjectId", null), "");
            commonMap.put("subjectId", newSubJectId);
            
            java.util.Map si = (SSuserInfo != null) ? SSuserInfo : java.util.Collections.emptyMap();
            commonMap.put("regId", java.util.Objects.toString(si.get("mberId"), ""));
            commonMap.put("regNm", java.util.Objects.toString(si.get("mberNm"), ""));
            commonMap.put("regIp", java.util.Objects.toString(CommonUtil.getPublicIpByUser(request), ""));

            retMap.put("subjectId", newSubJectId);
            retMap.put("bbsId", ""+commonMap.get("bbsId"));


            //제목만 수정한다.
            commonSchService.updateQuery("sch_bm_bbs_subject.selectBbsSubjectInsert", commonMap.getMap());

            response.setCharacterEncoding("utf-8");
            retMap.put("resultAt" , "Y");

            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "InsertAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }
    
    public String selectSubjectView(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception{

        Map ViewInfo = null;
        //내용가져오기
        ViewInfo = commonSchService.selectMap("sch_bm_bbs_subject.selectBbsSubjectView", commonMap.getMap());
        model.addAttribute("ViewInfo", ViewInfo);

        model.addAttribute("content", "nfu/sch/co/na/subjectNttUpdate.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);

    }
}
