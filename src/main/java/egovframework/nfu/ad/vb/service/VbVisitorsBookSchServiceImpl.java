package egovframework.nfu.ad.vb.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonPcrypto;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("vbVisitorsBookSchService")
public class VbVisitorsBookSchServiceImpl implements VbVisitorsBookSchService{
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;


    //사용자에서 사용될 리스트
    public String selectUserBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, String sysID,
            ModelMap model) throws Exception{
        /*
        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
        List<Map<String, Object>> manageList = (List<Map<String, Object>>) SystemSchSessionInfo.getSessionInfo(request,
                userInfo.get("mberId") + "_manageSysList");
         */
        try {

            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            model.addAttribute("userInfo", userInfo);

            int listCo = 15;
            paramMap.put("sysId", sysID);
            paramMap.put("visitorsBookId", paramMap.get("mi"));
            Map visitorsbookList = commonService.selectPageList("sch_vb_visitors_book.visitorsBookId", paramMap.getMap(),listCo,request);
            model.addAttribute("visitorsbookList", visitorsbookList);

            model.addAttribute("visitorsBookId", paramMap.get("mi"));
            model.addAttribute("sysId", paramMap.get("sysId"));

        } catch (IOException | SQLException e)  {
            log.debug(this.getClass().getName() + "[visitorsbookList] " + e.getClass().getName() + " : "
                    + e.getMessage());
        }

        model.addAttribute("content", "nfu/sch/ad/vb/visitorsbookList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }



    //업데이트& 삭제
    public void UpdateAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();

        retMap.put("resultAt" , "N");
        try{
            //제목만 수정한다.

            commonMap.put("visitorsBookCn", commonMap.get("content_"+commonMap.get("visitorsBookSn")+""));

            if(commonMap.get("checkType").equals("UP")){
                commonService.updateQuery("sch_vb_visitors_book.visitorsBookUpdate", commonMap.getMap());
                retMap.put("resultMsg" , "수정되었습니다.");
            }else if(commonMap.get("checkType").equals("DEL")){
                commonService.deleteQuery("sch_vb_visitors_book.visitorsBookDelete", commonMap.getMap());
                retMap.put("resultMsg" , "삭제되었습니다.");
            }

            response.setCharacterEncoding("utf-8");
            Gson gson = new Gson();
            String result = gson.toJson(retMap);
            out = response.getWriter();
            out.print(result);
            out.flush();
            out.close();

        } catch ( IOException e) {
            CommonLog.debug(e, this.getClass(), "UpdateAction");
        } finally {
            if ( out != null ) {
                out.flush();
                out.close();
            }
        }
    }

    //등록
    public void InsertAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, String sysID) throws Exception{

        PrintWriter out = null;
        HashMap<String,String> retMap = new HashMap<String,String>();
        int queryCount = 0;
      
        retMap.put("resultAt","N");
        try{

            Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
            if(userInfo != null){
                commonMap.put("regId", userInfo.get("mberId"));
                commonMap.put("regNm", userInfo.get("mberNm"));
                // 비밀번호 암호화
				String regPassword = Objects.toString(commonMap.get("regPassword"), "");
				if(!regPassword.equals("")) {
					regPassword = CommonPcrypto.encrypt(regPassword);
					commonMap.put("regPassword", regPassword);
				}
                String seq = (String) commonService.selectObject("sch_vb_visitors_book.seqVisitorsBookSn", commonMap.getMap());
                commonMap.put("visitorsBookSn", seq);
                queryCount += commonService.insertQuery("sch_vb_visitors_book.visitorsBookInsert", commonMap.getMap());
                
                if(queryCount > 0) {
					//개인정보시스템 접근 이력 등록
					Map accesMap = new HashMap();
					accesMap.put("sysId", Objects.toString(commonMap.get("sysId"),""));
					accesMap.put("conectTy", "I");
					accesMap.put("menuNm", "방명록 게시판 정보 등록");
					
					CommonUtil.insertIndvdlAccesInfo(request, commonMap, userInfo, accesMap, null);
				}
                
                retMap.put("resultAt","Y");
            }else{
            	 retMap.put("resultAt","U");
            }
            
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
   	
}
