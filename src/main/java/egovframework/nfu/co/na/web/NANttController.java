package egovframework.nfu.co.na.web;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import javax.annotation.Resource;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.fasterxml.jackson.databind.ObjectMapper;

import egovframework.nfu.co.na.service.NANttSchService;
import egovframework.nfu.co.na.service.NANttSchServiceImpl;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUprivacySafer;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Controller
public class NANttController {
	
	private static final Logger log = Logger.getLogger(NANttSchServiceImpl.class);
	
	@Resource(name = "NANttSchService")
	private NANttSchService nANttSchService;
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	/**
	 * *AddonCommon* 게시물 목록 - 알림장자동조회시사용
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/na/ntt/selectAutoNttList.do")
	public String selectAutoNttList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {
	
		return nANttSchService.selectAutoNttList(request, response, paramMap, sysID, model);
	}

	// 게시물 목록
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/na/ntt/selectNttList.do")
	public String selectNttList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return nANttSchService.selectNttList(request, response, paramMap, sysID, model);
	}

	// 게시물 작성페이지
	@RequestMapping(value = "/{ctx}/na/ntt/insertNttPage.do")
	public String insertNttPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return nANttSchService.insertNttPage(request, response, paramMap, sysID, model);
	}

	// 게시물 뷰페이지
	@RequestMapping(value = "/{ctx}/na/ntt/selectNttInfo.do")
	public String selectNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return nANttSchService.selectNttInfo(request, response, paramMap, sysID, model);
	}

	/**
	 * 게시물 내용 호출 (FAQ)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/na/ntt/selectNttCnInfo.do")
	public void selectNttCnInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {
		
		nANttSchService.selectNttCnInfo(request, response, paramMap, sysID, model);
	}

	/**
	 * 승인 게시물 내역 조회
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/na/ntt/selectConfmAt.do")
	public String selectConfmAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return nANttSchService.selectConfmAt(request, response, paramMap, sysID, model);
	}

	// 게시물 등록
	@RequestMapping(value = "/{ctx}/na/ntt/insertNttInfo.do")
	public void insertNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {
		
		HashMap<String, String> retMap = new HashMap<String, String>();
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String resultAt = "Y";
		String resultMsg = "";

		// 사용자 정보 조회
		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

		if (paramMap.get("bbsPrpos").equals("CLASHMPG") || paramMap.get("bbsPrpos").equals("CLUBHMPG")) {
			// 총관리자 이상시 해당 정보 수정
			if (userInfo == null && SSmberInfo_apple != null) {
				if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
					userInfo = SSmberInfo_apple;
				}
			}
		}

		if (userInfo == null) {
			resultAt = "M";
		}
		
		Map privacyMap = CommonUprivacySafer.PrivacyCheck(request, response, paramMap, sysID, userInfo);
		if(privacyMap != null && Objects.toString(privacyMap.get("resultPriv"),"").equals("Y")) {
			resultAt = "UP";
			resultMsg = privacyMap.get("resultString").toString();
		}
		
		if(resultAt.equals("Y")) {
			nANttSchService.insertNttInfo(request, response, paramMap, sysID, model);
		} else {
			retMap.put("resultAt", resultAt);
			
			if(!resultMsg.equals("")) {
				retMap.put("resultMsg", resultMsg);
				response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR); // 500 강제 설정
			}
			
			ObjectMapper mapper = new ObjectMapper();
			response.getWriter().write(mapper.writeValueAsString(retMap));
			response.getWriter().flush();
			
			return;
		}
	}

	// 게시물 수정페이지
	@RequestMapping(value = "/{ctx}/na/ntt/updateNttPage.do")
	public String updateNttPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return nANttSchService.updateNttPage(request, response, paramMap, sysID, model);
	}

	// 게시물 수정
	@RequestMapping(value = "/{ctx}/na/ntt/updateNttInfo.do")
	public void updateNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		HashMap<String, String> retMap = new HashMap<String, String>();
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String resultAt = "Y";
		String resultMsg = "";

		// 사용자 정보 조회
		Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

		if (paramMap.get("bbsPrpos").equals("CLASHMPG") || paramMap.get("bbsPrpos").equals("CLUBHMPG")) {
			// 총관리자 이상시 해당 정보 수정
			if (userInfo == null && SSmberInfo_apple != null) {
				if (CommonAuth.hasCombineAuth(SSmberInfo_apple)) {
					userInfo = SSmberInfo_apple;
				}
			}
		}

		if (userInfo == null) {
			resultAt = "M";
		}
		
		Map privacyMap = CommonUprivacySafer.PrivacyCheck(request, response, paramMap, sysID, userInfo);
		if(privacyMap != null && Objects.toString(privacyMap.get("resultPriv"),"").equals("Y")) {
			resultAt = "UP";
			resultMsg = privacyMap.get("resultString").toString();
		}
		
		if(resultAt.equals("Y")) {
			nANttSchService.updateNttInfo(request, response, paramMap, sysID, model);
		} else {
			retMap.put("resultAt", resultAt);
			
			if(!resultMsg.equals("")) {
				retMap.put("resultMsg", resultMsg);
				response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR); // 500 강제 설정
			}
			
			ObjectMapper mapper = new ObjectMapper();
			response.getWriter().write(mapper.writeValueAsString(retMap));
			response.getWriter().flush();
			
			return;
		}
	}

	// 게시물 일괄 작성날짜, 작성자 변경
	@RequestMapping(value = "/{ctx}/na/ntt/bndeUpdateNtt.do")
	public void bndeUpdateNtt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.bndeUpdateNtt(request, response, paramMap, sysID, model);
	}

	// 게시물 승인 : Y(승인), N(대기, 승인취소), R(승인거절)
	@RequestMapping(value = "/{ctx}/na/ntt/updateNttConfmAt.do")
	public void updateNttConfmAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.updateNttConfmAt(request, response, paramMap, sysID, model);
	}

	// 게시물 삭제
	@RequestMapping(value = "/{ctx}/na/ntt/deleteNttInfo.do")
	public void deleteNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.deleteNttInfo(request, response, paramMap, sysID, model);
	}

	// 첨부파일 삭제
	@RequestMapping(value = "/{ctx}/na/ntt/deleteFileInfo.do")
	public void deleteNttFile(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID) {

		nANttSchService.deleteNttFile(request, response, paramMap, sysID);
	}

	// 사진게시판, 갤러리 원본 이미지 뷰
	@RequestMapping(value = "/{ctx}/na/ntt/selectPhtoView.do")
	public void selectPhtoView(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID) {

		nANttSchService.selectPhtoView(request, response, paramMap, sysID);
	}

	// 게시물 첨부파일 업로드 화면처리
	@RequestMapping(value = "/common/nttFileUpload.do")
	public String nttFileUpload(HttpServletRequest request, CommonMap paramMap, ModelMap model) {
		
		return nANttSchService.nttFileUpload(request, paramMap, model);
	}

	// 댓글 첨부파일 삭제
	@RequestMapping(value = "/common/answerFileDelete.do")
	public void answerFileDelete(CommonMap paramMap, ModelMap model, HttpServletRequest request,
			HttpServletResponse response) throws FileNotFoundException {

		nANttSchService.answerFileDelete(paramMap, model, request, response);
	}

	// 댓글 첨부파일 다운로드
	@RequestMapping(value = "/common/answerFileDownload.do")
	public void answerFileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {

		if ("".equals(paramMap.get("duldUrl"))) {
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}
		
		if ("".equals(paramMap.get("answerSn"))) {
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}
		
		// 봇 여부를 판단
		String userAgent = request.getHeader("User-Agent");
		if (userAgent != null && isBot(userAgent)) {
			CommonUtil.alertException(response, "잘못된 접근입니다.");
			return;
		}
		
		try {

			Map fileInfo = commonService.selectMap("sch_na_ntt.selectAnswerNttFileInfo", paramMap.getMap());

			/*
			 * 파일경로 : filePath 파일이름 : fileName
			 */
			String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + fileInfo.get("flpth")), "");
			String fileName = Objects.toString(fileInfo.get("fileNm"), "");

			File file = new File(filePath);

			if (!file.exists()) {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}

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
					log.debug(this.getClass().getName() + "[answerFileDownload] " + e.getClass().getName() + " : "
							+ e.getMessage());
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
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[answerFileDownload] " + e.getClass().getName() + " : "
					+ e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[answerFileDownload] " + e.getClass().getName() + " : "
					+ e.getMessage());
		}
	}

	// 게시물 첨부파일 다운로드
	@RequestMapping(value = "/common/nttFileDownload.do")
	public void fileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {

		String fileKey = Objects.toString(paramMap.get("fileKey"), "");

		if ("".equals(fileKey)) {
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}

		String fileSn = CommonUtil.decryptAes(fileKey);
		
		if(fileSn != null && !AddonUtil.checkInputOnlyNumber(fileSn)){
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}
		
		// 봇 여부를 판단
		String userAgent = request.getHeader("User-Agent");
		if (userAgent != null && isBot(userAgent)) {
			CommonUtil.alertException(response, "잘못된 접근입니다.");
			return;
		}
		
		paramMap.put("fileSn", fileSn);

		try {

			Map fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", fileInfo);

			if (nttInfo != null) {
				/*
				 * 파일경로 : filePath 파일이름 : fileName
				 */
				String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("flpth"));
				String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + flpth), "");
				String fileName = Objects.toString(fileInfo.get("fileNm"), "");

				File file = new File(filePath);

				if (!file.exists()) {
					CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
					return;
				}

				// 파일 다운로드 카운트 증가
				commonService.updateQuery("sch_na_ntt.updateNttFileDwldCount", paramMap.getMap());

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
						log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : "
								+ e.getMessage());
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
			} else {
				CommonUtil.alertException(response, "삭제된 파일입니다.");
				return;
			}
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : " + e.getMessage());
		}
	}

	
	// 게시물 썸네일 다운로드
	@RequestMapping(value = "/common/nttThumbFileDownload.do")
	public void thumbFileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response)
			throws FileNotFoundException {

		String fileKey = Objects.toString(paramMap.get("fileKey"), "");

		if ("".equals(fileKey)) {
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}

		String fileSn = CommonUtil.decryptAes(fileKey);
		
		if(!AddonUtil.checkInputOnlyNumber(fileSn) ){
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}
		
		// 봇 여부를 판단
		String userAgent = request.getHeader("User-Agent");
		if (userAgent != null && isBot(userAgent)) {
			CommonUtil.alertException(response, "잘못된 접근입니다.");
			return;
		}
		
		paramMap.put("fileSn", fileSn);

		try { 

			Map fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", fileInfo);

			if (nttInfo != null) {
				/*
				 * 파일경로 : filePath 파일이름 : fileName 
				 */
				String thumbFilpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("thumbFilpth"));
				String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + thumbFilpth), "");
				String fileName = "thumb_" + Objects.toString(fileInfo.get("fileNm"), "");

				File file = new File(filePath);

				if (!file.exists()) {
					CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
					return;
				}

				// 썸네일이라 원본 파일 다운로드 카운트 증가 X
//				commonService.updateQuery("sch_na_ntt.updateNttFileDwldCount", paramMap.getMap());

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
						log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : "
								+ e.getMessage());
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
			} else {
				CommonUtil.alertException(response, "삭제된 파일입니다.");
				return;
			}
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : " + e.getMessage());
		}
	}

	// 댓글 등록
	@RequestMapping(value = "/{ctx}/na/ntt/insertNttAnswer.do")
	public void insertNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model, RedirectAttributes redirectAttributes) throws Exception {

		nANttSchService.insertNttAnswer(request, response, paramMap, sysID, model, redirectAttributes);
	}

	// 댓글 수정
	@RequestMapping(value = "/{ctx}/na/ntt/updateNttAnswer.do")
	public void updateNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.updateNttAnswer(request, response, paramMap, sysID, model);
	}

	// 댓글 삭제
	@RequestMapping(value = "/{ctx}/na/ntt/deleteNttAnswer.do")
	public void deleteNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.deleteNttAnswer(request, response, paramMap, sysID, model);
	}

	// 게시물 이동
	@RequestMapping(value = "/{ctx}/na/ntt/updateBbsId.do")
	public void updateBbsId(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.updateBbsId(request, response, paramMap, sysID, model);
	}

	// 게시물 복사
	@RequestMapping(value = "/{ctx}/na/ntt/copyNttSn.do")
	public void copyNttSn(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.copyNttSn(request, response, paramMap, sysID, model);
	}

	// 게시물 파일 리스트 검색
	@RequestMapping(value = "/{ctx}/na/ntt/selectNttFileList.do")
	public void selectNttFileList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.selectNttFileList(request, response, paramMap, sysID, model);
	}

	// 승인게시판 체크 : 쿼리 조회 조건 설정 목적
	public static void confmBbsChk(Map userInfo, String sysID, String confmUseAt, Map bbsAuth, Map paramMap) {

		// 관리자 여부
		String manageAt = "";
		if (confmUseAt.equals("N")) {
			paramMap.put("confmUseAt", "N");
			paramMap.put("manageAt", "N");

		} else {

			// 관리자 권한 체크
			if (!CommonAuth.hasHomeAdminAuth(userInfo, sysID)) {

				// 게시판 관리 권한 체크
				String bbsManageAuth = "";
				if (bbsAuth.get("manageAuthor") == null) {
					bbsManageAuth = null;

				} else {
					bbsManageAuth = (String) bbsAuth.get("manageAuthor");
				}

				if (!CommonAuth.hasAuthCode(userInfo, bbsManageAuth)) {
					manageAt = "N";
				} else {
					manageAt = "Y";
				}
				// 게시판 관리 권한 체크 종료

			} else {
				manageAt = "Y";
			}

			// 승인여부, 관리자 여부 파라미터 설정
			paramMap.put("confmUseAt", confmUseAt);
			paramMap.put("manageAt", manageAt);

			// 조회 기간 설정 ( 시작일 )
			if (paramMap.get("confmBeginDt") == null) {
				paramMap.put("confmBeginDt", CommonUtil.getMonthFirst());
			}
			// 조회 기간 설정 ( 종료일 )
			if (paramMap.get("confmEndDt") == null) {
				paramMap.put("confmEndDt", CommonUtil.getMonthEnmt());
			}

		}

	}

	// 첨부파일 다운 가능한지 체크
	@RequestMapping(value = "/{ctx}/na/ntt/fileDownChk.do")
	public void fileDownChk(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) {

		nANttSchService.fileDownChk(request, response, paramMap, sysID, model);
	}

	// 진행상태 변경
	@RequestMapping(value = "/{ctx}/na/ntt/updateNttSttus.do")
	public void updateNttSttus(HttpServletResponse response, CommonMap commonMap) {

		nANttSchService.updateNttSttus(response, commonMap);
	}
	
	/**
	 * 임시 게시글 확인
	 * 
	 * @param bbsId
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/na/ntt/selectTempNttAt.do")
	public void selectNttTempAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysId, ModelMap model) {

		nANttSchService.selectNttTempAt(request, response, paramMap, sysId, model);
	}

	@RequestMapping(value = "/{ctx}/na/ntt/selectNttDplctCheck.do")
	public void selectNttDplctCheck(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		nANttSchService.selectNttDplctCheck(request, response, paramMap, sysID, model);
	}

	@RequestMapping(value = "/{ctx}/na/ntt/likePush.do", produces = "application/json;charset=UTF-8")
	@ResponseBody
	public Map<String, String> likeHate(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return nANttSchService.likeHate(request, response, paramMap, sysID, model);
	}

	// 좋아요 데이터 보기
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/na/ntt/likeList.do")
	public String preview(CommonMap paramMap, Model model, HttpServletRequest request, HttpServletResponse response) {

		return nANttSchService.preview(paramMap, model, request, response);
	}

	// 싫어요 데이터 보기
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/na/ntt/hateList.do")
	public String hateview(@PathVariable("ctx") String sysID, CommonMap paramMap, Model model,
			HttpServletRequest request, HttpServletResponse response) {

		return nANttSchService.hateview(sysID, paramMap, model, request, response);
	}

	/**
	 * 공지사항 배포/재배포
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/na/ntt/insertNttNoticeWdtb.do")
	public void insertNttNoticeWdtb(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		nANttSchService.insertNttNoticeWdtb(sysID, request, response, commonMap, model);
	}

	// 학급홈페이지 기본검증 및 아이디획득
	public static String getClasHmpgId(String clasHmpgId, CommonMap commonMap) {
		// 학급홈페이지 아이디 검증 및 입력
		String nvlClasHmpgId = AddonUtil.nvlEmpty(AddonUtil.nvlEmpty(clasHmpgId, "" + commonMap.get("clasHmpgId")));
		return nvlClasHmpgId;
	}

	// 학급홈페이지 정보획득
	public static Map getClasHmpgInfo(HttpServletRequest request, String clasHmpgId, CommonMap commonMap)
			throws IOException, SQLException {
		clasHmpgId = getClasHmpgId(clasHmpgId, commonMap);
		HttpSession session = request.getSession();
		Map clasHmpgInfo = (Map) session
				.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclasHmpgInfo_" + clasHmpgId);
		return clasHmpgInfo;
	}

	// 학급홈페이지 회원정보획득
	public static Map getSSchMberInfo(HttpServletRequest request, String clasHmpgId, CommonMap commonMap)
			throws IOException, SQLException {
		clasHmpgId = getClasHmpgId(clasHmpgId, commonMap);
		HttpSession session = request.getSession();
		Map clasHmpgInfo = (Map) session
				.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSchMberInfo_" + clasHmpgId);
		return clasHmpgInfo;
	}

	// 학급홈페이지 기본검증 및 아이디획득
	public static String getClubHmpgId(String clubHmpgId, CommonMap commonMap) {
		// 학급홈페이지 아이디 검증 및 입력
		String nvlClubHmpgId = AddonUtil.nvlEmpty(AddonUtil.nvlEmpty(clubHmpgId, "" + commonMap.get("clubHmpgId")));
		return nvlClubHmpgId;
	}

	// 학급홈페이지 정보획득
	public static Map getClubHmpgInfo(HttpServletRequest request, String clubHmpgId, CommonMap commonMap)
			throws IOException, SQLException {
		clubHmpgId = getClubHmpgId(clubHmpgId, commonMap);
		HttpSession session = request.getSession();
		Map clubHmpgInfo = (Map) session
				.getAttribute(SystemSchSessionInfo.getSessionId(request) + "_SSclubHmpgInfo_" + clubHmpgId);
		return clubHmpgInfo;
	}

	/**
	 * 일괄등록 양식 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/help/na/ntt/nttDownload.do")
	public void nttDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws FileNotFoundException {

		nANttSchService.nttDownload(request, response, commonMap);
	}

	/**
	 * 사진게시판 파일 다운로드
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/na/ntt/nttPicFileDownload.do")
	public void picFileDownload(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model) {

		try {
			// 봇 여부를 판단
			String userAgent = request.getHeader("User-Agent");
			if (userAgent != null && isBot(userAgent)) {
				CommonUtil.alertException(response, "잘못된 접근입니다.");
				return;
			}
			
			// 사용자 정보 조회
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 정보
			Map sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);

			// 글열람 권한
			Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());

			// 게시물 정보
			Map nttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", paramMap.getMap());

			// 게시판정보
			Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap.getMap());

			// 게시판 용도 조회
			String bbsPrpos = (String) bbsInfo.get("bbsPrpos");
			
			// 파일 리스트
			String[] fileKeyList = Objects.toString(paramMap.get("fileKeyList"), "").split(",");
			List fileSnList = new ArrayList();
			String fileSn = "";
			
			// 게시판 체크
			if (!Objects.toString(paramMap.get("bbsId"), "").equals(Objects.toString(nttInfo.get("bbsId"), ""))) {
				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				return;
			}
			// 글열람 권한
			if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "readngAuthor", bbsPrpos, request)) {
				// 본인인증 체크
				if (userInfo == null && bbsAuth.get("readngAuthor") != null	&& bbsAuth.get("readngAuthor").toString().equals("common=1")) {
					//iPinPageChk(bbsInfo, model);
					CommonUtil.alertException(response, "게시물 열람권한이 없습니다.");
					return;
				}
				// 본인게시물 확인
				if (userInfo == null || !userInfo.get("mberId").equals(nttInfo.get("regId"))) {
					CommonUtil.alertException(response, Objects.toString(bbsAuth.get("readngMssage"), "게시물 열람권한이 없습니다."));
					return;
				}
			}
			// 비밀글 체크 ( 민원게시판인 경우, 모든 게시물 비밀글로 체크 )
			if (nttInfo.get("secretAt").equals("Y") || bbsInfo.get("cvplAt").equals("Y")) {
				if (!CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "secretAuthor", bbsPrpos, request)) {
					if (userInfo == null || !userInfo.get("mberId").equals(nttInfo.get("regId"))) {
						CommonUtil.alertException(response, Objects.toString(bbsAuth.get("secretMssage"), "비밀글 열람권한이 없습니다."));
						return;
					}
				}
			}
			// 비공개 체크
			if (bbsInfo.get("clsdrUseAt").equals("Y") && nttInfo.get("clsdrAt").equals("Y")) {
				if (userInfo != null) {
					if (!CommonAuth.hasManageBbsAuth(userInfo, bbsAuth, sysInfo, bbsPrpos)) {
						if (!userInfo.get("mberId").equals(nttInfo.get("regId"))) {
							CommonUtil.alertException(response, Objects.toString(bbsAuth.get("readngMssage"), "게시물 열람권한이 없습니다."));
							return;
						}
					}
				} else {
					CommonUtil.alertException(response, Objects.toString(bbsAuth.get("readngMssage"), "게시물 열람권한이 없습니다."));
					return;
				}
			}
			// 파일 체크
			for (String fileKey : fileKeyList) {
				fileSn = CommonUtil.decryptAes(fileKey);
				
        		if (fileSn != null && !"".equals(fileKey) && AddonUtil.checkInputOnlyNumber(fileSn)) {
	        		paramMap.put("fileSn", fileSn);
	        		fileSnList.add(fileSn);
	        		
	        		// 파일 정보 조회
	        		Map fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
	        		Map fileNttInfo = commonService.selectMap("sch_na_ntt.selectNttInfo", fileInfo);
	        		
	        		if (fileInfo != null && fileNttInfo != null) {
	        			String filePath = Objects.toString(fileInfo.get("flpth"), "");
	        			filePath = commonFileService.replaceFlpthIfOldFilePath(filePath);
		        		String fileNm = Objects.toString(fileInfo.get("fileNm"), "");
		        		String path = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot")) + filePath;
		        		//경로 필터링
		    			path = WebFilterUtil.getFilePathFilter(path);
		    			
	    				File file = new File(path);
		    			
	    				if (file.exists()) {
	    					// 접속한 게시글의 첨부파일인지 체크
		    				if (!Objects.toString(paramMap.get("nttSn"), "").equals(Objects.toString(fileInfo.get("nttSn"), "")) ||
		    					!Objects.toString(paramMap.get("bbsId"), "").equals(Objects.toString(fileInfo.get("bbsId"), ""))) {
		    					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
		    					return;
		    				}
	    				}else {
	    					CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
	    					return;
			            }
		            }else {
		            	CommonUtil.alertException(response, "삭제된 파일입니다.");
		            	return;
		            }
        		}else {
	            	CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
	            	return;
	            }
	        }
			// 파일 단건 다운로드
			if(fileSnList.size() == 1) {
				nttPicFileDown(paramMap.getMap(), request, response, fileSn);
			
			// 파일 다건 다운로드(zip)
			}else if(fileSnList.size() > 1) {
				nttPicZipFileDown(paramMap.getMap(), request, response, fileSnList);
			}
		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[picFileDownload] " + e.getClass().getName() + " : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[picFileDownload] " + e.getClass().getName() + " : " + e.getMessage());
		}
	}
	
	/**
	 * 브라우저 세팅
	 * @param filename
	 * @param request
	 * @param response
	 * @throws IOException
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException {
		nANttSchService.setDisposition(filename, request, response);
	}
	
	// 게시물 첨부파일 다운로드 경로 전달 (사이냅 전용)
	@RequestMapping(value = "/common/nttFileCheckForSynap.do")
	public void nttFileCheckForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
		nANttSchService.nttFileCheckForSynap(paramMap, request, response);
	}
	
	// 게시물 첨부파일 다운로드 (사이냅 전용)
	@RequestMapping(value = "/common/nttFileDownloadForSynap.do")
	public void nttFileDownloadForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
		String fileKey = Objects.toString(paramMap.get("fileKey"), "");

		if ("".equals(fileKey)) {
			CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
			return;
		}
		
		// 봇 여부를 판단
		String userAgent = request.getHeader("User-Agent");
		if (userAgent != null && isBot(userAgent)) {
			CommonUtil.alertException(response, "잘못된 접근입니다.");
			return;
		}

		String fileSn = CommonUtil.decryptAes(fileKey);
		paramMap.put("fileSn", fileSn);

		try {
			// 세션이 다르기 때문에 권한 체크가 불가능하여, IP로 체크함. 사용자 페이지에서는 권한 체크하여 요청하고 있음
//			String docServerIp = Objects.toString(globalsProperties.getProperty("Globals.docServerIp"), "None");
//			String checkServerIp = CommonUtil.getPublicIpByUser(request);
//			
//			if (!(docServerIp.indexOf("|@|" + checkServerIp + "|@|") > -1)) {
//			    CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
//			    return;
//			}

			Map<String, Object> fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap.getMap());
			if (fileInfo == null) {
				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				return;
			}

			// 파일경로 : filePath 파일이름 : fileName
			String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("flpth"));
			String filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot") + flpth, "");
			String fileName = Objects.toString(fileInfo.get("fileNm"), "");

			// 경로 필터링
			filePath = WebFilterUtil.getFilePathFilter(filePath);
			File file = new File(filePath);

			if (!file.exists()) {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}

			// 파일 다운로드 카운트 증가
			commonService.updateQuery("sch_na_ntt.updateNttFileDwldCount", paramMap.getMap());

			// 게시물 첨부파일 다운로드 통계 추가
			Map nttRdcntMap = new HashMap();
			nttRdcntMap.put("bbsId", Objects.toString(fileInfo.get("bbsId"), ""));
			nttRdcntMap.put("nttSn", Objects.toString(fileInfo.get("nttSn"), ""));
			nttRdcntMap.put("inqireSe", "dwld");

			// 게시판정보
			Map<String, Object> bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", nttRdcntMap);
			if (bbsInfo == null || bbsInfo.isEmpty()) {
				CommonUtil.alertException(response, "삭제된 게시판입니다.");
				return;
			}

			if (!"".equals(filePath)) {
				String mimetype = "application/octet-stream";

				response.setContentType(mimetype);

				OutputStream out = null;
				FileInputStream fis = null;

				try {
					CommonUtil.setDispositionForSynap(fileName, request, response);
					out = response.getOutputStream();
					fis = new FileInputStream(filePath);
					FileCopyUtils.copy(fis, out);

				} catch (IOException e) {
					log.debug(this.getClass().getName() + "[nttFileDownloadForSynap] " + e.getClass().getName() + " : "
							+ e.getMessage());
				} finally {

					if (fis != null) {
						try {
							fis.close();
							out.flush();
						} catch (IOException e) {
							log.debug(this.getClass().getName() + "[nttFileDownloadForSynap] " + e.getClass().getName()
									+ " : " + e.getMessage());
						}
					}
				}
			} else {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}

		} catch (SQLException | IOException e) {
			log.debug(this.getClass().getName() + "[nttFileDownloadForSynap] " + e.getClass().getName() + " : "
					+ e.getMessage());
		}
	}
	
	
	/**
	 * 사진게시판 파일 단건 다운로드
	 * @param paramMap
	 * @param request
	 * @param response
	 * @param fileSn
	 * @throws FileNotFoundException
	 */
	protected void nttPicFileDown(Map<String, Object> paramMap, HttpServletRequest request, HttpServletResponse response, String fileSn)
		throws FileNotFoundException {

			paramMap.put("fileSn", fileSn);
			try {
				Map fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap);
				
				// 접속한 게시글의 첨부파일인지 체크
				if (!Objects.toString(paramMap.get("nttSn"), "").equals(Objects.toString(fileInfo.get("nttSn"), "")) ||
					!Objects.toString(paramMap.get("bbsId"), "").equals(Objects.toString(fileInfo.get("bbsId"), ""))) {
					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					return;
				}
				String flpth = commonFileService.replaceFlpthIfOldFilePath((String) fileInfo.get("flpth"));
				String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileRoot") + flpth), "");
				String fileName = Objects.toString(fileInfo.get("fileNm"), "");

				File file = new File(filePath);

				if (file.exists()) {
					// 파일 다운로드 카운트 증가
					commonService.updateQuery("sch_na_ntt.updateNttFileDwldCount", paramMap);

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
							log.debug(this.getClass().getName() + "[fileDownload] " + e.getClass().getName() + " : "
									+ e.getMessage());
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
					}
				}
			} catch (IOException e) {
				log.debug(this.getClass().getName() + "[picFileDownload] " + e.getClass().getName() + " : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(this.getClass().getName() + "[picFileDownload] " + e.getClass().getName() + " : " + e.getMessage());
			}
	}
	
	/**
	 * 사진게시판 파일 일괄 다운로드(zip)
	 * 
	 * @param paramMap
	 * @param request
	 * @param response
	 * @param fileSnList
	 * @throws FileNotFoundException
	 * @throws UnsupportedEncodingException
	 */
	protected void nttPicZipFileDown(Map<String, Object> paramMap, HttpServletRequest request,
			HttpServletResponse response, List fileSnList) throws FileNotFoundException, UnsupportedEncodingException {

		try {
			// zip 파일명
			String zipFileName = WebFilterUtil.getSecReverseTxt(Objects.toString(paramMap.get("nttSj"), "")) + "_이미지";

			if (response == null) {
				throw new IllegalStateException("HttpServletResponse is null");
			}

			response.setContentType("application/octet-stream");
			zipFileName = URLEncoder.encode(zipFileName, "UTF-8").replaceAll("\\+", "%20");
			response.setHeader("Content-Disposition",
					"attachment;filename=" + new String(zipFileName.getBytes("utf-8"), "8859_1") + ".zip" + ";");
			response.setStatus(HttpServletResponse.SC_OK);

			try (ServletOutputStream sos = response.getOutputStream(); ZipOutputStream zos = new ZipOutputStream(sos)) {
				int idx = 0;

				for (int i = 0; i < fileSnList.size(); i++) {
					paramMap.put("fileSn", fileSnList.get(i));

					// 파일 정보 조회
					Map fileInfo = commonService.selectMap("sch_na_ntt.selectNttFileInfo", paramMap);

					if (fileInfo != null) {
						String filePath = Objects.toString(fileInfo.get("flpth"), "");
						filePath = commonFileService.replaceFlpthIfOldFilePath(filePath);
						String fileNm = Objects.toString(fileInfo.get("fileNm"), "");
						String path = Objects.toString(globalsProperties.getProperty("Globals.schFileRoot"), "")
								+ filePath;
						// 경로 필터링
						path = WebFilterUtil.getFilePathFilter(path);

						File file = new File(path);

						if (file.exists()) {
							// 파일 다운로드 카운트 증가
							commonService.updateQuery("sch_na_ntt.updateNttFileDwldCount", paramMap);

							try (FileInputStream fis = new FileInputStream(path)) {
								ZipEntry zipEntry = new ZipEntry(fileNm);
								zos.putNextEntry(zipEntry);
								byte[] buffer = new byte[1024];
								int len;
								while ((len = fis.read(buffer)) > 0) {
									zos.write(buffer, 0, len);
								}
								zos.closeEntry();
								idx++;
							}
						}
					}
				}
			} catch (FileNotFoundException e) {
				log.debug(this.getClass().getName() + "nttPicZipFileDown " + e.getClass().getName() + " : "
						+ e.getMessage());

			} catch (IOException e) {
				log.debug(this.getClass().getName() + "nttPicZipFileDown " + e.getClass().getName() + " : "
						+ e.getMessage());
			}
		} catch (SQLException e) {
			log.debug(
					this.getClass().getName() + "nttPicZipFileDown " + e.getClass().getName() + " : " + e.getMessage());
		} catch (IOException e) {
			log.debug(
					this.getClass().getName() + "nttPicZipFileDown " + e.getClass().getName() + " : " + e.getMessage());
		}
	}
	
	// 봇 여부를 판단하는 메서드
	private boolean isBot(String userAgent) {
		if (userAgent == null) {
			return false;  // User-Agent가 없는 경우 봇으로 판단하지 않음
		}
		
		// 봇으로 의심되는 User-Agent를 체크
		String[] bots = {
			"googlebot", "bingbot", "slurp", "duckduckbot", "bot", "crawler", "spider", 
			"yandexbot", "sogou", "baiduspider", "facebookexternalhit", "pinterest", "twitterbot",
			"naverbot", "yeti",        			// 네이버 봇 추가
			"daum", "daum-search","daumoa",     // 다음 봇 추가
			"zoombot", "embrain"     			// 기타 한국 봇들
		};
		
		// 대소문자 구분 없이 비교하기 위해 User-Agent를 소문자로 변환
		userAgent = userAgent.toLowerCase();
		
		String bot = "";
		for(int idx=0; idx<bots.length; idx++) {
			bot = bots[idx];
			if (userAgent.contains(bot)) {
				return true; // 봇으로 의심되는 User-Agent가 포함된 경우
			}
		}
		
		return false; // 봇이 아닌 경우
	}
	
	// 만족도 평가
	@RequestMapping("/{ctx}/na/ntt/insertCsnstNttInfo.do")
	public void insertCsnstNttInfo(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model) throws Exception {

		nANttSchService.insertCsnstNttInfo(sysId, request, response, paramMap, model);
	}
}
