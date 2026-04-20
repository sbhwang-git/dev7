package egovframework.nfu.ad.sc.web;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.sc.service.SCDataManageSchService;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * 자체일정 및 자료취합 컨트롤러
 *
 */
@Controller
public class SCDataManageController {
    @Resource(name = "commonService")
    private CommonService commonService;
    @Resource(name = "sCDataManageSchService")
    private SCDataManageSchService sCDataManageSchService;
    
    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;


    //리스트
    @RequestMapping(value = "/{ctx}/sc/dataSchdul/calList.do")
    public String MainAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	return sCDataManageSchService.MainAction(request, response, commonMap, model, sysID);

    }

    /* 자체일정 및 자료취합 리스트 가져오기 */
    @RequestMapping(value="/{ctx}/sc/dataSchdul/selectSvList.do")
    public void selectSvList(@PathVariable("ctx") String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	sCDataManageSchService.selectSvList(sysID,request, response, commonMap);
    }


    //등록폼
    @RequestMapping(value = "/{ctx}/sc/dataSchdul/insPage.do")
    public String FinsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	return sCDataManageSchService.FinsertAction(request, response, commonMap, model, sysID);
    }

    //게시물 등록
    @RequestMapping(value="/{ctx}/sc/dataSchdul/Ins.do" )
    public void InsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.InsertAction(request, response, commonMap, model, sysID);
    }

    //파일등록
    @RequestMapping(value="/{ctx}/sc/dataSchdul/fileIns.do" )
    public void FileInsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.FileInsertAction(request, response, commonMap, model, sysID);
    }

    //파일삭제
    @RequestMapping(value="/{ctx}/sc/dataSchdul/fileDelete.do" )
    public void FileDeleteAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.FileDeleteAction(request, response, commonMap, model, sysID);
    }


    //내용보기
    @RequestMapping(value = "/{ctx}/sc/dataSchdul/view.do")
    public String ViewAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	return sCDataManageSchService.ViewAction(request, response, commonMap, model, sysID);
    }



    //댓글등록
    @RequestMapping(value="/{ctx}/sc/dataSchdul/AnswerIns.do" )
    public void AnswerInsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.AnswerInsertAction(request, response, commonMap, model, sysID);
    }

    //댓글 수정/삭제
    @RequestMapping(value="/{ctx}/sc/dataSchdul/AnswerUpDel.do" )
    public void AnswerUpdateAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.AnswerUpdateAction(request, response, commonMap, model, sysID);
    }

    //댓글 파일삭제
    @RequestMapping(value="/{ctx}/sc/dataSchdul/AnswerFileDelete.do" )
    public void AnswerFileDeleteAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.AnswerFileDeleteAction(request, response, commonMap, model, sysID);
    }


    //파일다운로드
    @RequestMapping(value = "/{ctx}/sc/dataSchdul/fileDownload.do")
    public void fileDownload2(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID) throws IOException, SQLException,FileNotFoundException {
    	sCDataManageSchService.fileDownload2(request, response, paramMap, sysID);
    }

    //수정화면
    @RequestMapping(value = "/{ctx}/sc/dataSchdul/Fmodify.do")
    public String FmodifyAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	return sCDataManageSchService.FmodifyAction(request, response, commonMap, model, sysID);
    }

    //수정
    @RequestMapping(value="/{ctx}/sc/dataSchdul/mod.do" )
    public void ModifyAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.ModifyAction(request, response, commonMap, model, sysID);
    }

    //삭제
    @RequestMapping(value="/{ctx}/sc/dataSchdul/del.do" )
    public void DeleteAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
    	sCDataManageSchService.DeleteAction(request, response, commonMap, model, sysID);
    }
    
    /**
	 * 일정다운로드
	 *
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param model
	 * @throws InterruptedException 
	 */
	@RequestMapping(value="/{ctx}/sc/dataSchdul/dwldData.do")
	public void downClasHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException {
		sCDataManageSchService.downClasHmpgInfo(sysID, request, response, commonMap, model);
	}
}

