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
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("ssSchulSymbolSchService")
public class SsSchulSymbolSchServiceImpl implements SsSchulSymbolSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	/**
	 * 학교상징 조회
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectSchulSymbolInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
			try { 
				
				//시스템 아이디 설정
				if (!sysID.equals("apple")) {
					commonMap.put("sysId",sysID);
				}
		        
  	        	//학교상징 조회
  	        	Map schulSymbolInfo = null;	
	    		schulSymbolInfo = commonService.selectMap("sch_ss_schulsymbol.selectSchulSymbolList", commonMap.getMap());
	    		
	    		//상징 상세조회
	    		List<Map<String, Object>> symbolInfo = commonService.selectList("sch_ss_schulsymbol.symbolInfo", commonMap.getMap());
	    		for (int i = 0; i < symbolInfo.size(); i++) {
	    			String symbolCn = (String)symbolInfo.get(i).get("symbolCn");
//	    			symbolCn = WebFilterUtil.getSecReverseTxt(symbolCn);
	    			symbolInfo.get(i).put("symbolCn",  WebFilterUtil.getSecReverseTxt(symbolCn));
				}
	    		
	        	if ( schulSymbolInfo == null ) {
	        		 return CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
	        		
	        	} else {
	        		//교훈
	        		if ( schulSymbolInfo.get("schulLesson") != null ) {
	        			schulSymbolInfo.put("schulLesson", WebFilterUtil.getSecReverseTxt( schulSymbolInfo.get("schulLesson").toString() ));
	        		}
	        		
	        	}
	        	model.addAttribute("schulSymbolInfo",schulSymbolInfo);
	        	model.addAttribute("symbolInfo",symbolInfo);
	  	        	
	  	} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "selectSchulSymbolInfo");
	  	}	  
	  	
	  	model.addAttribute("schulSymbolMap", commonMap.getMap());
	  	if (sysID.equals("apple")) {
	  		model.addAttribute("content", "nfu/sch/ap/ss/schulSymbolInfo.jsp");
	  		return CommonUtil.getSubLayoutPathBySysID(request, "apple");
		} else {
			model.addAttribute("content", "nfu/sch/ap/ss/schulSymbolView.jsp");
			return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		}
	}
	
	/**
	 * 학교상징 + 교가 조회
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectSongSymbolInfo(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
			try { 
				
				//시스템 아이디 설정
				commonMap.put("sysId",sysID);
		        
  			  //교가 조회
  			  Map schulSongInfo = null;	
  			  schulSongInfo = commonService.selectMap("sch_ss_schulsong.selectSchulSongList", commonMap.getMap());
  			  if ( schulSongInfo != null ) {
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
  			  
  	        	//학교상징 조회
  	        	Map schulSymbolInfo = null;	
	    		schulSymbolInfo = commonService.selectMap("sch_ss_schulsymbol.selectSchulSymbolList", commonMap.getMap());
	    		
	    		//상징 상세조회
	    		List<Map<String, Object>> symbolInfo = commonService.selectList("sch_ss_schulsymbol.symbolInfo", commonMap.getMap());
	    		for (int i = 0; i < symbolInfo.size(); i++) {
	    			String symbolCn = (String)symbolInfo.get(i).get("symbolCn");
//	    			symbolInfo.get(i).put("symbolCn", CommonUtil.getTextareaPrint(symbolCn));
	    			symbolInfo.get(i).put("symbolCn",  WebFilterUtil.getSecReverseTxt(symbolCn));
				}
	        	if ( schulSymbolInfo != null ) {
	        		//교훈
	        		if ( schulSymbolInfo.get("schulLesson") != null ) {
	        			schulSymbolInfo.put("schulLesson", WebFilterUtil.getSecReverseTxt( schulSymbolInfo.get("schulLesson").toString() ));
	        		}
	        		
	        	}
	        	model.addAttribute("schulSymbolInfo",schulSymbolInfo);
	        	model.addAttribute("symbolInfo",symbolInfo);
	  	        	
	  	} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "selectSongSymbolInfo");
	  	}	  
	  	
	  	model.addAttribute("schulSymbolMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/ap/ss/songSymbolView.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
}
