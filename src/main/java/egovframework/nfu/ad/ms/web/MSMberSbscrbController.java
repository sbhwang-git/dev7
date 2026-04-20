package egovframework.nfu.ad.ms.web;

import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.ms.service.MSMberSbscrbSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class MSMberSbscrbController {

    @Resource(name = "commonService")
    private CommonService commonService;
    @Resource(name = "mSMberSbscrbSchService")
    private MSMberSbscrbSchService mSMberSbscrbSchService;
    
    @Resource(name = "globalsProperties")
    private Properties globalsProperties;
    
    /** 할당 받은 APIKey */
	public static final String API_USER_ID = "isign";
	public static final String API_PASSWORD = "ab599121-dae2-4d20-8330-21b61ac9a7d68fa2dde4-29ee-49e5-8a30-627c880f237e3a271546-9780-446e-868b-2b16258aecbfaa5ad62e-ccfe-4280-b421-620b770ff271b3bfd7e1-494e-4e9d-b1e6-706eda3dec7f56689567-4f50-451b-9faf-2e58bae384a1a9caf741-8207-4eb9-b81d-1e48f1c4610ca165";
    
    
    @RequestMapping("/{ctx}/ms/sbscrb/list.do")
    public String list (@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	return mSMberSbscrbSchService.list(sysID, request, response, commonMap, model);
    }
    //통합로그인 인증
    @RequestMapping("/{ctx}/ms/sbscrb/passwordCrtfc.do")
    public String passwordCrtfc (@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	return mSMberSbscrbSchService.passwordCrtfc(sysID, request, response, commonMap, model);
    }
    
    @RequestMapping("/{ctx}/ms/sbscrb/selectSbscrbInfoList.do")
    public String selectSbscrbInfoList (@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	return mSMberSbscrbSchService.selectSbscrbInfoList(sysID, request, response, commonMap, model);
    }
    
    @RequestMapping("/{ctx}/ms/sbscrb/deleteSbscrb.do")
    public void deleteSbscrb (@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	mSMberSbscrbSchService.deleteSbscrb(sysID, request, response, commonMap, model);
    }
    
    
    @RequestMapping("/{ctx}/ms/sbscrb/apply.do")
    public void apply (@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	mSMberSbscrbSchService.apply(sysID, request, response, commonMap, model);
    }
    
    
    
    @RequestMapping("/{ctx}/ms/sbscrb/idpwdCheck.do")
    public void idpwdCheck (@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	mSMberSbscrbSchService.idpwdCheck(sysID, request, response, commonMap, model);
    }

}
