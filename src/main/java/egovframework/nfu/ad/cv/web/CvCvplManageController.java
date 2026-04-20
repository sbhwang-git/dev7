package egovframework.nfu.ad.cv.web;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.cv.service.CvCvplManageSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * 통합로그인 회원정보 변경민원 관리 기능
 * @author Junha Ahn
 *
 */
@Controller
public class CvCvplManageController {

    @Resource(name = "CvCvplManageSchService")
    CvCvplManageSchService cvCvplManageSchService;
    
    @RequestMapping(value="/{ctx}/cv/cvpl/list.do")
    public String list(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        return cvCvplManageSchService.list(sysID, request, response, commonMap, model);
    }

    @RequestMapping(value="/{ctx}/cv/cvpl/info.do")
    public String info(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
        return cvCvplManageSchService.info(sysID, request, response, commonMap, model);
    }
    
    //메세지 보내기
    @RequestMapping(value="/{ctx}/cv/cvpl/massage.do")
    public void message(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.message(sysID, request, response, commonMap, model);
    }

    //추가 메세지 보내기
    @RequestMapping(value="/{ctx}/cv/cvpl/massage2.do")
    public void message2(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.message2(sysID, request, response, commonMap, model);
    }

    //알림톡 보내기
    @RequestMapping(value="/{ctx}/cv/cvpl/sendMessage.do")
    public void sendMessage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.sendMessage(sysID, request, response, commonMap, model);
    }
    
    //추가 알림톡 보내기
    @RequestMapping(value="/{ctx}/cv/cvpl/sendMessage2.do")
    public void sendMessage2(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.sendMessage2(sysID, request, response, commonMap, model);
    }
    
    //상태값 저장
    @RequestMapping(value="/{ctx}/cv/cvpl/save.do")
    public void save(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.save(sysID, request, response, commonMap, model);
    }

    @RequestMapping(value="/{ctx}/cv/cvpl/remove.do")
    public void remove(@PathVariable("ctx") String sysID, HttpServletRequest request,  HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.remove(sysID, request, response, commonMap, model);
    }

    
    @RequestMapping(value="/{ctx}/cv/cvpl/removeAll.do")
    public void removeAll(@PathVariable("ctx") String sysID, HttpServletRequest request,  HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvCvplManageSchService.removeAll(sysID, request, response, commonMap, model);
    }
    
//    @RequestMapping(value = "/apple/ch/cvplHist/selectCvplMsgHist.do")
//    public String selectCvplMsgHist(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, Model model) {
//        try {
//        	Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
//        	if(userInfo == null || userInfo.isEmpty()) {
//        		return CommonUtil.alertException(response, "권한이 없습니다.");
//        	} else {
//        		if(!CommonAuth.hasSuperAuth(userInfo)) {
//        			return CommonUtil.alertException(response, "권한이 없습니다.");
//        		} else {
//        			
//        			if(commonMap.get("srchBgnDt") == null || "".equals(commonMap.get("srchBgnDt"))) {
//        				String srchBgnDt = CommonUtil.getMonthFirst();
//        				commonMap.put("srchBgnDt",srchBgnDt);
//        			}
//        			
//        			if(commonMap.get("srchEndDt") == null || "".equals(commonMap.get("srchEndDt"))) {
//        				String srchEndDt = CommonUtil.getMonthEnmt();
//        				commonMap.put("srchEndDt",srchEndDt);
//        			}
//        			
//                	Map msgHistListPaging =  commonService.selectPageList("sch_cv_cvpl.selectMsgHistList", commonMap.getMap(), 20, request);
//                	model.addAttribute("msgHistListPaging", msgHistListPaging);
//        		}
//        	}
//            model.addAttribute("getMap",commonMap.getMap());
//        } catch (IOException e) {
//            log.debug(" selectCvplMsgHist IOException : " + e.getMessage());
//        } catch (SQLException e) {
//            log.debug(" selectCvplMsgHist SQLException : " + e.getMessage());
//        }
//
//        model.addAttribute("content", "nfu/ad/cv/msgHistList.jsp");
//        return CommonUtil.getSubLayoutPathBySysID(request, "apple");
//    }
    
	

    
    //파일다운로드
    @RequestMapping(value = "/{ctx}/cv/cvpl/fileDownload.do")
    public void fileDownload2(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID)
            throws IOException, SQLException,FileNotFoundException {

    	cvCvplManageSchService.fileDownload2(paramMap, request, response, sysID);

    }
    
    // 첨부파일 다운로드 경로 전달 (사이냅 전용)
 	@RequestMapping(value = "/common/cvCvplFileCheckForSynap.do")
 	public void cvCvplFileCheckForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
 		cvCvplManageSchService.cvCvplFileCheckForSynap(paramMap, request, response);
 	}
 	
 	// 첨부파일 다운로드 (사이냅 전용)
 	@RequestMapping(value = "/common/cvCvplFileDownloadForSynap.do")
 	public void cvCvplFileDownloadForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
 		cvCvplManageSchService.cvCvplFileDownloadForSynap(paramMap, request, response);
 	}
    
}