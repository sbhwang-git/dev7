package egovframework.nfu.ad.zc.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.zc.service.ZcPatternSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class ZcPatternController {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "zcPatternSchService")
	private ZcPatternSchService zcPatternSchService;

   	// 패터검사 및 결과저장
   	@RequestMapping(value="/common/zc/patternSearch.do")
   	public void ZcPatternUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws IOException, SQLException {
   		
   		zcPatternSchService.ZcPatternUpdate(request, response, commonMap);
   		
   	}
   	
}
