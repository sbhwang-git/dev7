package egovframework.nfu.com.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class CommonFileController {

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
    @Resource(name = "commonService")
    private CommonService commonService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	Logger log = Logger.getLogger(this.getClass());

	/**
	 * 파일 업로드 화면
	 * 파일 Drag & Drop 으로 첨부 가능 , 복수 파일 첨부 가능
	 * @param request
	 * @param commandMap [파일 업로드 키값(파일 리스트를 불러올 수 있는 키)/ 파일 리스트 sqlId - sqlId / 파일 Type - fileType / 파일저장경로 - fileSavePath]
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/common/fileUpload.do")
	public String fileUpload(HttpServletRequest request, CommonMap commonMap, ModelMap model) {
		
		//파일 저장 경로 설정
		String mfileSavePath = commonMap.get("mfileSavePath").toString();
		model.addAttribute("mfileSavePath", mfileSavePath);
		
		try {
			
			if (commonMap.get("mfileGrpKey") != null){
				
				//파일 그룹키 설정
				String mfileGrpKey = commonMap.get("mfileGrpKey").toString();
				model.addAttribute("mfileGrpKey", mfileGrpKey);
				commonMap.put("fileGrpKey", mfileGrpKey);
				
				//파일리스트설정
				List fileList = commonFileService.selectFileList("sch_cmm_file.fileList",commonMap.getMap());
				model.addAttribute("fileList", fileList);
			}
			
			//파일 허용 확장자 설정
			model.addAttribute("fileAllowExt", globalsProperties.getProperty("Globals.fileAllowExt"));
			
		} catch (IOException e) {
			log.debug(" CommonFileController[viewFileUpload] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonFileController[viewFileUpload] SQLException : " + e.getMessage());
		}

		model.addAttribute("commandMap", commonMap);
		return "nfu/sch/co/fm/fileUpload";

	}
	
	
	/**
	 * 공통 기능 파일 업로드 화면 (인사말 관리 등)
	 * 첨부파일 하나만 쓰도록 설정
	 * @param request
	 * @param commandMap [파일 업로드 키값(파일 리스트를 불러올 수 있는 키)/ 파일 리스트 sqlId - sqlId / 파일 Type - fileType / 파일저장경로 - fileSavePath]
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/common/coFileUpload.do")
	public String coFileUpload(HttpServletRequest request, CommonMap commonMap, ModelMap model) {
		
		//파일 저장 경로 설정
		String fileSavePath = commonMap.get("fileSavePath").toString(); //sysId 사용
		model.addAttribute("fileSavePath", fileSavePath);
		
 		try {
 			
 			//파일 정보 설정
 			if( commonMap.get("fileGrpKey") != null ){
 				
 				//파일 그룹키 설정
 				String fileGrpKey = commonMap.get("fileGrpKey").toString(); 	
 				model.addAttribute("fileGrpKey", fileGrpKey);
 				
 				//파일 리스트 설정
 				List fileList = commonFileService.selectFileList("sch_cmm_file.fileList",commonMap.getMap());
 		 		model.addAttribute("fileList", fileList);
 				
 			}
 			
 			//파일  확장자 체크
 			if ( commonMap.get("fileAllowExt") != null ) {
 				 String fileAllowExt = (String) commonMap.get("fileAllowExt");
 				 
 				 //이미지 파일 체크
 				 if ( fileAllowExt.equals("image") ) {
 					 	model.addAttribute("fileAllowExt", globalsProperties.getProperty("Globals.imgAllowExt"));
 				 }else if( fileAllowExt.equals("excel") ) {
 					 model.addAttribute("fileAllowExt", globalsProperties.getProperty("Globals.excelAllowExt"));
 				 }
 				 else {
 					 	model.addAttribute("fileAllowExt", globalsProperties.getProperty("Globals.fileAllowExt"));
 				 }
 				 
 			} else {
 				model.addAttribute("fileAllowExt", globalsProperties.getProperty("Globals.fileAllowExt"));
 			}
 			
		} catch (IOException e) {
			log.debug(" CommonFileController[viewFileUpload] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonFileController[viewFileUpload] SQLException : " + e.getMessage());
		}
 		
		model.addAttribute("commandMap", commonMap);
	
		
		return "nfu/sch/co/fm/coFileUpload";
		
	}
	
    /**
     * 파일 저장
     *
     * @param request
     * @param response
     * @param commandMap
     * @param model
     */
	@RequestMapping(value = "/common/fileUploadAjaxSave.do", method = { RequestMethod.POST, RequestMethod.HEAD })
	@ResponseBody
	public void fileUploadAjaxSave(HttpServletRequest request, HttpServletResponse response,
			@RequestParam Map<String, Object> commandMap) {
		
		MultipartRequest multipartReq = (MultipartRequest) request;
		List fileList = null;
		try {
			if(multipartReq !=null){
				fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commandMap);
			}
		} catch (IOException e) {
			log.debug(" CommonFileController[fileUploadAjaxSave] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonFileController[fileUploadAjaxSave] SQLException : " + e.getMessage());
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String json = gson.toJson(fileList);
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonFileController[fileUploadAjaxSave - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;

	}
	/**
	 * 파일 삭제
	 *
	 * @param request
	 * @param response
	 * @param commandMap
	 * @param model
	 */
	@RequestMapping(value = "/common/fileDelete.do", method = { RequestMethod.POST, RequestMethod.HEAD })
	@ResponseBody
	public void fileDelete(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {
		
		int json = 0;
		Map fileInfo = null;
		try {
			//파일 정보 획득
			fileInfo = commonService.selectMap("sch_cmm_file.fileInfo", commonMap.getMap());
			String filePath = fileInfo.get("filePath").toString();
			//파일 삭제
			json += commonFileService.fileDelete(filePath);
			//파일 관리 사용여부 'N' 으로 수정
			json += commonService.updateQuery("sch_cmm_file.fileDelete", commonMap.getMap());
		}catch (IOException e) {
			log.debug(" CommonFileController[fileDelete] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonFileController[fileDelete] SQLException : " + e.getMessage());
		}
		
		
		PrintWriter out = null;
		Gson gson = new Gson();
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonFileController[fileUploadAjaxSave - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
		
	}
    
	/**
	 * 파일 다운로드 공통
	 *
	 * @param request
	 * @param response
	 * @param commandMap
	 * @param model
	 * @throws Exception
	 */
	@RequestMapping("/common/fileDownload.do")
	@ResponseBody
	public void fileDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commandMap, ModelMap model) throws Exception {
		commonFileService.fileDownload(commandMap.getMap(), request, response);
	}
	
	// 임시 다운 테스트
	@RequestMapping(value = "/common/viewFileDownload.do")
	public String fileDown(HttpServletRequest request, Map<String, Object> commandMap, ModelMap model)
			throws Exception {
		return "nfu/sch/co/fm/fileDownload";
	}
	
	// 임시 업로드 테스트
	@RequestMapping(value = "/common/viewFileUpload.do")
	public String fileUp(HttpServletRequest request, Map<String, Object> commandMap, ModelMap model)
			throws Exception {
		return "nfu/sch/co/fm/test";
	}    

}
