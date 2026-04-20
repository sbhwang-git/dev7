package egovframework.nfu.co.na.web;

import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.service.Globals;
import egovframework.nfu.co.na.service.NANttApiSchService;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;

/**
 * 게시물 제공 API 및 다모아연계 API(부산학교통합전용앱)
 * @author ywhan
 *
 */
@Controller
public class NANttApiController {

	@Resource(name = "NANttApiSchService")
	private NANttApiSchService nANttApiSchService;
	
	// API 기본정보
    // 사용파라미터 : insttCode(기관아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수), apiCntcTy (구분타입)
	// apiCntcTy : N(공지사항),H(가정통신문),S(이달의일정),D(식단)
    // 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일 출력 
    @RequestMapping(value="/common/ntt/api/json/nttList.do")
    public String nttInfoView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

		return nANttApiSchService.nttInfoView(request, response, commonMap, model);
	}
	
    // API 기본정보(MSA 전환사업)
    // 사용파라미터 : bbsId(게사핀아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수)
    // 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일,게시물댓글 출력 
	//@RequestMapping(value="/{ctx}/ntt/api/{type}/nttList.do")
    public String nttList(@PathVariable("ctx") String sysID,@PathVariable("type") String returnType, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
		return nANttApiSchService.nttList(sysID, returnType, request, response, commonMap, model);
		
	}
	
	// API 기본정보(MSA 전환사업_행정기관_공지게시판)
    // 사용파라미터 : insttCode(기관아이디), currPage(현재페이지), pageNttCo(페이지당 출력 게시물 갯수)
    // 결과 : 페이지조회결과 및 게시물이 있을 경우 게시물,게시물첨부파일 출력 
    @RequestMapping(value="/common/ntt/api/json/nttOrgList.do")
    public String nttInfoOrgView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

    	if(!Objects.toString(Globals.DEV_MODE,"").equals("local")) {
    		String serverName = Objects.toString(request.getServerName(),"");
    		if(serverName.equals("dreameon.cne.go.kr")) {
    			return nANttApiSchService.nttInfoOrgView(request, response, commonMap, model);
    		}else{
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    		}
    	}else {
    		return nANttApiSchService.nttInfoOrgView(request, response, commonMap, model);
    	}
    	
		
	}
    
	/**
	 * 파일 다운로드 API제공용
	 *
	 * @param request
	 * @param response
	 * @param commandMap
	 * @param model
	 * @throws Exception
	 */
	@RequestMapping("/common/api/fileDownload.do")
	@ResponseBody
	public void fileDownload(HttpServletRequest request, HttpServletResponse response, CommonMap commandMap, ModelMap model) throws Exception {
		
		nANttApiSchService.fileDownload(request, response, commandMap, model);
	}
	
	// 이미지뷰
	// 사용파라미터 : ntx(암호화이미지경로)
	// 결과 : 이미지 출력
    @RequestMapping(value="/common/ntt/api/json/nttInfoImg.do")
    public String nttInfoImgView( HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {

		return nANttApiSchService.nttInfoImgView(request, response, commonMap, model);
	}
	
}