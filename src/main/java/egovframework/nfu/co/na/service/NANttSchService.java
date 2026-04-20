package egovframework.nfu.co.na.service;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import egovframework.nfu.utlsch.CommonMap;

public interface NANttSchService {
	/**
	 * *AddonCommon* 게시물 목록 - 알림장자동조회시사용
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectAutoNttList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 목록
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @return
	 * @throws Exception
	 */
	public String selectNttList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 작성페이지
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @return
	 * @throws Exception
	 */
	public String insertNttPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 뷰페이지
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @return
	 * @throws Exception
	 */
	public String selectNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 내용 호출 (FAQ)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void selectNttCnInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 승인 게시물 내역 조회
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectConfmAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 등록
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void insertNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 수정페이지
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @return
	 * @throws Exception
	 */
	public String updateNttPage(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 수정
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void updateNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 일괄 작성날짜, 작성자 변경
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void bndeUpdateNtt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 승인 : Y(승인), N(대기, 승인취소), R(승인거절)
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void updateNttConfmAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 삭제
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void deleteNttInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 첨부파일 삭제
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 */
	public void deleteNttFile(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID);
	
	/**
	 * 사진게시판, 갤러리 원본 이미지 뷰
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 */
	public void selectPhtoView(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID);
	
	/**
	 * 게시물 첨부파일 업로드 화면처리
	 * @param request
	 * @param paramMap
	 * @param model
	 * @return
	 */
	public String nttFileUpload(HttpServletRequest request, CommonMap paramMap, ModelMap model);
	
	/**
	 * 댓글 첨부파일 삭제
	 * @param paramMap
	 * @param model
	 * @param request
	 * @param response
	 * @throws FileNotFoundException
	 */
	public void answerFileDelete(CommonMap paramMap, ModelMap model, HttpServletRequest request,
			HttpServletResponse response) throws FileNotFoundException;
	
	/**
	 * 댓글 등록
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @param redirectAttributes
	 * @throws Exception
	 */
	public void insertNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model, RedirectAttributes redirectAttributes) throws Exception;
	
	/**
	 * 댓글 수정
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void updateNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 댓글 삭제
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void deleteNttAnswer(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 이동
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void updateBbsId(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 복사
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void copyNttSn(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 게시물 파일 리스트 검색
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void selectNttFileList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 첨부파일 다운 가능한지 체크
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 */
	public void fileDownChk(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model);
	
	/**
	 * 진행상태 변경
	 * @param response
	 * @param commonMap
	 */
	public void updateNttSttus(HttpServletResponse response, CommonMap commonMap);
	
	/**
	 * 임시 게시글 확인
	 * 
	 * @param bbsId
	 * @return
	 */
	public void selectNttTempAt(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysId, ModelMap model);
	
	public void selectNttDplctCheck(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	public Map<String, String> likeHate(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
			@PathVariable("ctx") String sysID, ModelMap model) throws Exception;
	
	/**
	 * 좋아요 데이터 보기
	 * @param paramMap
	 * @param model
	 * @param request
	 * @param response
	 * @return
	 */
	public String preview(CommonMap paramMap, Model model, HttpServletRequest request, HttpServletResponse response);
	
	/**
	 * 싫어요 데이터 보기
	 * @param sysID
	 * @param paramMap
	 * @param model
	 * @param request
	 * @param response
	 * @return
	 */
	public String hateview(@PathVariable("ctx") String sysID, CommonMap paramMap, Model model,
			HttpServletRequest request, HttpServletResponse response);
	
	/**
	 * 공지사항 배포/재배포
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void insertNttNoticeWdtb(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 공지사항 회수
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void NttNoticeRtrvl(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 일괄등록 양식 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void nttDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws FileNotFoundException;
	
	/**
	 * 브라우저 세팅
	 * @param filename
	 * @param request
	 * @param response
	 * @throws IOException
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException;
	
	/**
	 * 게시물 첨부파일 다운로드 경로 전달 (사이냅 전용)
	 * @param paramMap
	 * @param request
	 * @param response
	 * @throws FileNotFoundException
	 */
	public void nttFileCheckForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException ;
	
	
	/**
	 * 만족도 등록
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param sysID
	 * @param model
	 * @throws Exception
	 */
	public void insertCsnstNttInfo(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model);
	
}
