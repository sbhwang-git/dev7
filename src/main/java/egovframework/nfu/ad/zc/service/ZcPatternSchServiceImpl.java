package egovframework.nfu.ad.zc.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLConnection;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonMap;

@Service("zcPatternSchService")
public class ZcPatternSchServiceImpl implements ZcPatternSchService{
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	

	// 패터검사 및 결과저장
   	public void ZcPatternUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws IOException, SQLException {
   		
   		String result = "An error occurred during the pattern check.[fail]";
		String targetCharaterset = "EUC-KR";
		String myCharaterset = "EUC-KR";
   			
		
			// 검색시작지점
			long searchStart = 0;
			// 검색시작지점 획득
			String strSearchStart = AddonUtil.nvlEmpty(""+request.getParameter("ss"));
			if(!strSearchStart.equals("")){
				searchStart = Long.parseLong(strSearchStart);
			}
			commonMap.put("searchStart", searchStart);
			
			// 검색종료지점
			long searchEnd = 1000000;
			// 검색종료지점 획득
			String strSearchEnd = AddonUtil.nvlEmpty(""+request.getParameter("se"));
			if(!strSearchEnd.equals("")){
				searchEnd = Long.parseLong(strSearchEnd);
			}
			commonMap.put("searchEnd", searchEnd);
			
   			// URL 패턴 조회
   			List getZCheckPatternSearchList = (List)commonService.selectList("sch_zc_pattern_oracle.getZCheckPatternSearch", null);
   			// URL 패턴검사대상 조회
   			List getZCheckPatternTargetSearchList = (List)commonService.selectList("sch_zc_pattern_oracle.getZCheckPatternTargetSearch", commonMap.getMap());
   			
   			if(getZCheckPatternSearchList.size() > 0 && getZCheckPatternSearchList.size() > 0){
	   			for(int i=0; i<getZCheckPatternTargetSearchList.size(); i++){
	   				commonMap = new CommonMap();
	   				String checkResult = "N";
	   				String checkType = "";
	   				String checkResultEtc = "";
	   				String checkAt = "N";
	   				Map getZCheckPatternTargetSearch = (Map)getZCheckPatternTargetSearchList.get(i);
	   				String getUrl = AddonUtil.nvlEmpty(""+getZCheckPatternTargetSearch.get("checkUrl"));
	   			 
	   				URL url = null;
					try {
						url = new URL(getUrl);
					} catch (MalformedURLException e) {
						log.debug(this.getClass().getName() + "[ZcPatternUpdate] " + e.getClass().getName() + " " + e.getMessage());
					}
	   				 
	   				String inputLine;
	   				String buffer = "";
						
					URLConnection connection;
					try {
						connection = url.openConnection();
						connection.setDoOutput(true);
		   				// 타입 설정
		   				connection.setRequestProperty("CONTENT-TYPE","text/xml");
		   			    connection.setConnectTimeout(5000);
		   			    connection.setReadTimeout(5000);
					} catch (IOException e) {
						log.debug(this.getClass().getName() + "[ZcPatternUpdate] " + e.getClass().getName() + " " + e.getMessage());
					}
						
	   				try (InputStream is = url.openStream();
	   						InputStreamReader isr = new InputStreamReader(is, targetCharaterset);
	   						BufferedReader br = new BufferedReader(isr)) {
	   					
	   					// 페이지의 정보를 저장한다.
		   				try {
							while ((inputLine = br.readLine()) != null){
								buffer += inputLine.trim();
							}
						} catch (IOException e) {
							log.debug(this.getClass().getName() + "[ZcPatternUpdate] " + e.getClass().getName() + " " + e.getMessage());
						}
		   				
		   			} catch (IOException ioe) {
		   				checkType = "X"; 
		   				checkResult = "X";
						checkResultEtc = "URL접근오류";
						checkAt = "Y";
						commonMap.put("checkType",checkType);
						commonMap.put("checkResult",checkResult);
						commonMap.put("checkResultEtc",checkResultEtc);
						commonMap.put("checkAt",checkAt);
						commonMap.put("checkSn",getZCheckPatternTargetSearch.get("checkSn"));
						commonService.updateQuery("sch_zc_pattern_oracle.updateZCheckPattern", commonMap.getMap());
						continue;
		   	   		}
					
	   				//result = buffer;
	   				
		   			for(int j=0; j<getZCheckPatternSearchList.size(); j++){
		   				Map getZCheckPatternSearch = (Map)getZCheckPatternSearchList.get(j);
		   				String zCheckPattern = AddonUtil.nvlEmpty(""+getZCheckPatternSearch.get("checkPattern"));
						if(AddonUtil.basicFind(buffer, zCheckPattern)){
							if(checkType.equals("")){
								checkType = ""+getZCheckPatternSearch.get("checkType");
							}else{
								checkType += ","+getZCheckPatternSearch.get("checkType");
							}
							checkResult = "Y";
						}
		   			}
		   			if(checkType.equals("")){
		   				checkType = "N";
		   			}
		   			checkAt = "Y";
					commonMap.put("checkType",checkType);
		   			commonMap.put("checkResult",checkResult);
					commonMap.put("checkResultEtc",checkResultEtc);
					commonMap.put("checkAt",checkAt);
					commonMap.put("checkSn",getZCheckPatternTargetSearch.get("checkSn"));
					commonService.updateQuery("sch_zc_pattern_oracle.updateZCheckPattern", commonMap.getMap());
	   			}
   			}
   			result = "Pattern check was successful.[success]";
   	
   		PrintWriter out = null;
   		try {
   			response.setCharacterEncoding(myCharaterset);
   			out = response.getWriter();
   			out.print(result);
   		} catch (IOException e) {
   			log.debug(this.getClass().getName() + "[ZcPatternUpdate] " + e.getClass().getName() + " " + e.getMessage());
   		} finally {
   			out.flush();
   			out.close();
   		}
   		
   	}
   	
}
