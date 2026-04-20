package egovframework.nfu.ap.mg.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;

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

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@SuppressWarnings({"rawtypes", "unchecked"})
@Service("MgMssageSchService")
public class MgMssageSchServiceImpl extends EgovAbstractServiceImpl implements MgMssageSchService {
	@Resource(name = "commonService")
	CommonService commonService;

	Logger log = Logger.getLogger(this.getClass());
	

	public String mssageInsertPage2(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws SQLException {
		
		try{
		//회원 접속 정보 체크
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		Map adminInfo = commonService.selectMap("sch_mg_msg.selectAdminInfo", commonMap.getMap());
		
		String tk = UUID.randomUUID().toString();//tempKey, 자동화공격 방지를 위해 전송 페이지에서 임시키 생성 및 세션에 추가
		SystemSchSessionInfo.setSessionInfo(request, "tk",tk);
	    model.addAttribute("tk", tk);
		
		model.addAttribute("sysMap", commonMap.getMap());
		model.addAttribute("adminInfo", adminInfo);
		
		} catch (IOException e) {
			log.debug(" MgMssageController[mssageInsertPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" MgMssageController[mssageInsertPage] SQLException : " + e.getMessage());
		}
		
		String returnUrl =  "nfu/sch/co/sb/sbMsgInsert";
		//return "forward:/WEB-INF/jsp/nfu/sch/ap/mm/mssageInsert.jsp";
		return returnUrl;
	}
	
	public String mssageListPage2(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws SQLException {
		try{
			//회원 접속 정보 체크
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			if(userInfo == null) {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}
			
			commonMap.put("mberId", userInfo.get("mberId")); 
			commonMap.put("sysId", sysID);
			String msgTy = AddonUtil.nvlEmpty(""+commonMap.get("msgTy"));
			if(msgTy.equals("") || msgTy == null){
				commonMap.put("msgTy","R");
			}
			int pageIndex = 10;
			//시스템 리스트 조회
			Map mssageListPaging  = commonService.selectPageList("sch_mg_msg.selectMsgList", commonMap.getMap(), pageIndex , request );
			
			model.addAttribute("mssageListPaging", mssageListPaging);
			model.addAttribute("sysMap", commonMap.getMap());
		
		} catch (IOException e) {
			log.debug(" MgMssageController[mssageInsertPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" MgMssageController[mssageInsertPage] SQLException : " + e.getMessage());
		}
//	String returnUrl =  "nfu/sch/co/sb/sbMsgList";
////	return "forward:/WEB-INF/jsp/nfu/sch/ap/mm/mssageInsert.jsp";
//	return returnUrl;
		model.addAttribute("content", "nfu/sch/co/sb/sbMsgList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	public synchronized void mssageInsert(HttpServletRequest request,  @PathVariable("ctx") String sysID ,HttpServletResponse response, CommonMap commonMap,
            ModelMap model) {

        PrintWriter out = null;
        
        try {

            commonMap.put("resultAt", "N");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();

            String sessionTempKey = (String) SystemSchSessionInfo.getSessionInfo(request,"tk");
            String tk = Objects.toString(commonMap.get("tk"), "");
            HttpSession session = request.getSession();
            session.removeAttribute("tk");
            
            if (sessionTempKey == null || !sessionTempKey.equals(tk)) {
            	commonMap.put("resultAt", "N");
            }
	        else {
	        	// 사용자 정보
	            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request,sysID);
	            
	            if(SSuserInfo != null) {
	            	// 사용자 정보 설정
	            	commonMap.put("regId", SSuserInfo.get("mberId"));
	            	commonMap.put("regNm", SSuserInfo.get("mberNm"));
	            	commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
	            	
	            	String[] mberIdList = AddonUtil.nvlEmpty(""+commonMap.get("mberId")).split(",");
	            	for(int i=0; i<mberIdList.length; i++){
	            		// 신규 메세지 아이디 설정
	            		if(sysID.equals("apple")){
	            			commonMap.put("searchTy", "1");
	            		}else{
	            			commonMap.put("searchTy", "2");
	            		}
	            		String msgSn = (String) commonService.selectObject("sch_mg_msg.selectSeqMsgId", null);
	            		commonMap.put("msgSn", msgSn);
	            		String mberId = mberIdList[i];
	            		commonMap.put("mberId", mberId);
	            		// 메세지 등록
	            		commonService.insertQuery("sch_mg_msg.insertMsgInfo", commonMap.getMap());
	            		
	            	}
	            	//결과값 설정
	            	commonMap.put("resultAt", "Y");
	            	
	            }
	        }
            String json = gson.toJson(commonMap.getMap());
            out.print(json);



        } catch (SQLException e) {
            log.debug(" MgMssageController[insertMsgInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" MgMssageController[insertMsgInfo] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public void mssageDelete(HttpServletRequest request,  @PathVariable("ctx") String sysID ,HttpServletResponse response, CommonMap commonMap,
            ModelMap model) {

        PrintWriter out = null;

        try {

            commonMap.put("resultAt", "N");
            response.setCharacterEncoding("utf-8");
            out = response.getWriter();
            Gson gson = new Gson();

          

            // 사용자 정보
            Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request,sysID);
				String msgTy = AddonUtil.nvlEmpty(""+commonMap.get("msgTy"));
				if(msgTy.equals("")||msgTy == null){
					commonMap.put("resultAt", "N");
				}else{
					commonService.updateQuery("sch_mg_msg.updateMsgInfo", commonMap.getMap());
                //결과값 설정
                commonMap.put("resultAt", "Y");
				}

                String json = gson.toJson(commonMap.getMap());
                out.print(json);


        } catch (SQLException e) {
            log.debug(" MgMssageController[insertMsgInfo] SQLException : " + e.getMessage());
        } catch (IOException e) {
            log.debug(" MgMssageController[insertMsgInfo] IOException : " + e.getMessage());
        } finally {
            out.flush();
            out.close();
        }
    }
	
	public String mssageInfoPage2(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID ,CommonMap commonMap, ModelMap model) throws SQLException {
		
		try {
			
			//회원 접속 정보 체크
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
		
					Map mssageInfo  = commonService.selectMap("sch_mg_msg.selectMsgInfo", commonMap.getMap());
					model.addAttribute("mssageInfo", mssageInfo);
					model.addAttribute("sysMap", commonMap.getMap());
		} catch (IOException e) {
			log.debug(" MgMssageController[mssageListPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" MgMssageController[mssageListPage] SQLException : " + e.getMessage());
		}
			
		String returnUrl =  "nfu/sch/co/sb/sbMsgInfo";
		return returnUrl;
	}
}
