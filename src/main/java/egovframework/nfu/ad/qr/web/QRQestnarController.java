package egovframework.nfu.ad.qr.web;


import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.qr.service.QRQestnarSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class QRQestnarController {

	@Resource(name = "commonService")
	private CommonService commonService;
	@Resource(name = "qRQestnarSchService")
	private QRQestnarSchService qRQestnarSchService;
	

 // 게시물 작성페이지
	@RequestMapping(value = "/{ctx}/userSv.do")
	public String insertQrPage2(@PathVariable("ctx") String sysId,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap) throws Exception {
		return qRQestnarSchService.insertQrPage2(sysId, request, response, commonMap);
	}
	
	
 // 게시물 작성페이지
	@RequestMapping(value = "/help/adminSv.do")
	public String insertQrPage(HttpServletRequest request, HttpServletResponse response) throws Exception {
		return qRQestnarSchService.insertQrPage(request, response);
	}
	
	
	
	
	
	// 설문조사 등록
	@RequestMapping(value = "/{ctx}/surveyResult2.do")
	public String insertQrInfo2(@PathVariable("ctx") String sysId,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception {
		return qRQestnarSchService.insertQrInfo2(sysId, request, response, commonMap);
	}
	
}

