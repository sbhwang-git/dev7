package egovframework.nfu.ad.gl.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Service("GlCommonLinkSchService")
public class GlCommonLinkSchServiceImpl extends EgovAbstractServiceImpl implements GlCommonLinkSchService {
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	public List selectLinkList(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model){
    	
        List result=null;
        try {
            // 홈페이지아이디 입력
            commonMap.put("sysId", sysId);
            // 퀵메뉴리스트 조회
			result = commonService.selectList("sch_gl_link.selectUseLinkList", commonMap.getMap());
        } catch (IOException | SQLException e) {
        	log.debug(" GlCommonLinkSchServiceImpl[selectLinkList] Exception : "+e.getMessage());
        }
        return result;
    }
}
