package egovframework.nfu.co.iv.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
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
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("IvIndvdlViewSchService")
public class IvIndvdlViewSchServiceImpl extends EgovAbstractServiceImpl implements IvIndvdlViewSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;
    
    @Resource(name = "globalsProperties")
   	private Properties globalsProperties;
    
    @Resource(name = "commonFileService")
	CommonFileService commonFileService;
    
    public String selectIndvdlView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
	    try {
	    	commonmap.put("sysId",sysID);
	    	Map sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo",commonmap.getMap());
	    	model.addAttribute("sysInfo", sysInfo);
	    	List sysDomainInfo = commonService.selectList("sch_sm_sys.selectSysDomainList",commonmap.getMap());
	    	model.addAttribute("sysDomainInfo", sysDomainInfo);
	    	
	    	//개인정보처리방침 조회
			Map indvdlInfo = commonService.selectMap("sch_in_indvdl.selectIndvdlManageInfo", commonmap.getMap());
			
			model.addAttribute("indvdlInfo", indvdlInfo);
			
			if( indvdlInfo != null){
				
				//개인정보처리방침 파일관리 조회
				List fileList = commonService.selectList("sch_in_indvdl.selectIndvdlFileList", indvdlInfo);
				model.addAttribute("fileList", fileList);
				
				//에디터 사용시
				String inEditrCn = null;
				if(indvdlInfo.get("inEditrAt").toString().equals("Y")){
					if(indvdlInfo.get("inEditrCn") != null){
						inEditrCn = indvdlInfo.get("inEditrCn").toString();
						inEditrCn = WebFilterUtil.getSecReverseTxt(inEditrCn);
					}
					model.addAttribute("inEditrCn", inEditrCn);
				}else{
					
					//개인정보처리방침 위탁관리 조회
					List cnsgnList = commonService.selectList("sch_in_indvdl.selectIndvdlCnsgnList", indvdlInfo);
					model.addAttribute("cnsgnList", cnsgnList);
					
					//개인정보처리방침 부서관리 조회
					List deptList = commonService.selectList("sch_in_indvdl.selectIndvdlDeptList", indvdlInfo);
					model.addAttribute("deptList", deptList);
					
					//개인정보처리방침 제공관리 조회
					List provdList = commonService.selectList("sch_in_indvdl.selectIndvdlProvdList", indvdlInfo);
					model.addAttribute("provdList", provdList);
					
				}
					
		   }
			
			//영상정보처리기기 조회
			Map vidoperInfo = commonService.selectMap("sch_in_vidoper.selectVidoperInfo", commonmap.getMap());
			model.addAttribute("vidoperInfo", vidoperInfo);
			
			if( vidoperInfo != null){
				
				//에디터 사용시
				if(vidoperInfo.get("inVeditrAt").toString().equals("Y")){
					String inVeditrCn = "";
					if(vidoperInfo.get("inVeditrCn") != null){
						inVeditrCn = vidoperInfo.get("inVeditrCn").toString();
						inVeditrCn = WebFilterUtil.getSecReverseTxt(inVeditrCn);
					}
				    model.addAttribute("inVeditrCn", inVeditrCn);	
				}else{
					
					// 영상정보처리기기 위탁관리 조회
					List vidoperCnsgnList = commonService.selectList("sch_in_vidoper.selectVidoperCnsgnList", vidoperInfo);
					model.addAttribute("vidoperCnsgnList", vidoperCnsgnList);
					
					 //영상정보처리기기 설치관리 조회
					List instlList = commonService.selectList("sch_in_vidoper.selectVidoperInstlList", vidoperInfo);
				    model.addAttribute("instlList", instlList);
						
				    //영상정보처리기기 보관관리 조회
				    List cstdyList = commonService.selectList("sch_in_vidoper.selectVidoperCstdyList", vidoperInfo);
			        model.addAttribute("cstdyList", cstdyList);
				}
			}
			
	    } catch (IOException e) {
			log.debug(" IvIndvdlViewController[selectIndvdlView] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" IvIndvdlViewController[selectIndvdlView] SQLException : " + e.getMessage());
		}
	    
    	model.addAttribute("content", "nfu/sch/co/iv/indvdlView.jsp");
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String selectCpyrhtView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	try {
    		commonmap.put("sysId",sysID);
    		
    		//개인정보처리방침 조회
    		List inCpyrhtList = commonService.selectList("sch_in_cpyrht.selectCpyrhtList", commonmap.getMap());
    		model.addAttribute("inCpyrhtList", inCpyrhtList);
    	} catch (IOException e) {
    		log.debug(" IvIndvdlViewController[selectCpyrhtView] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" IvIndvdlViewController[selectCpyrhtView] SQLException : " + e.getMessage());
    	}
    	model.addAttribute("content", "nfu/sch/co/iv/cpyrhtView01.jsp");
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String selectCpyrhtSubView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	try {
    		commonmap.put("sys_id",sysID);
    		
    		//개인정보처리방침 조회
    		Map indvdlInfo = commonService.selectMap("sch_in_indvdl.selectIndvdlManageList", commonmap.getMap());
    		model.addAttribute("indvdlInfo", indvdlInfo);
    	} catch (IOException e) {
    		log.debug(" IvIndvdlViewController[selectCpyrhtSubView] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" IvIndvdlViewController[selectCpyrhtSubView] SQLException : " + e.getMessage());
    	}
    	model.addAttribute("content", "nfu/sch/co/iv/cpyrhtView02.jsp");
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public void downloadCpyrhtDocFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	try { 
    		commonMap.put("fileKey", "211361");
    		commonFileService.fileDownload(commonMap.getMap(), request, response);
    	} catch (IOException e) {
    		log.debug(" InIndvdlController[downloadCpyrhtDocFile] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" InIndvdlController[downloadCpyrhtDocFile] SQLException : " + e.getMessage());
    	}	
    }
    
    public void downloadCpyrhtLawFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		try { 
			commonMap.put("fileKey", "211362");
			commonFileService.fileDownload(commonMap.getMap(), request, response);
		} catch (IOException e) {
			log.debug(" InIndvdlController[downloadCpyrhtLawFile] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" InIndvdlController[downloadCpyrhtLawFile] SQLException : " + e.getMessage());
		}	
    }
    
    public String selectEmailView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	model.addAttribute("content", "nfu/sch/co/iv/emailView.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
}
