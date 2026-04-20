package egovframework.nfu.ad.cl.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.apache.poi.ss.usermodel.CellType;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonGlobals;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("clClasInqireSchService")
public class ClClasInqireSchServiceImpl implements ClClasInqireSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	Properties globalsProperties;

	// 조회대상 홈페이지 시스템정보 획득
	public String getSelSysId(HttpServletRequest request,CommonMap paramMap,Map userInfo){
		String sysID = "apple";
		//시스템 아이디 체크
		String sysId = "";
		if (paramMap.get("selSysId") == null) {
			//통합운영자 이상 권한 체크
			if (CommonAuth.hasCombineAuth(userInfo)) {
				sysId = sysID;
			//단일 사이트 관리자
			} else {
				//관리 홈페이지 시스템 정보 호출
				Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
				// 관리시스템정보가 없을 경우 차단
				if(SSmanageSysInfo == null){
					return "forward:/apple/system/limitAccess.do";
				}
				sysId = (String) SSmanageSysInfo.get("sysId");
			}
		} else {
			sysId = (String) paramMap.get("selSysId");
		}
		return sysId;
	}
	
	// 관리시스템목록
	public List getManageList(HttpServletRequest request,Map userInfo){ 
		List manageList = null;
		if(userInfo != null){
			manageList = (List) SystemSchSessionInfo.getSessionInfo(request, userInfo.get("mberId")+"_manageSysList");
		}
		return manageList;
	}
	
	// 관리시스템
	// 반 배정 결과 리스트 조회(학급조회) - 시스템전체
	public String selectClClasInqireSysList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		List manageList = getManageList(request,userInfo);
		try {
			// 통합운영관리자 권한체크
	    	if (!CommonAuth.hasCombineAuth(userInfo)) { 
	    		return "forward:/apple/ad/selectClClasInqireList.do";
	    	}
	    	//시스템 리스트 조회
			Map sysListPaging = commonService.selectPageList("sch_sm_sys.selectInsttSmList",  paramMap.getMap(), 10, request );
			model.addAttribute("sysListPaging", sysListPaging);
			model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasSysList.jsp");
			//통합운영자 이상 권한 체크
			if (CommonAuth.hasCombineAuth(userInfo)) {
				model.addAttribute("adminAt", "Y");
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClClasInqireSysList] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 반 배정 결과 리스트 조회(학급조회) 
	public String selectClClasInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		paramMap.put("apple", "Y");
		try {
			
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}
	    	
			Map clasList = commonService.selectPageList("sch_cl_clas_inqire.selectClasInqireList", paramMap.getMap(), 10, request);
			model.addAttribute("clasList", clasList);
			model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireList.jsp");
			
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClClasInquireList] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 반 배정 상세 조회 
	public String selectClClasInqireInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			paramMap.put("apple", "Y");
			
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}
	    	
			Map clasMap = commonService.selectMap("sch_cl_clas_inqire.selectClasInqireList", paramMap.getMap());
			model.addAttribute("clasMap", clasMap);
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireInfo.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 반 배정 사람 검색 
	public String selectClClasInqireSearch(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			Map clasMap = commonService.selectMap("sch_cl_clas_inqire.selectClasInqireSearch", paramMap.getMap());
			paramMap.put("sysId", sysId);
			model.addAttribute("selSysId", sysId);
			model.addAttribute("clasMap", clasMap);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireSearchInfo.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 반 배정  조회 페이지로 이동
	public String selectClClasInqirePage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		
		// 권한체크
    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
    		return "nfu/sch/ap/am/invalidReq";
    	} 
    	//통합운영자 이상 권한 체크
    	if (CommonAuth.hasCombineAuth(userInfo)) {
    		model.addAttribute("adminAt", "Y");
    	}
		
    	try {
			Map clasMap = commonService.selectMap("sch_cl_clas_inqire.selectClasInqireView", paramMap.getMap());
			List clasData = commonService.selectList("sch_cl_clas_inqire.selectClasInqireData", clasMap);
			
			paramMap.put("sysId", sysId);
			model.addAttribute("selSysId", sysId);
			model.addAttribute("clasMap", clasMap);
			model.addAttribute("clasData", clasData);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
	    
    	model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireView.jsp");
		model.addAttribute("selSysId", sysId);
		model.addAttribute("sysId", sysID);
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	// 반 배정  수정  페이지로 이동
		public String updateClClasInqirePage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
			String sysID = "apple";
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}
			
	    	try {
				Map clasMap = commonService.selectMap("sch_cl_clas_inqire.selectClasInqireView", paramMap.getMap());
				
				paramMap.put("sysId", sysId);
				model.addAttribute("selSysId", sysId);
				model.addAttribute("clasMap", clasMap);
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[selectClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
			}
		    
	    	model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireUpdate.jsp");
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
			return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		}
	
	// 반 배정 신규 등록페이지로 이동
		public String insertClClasInqirePage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
			String sysID = "apple";
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}
			
			//현재 날짜
		    String cuDate = CommonUtil.getDate();
		    //다음 날짜
		    String nextDate = CommonUtil.getTomorrowDate();

		    model.addAttribute("cuDate", cuDate);
		    model.addAttribute("nextDate", nextDate);
		    model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireInsert.jsp");
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
			return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		}
	
	// 반 배정 신규 등록
	public void insertClClasInqire(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		String ret = "N";
		PrintWriter out = null;
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		paramMap.put("fileSavePath", sysId);
		try {
			// 권한체크
	    	if (CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
				MultipartRequest multipartReq = (MultipartRequest) request;
				List<Map<String, Object>> fileList = null;
	    		
				// 파일 확장 폴더
				//String fileExtFolder = "di";
				//paramMap.put("fileExtFolder", fileExtFolder);
				
				// 파일업로드
				fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), paramMap.getMap());
				// 새로운 파일을 첨부를 하지 않았을 경우
				if (fileList.size() > 0) {
					// 파일 정보 DB 입력
					for (int i = 0; i < fileList.size(); i++) {
						paramMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
						
						// 파일 PATH 세팅
						String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
						paramMap.put("fileStreCours", fileStreCours);
						
						//파일 아이디 조회
						String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", paramMap.getMap());
						
						//파일 아이디 설정
						paramMap.put("fileId",newFileId);
						paramMap.put("fileGrpKey",newFileId);
						
						//파일 그룹 정보 입력
						commonService.insertQuery("sch_cmm_file.fileMasterInsert", paramMap.getMap());
						
						//파일 세부 정보 입력
						commonService.insertQuery("sch_cmm_file.fileDetailInsert", paramMap.getMap());
					}
				}
				
				boolean fileCheck = insertClClasInqireDataCheck(request, response, paramMap, model);
				if(!fileCheck){
					insertClClasInqireDataDelete(request, response, paramMap, model);
					ret = "X";
				}else{
				
					int clasInqireSn = (int) commonService.selectObject("sch_cl_clas_inqire.selectClasInqireSn", paramMap.getMap());
					paramMap.put("clasInqireSn", clasInqireSn);
					commonService.insertQuery("sch_cl_clas_inqire.insertClasInqire", paramMap.getMap());
					model.addAttribute("selSysId", sysId);
					model.addAttribute("sysId", sysID);
					
					//첨부파일 읽어서 DB에 등록
					insertClClasInqireData(request, response, paramMap, model);
					ret = "Y";
				}
	    	}
			
			String result = ret;
			Gson gson = new Gson();

			response.setCharacterEncoding("utf-8");
			result = gson.toJson(result);
			out = response.getWriter();
			out.print(result);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[insertClClasInqire] " + e.getClass().getName() + " : " + e.getMessage());
		}finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
	}
	
	
	// 반 배정 수정
		public void updateClClasInqire(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
			String sysID = "apple";
			String ret = "N";
			PrintWriter out = null;
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			paramMap.put("fileSavePath", sysId);
			try {
				// 권한체크
		    	if (CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
					MultipartRequest multipartReq = (MultipartRequest) request;
					List<Map<String, Object>> fileList = null;
		    		
					// 파일 확장 폴더
					//String fileExtFolder = "di";
					//paramMap.put("fileExtFolder", fileExtFolder);
					
					// 파일업로드
					fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), paramMap.getMap());
					// 새로운 파일을 첨부를 하지 않았을 경우
					if (fileList.size() > 0) {
						// 파일 정보 DB 입력
						for (int i = 0; i < fileList.size(); i++) {
							paramMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
							
							// 파일 PATH 세팅
							String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
							paramMap.put("fileStreCours", fileStreCours);
							
							//파일 아이디 조회
							String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", paramMap.getMap());
							
							//파일 아이디 설정
							paramMap.put("fileId",newFileId);
							paramMap.put("fileGrpKey",newFileId);
							
							//파일 그룹 정보 입력
							commonService.insertQuery("sch_cmm_file.fileMasterInsert", paramMap.getMap());
							
							//파일 세부 정보 입력
							commonService.insertQuery("sch_cmm_file.fileDetailInsert", paramMap.getMap());
						}
						boolean fileCheck = insertClClasInqireDataCheck(request, response, paramMap, model);
						if(!fileCheck){
							insertClClasInqireDataDelete(request, response, paramMap, model);
							ret = "X";
						}else{
							commonService.deleteQuery("sch_cl_clas_inqire.deleteClasInqireData", paramMap.getMap());
							commonService.updateQuery("sch_cl_clas_inqire.updateClasInqire", paramMap.getMap());
							model.addAttribute("selSysId", sysId);
							model.addAttribute("sysId", sysID);
							//첨부파일 읽어서 DB에 등록
							insertClClasInqireData(request, response, paramMap, model);
							ret = "Y";
						}
					}else{
						commonService.updateQuery("sch_cl_clas_inqire.updateClasInqire", paramMap.getMap());
						model.addAttribute("selSysId", sysId);
						model.addAttribute("sysId", sysID);
						ret = "Y";
						
					}
					}
				
				String result = ret;
				Gson gson = new Gson();

				response.setCharacterEncoding("utf-8");
				result = gson.toJson(result);
				out = response.getWriter();
				out.print(result);
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[insertClClasInqire] " + e.getClass().getName() + " : " + e.getMessage());
			}finally {
				out.flush();
				out.close();
			}
		}
	
	// 반 배정 삭제
	public void deleteClClasInqire(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		String result = "N";
		PrintWriter out = null;
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			
			// 권한체크
	    	if (CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		commonService.deleteQuery("sch_cl_clas_inqire.deleteClasInqireData", paramMap.getMap());
	    		commonService.deleteQuery("sch_cl_clas_inqire.deleteClasInqire", paramMap.getMap());
	    		result = "Y";
				model.addAttribute("selSysId", sysId);
				model.addAttribute("sysId", sysID);
			}
			Gson gson = new Gson();
			response.setCharacterEncoding("utf-8");
			result = gson.toJson(result);
			out = response.getWriter();
			out.print(result);
			
		} catch (IOException | SQLException e) { 
			log.debug(this.getClass().getName() + "[deleteClPsexamInqire] " + e.getClass().getName() + " : " + e.getMessage());
		}finally {
			out.flush();
			out.close();
		}
	}
	
	// 엑셀파일형식 체크
	public boolean insertClClasInqireDataCheck(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String filePath = globalsProperties.getProperty("Globals.schFileStorePath") + paramMap.get("sysId") + "/" + paramMap.get("streFileNm");
		boolean dataCheck = true;
		try (
		        FileInputStream fis = new FileInputStream(filePath);
		        XSSFWorkbook wb = new XSSFWorkbook(fis);
		    ){
			//파일을 읽기위해 엑셀파일을 가져온다
		} catch (IOException e) {
			dataCheck = false;
			log.debug(this.getClass().getName() + "[insertClClasInqireDataCheck] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (Exception e) {
			dataCheck = false;
			log.debug(this.getClass().getName() + "[insertClClasInqireDataCheck] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return dataCheck;
	}
	
	// 엑셀파일 삭제
	public void insertClClasInqireDataDelete(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String basePath = globalsProperties.getProperty("Globals.schFileStorePath");
		String sysId = paramMap.get("sysId").toString();
		String streFileNm = paramMap.get("streFileNm").toString();
		
		if (!sysId.matches("^[a-zA-Z0-9_-]+$")) {
		    throw new IllegalArgumentException("Invalid sysId");
		}

		if (!streFileNm.matches("^[a-zA-Z0-9_.-]+$")) {
		    throw new IllegalArgumentException("Invalid file name");
		}
		
		Path baseDir = Paths.get(basePath).toAbsolutePath().normalize();
		Path targetPath = baseDir.resolve(sysId).resolve(streFileNm).normalize();

		/* 기준 디렉토리 이탈 여부 확인 */
		if (!targetPath.startsWith(baseDir)) {
		    throw new SecurityException("Path traversal attempt detected");
		}
		String filePath = targetPath.toString();

		// 엑셀파일 DB에 입력 후 삭제
		File delFile = new File(filePath);
		if(delFile.exists()) {
			delFile.delete();
		}
	}
	
	//엑셀 파일 읽어 DB에 등록
	public void insertClClasInqireData(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		
		String basePath = globalsProperties.getProperty("Globals.schFileStorePath");
		String sysId = paramMap.get("sysId").toString();
		String streFileNm = paramMap.get("streFileNm").toString();
		
		if (!sysId.matches("^[a-zA-Z0-9_-]+$")) {
		    throw new IllegalArgumentException("Invalid sysId");
		}

		if (!streFileNm.matches("^[a-zA-Z0-9_.-]+$")) {
		    throw new IllegalArgumentException("Invalid file name");
		}
		
		Path baseDir = Paths.get(basePath).toAbsolutePath().normalize();
		Path targetPath = baseDir.resolve(sysId).resolve(streFileNm).normalize();

		/* 기준 디렉토리 이탈 여부 확인 */
		if (!targetPath.startsWith(baseDir)) {
		    throw new SecurityException("Path traversal attempt detected");
		}
		String filePath = targetPath.toString();
		
		try (
		        FileInputStream fis = new FileInputStream(filePath);
		        XSSFWorkbook wb = new XSSFWorkbook(fis);
		    ){
			//파일을 읽기위해 엑셀파일을 가져온다
			int rowindex=0;
			int columnindex=0;
			//수험번호 중복체크 변수
			String exmtNumTemp = "";
			
			//시트 수 (첫번째에만 존재하므로 0을 준다)
			//만약 각 시트를 읽기위해서는 FOR문을 한번더 돌려준다
			XSSFSheet sheet=wb.getSheetAt(0);
			//행의 수
			int rows=sheet.getPhysicalNumberOfRows();
			Map tempMap = new HashMap<>();
			
			if(null != paramMap.get("clasInqireSn")) {
				tempMap.put("clasInqireSn", paramMap.get("clasInqireSn"));
			}else {
				tempMap.put("psexamInqireSn", paramMap.get("psexamInqireSn"));
			}
			
			for(rowindex=1;rowindex<rows;rowindex++){
			    //행을 읽는다
			    XSSFRow row=sheet.getRow(rowindex);
			    if(row !=null){
			        //셀의 수
			        int cells=row.getPhysicalNumberOfCells();
			        int tempNum = 1;	//aditCol1, aditCol2, aditCol3, .. 뒤에 1,2,3 컬럼 번호를 지정해주기 위한 변수 
			        for(columnindex=0;columnindex<=cells;columnindex++){
			            //셀값을 읽는다
			            XSSFCell cell=row.getCell(columnindex);
			            String value="";
			            //셀이 빈값일경우를 위한 널체크
			            if(cell==null){
			                break;
			            }else{
			            	CellType cellType = cell.getCellType();

			            	if (cellType == CellType.FORMULA) {
			            	    value = cell.getCellFormula();
			            	} else if (cellType == CellType.NUMERIC) {
			            	    int tempValue = (int) cell.getNumericCellValue();
			            	    value = String.valueOf(tempValue);
			            	} else if (cellType == CellType.STRING) {
			            	    value = cell.getStringCellValue();
			            	} else if (cellType == CellType.BOOLEAN) {
			            	    value = String.valueOf(cell.getBooleanCellValue());
			            	} else if (cellType == CellType.BLANK) {
			            	    value = ""; // 빈 값 처리
			            	} else if (cellType == CellType.ERROR) {
			            	    value = String.valueOf(cell.getErrorCellValue());
			            	}
			            	
			            	if (value.equals("") || value.equals("false")) {
				            	tempMap.clear();
				            	break;
			            	}else {
			            		tempMap.put("aditCol"+tempNum, value);
			            		tempNum++;
			            	}
			            }
			        }
			    }else {
			    	break;
			    }
			    if(null != paramMap.get("clasInqireSn")) {
					commonService.insertQuery("sch_cl_clas_inqire.insertClasInqireData", tempMap);
				}else {
					commonService.insertQuery("sch_cl_clas_inqire.insertPsexamInqireData", tempMap);
				}
				tempMap.remove("aditCol1");
				tempMap.remove("aditCol2");
				tempMap.remove("aditCol3");
				tempMap.remove("aditCol4");
				tempMap.remove("aditCol5");
			}
			
			//엑셀파일 DB에 입력 후 삭제
			File delFile = new File(filePath);
			if(delFile.exists()) {
				delFile.delete();
			}
			
			//첨부파일 삭제기능 추가 필요
			
		} catch (NullPointerException e) {
			log.debug(this.getClass().getName() + "[insertClClasInqireData] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (Exception e) {
			log.debug(this.getClass().getName() + "[insertClClasInqireData] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
	}

	// 합격 결과 리스트 조회 - 시스템전체
	public String selectClPsexamInqireSysList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		
		try {
			// 통합운영관리자 권한체크
	    	if (!CommonAuth.hasCombineAuth(userInfo)) { 
	    		return "forward:/apple/ad/selectClPsexamInqireList.do";
	    	}
			//시스템 리스트 조회
			Map sysListPaging = commonService.selectPageList("sch_sm_sys.selectInsttSmList",  paramMap.getMap(), 10, request );
			model.addAttribute("sysListPaging", sysListPaging);
			model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamSysList.jsp");
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
			//통합운영자 이상 권한 체크
			if (CommonAuth.hasCombineAuth(userInfo)) {
				model.addAttribute("adminAt", "Y");
			}
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClPsexamInqireSysList] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 합격 결과 리스트 조회 
	public String selectClPsexamInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		paramMap.put("apple", "Y");
		
		try {
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}
    	
			Map psexamList = commonService.selectPageList("sch_cl_clas_inqire.selectPsexamInqireList", paramMap.getMap(), 10 , request);
			model.addAttribute("psexamList", psexamList);
			model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireList.jsp");
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClPsexamInqireList] " + e.getClass().getName() + " : " + e.getMessage());
		}
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 합격자 조회 페이지로 이동
	public String selectClPsexamInqireInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			paramMap.put("apple", "Y");
			
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}

			Map psexamMap = commonService.selectMap("sch_cl_clas_inqire.selectPsexamInqireList", paramMap.getMap());
			model.addAttribute("psexamMap", psexamMap);
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClPsexamInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireInfo.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
		
	// 합격자 신규 등록페이지로 이동
	public String insertClPsexamInqirePage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysId = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysId);
		sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		
		// 권한체크
    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
    		return "nfu/sch/ap/am/invalidReq";
    	} 
    	//통합운영자 이상 권한 체크
    	if (CommonAuth.hasCombineAuth(userInfo)) {
    		model.addAttribute("adminAt", "Y");
    	}
    	
    	
		//현재 날짜
	    String cuDate = CommonUtil.getDate();
	    //다음 날짜
	    String nextDate = CommonUtil.getTomorrowDate();

	    model.addAttribute("cuDate", cuDate);
	    model.addAttribute("nextDate", nextDate);
    	
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireInsert.jsp");
		model.addAttribute("selSysId", sysId);
		model.addAttribute("sysId", sysId);
		return CommonUtil.getSubLayoutPathBySysID(request, "apple");
	}
	
	// 합격여부  검색 
	public String selectClPsexamInqireSearch(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		paramMap.put("sysId", sysId);
		try {
			Map psexamMap = commonService.selectMap("sch_cl_clas_inqire.selectPsexamInqireSearch", paramMap.getMap());
			model.addAttribute("sysId", sysID);
			model.addAttribute("psexamMap", psexamMap);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectClPsexamInqireSearch] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("selSysId", sysId);
		model.addAttribute("sysId", sysID);
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireSearchInfo.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
		
	// 합격여부 신규 등록
	public void insertClPsexamInqire(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		String ret = "N";
		PrintWriter out = null;
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = getSelSysId(request,paramMap,userInfo);
		List manageList = getManageList(request,userInfo);
		paramMap.put("sysId", sysId);
		paramMap.put("fileSavePath", sysId);
		

		try {
			// 권한체크
	    	if (CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
				MultipartRequest multipartReq = (MultipartRequest) request;
				
				List<Map<String, Object>> fileList = null;
				
				// 파일업로드
				fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), paramMap.getMap());
				
				// 새로운 파일을 첨부를 하지 않았을 경우
				if (fileList.size() > 0) {
					// 파일 정보 DB 입력
					for (int i = 0; i < fileList.size(); i++) {
						paramMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
						
						// 파일 PATH 세팅
						String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
						paramMap.put("fileStreCours", fileStreCours);
						
						//파일 아이디 조회
						String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", paramMap.getMap());
						
						//파일 아이디 설정
						paramMap.put("fileId",newFileId);
						paramMap.put("fileGrpKey",newFileId);
						
						//파일 그룹 정보 입력
						commonService.insertQuery("sch_cmm_file.fileMasterInsert", paramMap.getMap());
						
						//파일 세부 정보 입력
						commonService.insertQuery("sch_cmm_file.fileDetailInsert", paramMap.getMap());
					}
				}
				
				boolean fileCheck = insertClClasInqireDataCheck(request, response, paramMap, model);
				if(!fileCheck){
					insertClClasInqireDataDelete(request, response, paramMap, model);
					ret = "X";
				}else{
					
					//합격자발표 등록시 시퀀스 변경
					int psexamInqireSn = (int) commonService.selectObject("sch_cl_clas_inqire.selectPsexamInqireSn", paramMap.getMap());
					paramMap.put("psexamInqireSn", psexamInqireSn);
					//합격자발표 정보 등록
					commonService.insertQuery("sch_cl_clas_inqire.insertPsexamInqire", paramMap.getMap());
					
					insertClClasInqireData(request, response, paramMap, model);
					ret = "Y";
				}
	    	}
			String result = ret;
			Gson gson = new Gson();

			response.setCharacterEncoding("utf-8");
			result = gson.toJson(result);
			out = response.getWriter();
			out.print(result);
			
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[insertClPsexamInqire] " + e.getClass().getName() + " : " + e.getMessage());
		}finally {
			if(out != null) {
				out.flush();
				out.close();
			}
		}
	}
	
	// 합격여부 삭제
	public void deleteClPsexamInqire(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
		String sysID = "apple";
		String result = "N";
		PrintWriter out = null;
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			paramMap.put("sysId", sysId);
			List manageList = getManageList(request,userInfo);
			
			// 권한체크
	    	if (CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
				commonService.deleteQuery("sch_cl_clas_inqire.deletePsexamInqireData", paramMap.getMap());
				commonService.deleteQuery("sch_cl_clas_inqire.deletePsexamInqire", paramMap.getMap());
				result = "Y";
	    	}
	    	
			Gson gson = new Gson(); 
			response.setCharacterEncoding("utf-8");
			result = gson.toJson(result);
			out = response.getWriter();
			out.print(result);
			
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[deleteClPsexamInqire] " + e.getClass().getName() + " : " + e.getMessage());
		}finally {
			out.flush();
			out.close();
		}
	}
		
	
	// 일반홈페이지
	// 반 배정 결과 리스트 조회(학급조회) 
	public String selectNormalClClasInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		try {
			paramMap.put("sysId",sysID);
			//Map clasList = commonService.selectPageList("sch_cl_clas_inqire.selectClasInqireList", paramMap.getMap(), 10, request);
			//model.addAttribute("clasList", clasList);
			model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireList_normal.jsp");
			model.addAttribute("sysId", sysID);
		    model.addAttribute("vueUrl", CommonGlobals.getProperty("Globals.pstUrl") + "/class-assign");
			    
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[selectNormalClClasInqireList] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (Exception e) {
			log.debug(this.getClass().getName() + "[selectNormalClClasInqireList] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 반 배정 상세 조회 
	public String selectNormalClClasInqireInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		
		try {
    		paramMap.put("sysId", sysID);
			//접근기간 차단
	    	int examCount = (int) commonService.selectObject("sch_cl_clas_inqire.selectClasInqireCheck", paramMap.getMap());
	    	if (examCount==0) {
	    		return "forward:/"+sysID+"/limitAccess.do";
	    	}
    		
			Map clasMap = commonService.selectMap("sch_cl_clas_inqire.selectClasInqireList", paramMap.getMap());
			model.addAttribute("clasMap", clasMap);
			model.addAttribute("sysId", sysID);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectNormalClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireInfo_normal.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 반 배정 사람 검색 
	public String selectNormalClClasInqireSearch(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		try {
			paramMap.put("sysId", sysID);
			// 접근기간 차단
	    	int examCount = (int) commonService.selectObject("sch_cl_clas_inqire.selectClasInqireCheck", paramMap.getMap());
	    	if (examCount==0) {
	    		return "forward:/"+sysID+"/limitAccess.do";
	    	}
	    	
	    	// 반 배정 정보 조회
			Map clasMap = commonService.selectMap("sch_cl_clas_inqire.selectClasInqireSearch", paramMap.getMap());
			
			// 조회 정보 저장 - 경남온라인학교(cneonline-h)
			if(paramMap.containsKey("sysId") && ( "cneonline-h".equals(sysID) || "school".equals(sysID) )){
				
				if (clasMap != null && !clasMap.isEmpty()) {
					// 반 배정 조회데이터번호
					String dataSn = Objects.toString(clasMap.get("clasInqireDataSn"),""); 
					if("".equals(dataSn) || dataSn.isEmpty()) {
						return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					}
					paramMap.put("clasInqireDataSn", dataSn);
					paramMap.put("cmnuseIp", CommonUtil.getPublicIpByUser(request));
					
					// 조회 일시 및 ip 정보 등록
					commonService.updateQuery("sch_cl_clas_inqire.updateClasInqireData", paramMap.getMap());
				}
			}
			
			model.addAttribute("sysId", sysID);
			model.addAttribute("clasMap", clasMap);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectNormalClClasInqireSearch] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/clasInqireSearchInfo_normal.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	

	// 합격 결과 리스트 조회 
	public String selectNormalClPsexamInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		try {
			paramMap.put("sysId",sysID);
			//Map psexamList = commonService.selectPageList("sch_cl_clas_inqire.selectPsexamInqireList", paramMap.getMap(), 10 , request);
			//model.addAttribute("psexamList", psexamList);
			model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireList_normal.jsp");
			model.addAttribute("sysId", sysID);
		    model.addAttribute("vueUrl", CommonGlobals.getProperty("Globals.pstUrl") + "/pass-candidate");
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[selectNormalClPsexamInqireList] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (Exception e) {
			log.debug(this.getClass().getName() + "[selectNormalClPsexamInqireList] " + e.getClass().getName() + " : " + e.getMessage());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 합격자 조회 페이지로 이동 사용자
	public String selectNormalClPsexamInqireInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		
		try {
			paramMap.put("sysId", sysID);

			//접근기간 차단
	    	int examCount = (int) commonService.selectObject("sch_cl_clas_inqire.selectPsexamCheck", paramMap.getMap());
	    	if (examCount==0) {
	    		return "forward:/"+sysID+"/limitAccess.do";
	    	}

			Map psexamMap = commonService.selectMap("sch_cl_clas_inqire.selectPsexamInqireList", paramMap.getMap());
			model.addAttribute("psexamMap", psexamMap);
			model.addAttribute("sysId", sysID);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectNormalClPsexamInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireInfo_normal.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
		
	
	// 합격여부  검색  사용자
	public String selectNormalClPsexamInqireSearch(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		try {
			paramMap.put("sysId", sysID);
			
    		//접근기간 차단
	    	int examCount = (int) commonService.selectObject("sch_cl_clas_inqire.selectPsexamCheck", paramMap.getMap());
	    	if (examCount==0) {
	    		return "forward:/"+sysID+"/limitAccess.do";
	    	}
	    	
			Map psexamMap = commonService.selectMap("sch_cl_clas_inqire.selectPsexamInqireSearch", paramMap.getMap());
			model.addAttribute("sysId", sysID);
			model.addAttribute("psexamMap", psexamMap);
		} catch (IOException | SQLException e) {
			log.debug(this.getClass().getName() + "[selectNormalClPsexamInqireSearch] " + e.getClass().getName() + " : " + e.getMessage());
		}
		model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireSearchInfo_normal.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	// 합격자발표   조회 페이지로 이동
		public String selectPsexamInqirePage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
			String sysID = "apple";
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			String sysId = getSelSysId(request,paramMap,userInfo);
			List manageList = getManageList(request,userInfo);
			paramMap.put("sysId", sysId);
			
			// 권한체크
	    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
	    		return "nfu/sch/ap/am/invalidReq";
	    	} 
	    	//통합운영자 이상 권한 체크
	    	if (CommonAuth.hasCombineAuth(userInfo)) {
	    		model.addAttribute("adminAt", "Y");
	    	}
			
	    	try {
				Map psexamMap = commonService.selectMap("sch_cl_clas_inqire.selectPsexamInqireView", paramMap.getMap());
				List psexamData = commonService.selectList("sch_cl_clas_inqire.selectPsexamInqireData", psexamMap);
				
				paramMap.put("sysId", sysId);
				model.addAttribute("selSysId", sysId);
				model.addAttribute("psexamMap", psexamMap);
				model.addAttribute("psexamData", psexamData);
			} catch (IOException | SQLException e) {
				log.debug(this.getClass().getName() + "[selectClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
			}
		    
	    	model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireView.jsp");
			model.addAttribute("selSysId", sysId);
			model.addAttribute("sysId", sysID);
			return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		}
		
		// 반 배정  수정  페이지로 이동
				public String updatePsexamInqirePage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
					String sysID = "apple";
					Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
					String sysId = getSelSysId(request,paramMap,userInfo);
					List manageList = getManageList(request,userInfo);
					paramMap.put("sysId", sysId);
					
					// 권한체크
			    	if (!CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
			    		return "nfu/sch/ap/am/invalidReq";
			    	} 
			    	//통합운영자 이상 권한 체크
			    	if (CommonAuth.hasCombineAuth(userInfo)) {
			    		model.addAttribute("adminAt", "Y");
			    	}
					
			    	try {
			    		Map psexamMap = commonService.selectMap("sch_cl_clas_inqire.selectPsexamInqireView", paramMap.getMap());
						
						paramMap.put("sysId", sysId);
						model.addAttribute("selSysId", sysId);
						model.addAttribute("psexamMap", psexamMap);
					} catch (IOException | SQLException e) {
						log.debug(this.getClass().getName() + "[selectClClasInqireInfo] " + e.getClass().getName() + " : " + e.getMessage());
					}
				    
			    	model.addAttribute("content", "nfu/sch/ad/cl/jsp/psexamInqireUpdate.jsp");
					model.addAttribute("selSysId", sysId);
					model.addAttribute("sysId", sysID);
					return CommonUtil.getSubLayoutPathBySysID(request, sysID);
				}
				
				
				// 합격여부 신규 등록
				public void updateClPsexamInqire(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model){
					String sysID = "apple";
					String ret = "N";
					PrintWriter out = null;
					Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
					String sysId = getSelSysId(request,paramMap,userInfo);
					List manageList = getManageList(request,userInfo);
					paramMap.put("sysId", sysId);
					paramMap.put("fileSavePath", sysId);
					

					try {
						// 권한체크
				    	if (CommonAuth.hasAuthForCrud(userInfo, sysId, manageList)) { 
							MultipartRequest multipartReq = (MultipartRequest) request;
							
							List<Map<String, Object>> fileList = null;
							
							// 파일업로드
							fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), paramMap.getMap());
							
							// 새로운 파일을 첨부를 하지 않았을 경우
							if (fileList.size() > 0) {
								// 파일 정보 DB 입력
								for (int i = 0; i < fileList.size(); i++) {
									paramMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
									
									// 파일 PATH 세팅
									String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
									paramMap.put("fileStreCours", fileStreCours);
									
									//파일 아이디 조회
									String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", paramMap.getMap());
									
									//파일 아이디 설정
									paramMap.put("fileId",newFileId);
									paramMap.put("fileGrpKey",newFileId);
									
									//파일 그룹 정보 입력
									commonService.insertQuery("sch_cmm_file.fileMasterInsert", paramMap.getMap());
									
									//파일 세부 정보 입력
									commonService.insertQuery("sch_cmm_file.fileDetailInsert", paramMap.getMap());
								}
								boolean fileCheck = insertClClasInqireDataCheck(request, response, paramMap, model);
								if(!fileCheck){
									insertClClasInqireDataDelete(request, response, paramMap, model);
									ret = "X";
								}else{
									commonService.deleteQuery("sch_cl_clas_inqire.deletePsexamInqireData", paramMap.getMap());
									commonService.updateQuery("sch_cl_clas_inqire.updatePsexamInqire", paramMap.getMap());
									model.addAttribute("selSysId", sysId);
									model.addAttribute("sysId", sysID);
									//첨부파일 읽어서 DB에 등록
									insertClClasInqireData(request, response, paramMap, model);
									ret = "Y";
								}
							}else{
								commonService.updateQuery("sch_cl_clas_inqire.updatePsexamInqire", paramMap.getMap());
								model.addAttribute("selSysId", sysId);
								model.addAttribute("sysId", sysID);
								ret = "Y";
							}
				    	}
						String result = ret;
						Gson gson = new Gson();

						response.setCharacterEncoding("utf-8");
						result = gson.toJson(result);
						out = response.getWriter();
						out.print(result);
						
					} catch (IOException | SQLException e) {
						log.debug(this.getClass().getName() + "[insertClPsexamInqire] " + e.getClass().getName() + " : " + e.getMessage());
					}finally {
						out.flush();
						out.close();
					}
				}
		

}
