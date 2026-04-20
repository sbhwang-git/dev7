package egovframework.nfu.ad.oa.web;

import java.io.FileNotFoundException;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.oa.service.OpenApiSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class OpenApiController {

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "globalsProperties")
    private Properties globalsProperties;

	@Resource(name = "commonService")
	private CommonService commonService;
	@Resource(name = "openApiSchService")
	private OpenApiSchService openApiSchService;
	
	@RequestMapping(value = "/{ctx}/api/openApi.do")
	public String OpenApiMain(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception {
		return openApiSchService.OpenApiMain(request, response, commonMap, model, sysID);
	}

	@RequestMapping(value = "/{ctx}/api/info.do")
	public String OpenApiInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
		return "nfu/sch/ad/oa/openAPIinfo";
	}
	
	
	// 게시물 첨부파일 다운로드
    @RequestMapping(value = "/{ctx}/openApi/fileDown.do")
    public void fileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
    	openApiSchService.selectQrCodeSysList(request, response, paramMap);
    }

}
