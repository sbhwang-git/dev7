package egovframework.nfu.ap.jo.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("joJobShareSchService")
public class JoJobShareSchServiceImpl implements JoJobShareSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	public static final int KEY_SIZE = 2048;
	
	/**
	 * 업무분장리스트보기 (사용자 홈페이지 출력)
	 * 
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectJobShareView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException {
		
		try {
			commonMap.put("sysId", sysID);
			Map jobTypeInfo = commonService.selectMap("sch_jo_jobshare.selectJobTypeInfo", commonMap.getMap());
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			if ( !CommonAuth.hasHomeSuperAuth(userInfo, sysID) ) {
				model.addAttribute("hasAuth","N");
			} else {
				model.addAttribute("hasAuth","Y");
			}
			Map mberInfo = commonService.selectMap("sch_mm_mber.selectMberInfo", userInfo);
			String confmYn ="";
			if( mberInfo != null){
				confmYn = (String) mberInfo.get("confmYn");
			}
			if (jobTypeInfo == null) {
				commonService.insertQuery("sch_jo_jobshare.insertJopType", commonMap.getMap());
				jobTypeInfo = commonService.selectMap("sch_jo_jobshare.selectJobTypeInfo", commonMap.getMap());
			}
			
			List<Map<String,Object>> jobShareList = commonService.selectList("sch_jo_jobshare.selectjobShareList", commonMap.getMap());
			
			ArrayList<List> list = new ArrayList<List>();     //최종 반환 리스트
			List jobList = new ArrayList(); //임시저장 리스트
			
			String deptNm1 = "";
			String deptNm2 = "";
			String chNm="";
			String nmExpsr = AddonUtil.nvlEmpty(""+jobTypeInfo.get("nmExpsr"));
			for (int i = 0; i < jobShareList.size(); i++) {
				if(nmExpsr.equals("N")){
					String nm =(String) jobShareList.get(i).get("nm");
					String [] ckNm =nm.split("");
					if(userInfo == null || mberInfo == null || confmYn.equals("N")){
						for (int j = 0; j<ckNm.length; j++){
		 					if(j>0){
		 						ckNm[j] = "*";
		 					}
		 					chNm = chNm+ckNm[j];
	 					
						}
						jobShareList.get(i).put("nm", chNm);
	 					chNm="";
					}	
				}
				
				if(i !=0){
					deptNm1 = AddonUtil.nvlEmpty(jobShareList.get(i).get("deptNm")+"");
					deptNm2 = AddonUtil.nvlEmpty(jobShareList.get(i-1).get("deptNm")+"");
					// 소속과가 없을 경우는 제외 - 소속과(필수)값이 누락되어도 사용가능하도록 보완
					if (!deptNm1.equals(deptNm2)) {
						list.add(jobList);
						jobList = new ArrayList();
					}
				}
			
				// 소속과가 없을 경우는 제외 - 소속과(필수)값이 누락되어도 사용가능하도록 보완
//				if(i != 0 && (jobShareList.get(i).get("deptNm") == null || jobShareList.get(i-1).get("deptNm") == null)){
//					continue;
//				}
//				if (i != 0 && !jobShareList.get(i).get("deptNm").equals(jobShareList.get(i-1).get("deptNm"))) {
//					list.add(jobList);
//					jobList = new ArrayList();
//				}
				
				Map listMap = new HashMap();
				listMap = jobShareList.get(i);
				jobList.add(listMap);
				
				if (i+1 == jobShareList.size()) {
					list.add(jobList);
				}
				
			}
			
			
			model.addAttribute("jobShareList", jobShareList);
			model.addAttribute("list", list);
			
			model.addAttribute("jobTypeInfo", jobTypeInfo);

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectJobShareView");
		}

		model.addAttribute("sysId", sysID); 
		model.addAttribute("content", "nfu/sch/ap/jo/jobShareView.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	

	
	/**
	 * 브라우저 세팅
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException {

		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("IE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();

			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);

				if (c > '~') {
					sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();

		} else {
			throw new IOException("Not supported browser");
		}

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
	
	/**
	 * 업무분장 파일 업로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public List jobFileUpload(HttpServletRequest request, MultipartRequest multipartReq, CommonMap commonMap, Map SSuserInfo) {
		
		List<Map<String, Object>> fileList = null;
		
		try {
			
			// 파일 업로드
			String fileExtFolder = "jo";// 파일 확장 폴더
			commonMap.put("fileExtFolder", fileExtFolder);
			commonMap.put("fileSavePath", "common");
			fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
					
			if ( fileList.size() > 0) {
				
				// 파일 정보 DB 입력
				for (int i = 0; i < fileList.size(); i++) {
					commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
					String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
					commonMap.put("fileStreCours", fileStreCours); // 파일 PATH 세팅
					
					//파일 아이디 조회
					String fileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
					commonMap.put("fileId", fileId);
					
					commonMap.put("inFileSn", fileId);
					commonMap.put("inFileNm", fileList.get(i).get("orignlFileNm"));
				}
			}
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "jobFileUpload");
		}
		
	return fileList;	
	}

	/**
	 * XLSX 파일을 분석
	 * 
	 * @param filePath
	 * @return
	 */
	public List xlsxToList(HttpServletResponse response, String filePath) {

		List xlsxList = new ArrayList();
		Map listMap = new HashMap();

		try (
			    FileInputStream fileIn = new FileInputStream(filePath);   // 파일 열기
			    XSSFWorkbook workbook = new XSSFWorkbook(fileIn)          // 워크북 생성
			) {

			int rowindex = 0;
			int columnindex = 0;
			
			boolean deptNmCheck = false;
			boolean ofcpsCheck = false;
			boolean nmCheck = false;
			boolean telnoCheck = false;
			boolean chrgJobCheck = false;
			
			
			// 시트 수 (첫번째에만 존재하므로 0)
			// 만약 각 시트를 읽기위해서는 FOR문을 한번더 돌려준다
			XSSFSheet sheet = workbook.getSheetAt(0);

			// 행의 수
			int rows = sheet.getLastRowNum();
			for (rowindex = 1; rowindex <= rows; rowindex++) {

				// 행을읽는다
				XSSFRow row = sheet.getRow(rowindex);
				if (row == null) {
					break;

				} else {

					// 셀의 수
					int cells = row.getLastCellNum();

					for (columnindex = 0; columnindex < cells; columnindex++) {

						// 셀값을 읽는다
						XSSFCell cell = row.getCell(columnindex);
						String value = "";

						if (cell == null) {
							value = "";

						} else {

							// 타입별로 내용 읽기
							switch (cell.getCellType()) {
							case FORMULA:
								value = cell.getCellFormula();
								break;
							case NUMERIC:
								value = cell.getNumericCellValue() + "";
								break;
							case STRING:
								value = cell.getStringCellValue() + "";
								break;
							case BLANK:
								value = cell.getBooleanCellValue() + "";
								break;
							case ERROR:
								value = cell.getErrorCellValue() + "";
								break;
							}

						}
						value = AddonUtil.nvlEmpty(value.trim());
						// 부서
						if (columnindex == 0) {
							if (value.equals("false") || value.equals("")) {
								listMap.put("deptNm", "");
//								listMap.clear();
//								break;
								deptNmCheck = false;
							} else {
								value = value.trim();
								listMap.put("deptNm", value);
								value = "";
								deptNmCheck = true;
							}

						// 직위
						} else if (columnindex == 1) {

							if (value.equals("false") || value.equals("")) {
								listMap.put("ofcps", "");
								ofcpsCheck = false;

							} else {
								value = value.trim();
								listMap.put("ofcps", value);
								value = "";
								ofcpsCheck = true;
							}

						//성명
						} else if (columnindex == 2) {
							
							if (value.equals("false") || value.equals("")) {
								listMap.put("nm", "");
//								listMap.clear();
//								break;
								nmCheck = false;
							} else {
								value = value.trim();
								listMap.put("nm", value);
								value = "";
								nmCheck = true;
							}

						//번호
						} else if (columnindex == 3) {
							
							if (value.equals("false") || value.equals("")) {
								listMap.put("telno", "");
								telnoCheck = false;

							} else {
								value = value.trim();
								listMap.put("telno", value);
								value = "";
								telnoCheck = true;
							}

						//담당업무
						} else if (columnindex == 4) {
							
							if (value.equals("false") || value.equals("")) {
								listMap.put("chrgJob", "");
//								listMap.clear();
//								break;
								chrgJobCheck = false;
							} else {
								value = value.trim();
								listMap.put("chrgJob", value);
								value = "";
								chrgJobCheck = true;
							}

						} else {
							break;
						}

					}
					if(!(deptNmCheck || ofcpsCheck || nmCheck || telnoCheck || chrgJobCheck)){
						listMap.clear();
					}
					
					// 리스트에 엑셀 파일 값 설정
					if (!listMap.isEmpty()) {

						xlsxList.add(listMap);
						listMap = new HashMap();

					}

				}

			}

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "xlsxToList");
		}

		return xlsxList;
	}
	/**
	 * 업무분장 페이지 관리 화면(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobShareList(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		String sysId = sysID; 
		try {
			// 사용자 정보호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			if(userInfo == null || userInfo.isEmpty()) {
				return "forward:/apple/system/limitAccess.do";
			}
			else {
				if(!CommonAuth.hasHomeSuperAuth (userInfo, sysId)) {
					return "forward:/apple/system/limitAccess.do";
				}
				else {
					commonMap.put("sysId", sysId);
					// 업무분장 리스트 조회
					List jobShareList = commonService.selectList("sch_jo_jobshare.selectjobShareList", commonMap.getMap());
					model.addAttribute("jobShareList", jobShareList);
				}
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectUserJobShareList");
		}

		model.addAttribute("joMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/ap/jo/jobShareListUser.jsp");

		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
	
	/**
	 * 자동 등록 방지 - RSA 키 발급 및 세션 저장
	 * @param sysID
	 * @param request
	 * @throws Exception
	 */
	public void insertInit(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		
		try {
			HttpSession session = request.getSession();
			
		    // 키 발급 여부 체크 (중복 방지)
		    if(session.getAttribute("_jobRsaPrivateKey_") != null) {
		        return;
		    }
			
			KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
			generator.initialize(KEY_SIZE);
			
			KeyPair keyPair = generator.genKeyPair();
			PrivateKey privateKey = keyPair.getPrivate();
			
			// 세션에 공개키의 문자열을 키로하여 개인키를 저장한다.
			session.setAttribute("_jobRsaPrivateKey_", privateKey);
			
		} catch (NoSuchAlgorithmException e) {
		    CommonLog.debug(e, this.getClass(), "insertInit");
		} catch (Exception e) {
		    CommonLog.debug(e, this.getClass(), "insertInit");
		}
	}
	
	/**
	 * 업무분장 일괄등록 페이지(사용자페이지)
	 * 
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String insertUserAllJobSharePage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		// 시스템 리스트 조회
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = sysID;
		// 권한체크
		if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
			model.addAttribute("joMap", commonMap.getMap());
			return "nfu/sch/ap/jo/jobShareAllInsertUser";
		} else {
			return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
		}
	}
	
	/**
	 * 업무분장 예시파일 다운로드(사용자페이지)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void downloadJobShareUserFile(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,	ModelMap model) 
			throws FileNotFoundException {
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String sysId = sysID;
		// 권한체크
		if (!CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
			CommonUtil.alertException(response, "권한이 없습니다.");
			return;
		}else {
			commonMap.put("sysId",sysId);
			/*
			 * 파일경로 : filePath 파일이름 : fileName
			 */
	
			String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath") + "/ap/jo/JobDfwrl_BndeRegistForm.xlsx"), "");
			String fileName = Objects.toString("JobDfwrl_BndeRegistForm.xlsx", "");
			File file = new File(filePath);
	
			// 업무분장 리스트 조회
			List<Map<String,String>> jobShareList = null;
			try {
				jobShareList = commonService.selectList("sch_jo_jobshare.selectjobShareExel", commonMap.getMap());
			} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "downloadJobShareFile");
			}
					
			//업무분장 데이터 존재할때
			if (jobShareList != null) {
				try (
					    FileInputStream fileIn = new FileInputStream(filePath);   // 파일 열기
					    XSSFWorkbook workbook = new XSSFWorkbook(fileIn)          // 워크북 생성
					) {
	
					// 워크시트 생성
					XSSFSheet sheet = workbook.getSheetAt(0);
					// 행 생성
					XSSFRow row;
					// 쎌 생성
					XSSFCell cell;
					
					// 스타일
		  			CellStyle cellStyle0 = workbook.createCellStyle();
		  			cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
		  			cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
		  			Font font0 = workbook.createFont(); // 글꼴
		  			font0.setFontName("맑은고딕");
		  			cellStyle0.setFont(font0);
		  			cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
		  			cellStyle0.setBorderLeft(BorderStyle.THIN);
		  			cellStyle0.setBorderRight(BorderStyle.THIN);
		  			cellStyle0.setBorderBottom(BorderStyle.THIN);
		  			cellStyle0.setWrapText(true);
		  			
					for (int i = 0; i < jobShareList.size(); i++) {
		  				
		  				String tempStr = jobShareList.get(i).toString();
		  				
		  				tempStr = tempStr.replace("{deptNm=", "");
		  				tempStr = tempStr.replace(" ofcps=", "");
		  				tempStr = tempStr.replace(" nm=", "");
		  				tempStr = tempStr.replace(" telno=", "");
		  				tempStr = tempStr.replace(" chrgJob=", "");
		  				tempStr = tempStr.replace("}", "");
		  				
	//	  				String[] visitValArray = tempStr.split(",");
		  				
		  				row = sheet.createRow(i + 1);
		  				
		  				cell = row.createCell(0);
		  				String deptNm = AddonUtil.nvlEmpty(jobShareList.get(i).get("deptNm"));
		  				cell.setCellValue(deptNm);
		  				cell.setCellStyle(cellStyle0);
		  				
		  				cell = row.createCell(1);
		  				String strOfcps = AddonUtil.nvlEmpty(jobShareList.get(i).get("ofcps"));
		  				if (!strOfcps.equals("")) {
		  					cell.setCellValue(strOfcps);
						} 
		  				cell.setCellStyle(cellStyle0);
		  				
		  				cell = row.createCell(2);
		  				String strNm = AddonUtil.nvlEmpty(jobShareList.get(i).get("nm"));
		  				if (!strNm.equals("")) {
		  					cell.setCellValue(strNm);
		  				}
		  				cell.setCellStyle(cellStyle0);
		  				
		  				cell = row.createCell(3);
		  				String strTelno = AddonUtil.nvlEmpty(jobShareList.get(i).get("telno"));
		  				if (!strTelno.equals("")) {
		  					cell.setCellValue(strTelno);
						}
		  				cell.setCellStyle(cellStyle0);
		  				
		  				cell = row.createCell(4);
		  				String strChrgJob = AddonUtil.nvlEmpty(jobShareList.get(i).get("chrgJob"));
		  				if (!strChrgJob.equals("")) {
		  					cell.setCellValue(strChrgJob);
		  				}
		  				cell.setCellStyle(cellStyle0);
		  			}
					
					try {
						String header = request.getHeader("User-Agent");
						String web = "MSIE";
						
						if (header.contains("Chrome"))
							web = "Chrome";
						else if (header.contains("Opera"))
							web = "Opera";
						else if (header.contains("Firefox"))
							web = "Firefox";
						
						String docName = fileName;
						response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(docName, "UTF-8").replaceAll("\\+", "%20") + ";");
						
						if (web.contains("Firefox")) {
							docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
							response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
						} else if (web.contains("Opera")) {
							docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
							response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
						} else if (header.contains("Chrome")) {
							docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
							response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
						}
						
						String mimetype = "application/vnd.ms-excel";
						
						response.setContentType(mimetype);
						
						OutputStream outputStream = response.getOutputStream();
						
						workbook.write(outputStream);
						workbook.close();
						
						outputStream.flush();
						outputStream.close();
					} catch (IOException e) {
						CommonLog.debug(e, this.getClass(), "downloadUserJobShareFile");
					}
				} catch (IOException e1) {
					CommonLog.debug(e1, this.getClass(), "downloadUserJobShareFile");
				}
				
			} else {
				//데이터가 없을때
				
				if (!"".equals(filePath)) {
					String mimetype = "application/octet-stream";
					
					response.setContentType(mimetype);
					
					OutputStream out = null;
					FileInputStream fis = null;
					
					try {
						
						setDisposition(fileName, request, response);
						out = response.getOutputStream();
						fis = new FileInputStream(filePath);
						FileCopyUtils.copy(fis, out);
						
					} catch (IOException e) {
						CommonLog.debug(e, this.getClass(), "downloadUserJobShareFile");
					} finally {
						
						if (fis != null) {
							try {
								fis.close();
								out.flush();
							} catch (IOException e) {
								log.error(e.getMessage());
							}
						}
						
					}
					
				} else {
					CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
					return;
				}
			}
		}
	}
	/**
	 * 일괄 등록(사용자페이지)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void insertUserJobShareAll(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		try {

			int ret = 0;
			
			//시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			// 관리 시스템 호출
			

			String sysId = sysID;
			//권한체크	
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				String fileName = (String) commonMap.get("fileName");
				String filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);

				// 파일 명 체크
				/*if (fileName.indexOf("JobDfwrl_BndeRegistForm") < 0) {
					CommonUtil.alertException(response, "올바른 양식이 아닙니다.\n일괄등록양식을 확인해주세요.");
					return;

					// 파일 확장자 체크
				} else */if (!filesExt.equals("xlsx")) {
					CommonUtil.alertException(response, "올바른 양식이 아닙니다.\n일괄등록양식을 확인해주세요.");
					return;

				} else {
					
					MultipartRequest multipartReq = (MultipartRequest) request;
					List fileList = jobFileUpload(request, multipartReq, commonMap, userInfo);
					Map fileMap = (Map)fileList.get(0);
					String filePath = (String)fileMap.get("fileStreCours");
					//경로 필터링
					filePath = WebFilterUtil.getFilePathFilter(filePath);
					
					if ( fileList.size() > 0 ) {
								
						List xlsxList = xlsxToList(response, filePath);
						
						if (xlsxList.size() > 0) {
							// 기존 담당업무/업무분장 삭제
							commonService.deleteQuery("sch_jo_jobshare.deletejobChrgAll", commonMap.getMap());
							commonService.deleteQuery("sch_jo_jobshare.deletejobShareAll", commonMap.getMap());
							/** 접근 제어 등록 */
							Map xlsxMap = new HashMap();
							for (int xl = 0; xl < xlsxList.size(); xl++) {
								xlsxMap = (Map) xlsxList.get(xl);
								xlsxMap.put("sysId", commonMap.get("sysId"));

								// 업무분장 시퀀스
								String jobShareSeq = (String) commonService.selectObject("sch_jo_jobshare.selectJobShareSeq",commonMap.getMap());
								xlsxMap.put("jobShareSeq", jobShareSeq);
								// 업무분장 등록( 업무분장 시퀀스 조회 후 등록 )
								ret += commonService.insertQuery("sch_jo_jobshare.insertJobShareInfoAfterSelectSeq", xlsxMap);

								// 담당업무 등록
								xlsxMap.put("jcSortOrdr", xl);
								ret += commonService.insertQuery("sch_jo_jobshare.insertFisrtJobChrgInfo", xlsxMap);
								
							}

						} else {
							ret = 0;
						}
						
						// 결과값 설정
						if (ret != 0) {
							commonMap.put("resultAt", "Y");
							
							//업로드한 엑셀 파일 삭제
							commonFileService.fileDelete(filePath);

						} else if(ret == 0){
							commonMap.put("resultAt", "N");
						}
					} else {
						CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
						return;
					}

				}

			} else {
				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				return;
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertUserJobShareAll");
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());

		try {

			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);

		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "insertUserJobShareAll");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 업무분장타입설정 페이지(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobTypePage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		try {

			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 아이디 설정
			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				//업무분장 타입 조회
				Map jobTypeInfo = commonService.selectMap("sch_jo_jobshare.selectJobTypeInfo", commonMap.getMap());
				if (jobTypeInfo == null) {
					commonService.insertQuery("sch_jo_jobshare.insertJopType", commonMap.getMap());
				}
				
				model.addAttribute("jobTypeInfo", jobTypeInfo);

			} else {
				return CommonUtil.alertException(response, "권한이 없습니다.");
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectUserJobTypePage");
		}

		model.addAttribute("joMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/ap/jo/jobTypeInfoUser.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 업무분장 타입(템플릿) 수정(사용자페이지)
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 */
	public void updateUserJobType(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;
			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				//업무분장 타입 테이블 수정
				ret += commonService.updateQuery("sch_jo_jobshare.updateJobType", commonMap.getMap());
			} 

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobType");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobType");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
     * 업무분장 템플릿 미리보기(사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectUserJobTypeTmplatView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		// 시스템 리스트 조회
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

		String sysId = sysID;
		// 권한체크
		if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
	    	if ( commonMap.get("type") == null ) {
	    		  return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
	    			
	    	} else {
	    		
	    		 String tmplatId = (String) commonMap.get("type");
	    		 if ( tmplatId.equals("A") ) {
	    			  commonMap.put("tmplatNm", "type.PNG");
	    			  
	    		 } else if ( tmplatId.equals("B") ) {
	    			  commonMap.put("tmplatNm", "type2.PNG");
	    			  
	    		 } else if ( tmplatId.equals("C") ) {
	   			  commonMap.put("tmplatNm", "temp01.jpg");
				  
		   		 } else if ( tmplatId.equals("D") ) {
					  commonMap.put("tmplatNm", "temp02.jpg");
					  
				 } else if ( tmplatId.equals("E") ) {
					  commonMap.put("tmplatNm", "temp03.jpg");
					  
				 } else if ( tmplatId.equals("F") ) {
					  commonMap.put("tmplatNm", "temp04.jpg");
					  
				 } else if ( tmplatId.equals("G") ) {
					  commonMap.put("tmplatNm", "temp05.jpg");
					  
				 } else if ( tmplatId.equals("H") ) {
					  commonMap.put("tmplatNm", "temp06.jpg");
				  
				 } else {
		   			  commonMap.put("tmplatNm", "temp07.jpg");
		   		 }
	    		 
	    	}
	    	
	    	model.addAttribute("typeMap", commonMap.getMap());
	    	return "nfu/sch/ap/jo/jobTmplat";
		} else {
			return CommonUtil.alertException(response, "권한이 없습니다.");
		}
    }
    
	/**
	 * 업무분장상세보기&수정(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobShareInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		try {

			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 아이디 설정
			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {

				// 직위, 성명 조회
				Map jobShareInfo = commonService.selectMap("sch_jo_jobshare.selectjobShareInfo", commonMap.getMap());
				model.addAttribute("jobShareInfo", jobShareInfo);

				// 담당업무 조회
				List jobChrgList = commonService.selectList("sch_jo_jobshare.selectjobChrgInfo", commonMap.getMap());
				model.addAttribute("jobChrgList", jobChrgList);

			} else {
				return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectUserJobShareInfo");
		}

		model.addAttribute("content", "nfu/sch/ap/jo/jobShareUpdateUser.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	/**
	 * 직위/성명 수정 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateUserJobOfcpsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				ret += commonService.updateQuery("sch_jo_jobshare.updateJobOfcpsInfo", commonMap.getMap());
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobOfcpsInfo");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobOfcpsInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}

	/**
	 * 담당업무수정
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateUserJobChrgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		String job_chrg_seq = commonMap.get("jobChrgSeq").toString();
		String chrg_job = commonMap.get("chrg_job/" + job_chrg_seq).toString();
		commonMap.put("chrgJob", chrg_job);
		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				ret += commonService.updateQuery("sch_jo_jobshare.updateJobChrgInfo", commonMap.getMap());
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobChrgInfo");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobChrgInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 담당업무추가등록 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void insertUserJobChrgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;
			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {

				// 담당업무 추가 등록
				String jcSortOrdr = commonMap.get("jcSortOrdr").toString();
				String chrg_job = commonMap.get("insert_chrgJob/" + jcSortOrdr).toString();
				commonMap.put("chrgJob", chrg_job);
				ret += commonService.insertQuery("sch_jo_jobshare.insertJobChrgInfo", commonMap.getMap());
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertUserJobChrgInfo");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "insertUserJobChrgInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 담당업무 삭제 (사용자 페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void deleteUserjobChrgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				// 업무분장 삭제
				ret += commonService.deleteQuery("sch_jo_jobshare.deletejobChrgInfo", commonMap.getMap());
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteUserjobChrgInfo");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteUserjobChrgInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 업무분장순서변경페이지 (사용자페이지)
	 * 
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobShareOrder(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		try {

			// 사용자 정보 호출
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 아이디 설정
			String sysId = sysID;
			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {

				// 직위 성명 조회
				List jobOfcpsList = commonService.selectList("sch_jo_jobshare.selectjobOfpcsList", commonMap.getMap());
				model.addAttribute("jobOfcpsList", jobOfcpsList);

			} else {
				return CommonUtil.alertException(response, "권한이 없습니다.");
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectUserJobShareOrder");
		}

		model.addAttribute("joMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/ap/jo/jobShareOrderUser.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 업무분장 정렬 순서 수정(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateUserJobShareOrdr(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				// 업무분장 정렬순서 수정
				String seqArr = commonMap.get("seq_arr").toString();
				String ordrArr = commonMap.get("ordr_arr").toString();
				String seq_Array[] = seqArr.split("/");
				String ordr_Array[] = ordrArr.split("/");
				for (int i = 0; i < seq_Array.length; i++) {
					commonMap.put("jobShareSeq", seq_Array[i]);
					commonMap.put("jsSortOrdr", ordr_Array[i]);
					ret += commonService.updateQuery("sch_jo_jobshare.updateJobShareOrdr", commonMap.getMap());
				}
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobShareOrdr");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "updateUserJobShareOrdr");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 업무분장 전체 삭제 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void deleteUserJobShareInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		int ret = 0;
		try {
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;

			// 권한체크
			if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
				// 업무분장 삭제
				ret += commonService.deleteQuery("sch_jo_jobshare.deletejobChrgAllInfo", commonMap.getMap());
				ret += commonService.deleteQuery("sch_jo_jobshare.deletejobShareInfo", commonMap.getMap());
			}

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteUserJobShareInfo");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "deleteUserJobShareInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 업무분장등록
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void insertUserJobShareInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		int ret = 0;
		try {
			// 자동 등록 방지 시작
			HttpSession session = request.getSession();
			PrivateKey privateKey = (PrivateKey) session.getAttribute("_jobRsaPrivateKey_");
			
			session.removeAttribute("_jobRsaPrivateKey_"); 	// 키의 재사용을 막는다. 항상 새로운 키를 받도록 강제.
			
			if (privateKey == null) {
				commonMap.put("keyCheck", "N");
			} else {
				commonMap.put("keyCheck", "Y");
			}
			// 자동 등록 방지 종료
			
			// 시스템 리스트 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			String sysId = sysID;
			
			// 키 검증 성공 시 등록 처리
			if ("Y".equals((String) commonMap.get("keyCheck"))) {
				// 권한체크
				if (CommonAuth.hasHomeSuperAuth(userInfo, sysId)) {
					
					// 업무분장 시퀀스
					String jobShareSeq = (String) commonService.selectObject("sch_jo_jobshare.selectJobShareSeq",commonMap.getMap());
					commonMap.put("jobShareSeq", jobShareSeq);

					// 업무분장 등록( 업무분장 시퀀스 조회 후 등록 )
					ret += commonService.insertQuery("sch_jo_jobshare.insertJobShareInfoAfterSelectSeq", commonMap.getMap());

					// 담당업무 등록
					int ordrLength = Integer.parseInt(commonMap.get("jcOrdrArr").toString());
					for (int i = 0; i < ordrLength; i++) {
						commonMap.put("jcSortOrdr", i);
						String chrg_job = commonMap.get("chrgJob/" + i).toString();
						commonMap.put("chrgJob", chrg_job);
						ret += commonService.insertQuery("sch_jo_jobshare.insertFisrtJobChrgInfo", commonMap.getMap());
					}
				}
			}
			

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "insertUserJobShareInfo");
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "insertUserJobShareInfo");
		} finally {
			if (out != null) {
				out.flush();
				out.close();
			}
		}
		return;
	}

}
