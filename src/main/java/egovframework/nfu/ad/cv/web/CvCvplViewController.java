package egovframework.nfu.ad.cv.web;

import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.cv.service.CvCvplViewSchService;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * 통합로그인 회원정보 변경 신청
 * @author Junha Ahn
 *
 */
@Controller
public class CvCvplViewController {
    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

    @Resource(name = "commonFileService")
    CommonFileService commonFileService;

    @Resource(name = "globalsProperties")
    private Properties globalsProperties;
    
    @Resource(name = "CvCvplViewSchService")
    CvCvplViewSchService cvCvplViewSchService;

    @RequestMapping(value="/cv/cvplView/list.do")
    public String cvplViewList(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.cvplViewList(request, response, model);
    }

    @RequestMapping(value="/cv/cvplView/guide.do")
    public String guide(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.guide(request, response, model);
    }

    @RequestMapping(value="/cv/cvplView/passwd.do")
    public String passwd(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.passwd(request, response, model);
    }

    @RequestMapping(value="/cv/cvplView/name.do")
    public String name(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.name(request, response, model);
    }

    @RequestMapping(value="/cv/cvplView/birthday.do")
    public String birthday(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.birthday(request, response, model);
    }

    @RequestMapping(value="/cv/cvplView/selfCert.do")
    public String selfCert(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.selfCert(request, response, model);
    }

    @RequestMapping(value="/cv/cvplView/other.do")
    public String other(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.other(request, response, model);
    }


    @RequestMapping(value="/cv/cvplView/instt2.do")
    public String instt2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {


        return cvCvplViewSchService.instt2(request, response, commonMap, model);
    }

    @RequestMapping(value="/cv/cvplView/instt.do")
    public String instt(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

        return cvCvplViewSchService.instt(request, response, commonMap, model);
    }


    /*
    @RequestMapping()
    public String pcc(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	commonMap.put
    	return "redirect:" + rediectUrl;
    }
     */


    @RequestMapping(value="/cv/cvplView/save.do")
    public void save(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	
    	cvCvplViewSchService.save(request, response, commonMap, model);
    }

    @RequestMapping(value="/cv/cvplView/done.do")
    public String done(HttpServletRequest request, HttpServletResponse response, ModelMap model) {
        return cvCvplViewSchService.done(request, response, model);
    }
}
