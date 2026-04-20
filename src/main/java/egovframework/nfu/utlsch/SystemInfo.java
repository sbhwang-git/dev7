package egovframework.nfu.utlsch;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import javax.servlet.http.HttpServletRequest;

import org.apache.log4j.Logger;

/**
 *  Class Name  : SystemInfo.java
 *  Description : 시스템 정보관리( 사용자, 도메인 등 )
 *  Modification Information
 *
 *    수정일       		수정자       			수정내용
 *   -----------   	-----------   	---------------------------
 *    2018. 3. 19.  jjs     		최초 생성
 *
 *
 *  @author jjs
 *  @created  2018. 3. 19.
 *  @version 1.0
 */
public class SystemInfo {
	
	static final Logger log = Logger.getLogger(SystemInfo.class);
	
	// 도메인정보
	private static Map<String, String> domnMap = null;
	
	// 도메인 초기화 여부
	private static boolean domnInitAt = true;
	
	// 메뉴정보
	private static Map<String, String> menuMap = null;
	
	// 도메인 체크 사용 여부
	private static boolean domainAccUseAt = false;
	
	// 메뉴정보 초기화 여부
	private static boolean menuInitAt = false;
	
	/**
     * 메뉴정보 초기화 여부 확인
     *
     * @param 
     * @return menuInitAt
     * @throws 
     */
	public static boolean menuInitAt(){
		return menuInitAt;
	}
	
	/**
     * 메뉴정보 초기화
     *
     * @param menuList, menuId
     * @return 
     * @throws 
     */
	public static void initMenuInfo(){
		if(menuMap!=null && menuMap.size()>0){
			menuMap.clear();
		}
		menuMap = null;
		menuMap = new HashMap<String, String>();
		menuInitAt = true;
	}
	
	/**
     * 메뉴정보 추가
     *
     * @param menuList, menuId
     * @return 
     * @throws 
     */
	public static void addMenuInfo(List menuList, String menuId){
		
		String menuLoc = "";
		Map menuInfo = searchMenuInfo(menuList, menuId);
		String tabAt = "";
		String getMenuId = "";
		if(menuInfo!= null){
			if(AddonUtil.nvlEmpty(menuInfo.get("tabAt")+"").equals("Y")){
				getMenuId= menuInfo.get("upperMenuId")+"";
				Map upperMenu = searchMenuInfo(menuList, getMenuId);
				if(AddonUtil.nvlEmpty(upperMenu.get("tabAt")+"").equals("Y")){
					getMenuId = upperMenu.get("upperMenuId")+"";
				}
			}else{
				getMenuId = menuInfo.get("menuId")+"";
			}
			menuLoc = "<strong data-id=\""+getMenuId+"\">"+menuInfo.get("menuNm")+"</strong>";
			String sysId = Objects.toString(menuInfo.get("sysId"),"");
			int whileCo = 0;
			while(menuList.size()>=whileCo && menuInfo!=null){
				menuInfo = searchMenuInfo(menuList, Objects.toString(menuInfo.get("upperMenuId"),""));
				if(menuInfo!=null){
					menuLoc = "<span>"+menuInfo.get("menuNm")+"</span>"+menuLoc;
					
				}
				whileCo++;
			}
			if(!sysId.equals("")){
				if(Objects.toString(menuMap.get(sysId),"").equals("")){
					menuMap.put(sysId, menuId+"="+menuLoc);
				} else {
					menuMap.put(sysId, menuMap.get(sysId)+"$@"+menuId+"="+menuLoc);
				}
			}
		}
	}
	
	/**
     * 메뉴정보 조회
     *
     * @param sysId
     * @param menuId
     * @return menuLoc
     * @throws 
     */
	public static String getMenuInfo(String sysId, String menuId){
		
		if(!menuInitAt() || menuMap == null){
			return "!reset";
		} 
		
		String menuLoc = "!empty";
		String sysMenuLoc = Objects.toString(menuMap.get(sysId),"");
		if(!sysMenuLoc.equals("")){
			String[] menuLocArr = sysMenuLoc.split("\\$\\@");
			for(int idx=0; idx<menuLocArr.length; idx++){
				String currLoc = menuLocArr[idx];
				if(("*&*"+currLoc).contains("*&*"+menuId+"=")){
					menuLoc = currLoc.replace(menuId+"=", "");
					break;
				}
			}
		} 
		return menuLoc;
	}
	
	/**
     * 메뉴정보 검색
     *
     * @param 
     * @return 
     * @throws 
     */
	private static Map searchMenuInfo(List menuList, String menuId){
		Map retMenuInfo = null;
		
		for(int idx=0; idx<menuList.size(); idx++){
			Map currMenu = (Map)menuList.get(idx);
			if(Objects.toString(currMenu.get("menuId"),"").equals(menuId)){
				retMenuInfo = currMenu;
				break;
			}
		}
		
		return retMenuInfo;
	}
	
	
	/**
     * 도메인 체크 사용 여부
     *
     * @param 
     * @return domnInitAt
     * @throws 
     */
	public static boolean domainAccUseAt(){
		return domainAccUseAt;
	}
	
	/**
     * 도메인 체크 사용 여부 설정
     *
     * @param 
     * @return domnInitAt
     * @throws 
     */
	public static void setDomainAccUseAt(boolean useAt){
		domainAccUseAt = useAt;
	}
	
	/**
     * 도메인 초기화 여부 확인
     *
     * @param 
     * @return domnInitAt
     * @throws 
     */
	public static boolean domnInitAt(){
		return domnInitAt;
	}
	
	/**
     * 도메인 초기화 여부 설정
     *
     * @param 
     * @return domnInitAt
     * @throws 
     */
	public static void domnInitAt(boolean in_domnInitAt){
		domnInitAt = in_domnInitAt;
	}
	
	/**
     * 도메인 정보 획득
     *
     * @param 
     * @return domnInitAt
     * @throws 
     */
	public static Map<String, String> getDomn(){
		return domnMap;
	}
	
	/**
     * 도메인정보 초기화
     *
     * @param domnList
     * @return 
     * @throws 
     */
	/*
	public static void initDomnInfo(List domnList) {
		domnMap = new HashMap();
		if(domnList != null && domnList.size() > 0){
			// 도메인정보 저장
			for(int idx=0; idx<domnList.size(); idx++){
				Map currMap = (Map)domnList.get(idx);
				String sysDomn = Objects.toString(currMap.get("sysDomn"),"");
				String selSysDomn = "";
				// http, https 만 체크 추후 타 프로토콜 예외처리 필요.
				if(!sysDomn.contains("http://") && !sysDomn.contains("https://") ){
					selSysDomn = "http://"+sysDomn;
				} else {
					selSysDomn = sysDomn;
				}
				// 포트체크
				if(!sysDomn.contains(":")){
					selSysDomn = selSysDomn + ":80";
				}
				domnMap.put(selSysDomn, Objects.toString(currMap.get("sysId"),""));
			}
		}
		domnInitAt = true;
	}
	*/
	
	/**
     * 도메인정보 초기화 (시스템기준)
     *
     * @param domnList
     * @return 
     * @throws 
     */
	/*public static void initDomnInfo(List domnList) {
		domnMap = new HashMap();
		if(domnList != null && domnList.size() > 0){
			// 시스템아이디저장
			String sysIdList = "";
			// 도메인정보 저장
			int nowIdx = 0;
			for(int idx=0; idx<domnList.size(); idx++){
				nowIdx = idx;
				Map currMap = (Map)domnList.get(idx);
				String sysId = AddonUtil.nvlEmpty(""+currMap.get("sysId"));
				
				// 한번획득한 시스템정보는 제외
				if(AddonUtil.basicFind(sysIdList, "@"+sysId+"@")){
					continue;
				}
				// 신규 체크시스템정보 적용
				sysIdList += sysId+"@";
				
				String sysDomn = AddonUtil.nvlEmpty(""+currMap.get("sysDomn"));
				String mainDomnAt = AddonUtil.nvlEmpty(""+currMap.get("mainDomnAt"),"N");
				String convertDomnList = mainDomnAt+","+sysDomn;
				int nextIdx = idx+1;
				while(nextIdx<domnList.size() && sysId.equals(""+((Map)domnList.get(nextIdx)).get("sysId"))){
					String nextSysDomn = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("sysDomn"));
					String nextMainDomnAt = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("mainDomnAt"),"N");
					convertDomnList += "^"+nextMainDomnAt+","+nextSysDomn;
					nextIdx++;
				}
				domnMap.put(sysId,convertDomnList);
			}
		}
		domnInitAt = true;
	}*/
	
	/**
     * 도메인정보 초기화 (도메인기준) - 미사용
     *
     * @param domnList
     * @return 
     * @throws 
     */
	public static void initDomnInfo(List domnList) {
		domnMap = new HashMap<String, String>();
		if(domnList != null && domnList.size() > 0){
			// 도메인정보 저장
			String selSysDomn = "";
			String sysDomn = "";
			for(int idx=0; idx<domnList.size(); idx++){
				Map currMap = (Map)domnList.get(idx);
				sysDomn = Objects.toString(currMap.get("sysDomn"),"");
				// http, https 제외, sysId 합쳐서 domn 비교, 하나의 도메인에 여러개의 sysId 존재함
				selSysDomn = sysDomn.replaceAll("http://", "").replaceAll("https://", "").replaceAll("/", "").replaceAll(":8080", "").replaceAll(":80", "") + "/" + currMap.get("sysId");
				domnMap.put(selSysDomn, Objects.toString(currMap.get("sysId"),""));				
				// http, https 만 체크 추후 타 프로토콜 예외처리 필요.
				/*
				if(!sysDomn.contains("http://") && !sysDomn.contains("https://") ){
					selSysDomn = "http://"+sysDomn;
				} else {
					selSysDomn = sysDomn;
				}
				// 포트체크
				if(!sysDomn.contains(":")){
					selSysDomn += ":80";
				}
				domnMap.put(selSysDomn, Objects.toString(currMap.get("sysId"),""));
				*/
			}
		}
		domnInitAt = true;
	}
	
	/**
     * 도메인정보 초기화 (도메인기준) - JSP안에 JSTL을 사용한 조건문을 추가하여 도메인체크가능하도록 구성 - index.jsp 전용
     *
     * @param domnList
     * @return 
     * @throws 
     */
	public static void initIndexCreateDomnInfo(List domnList) throws IOException{
		
		//File fFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/sub/sch/common/commonIncMultiDomain.jsp");
		File fFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/index.jsp");
		
		FileInputStream input = null;
		InputStreamReader sreader = null;
	    BufferedReader in = null;
	    
	    FileOutputStream output = null;
	    OutputStreamWriter swriter = null;
	    BufferedWriter writer = null;
		try {
			input = new FileInputStream(fFile);
		
	    	sreader=new InputStreamReader(input,"UTF-8");
	    	in=new BufferedReader(sreader);
	    	
	    	StringBuilder builder = new StringBuilder();
	    	String rStr;
	    	boolean createTag = false;
	    	while((rStr =in.readLine())!=null){
	    		if(rStr.indexOf("<!--START-->") > -1){
	    			createTag = true;
	    			builder.append(rStr+"\n");
	    			// 메뉴생성
	    			String menuBuilerGab = "\t\t\t\t";
	    			StringBuilder menuBuilder = new StringBuilder();
	    			menuBuilder.append(menuBuilerGab+"<%--sync start:"+AddonUtil.getDateTime1()+"--%>\n<c:choose>\n");
	    			for(int idx=0;domnList!=null&&idx<domnList.size();idx++){
	    				Map domnMap = (Map)domnList.get(idx);
    					// 대표도메인 여부
    					String mainDomnAt = AddonUtil.nvlEmpty(""+domnMap.get("mainDomnAt"),"N");
    					// 메인도메인에 서브도메인도 포함하여 처리
    					if(mainDomnAt.equals("Y")){
    						// 대표도메인정보
        					String mainSysDomn = AddonUtil.nvlEmpty(""+domnMap.get("sysDomn"));
        					// 도메인목록정보
        					String sysDomnList = "'"+mainSysDomn+"' eq sNm";
        					// 시스템아이디
        					String sysId = AddonUtil.nvlEmpty(""+domnMap.get("sysId"));
    						// 추가시스템아이디
    						String aditSysInfo = AddonUtil.nvlEmpty(""+domnMap.get("aditSysInfo"));
    						// 비교대상전체시스템정보
    						String compareSysIdInfo = "";
    						if(!aditSysInfo.equals("")){
    							compareSysIdInfo = ","+aditSysInfo+",";
    						}
    						int nextIdx = idx+1;
    						while(nextIdx<domnList.size() && sysId.equals(""+((Map)domnList.get(nextIdx)).get("sysId"))){
    							String nextMainDomnAt = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("mainDomnAt"),"N");
    							String nextSysDomn = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("sysDomn"));
    							if(nextMainDomnAt.equals("N")){
    								sysDomnList += " || '"+nextSysDomn+"' eq sNm";
    							}
    							nextIdx++;
    						}
							menuBuilder.append("<c:when test=\"${"+sysDomnList+"}\">\n");
	    					if(!compareSysIdInfo.equals("")){
	    						menuBuilder.append("<c:set var=\"dSId\" value=\""+sysId+"\"/>\n");
		    					menuBuilder.append("<c:if test=\"${not empty ctx && fn:indexOf('"+compareSysIdInfo+"',',${ctx},') > -1 }\">\n");
		    					menuBuilder.append("<c:set var=\"dSId\" value=\"${ctx}\"/>\n");
		    					menuBuilder.append("</c:if>\n");
		    					menuBuilder.append("<c:set var=\"dUrl\" value=\""+mainSysDomn+"/${dSId}/main.do\"/>\n");
	    					}else{
	    						menuBuilder.append("<c:set var=\"dUrl\" value=\""+mainSysDomn+"/"+sysId+"/main.do\"/>\n");
    						}
	    					menuBuilder.append("</c:when>\n");
    					}
    				}
	    			menuBuilder.append(menuBuilerGab+"<c:otherwise>\n<%-- domn etc --%>\n<c:set var=\"dUrl\" value=\"\"/>\n</c:otherwise>\n</c:choose>\n<%--sync end:"+AddonUtil.getDateTime1()+"--%>\n");
	    			builder.append(menuBuilder);
    	    	}
    			else if(rStr.indexOf("<!--END-->") > -1){
	    			createTag = false;
	    			builder.append(rStr+"\n");
	    		}
	    		else{
	    			if(!createTag){
	    				builder.append(rStr+"\n");
	    			}
	    		}
    		}
	    	
	    	//File nFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/sub/sch/common/commonIncMultiDomain.jsp");
	    	File nFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/domnChk.jsp");
//	    	File nFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/index.jsp");
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" SystemInfo [initIndexCreateDomnInfo] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" SystemInfo [initIndexCreateDomnInfo] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
		domnInitAt = true;
	}
	/* 20190201 이전
 	public static void initIndexCreateDomnInfo(List domnList) throws IOException{
		
		//File fFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/sub/sch/common/commonIncMultiDomain.jsp");
		File fFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/index.jsp");
		
		FileInputStream input = null;
		InputStreamReader sreader = null;
	    BufferedReader in = null;
	    
	    FileOutputStream output = null;
	    OutputStreamWriter swriter = null;
	    BufferedWriter writer = null;
		try {
			input = new FileInputStream(fFile);
		
	    	sreader=new InputStreamReader(input,"UTF-8");
	    	in=new BufferedReader(sreader);
	    	
	    	StringBuilder builder = new StringBuilder();
	    	String rStr;
	    	boolean createTag = false;
	    	while((rStr =in.readLine())!=null){
	    		if(rStr.indexOf("<!--START-->") > -1){
	    			createTag = true;
	    			builder.append(rStr+"\n");
	    			// 메뉴생성
	    			String menuBuilerGab = "\t\t\t\t";
	    			StringBuilder menuBuilder = new StringBuilder();
	    			menuBuilder.append(menuBuilerGab+"<%--sync start:"+AddonUtil.getDateTime1()+"--%>\n<c:choose>\n");
	    			
	    			// 서브도메인 조건저장유무 확인목록
	    			String sysSubDomnSaveList = "@";
	    			
	    			for(int idx=0;domnList!=null&&idx<domnList.size();idx++){
	    				Map domnMap = (Map)domnList.get(idx);
	    					// 대표도메인 여부
	    					String mainDomnAt = AddonUtil.nvlEmpty(""+domnMap.get("mainDomnAt"),"N");
	    					// 대표도메인정보
	    					String mainSysDomn = "";
	    					// 서브도메인목록정보
	    					String subSysDomnList = "";
	    					// 시스템아이디
	    					String sysId = AddonUtil.nvlEmpty(""+domnMap.get("sysId"));
    						// 비교대상전체시스템정보
    						String compareSysIdInfo = "";
	    					// 메인도메인일 경우
	    					if(mainDomnAt.equals("Y")){
	    						mainSysDomn = AddonUtil.nvlEmpty(""+domnMap.get("sysDomn"));
	    						// 추가시스템아이디
	    						String aditSysInfo = AddonUtil.nvlEmpty(""+domnMap.get("aditSysInfo"));
	    						compareSysIdInfo = ","+sysId+",common,apple,";
	    						if(!aditSysInfo.equals("")){
	    							compareSysIdInfo = compareSysIdInfo+aditSysInfo+",";
	    						}
	    					}
	    					// 서브도메인일 경우
	    					else{
	    						// 한번획득한 서브도메인정보는 제외
	    						if(AddonUtil.basicFind(sysSubDomnSaveList, "@"+sysId+"@")){
	    							continue;
	    						}
	    						// 신규 서브도메인정보 적용
	    						sysSubDomnSaveList += sysId+"@";
	    						String subSysDomn = AddonUtil.nvlEmpty(""+domnMap.get("sysDomn"));
	    						subSysDomnList += "'"+subSysDomn+"' eq sNm";
	    						int nextIdx = idx+1;
	    						while(nextIdx<domnList.size() && sysId.equals(""+((Map)domnList.get(nextIdx)).get("sysId"))){
	    							String nextMainDomnAt = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("mainDomnAt"),"N");
	    							String nextSysDomn = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("sysDomn"));
	    							if(nextMainDomnAt.equals("Y")){
	    								// 추가시스템아이디
	    								String nextAditSysInfo = AddonUtil.nvlEmpty(""+((Map)domnList.get(nextIdx)).get("aditSysInfo"));
	    								mainSysDomn = nextSysDomn;
	    	    						compareSysIdInfo = ","+sysId+",common,apple,";
	    	    						if(!nextAditSysInfo.equals("")){
	    	    							compareSysIdInfo = compareSysIdInfo+nextAditSysInfo+",";
	    	    						}
	    							}else{
    									subSysDomnList += " || '"+nextSysDomn+"' eq sNm";
	    							}
	    							nextIdx++;
	    						}
	    					}
	    					
	    					// 서브도메인 == 현재 접속도메인 + 메인도메인 != 현재 접속도메인
	    					if(!subSysDomnList.equals("")){
	    						//menuBuilder.append("<c:when test=\"${('"+mainSysDomn+"' ne sNm && ("+subSysDomnList+"))}\">\n");
	    						menuBuilder.append("<c:when test=\"${"+subSysDomnList+"}\">\n");
	    					}
	    					// 메인도메인 = 현재 접속도메인
	    					else{
	    						menuBuilder.append("<c:when test=\"${'"+mainSysDomn+"' eq sNm}\">\n");
	    					}
	    					menuBuilder.append("<c:set var=\"dSId\" value=\""+sysId+"\"/>\n");
	    					menuBuilder.append("<c:if test=\"${not empty ctx && fn:indexOf('"+compareSysIdInfo+"',',${ctx},') > -1 }\">\n");
	    					menuBuilder.append("<c:set var=\"dSId\" value=\"${ctx}\"/>\n");
	    					menuBuilder.append("</c:if>\n");
	    					menuBuilder.append("<c:set var=\"dUrl\" value=\""+mainSysDomn+"/${dSId}/main.do\"/>\n");
	    					menuBuilder.append("</c:when>\n");
	    				}
		    			menuBuilder.append(menuBuilerGab+"<c:otherwise>\n<%-- domn etc --%>\n<c:set var=\"dUrl\" value=\"\"/>\n</c:otherwise>\n</c:choose>\n<%--sync end:"+AddonUtil.getDateTime1()+"--%>\n");
		    			builder.append(menuBuilder);
	    	    	}
	    			else if(rStr.indexOf("<!--END-->") > -1){
		    			createTag = false;
		    			builder.append(rStr+"\n");
		    		}
		    		else{
		    			if(!createTag)
		    				builder.append(rStr+"\n");
		    		}
	    		}
	    	
	    	//File nFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/sub/sch/common/commonIncMultiDomain.jsp");
	    	File nFile = new File(CommonGlobals.getProperty("Globals.WebRoot")+"/index.jsp");
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" SystemInfo [initIndexCreateDomnInfo] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" SystemInfo [initIndexCreateDomnInfo] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
		domnInitAt = true;
	}
	*/
	
	/**
     * 도메인 정보 갱신
     *
     * @param domnList
     * @return 
     * @throws 
     */
	public static void resetSysDomn(List domnList) {
		domnMap.clear();
		domnMap = null;
		initDomnInfo(domnList);
	}	
	
	/**
     * 도메인 정보 확인
     *
     * @param request
     * @return sysId
     * @throws 
     */
	public static String matchSysDomn(HttpServletRequest request) {
		if(domnMap == null || domnMap.size() == 0 || request == null){
			return "";
		}
			String reqDomn = request.getRequestURL().toString().replace(request.getRequestURI(), "");
			if(domnMap.containsKey(reqDomn)){
				return Objects.toString(domnMap.get(reqDomn),"");
		}
		
		return "";
	}
	
	/**
     * 도메인 정보 확인 (하나의 도메인에 여러개의 sysId)
     *
     * @param request, sysId
     * @return sysId
     * @throws 
     */
	public static String matchSysDomn(HttpServletRequest request, String sysId) {
		if(domnMap == null || domnMap.size() == 0 || request == null){
			return "";
		} else {
			// http, https 제외, sysId 합쳐서 domn 비교, 하나의 도메인에 여러개의 sysId 존재함
			String reqDomn = request.getRequestURL().toString().replace(request.getRequestURI(), "").replaceAll("http://", "").replaceAll("https://", "").replaceAll(":8080", "").replaceAll(":80", "");
			reqDomn = reqDomn + "/" + sysId;
			
			/*System.out.println("reqDomn : " + reqDomn);*/
			
			if(domnMap.containsKey(reqDomn)){
				return Objects.toString(domnMap.get(reqDomn),"");
			}
		}
		return "";
	}
	
}
