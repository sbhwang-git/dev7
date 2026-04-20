package egovframework.nfu.ad.cl.web;

import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.cl.service.ClClasInqireSchService;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class ClClasInqireController {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	Properties globalsProperties;
	
	@Resource(name = "clClasInqireSchService")
	private ClClasInqireSchService clClasInqireSchService;
	
	// 일반홈페이지
	// 반 배정 결과 리스트 조회(학급조회) 
	@RequestMapping(value="/{ctx}/ad/selectClClasInqireList.do")
	public String selectNormalClClasInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		return clClasInqireSchService.selectNormalClClasInqireList(request, response, paramMap, sysID, model);
	}

	// 합격 결과 리스트 조회 
	@RequestMapping(value="/{ctx}/ad/selectClPsexamInqireList.do")
	public String selectNormalClPsexamInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model){
		return clClasInqireSchService.selectNormalClPsexamInqireList(request, response, paramMap, sysID, model);
	}
}
