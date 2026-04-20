package egovframework.nfu.co.na.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface NANttApiSchService {
	/**
	 * API 기본정보
	 * 사용파라미터 : insttCode(기관아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수), apiCntcTy (구분타입)
	 * apiCntcTy : N(공지사항),H(가정통신문),S(이달의일정),D(식단)
	 * 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일 출력 
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
    public String nttInfoView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
    
    /**
	 * API 기본정보
	 * 사용파라미터 : bbsId(게시판아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수), type(json, xml)
	 * 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일 게시물댓글 출력
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
    public String nttList(@PathVariable("ctx") String sysID,@PathVariable("type") String returnType, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
    
    /**
	 * API 기본정보(MSA 전환사업_행정기관_공지게시판)
	 * 사용파라미터 : insttCode(기관아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수)
	 * 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일 출력 
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
    public String nttInfoOrgView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
    
    
    /**
	 * 파일 다운로드 API제공용
	 *
	 * @param request
	 * @param response
	 * @param commandMap
	 * @param model
	 * @throws Exception
	 */
	public void fileDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commandMap, ModelMap model) throws Exception;
	
	/**
	 * 이미지뷰
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
    public String nttInfoImgView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
}
