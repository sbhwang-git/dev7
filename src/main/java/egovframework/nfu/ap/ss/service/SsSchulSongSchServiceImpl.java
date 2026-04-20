package egovframework.nfu.ap.ss.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;

@Service("ssSchulSongSchService")
public class SsSchulSongSchServiceImpl implements SsSchulSongSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
    /**
     * 교가 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonMap
     * @param model
     * @return
     * @
     */
    public String selectSchulSongView(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	//시스템 아이디 설정
    	commonMap.put("sysId",sysID);
    	
    	try { 
    		
    		 Map schulSongInfo = null;	
	    		
			  //조회
			  schulSongInfo = commonService.selectMap("sch_ss_schulsong.selectSchulSongList", commonMap.getMap());
	    		
			  if ( schulSongInfo == null ) {
	        		 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
	        		
			  } else {
	        		
	        		//이미지 파일, 오디오 파일 확장자 설정
	            	commonMap.put("imgAllowExt", globalsProperties.getProperty("Globals.imgAllowExt"));
	            	commonMap.put("audioAllowExt", globalsProperties.getProperty("Globals.audioAllowExt"));
	            	
	            	//이미지 파일 체크
	    			if ( schulSongInfo.get("imageId") != null ){
	    				 commonMap.put("fileGrpKey", schulSongInfo.get("imageId"));
	    				 List imgInfo = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
	    				 
	    				 if(imgInfo != null && imgInfo.size() > 0) {
	    					 model.addAttribute("imgInfo", imgInfo.get(0));
	    					 
	    				 }
	    			}
	    			
	    			//음원 파일 체크
	    			if ( schulSongInfo.get("musicId") != null ){
	    				 commonMap.put("fileGrpKey", schulSongInfo.get("musicId"));
	    				 List musicId = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
	    				 
	    				 if(musicId != null && musicId.size() > 0) {
	    					 model.addAttribute("musicInfo", musicId.get(0));
	    					 
	    				 }
	    			}
	        		
			  }
			  model.addAttribute("schulSongInfo",schulSongInfo);
	        	
    	} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSchulSongView");
		}	
    	
    	model.addAttribute("sysId", sysID);	
    	model.addAttribute("content", "nfu/sch/ap/ss/schulSongView.jsp");
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /**
	 * 교가 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void downloadSchulSongFile(String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
			
			commonMap.put("fileGrpKey", commonMap.get("fileId"));
				
			//파일리스트 호출
			List fileList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
			if ( fileList != null ) {
				  for ( int fi = 0 ; fi < fileList.size() ; fi++) {
					  	Map fileMap = (Map) fileList.get(fi);
					  	
					  	//파일 다운로드
						commonFileService.fileDownload(fileMap, request, response);
				  }
			   }
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "downloadSchulSongFile");
		}	 
	}
	
	
}
