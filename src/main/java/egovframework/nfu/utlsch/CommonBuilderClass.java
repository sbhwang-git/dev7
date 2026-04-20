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
import java.util.List;
import java.util.Map;

import org.apache.log4j.Logger;

public class CommonBuilderClass {
	
	static Logger log = Logger.getLogger(CommonBuilderClass.class);
	
	/**
	 * 관리자 시스템 메뉴생성
	 * @param  sysId 시스템 아이디
	 * @param  menuList 메뉴 리스트
	 * 
	 */
	//public synchronized static void createAppleHeader(String sysId, List menuList) throws IOException{
	public static void createAppleHeader(String sysId, List menuList) throws IOException{
		// 왼쪽메뉴
		File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/apple/left.jsp"));
		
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
	    			menuBuilder.append(menuBuilerGab+"<ul class=\"nav side-menu\">\n");
	    			
	    			String prevMenuLev = "0";
	    			String currMenuLev = "0";
	    			String nextMenuLev = "0";
	    			int imgIdx = 1;
	    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
	    				Map menuMap = (Map)menuList.get(idx);
	    				String menuTarget = "";
	    	    		// 새창여부
	    				String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
	    	    		if(newWinAt.equals("Y")){
	    	    			menuTarget = " target=\"_blank\" ";
	    	    		}
	    	    		if(idx<menuList.size()-1)
	    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
	    	    		else
	    	    			nextMenuLev = "0";
	    	    		currMenuLev = (String)menuMap.get("menuLevel");
	    	    		if(currMenuLev.equals("1")){
	    	    			if(!prevMenuLev.equals("0")){
	    	    				if(!prevMenuLev.equals("1")){
	    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    				}
	    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
	    	    			}
	    	    			String menuUrl1Lev = (String)menuMap.get("menuUrl")+"?mi="+menuMap.get("menuId");
	    	    			if(nextMenuLev.equals("2"))
	    	    				menuUrl1Lev = "#";
	    	    			menuBuilder.append(menuBuilerGab+"\t<li><a href=\""+menuUrl1Lev+"\" "+menuTarget+"><img src=\"/images/sch/ap/mn_icon"+imgIdx+".png\" alt=\"아이콘\">"+menuMap.get("menuNm")+"<span class=\"fa-chevron-down\"></span></a>\n");
	    	    			imgIdx++;
	    	    		}
	    	    		else if(currMenuLev.equals("2")){
	    	    			if(prevMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t<ul class=\"nav child_menu\">\n");
	    	    			}
	    	    			menuBuilder.append(menuBuilerGab+"\t\t\t<li><a href=\""+menuMap.get("menuUrl")+"?mi="+menuMap.get("menuId")+"\" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
	    	    		}
	    	    		prevMenuLev = currMenuLev;
	    	    		// 마지막 메뉴일경우
	    	    		if(idx==menuList.size()-1){
	    	    			if(currMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
	    	    			} else if(currMenuLev.equals("2")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
	    	    			}
	    	    		}
	    	    	}
	    			menuBuilder.append(menuBuilerGab+"</ul>\n");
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
	    	
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/apple/left.jsp"));
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" CommonBuilderClass [createAppleHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" CommonBuilderClass [createAppleHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
    	
	}
	
	/**
	 *  해더 생성
	 *
	 * @param  sysId 시스템 아이디
	 * @param  menuList 메뉴 리스트
	 * @param  cnncMenuList 연결메뉴 리스트
	 * 
	 */
	//public synchronized static void createWebHeader(String sysId, List menuList, List cnncMenuList) throws IOException{
	public static void createWebHeader(String sysId, List menuList, List cnncMenuList) throws IOException{
		// 헤더소스
		File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/header.jsp"));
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
	    			String menuBuilerGab = "\t\t\t\t\t\t\t\t\t\t";
	    			StringBuilder menuBuilder = new StringBuilder();
	    			
	    			String prevMenuLev = "0";
	    			String currMenuLev = "0";
	    			String nextMenuLev = "0";
	    			int imgIdx = 1;
	    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
	    	    		Map menuMap = (Map)menuList.get(idx);
	    	    		String menuTarget = "";
	    	    		// 새창여부
	    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
	    	    		if(newWinAt.equals("Y")){
	    	    			menuTarget = " target=\"_blank\" ";
	    	    		}
	    	    		if(idx<menuList.size()-1)
	    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
	    	    		else
	    	    			nextMenuLev = "0";
	    	    		currMenuLev = (String)menuMap.get("menuLevel");
	    	    		if(currMenuLev.equals("1")){
	    	    			if(!prevMenuLev.equals("0")){
	    	    				if(!prevMenuLev.equals("1")){
	    	    					menuBuilder.append(menuBuilerGab+"\t</div>\n");
	    	    				}
	    	    				menuBuilder.append(menuBuilerGab+"</li>\n");
	    	    			}
	    	    			String menuUrl1Lev = createMenuUrl(menuMap, cnncMenuList);
	    	    			
	    	    			String currClass = "";
	    	    			if(imgIdx == 1){
	    	    				currClass = " class=\"gnb_first\" ";
	    	    				imgIdx++;
	    	    			}
	    	    			menuBuilder.append(menuBuilerGab+"<li "+currClass+">\n");
	    	    			menuBuilder.append(menuBuilerGab+"\t<h2><a href=\""+menuUrl1Lev+"\" "+menuTarget+">"+menuMap.get("menuNm")+"</a></h2>\n");
	    	    		}
	    	    		else if(currMenuLev.equals("2")){
	    	    			if(prevMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"\t<div class=\"ulWrap\">\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t<ul>\n");
	    	    			}
	    	    			menuBuilder.append(menuBuilerGab+"\t\t\t<li><a href=\""+createMenuUrl(menuMap, cnncMenuList)+"\" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
	    	    		}
	    	    		prevMenuLev = currMenuLev;
	    	    		// 마지막 메뉴일경우
	    	    		if(idx==menuList.size()-1){
	    	    			if(currMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"</li>\n");
	    	    			} else if(currMenuLev.equals("2")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t</div>\n");
	    	    				menuBuilder.append(menuBuilerGab+"</li>\n");
	    	    			}
	    	    		}
	    	    	}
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
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/header.jsp"));
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
    	
	}
	
	/**
	 *  왼쪽메뉴생성
	 *
	 * @param  sysId 시스템 아이디
	 * @param  menuList 메뉴 리스트
	 * @param  cnncMenuList 연결메뉴 리스트
	 * 
	 */
	//public synchronized static void createWebLeft(String sysId, List menuList, List cnncMenuList) throws IOException{
	public static void createWebLeft(String sysId, List menuList, List cnncMenuList) throws IOException{
		// 왼쪽메뉴
		File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/left.jsp"));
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
	    			String menuBuilerGab = "\t\t\t\t\t\t\t\t\t\t";
	    			StringBuilder menuBuilder = new StringBuilder();
	    			
	    			String prevMenuLev = "0";
	    			String currMenuLev = "0";
	    			String nextMenuLev = "0";
	    			int imgIdx = 1;
	    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
	    	    		Map menuMap = (Map)menuList.get(idx);
	    	    		String menuTarget = "";
	    	    		// 새창여부
	    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
	    	    		if(newWinAt.equals("Y")){
	    	    			menuTarget = " target=\"_blank\" ";
	    	    		}
	    	    		if(idx<menuList.size()-1)
	    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
	    	    		else
	    	    			nextMenuLev = "0";
	    	    		currMenuLev = (String)menuMap.get("menuLevel");
	    	    		// 1레벨
	    	    		if(currMenuLev.equals("1")){
	    	    			if(!prevMenuLev.equals("0")){
	    	    				if(prevMenuLev.equals("2")){
	    	    					menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
	    	    					menuBuilder.append("</c:if>\n");
	    	    				} else if(prevMenuLev.equals("3")){
	    	    					menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
	    	    					menuBuilder.append("</c:if>\n");
	    	    				} else {
	    	    					menuBuilder.append("</c:if>\n");
	    	    				}
	    	    			}
	    	    			String menuUrl1Lev = createMenuUrl(menuMap, cnncMenuList);
	    	    			//if(nextMenuLev.equals("2"))
	    	    			//	menuUrl1Lev = "#";
	    	    			String currClass = "";
	    	    			if(imgIdx == 1){
	    	    				currClass = " class=\"side_mn1\" ";
	    	    				imgIdx++;
	    	    			}
	    	    			menuBuilder.append("<c:if test=\"${baseMenuId eq "+menuMap.get("menuId")+"}\">\n");
	    	    			menuBuilder.append(menuBuilerGab+"<h1 "+currClass+">"+menuMap.get("menuNm")+"</h1>\n");
	    	    			
	    	    		// 2레벨
	    	    		} else if(currMenuLev.equals("2")){
	    	    			// 전메뉴가 1레벨
	    	    			if(prevMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"\t<nav class=\"sideNavi\">\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t<ul>\n");
	    	    			// 전메뉴가 3레벨
	    	    			} else if(prevMenuLev.equals("3")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t<li>\n");
	    	    			// 전메뉴가 2레벨
	    	    			} else {
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
	    	    			}
	    	    			menuBuilder.append(menuBuilerGab+"\t\t\t<li><a href=\""+createMenuUrl(menuMap, cnncMenuList)+"\" "+menuTarget+">"+menuMap.get("menuNm")+"</a>");
	    	    		// 3레벨
	    	    		} else {
	    	    			// 전메뉴가 2레벨
	    	    			if(prevMenuLev.equals("2")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t<ul>\n");
	    	    			} 
	    	    			menuBuilder.append(menuBuilerGab+"\t\t\t\t\t<li><a href=\""+createMenuUrl(menuMap, cnncMenuList)+"\" "+menuTarget+">"+menuMap.get("menuNm")+"</a></li>");
	    	    		}
	    	    		prevMenuLev = currMenuLev;
	    	    		// 마지막 메뉴일경우
	    	    		if(idx==menuList.size()-1){
	    	    			// 마지막 메뉴가 1레벨
	    	    			if(currMenuLev.equals("1")){
	    	    				menuBuilder.append("</c:if>\n");
	    	    			// 마지막 메뉴가 2레벨
	    	    			} else if(currMenuLev.equals("2")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
    	    					menuBuilder.append("</c:if>\n");
    	    				// 마지막 메뉴가 3레벨
	    	    			} else {
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
    	    					menuBuilder.append("</c:if>\n");
	    	    			}
	    	    		}
	    	    	}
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
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/left.jsp"));
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
    	
	}
	
	/**
	 *  헤더생성(템플릿별)
	 *
	 * @param  sysId 시스템 아이디
	 * @param  menuList 메뉴 리스트
	 * @param  tmplatMenuId 템플릿 메뉴 아이디
	 * @param  cnncMenuList 연결메뉴 리스트
	 * 
	 */
	//public synchronized static void createWebHeaderTmplat(String sysId, List menuList, String tmplatMenuId, List cnncMenuList) throws IOException{
	public static void createWebHeaderTmplat(String sysId, List menuList, String tmplatMenuId, List cnncMenuList) throws IOException{
		// 헤더소스
		File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/header.jsp"));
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
	    			
	    			// tmplatMenuId 00003
	    			if(tmplatMenuId.equals("00003")){
	    				// 메뉴생성
		    			String menuBuilerGab = "\t\t\t\t\t\t";
		    			StringBuilder menuBuilder = new StringBuilder();
		    			
		    			String prevMenuLev = "0";
		    			String currMenuLev = "0";
		    			String nextMenuLev = "0";
		    			
		    			int lev1MenuCnt = 1;
		    			
		    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
		    	    		Map menuMap = (Map)menuList.get(idx);
		    	    		String menuTarget = "";
		    	    		// 새창여부
		    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
		    	    		if(newWinAt.equals("Y")){
		    	    			menuTarget = " target=\"_blank\" ";
		    	    		}
		    	    		if(idx<menuList.size()-1)
		    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
		    	    		else
		    	    			nextMenuLev = "0";
		    	    		currMenuLev = (String)menuMap.get("menuLevel");
		    	    		
		    	    		String menuUrl = createMenuUrl(menuMap, cnncMenuList);
		    	    		String menuId = String.valueOf(menuMap.get("menuId"));
		    	    		String menuFnc = "";
		    	    		
		    	    		if ("#check".equals(menuUrl)) {
		    	    			menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
							}
		    	    		
		    	    		if(currMenuLev.equals("1")){
		    	    			if(!prevMenuLev.equals("0")){
		    	    				if(!prevMenuLev.equals("1")){
		    	    					if(prevMenuLev.equals("2"))
		    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
		    	    					else if(prevMenuLev.equals("3"))
		    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    				}
		    	    				menuBuilder.append(menuBuilerGab+"\t</div>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</li>\n");
		    	    			}
		    	    			
		    	    			if (idx == 0) {
									menuBuilder.append(menuBuilerGab+"\t<li class=\"firstmn\" data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+"><span>"+menuMap.get("menuNm")+"</span></a>\n");
		    	    			} else {
									menuBuilder.append(menuBuilerGab+"\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+"><span>"+menuMap.get("menuNm")+"</span></a>\n");	    	
		    	    			}
		    	    			
		    	    			menuBuilder.append(menuBuilerGab+"\t<div class=\"box_gnb_1 bg0"+lev1MenuCnt+"\" style=\"visibility: visible;\">\n");
		    	    			menuBuilder.append(menuBuilerGab+"\t<h2>"+menuMap.get("menuNm")+"</h2>\n");
		    	    			lev1MenuCnt++;
		    	    		} else if(currMenuLev.equals("2")){
		    	    			if(prevMenuLev.equals("1")){
		    	    				if(idx == 1)
		    	    					menuBuilder.append(menuBuilerGab+"\t\t<ul class=\"ul_gnb_2 firstGnb clearfix\">\n");
		    	    				else
		    	    					menuBuilder.append(menuBuilerGab+"\t\t<ul class=\"ul_gnb_2 clearfix\">\n");
		    	    			}else if(prevMenuLev.equals("3")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
		    	    			}
		    	    			
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t<li class=\"row\" data-id=\""+menuId+"\"><a href=\""+menuUrl+"\"  "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
		    	    		} else if(currMenuLev.equals("3")){
		    	    			if(prevMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t<ul class=\"ul_gnb_3\">\n");
		    	    			}
		    	    			
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
		    	    		}
		    	    		prevMenuLev = currMenuLev;
		    	    		// 마지막 메뉴일경우
		    	    		if(idx==menuList.size()-1){
		    	    			if(currMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			} else if(currMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			}else if(currMenuLev.equals("3")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");	    	    				
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			}
		    	    		}
		    	    	}
		    			builder.append(menuBuilder);
	    			}else if(tmplatMenuId.equals("00146")){
	    				// 메뉴생성
		    			String menuBuilerGab = "\t\t\t\t\t\t";
		    			StringBuilder menuBuilder = new StringBuilder();
		    			
		    			String prevMenuLev = "0";
		    			String currMenuLev = "0";
		    			String nextMenuLev = "0";
		    			menuBuilder.append(menuBuilerGab+"<nav id=\"slidemenu\">\n");
		    			menuBuilder.append(menuBuilerGab+"\t<ul id=\"leftmenu\">\n");
		    			int numIndex = 1;
		    			boolean menuNaviCheck1 = false;
		    			boolean menuNaviCheck2 = false;
		    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
		    	    		Map menuMap = (Map)menuList.get(idx);
		    	    		String menuTarget = "";
		    	    		// 새창여부
		    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
		    	    		if(newWinAt.equals("Y")){
		    	    			menuTarget = " target=\"_blank\" ";
		    	    		}
		    	    		if(idx<menuList.size()-1)
		    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
		    	    		else
		    	    			nextMenuLev = "0";
		    	    		currMenuLev = (String)menuMap.get("menuLevel");
		    	    		
		    	    		String menuUrl = createMenuUrl(menuMap, cnncMenuList);
		    	    		String menuId = String.valueOf(menuMap.get("menuId"));
		    	    		String menuFnc = "";
		    	    		
		    	    		if ("#check".equals(menuUrl)) {
		    	    			menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
							}		    	    		
		    	    		
		    	    		if(currMenuLev.equals("1")){
		    	    			if(!prevMenuLev.equals("0")){
		    	    				if(!prevMenuLev.equals("1")){
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    				}
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    				menuNaviCheck1 = false;
		    	    			}
								menuBuilder.append(menuBuilerGab+"\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+" id='leftNavi"+numIndex+"'>"+menuMap.get("menuNm")+"</a>\n");
								menuNaviCheck1 = true;
		    	    		}
		    	    		else if(currMenuLev.equals("2")){
		    	    			if(prevMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t<div class=\"hiddenBox\">\n");
		    	    				menuBuilder.append(menuBuilerGab+"<div class='hiddenBg' style='margin-left: -110px;'>\n");
		    	    				menuBuilder.append(menuBuilerGab+"<ul id='leftSubm"+numIndex+"' style='display: none;'>\n");
		    	    				menuNaviCheck2 = true;
		    	    			}else{
		    	    				menuNaviCheck2 = false;
		    	    			}
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
		    	    		}else{
		    	    			menuNaviCheck1 = false;
		    	    			menuNaviCheck2 = false;
		    	    		}
		    	    		prevMenuLev = currMenuLev;
		    	    		// 마지막 메뉴일경우
		    	    		if(idx==menuList.size()-1){
		    	    			if(currMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			} else if(currMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			} else if(currMenuLev.equals("3")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
			    	    			menuBuilder.append(menuBuilerGab+"\t\t</div>\n");
			    	    			menuBuilder.append(menuBuilerGab+"\t</li>\n");
			    	    		} 
		    	    		}
		    	    		
		    	    		if(menuNaviCheck1 && menuNaviCheck2){
		    	    			numIndex ++;
		    	    		}
		    	    	}
		    			
		    			menuBuilder.append(menuBuilerGab+"<li id='magic-line' style='display: none;'></li>\n");
		    			menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    			menuBuilder.append(menuBuilerGab+"</nav>\n");
		    			builder.append(menuBuilder);
		    			
	    			}else {
	    				// 메뉴생성
		    			String menuBuilerGab = "\t\t\t\t\t\t";
		    			StringBuilder menuBuilder = new StringBuilder();
		    			
		    			String prevMenuLev = "0";
		    			String currMenuLev = "0";
		    			String nextMenuLev = "0";
		    			
		    			menuBuilder.append(menuBuilerGab+"<nav id=\"webNavi\">\n");
		    			menuBuilder.append(menuBuilerGab+"\t<ul id=\"gnb\">\n");
		    			
		    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
		    	    		Map menuMap = (Map)menuList.get(idx);
		    	    		String menuTarget = "";
		    	    		// 새창여부
		    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
		    	    		if(newWinAt.equals("Y")){
		    	    			menuTarget = " target=\"_blank\" ";
		    	    		}
		    	    		if(idx<menuList.size()-1)
		    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
		    	    		else
		    	    			nextMenuLev = "0";
		    	    		currMenuLev = (String)menuMap.get("menuLevel");
		    	    		
		    	    		String menuUrl = createMenuUrl(menuMap, cnncMenuList);
		    	    		String menuId = String.valueOf(menuMap.get("menuId"));
		    	    		String menuFnc = "";
		    	    		
		    	    		if ("#check".equals(menuUrl)) {
		    	    			menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
							}		    	    		
		    	    		
		    	    		if(currMenuLev.equals("1")){
		    	    			if(!prevMenuLev.equals("0")){
		    	    				if(!prevMenuLev.equals("1")){
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    				}
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			}
		    	    			
								menuBuilder.append(menuBuilerGab+"\t<li class=\"mNavi\" data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
		    	    		}
		    	    		else if(currMenuLev.equals("2")){
		    	    			if(prevMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t<ul class=\"box\">\n");
		    	    			}
		    	    			
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");
		    	    		}
		    	    		prevMenuLev = currMenuLev;
		    	    		// 마지막 메뉴일경우
		    	    		if(idx==menuList.size()-1){
		    	    			if(currMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			} else if(currMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t</li>\n");
		    	    			} else if(currMenuLev.equals("3")){
			    	    			menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
			    	    			menuBuilder.append(menuBuilerGab+"\t</li>\n");
			    	    		} 
		    	    		}
		    	    	}
		    			menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
//		    			menuBuilder.append(menuBuilerGab+"\t</ul>\n");
		    			menuBuilder.append(menuBuilerGab+"</nav>\n");
		    			builder.append(menuBuilder);
	    			}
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
	    	
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/header.jsp"));
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
    	
	}
	
	/**
	 *  왼쪽메뉴생성(템플릿별)
	 *
	 * @param  sysId 시스템 아이디
	 * @param  menuList 메뉴 리스트
	 * @param  tmplatMenuId 템플릿 메뉴 아이디
	 * @param  cnncMenuList 연결메뉴 리스트
	 * 
	 */
	//public synchronized static void createWebLeftTmplat(String sysId, List menuList, String tmplatMenuId, List cnncMenuList) throws IOException{
	public static void createWebLeftTmplat(String sysId, List menuList, String tmplatMenuId, List cnncMenuList) throws IOException{
		// 왼쪽메뉴
		File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/left.jsp"));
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
	    			// tmplatMenuId 00003
	    			if(tmplatMenuId.equals("00003")){
	    				// 메뉴생성
		    			String menuBuilerGab = "\t\t\t\t\t\t\t\t\t\t";
		    			StringBuilder menuBuilder = new StringBuilder();
		    			
		    			String prevMenuLev = "0";
		    			String currMenuLev = "0";
		    			String nextMenuLev = "0";
		    			int imgIdx = 1;
		    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
		    	    		Map menuMap = (Map)menuList.get(idx);
		    	    		String menuTarget = "";
		    	    		// 새창여부
		    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
		    	    		if(newWinAt.equals("Y")){
		    	    			menuTarget = " target=\"_blank\" ";
		    	    		}
		    	    		if(idx<menuList.size()-1)
		    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
		    	    		else
		    	    			nextMenuLev = "0";
		    	    		currMenuLev = (String)menuMap.get("menuLevel");
		    	    		
		    	    		String menuUrl = "";
		    	    		String menuId = String.valueOf(menuMap.get("menuId"));
		    	    		String menuFnc = "";
		    	    		
		    	    		if(!currMenuLev.equals("1")){
		    	    			menuUrl = createMenuUrl(menuMap, cnncMenuList);
		    	    			
		    	    			if ("#check".equals(menuUrl)) {
		    	    				menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
		    	    			}
		    	    		}
		    	    		
		    	    		// 1레벨
		    	    		if(currMenuLev.equals("1")){
		    	    			if(!prevMenuLev.equals("0")){
		    	    				if(prevMenuLev.equals("2")){
		    	    					menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
		    	    					menuBuilder.append("</c:if>\n");
		    	    				} else if(prevMenuLev.equals("3")){
		    	    					menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
		    	    					menuBuilder.append("</c:if>\n");
		    	    				} else {
		    	    					menuBuilder.append("</c:if>\n");
		    	    				}
		    	    			}
		    	    			String menuUrl1Lev = createMenuUrl(menuMap, cnncMenuList);
		    	    			//if(nextMenuLev.equals("2"))
		    	    			//	menuUrl1Lev = "#";
		    	    			menuBuilder.append("<c:if test=\"${baseMenuId eq "+menuMap.get("menuId")+"}\">\n");
		    	    			menuBuilder.append(menuBuilerGab+"<div class=\"subtitle\"><span>"+menuMap.get("menuNm")+"</span></div>\n");
		    	    			
		    	    		// 2레벨
		    	    		} else if(currMenuLev.equals("2")){
		    	    			// 전메뉴가 1레벨
		    	    			if(prevMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t<nav class=\"sideNavi\">\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t<ul>\n");
		    	    			// 전메뉴가 3레벨
		    	    			} else if(prevMenuLev.equals("3")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    			// 전메뉴가 2레벨
		    	    			} else {
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    			}
		    	    			menuBuilder.append(menuBuilerGab+"\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>");
		    	    		// 3레벨
		    	    		} else {
		    	    			// 전메뉴가 2레벨
		    	    			if(prevMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t<ul>\n");
		    	    			} 
		    	    			menuBuilder.append(menuBuilerGab+"\t\t\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a></li>");
		    	    		}
		    	    		prevMenuLev = currMenuLev;
		    	    		// 마지막 메뉴일경우
		    	    		if(idx==menuList.size()-1){
		    	    			// 마지막 메뉴가 1레벨
		    	    			if(currMenuLev.equals("1")){
		    	    				menuBuilder.append("</c:if>\n");
		    	    			// 마지막 메뉴가 2레벨
		    	    			} else if(currMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
	    	    					menuBuilder.append("</c:if>\n");
	    	    				// 마지막 메뉴가 3레벨
		    	    			} else {
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
	    	    					menuBuilder.append("</c:if>\n");
		    	    			}
		    	    		}
		    	    	}
		    			builder.append(menuBuilder);
	    			} else {
	    				// 메뉴생성
		    			String menuBuilerGab = "\t\t\t\t\t\t\t\t\t\t";
		    			StringBuilder menuBuilder = new StringBuilder();
		    			
		    			String prevMenuLev = "0";
		    			String currMenuLev = "0";
		    			String nextMenuLev = "0";
		    			int imgIdx = 1;
		    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
		    	    		Map menuMap = (Map)menuList.get(idx);
		    	    		String menuTarget = "";
		    	    		// 새창여부
		    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
		    	    		if(newWinAt.equals("Y")){
		    	    			menuTarget = " target=\"_blank\" ";
		    	    		}
		    	    		if(idx<menuList.size()-1)
		    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
		    	    		else
		    	    			nextMenuLev = "0";
		    	    		currMenuLev = (String)menuMap.get("menuLevel");
		    	    		
		    	    		String menuUrl = "";
		    	    		String menuId = String.valueOf(menuMap.get("menuId"));
		    	    		String menuFnc = "";
		    	    		
		    	    		if(!currMenuLev.equals("1")){
		    	    			menuUrl = createMenuUrl(menuMap, cnncMenuList);
		    	    			
		    	    			if ("#check".equals(menuUrl)) {
		    	    				menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
		    	    			}
		    	    		}		    	    		
		    	    		
		    	    		// 1레벨
		    	    		if(currMenuLev.equals("1")){
		    	    			if(!prevMenuLev.equals("0")){
		    	    				if(prevMenuLev.equals("2")){
		    	    					menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
		    	    					menuBuilder.append("</c:if>\n");
		    	    				} else if(prevMenuLev.equals("3")){
		    	    					menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
		    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
		    	    					menuBuilder.append("</c:if>\n");
		    	    				} else {
		    	    					menuBuilder.append("</c:if>\n");
		    	    				}
		    	    			}
		    	    			String menuUrl1Lev = createMenuUrl(menuMap, cnncMenuList);
		    	    			//if(nextMenuLev.equals("2"))
		    	    			//	menuUrl1Lev = "#";
		    	    			menuBuilder.append("<c:if test=\"${baseMenuId eq "+menuMap.get("menuId")+"}\">\n");
		    	    			menuBuilder.append(menuBuilerGab+"<h1>"+menuMap.get("menuNm")+"</h1>\n");
		    	    			
		    	    		// 2레벨
		    	    		} else if(currMenuLev.equals("2")){
		    	    			// 전메뉴가 1레벨
		    	    			if(prevMenuLev.equals("1")){
		    	    				menuBuilder.append(menuBuilerGab+"\t<nav class=\"sideNavi\">\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t<ul>\n");
		    	    			// 전메뉴가 3레벨
		    	    			} else if(prevMenuLev.equals("3")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    			// 전메뉴가 2레벨
		    	    			} else {
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    			}
		    	    			menuBuilder.append(menuBuilerGab+"\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>");
		    	    		// 3레벨
		    	    		} else {
		    	    			// 전메뉴가 2레벨
		    	    			if(prevMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t<ul>\n");
		    	    			} 
		    	    			menuBuilder.append(menuBuilerGab+"\t\t\t\t\t<li data-id=\""+menuId+"\"><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a></li>");
		    	    		}
		    	    		prevMenuLev = currMenuLev;
		    	    		// 마지막 메뉴일경우
		    	    		if(idx==menuList.size()-1){
		    	    			// 마지막 메뉴가 1레벨
		    	    			if(currMenuLev.equals("1")){
		    	    				menuBuilder.append("</c:if>\n");
		    	    			// 마지막 메뉴가 2레벨
		    	    			} else if(currMenuLev.equals("2")){
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
	    	    					menuBuilder.append("</c:if>\n");
	    	    				// 마지막 메뉴가 3레벨
		    	    			} else {
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</ul>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</li>\n");
		    	    				menuBuilder.append(menuBuilerGab+"\t\t</ul>\n");
	    	    					menuBuilder.append(menuBuilerGab+"\t</nav>\n");
	    	    					menuBuilder.append("</c:if>\n");
		    	    			}
		    	    		}
		    	    	}
		    			builder.append(menuBuilder);
	    			}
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
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/left.jsp"));
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
    	
	}
	
	/**
	 *  탭 메뉴 생성
	 *
	 * @param  sysId 시스템 아이디
	 * @param  tabList 탭 리스트
	 * @param  cnncMenuList 연결메뉴 리스트
	 * 
	 */
	//public synchronized static void createWebTab(String sysId, List tabList, List cnncMenuList) throws IOException{
	public static void createWebTab(String sysId, List tabList, List cnncMenuList) throws IOException{
			
			// 왼쪽메뉴
			File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/tab.jsp"));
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
					if(rStr.indexOf("<!--START-->") > -1) {
						createTag = true;
						builder.append(rStr+"\n");
						
							// 메뉴생성
							String menuBuilerGab = "\t\t\t\t\t\t\t\t\t\t";
							StringBuilder menuBuilder = new StringBuilder();
							
							// 이전 메뉴 : 상위메뉴 아이디
							String preUpperId = "";
							// 현재 메뉴 : 상위 메뉴 아이디
							String currUpperId = "";
							// 다음 메뉴 : 상위 메뉴 아이디
							String nextUpperId = "";
							
							// 탭 메뉴 아이디 리스트 모음
							String tabIdArr = "";
							for ( int ta = 0 ; tabList!=null&&ta<tabList.size() ; ta++ ) {
									Map tabMap = (Map) tabList.get(ta);
									tabIdArr += tabMap.get("menuId") + ":";
							}
							
							// 메뉴 리스트 호출
							for( int idx=0 ; tabList!=null&&idx<tabList.size() ; idx++ ){
								 Map menuMap = (Map) tabList.get(idx);
								 
								 // 현재 메뉴 : 상위 메뉴 아이디
								 currUpperId =  menuMap.get("upperMenuId").toString();
								  
								 // 다음 메뉴 : 상위 메뉴 아이디
								 if( idx < tabList.size() -1 ) {
									 nextUpperId = ((Map)tabList.get(idx+1)).get("upperMenuId").toString();
									
								 } else {
									nextUpperId = "";
								 }
								 
								 // 이전 메뉴 : 상위메뉴 아이디
								 if( idx != 0 ) {
									 preUpperId = ((Map)tabList.get(idx-1)).get("upperMenuId").toString();
									 
								 } else {
									 preUpperId = "";
								 }
								 
								 /** 태그 생성 시작 */ 
								 
								 // 메뉴 URL
								 String menuUrl = createMenuUrl(menuMap, cnncMenuList);
								 
								 // 메뉴 아이디
								 String menuId = String.valueOf(menuMap.get("menuId"));
								 String menuFnc = "";
									
								 // 새창여부
								 String menuTarget = "";
								 String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
								 if(newWinAt.equals("Y")){
								 	 menuTarget = " target=\"_blank\" ";
										
								 } else {
								 	menuTarget = "";
								 }
									
								 // 메뉴 접근 권한 체크
								 if ("#check".equals(menuUrl)) {
								  	  menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
								 }
								 
								 /** 상위 탭 메뉴 생성  */
								 // 현재 상위 메뉴 아이디가 탭 메뉴가 아닐 때
								 if ( tabIdArr.indexOf( currUpperId+":" ) == -1) {
									 
									 // 이전 메뉴의 상위  메뉴와 현재 메뉴의 상위 메뉴와 다를 떄
									 if ( !preUpperId.equals(currUpperId) ) {
										  menuBuilder.append("<!-- "+menuMap.get("upperMenuId")+" UPPER TAB START-->\n");
										  menuBuilder.append("<c:if test=\"${tabBaseId eq "+menuMap.get("upperMenuId")+"}\">\n");
										  menuBuilder.append(menuBuilerGab+"<ul class=\"tab_st\">\n");	
									 }
									 menuBuilder.append(menuBuilerGab+"\t\t<li data-id=\""+menuMap.get("upperMenuId")+"\" <c:if test=\"${currMenuId eq "+menuMap.get("menuId")+" || tabUpperId eq "+menuMap.get("menuId")+"}\">class='on'</c:if> >\n");
								     menuBuilder.append(menuBuilerGab+"\t\t\t<a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a></li>\n");
									  
									  // 다음 메뉴 상위 메뉴와 현재 메뉴의 상위 메뉴와 다를 때
									  if ( !nextUpperId.equals(currUpperId) ) {
										    menuBuilder.append(menuBuilerGab+"</ul>\n");
											menuBuilder.append("</c:if>\n");
											menuBuilder.append("<!-- "+menuMap.get("upperMenuId")+" UPPER TAB END-->\n");
											menuBuilder.append(menuBuilerGab+"\n");
									  }
									  
							     /** 상위 탭 메뉴 생성 종료  */ 
								 } else {
									 
									 /** 하위 탭 메뉴 생성 */
									 if ( !preUpperId.equals(currUpperId) ) {
										  menuBuilder.append("<!-- "+preUpperId+" UNDER TAB START-->\n");
										  menuBuilder.append("<c:if test=\"${tabUpperId eq "+menuMap.get("upperMenuId")+"}\">\n");
									 	  menuBuilder.append(menuBuilerGab+"<ul class=\"tab_st2 mgt30\">\n");
									 }
									 menuBuilder.append(menuBuilerGab+"\t\t<li data-id=\""+preUpperId+"\" <c:if test=\"${currMenuId eq "+menuMap.get("menuId")+"}\">class='on'</c:if> >\n");
									 menuBuilder.append(menuBuilerGab+"\t\t\t<a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a></li>\n");
									 
									  // 다음 메뉴 상위 메뉴와 현재 메뉴의 상위 메뉴와 다를 때
									  if ( !nextUpperId.equals(currUpperId) ) {
										   menuBuilder.append(menuBuilerGab+"</ul>\n");
										   menuBuilder.append("</c:if>\n");
										   menuBuilder.append("<!-- "+menuMap.get("upperMenuId")+" UNDER TAB END-->\n");
										   menuBuilder.append(menuBuilerGab+"\n");
									  }
									 /** 하위 탭 메뉴 생성  종료*/
								 }
							}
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
				File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/tab.jsp"));
				output=new FileOutputStream(nFile,false);
				swriter=new OutputStreamWriter(output,"UTF-8");
				writer = new BufferedWriter(swriter);
				writer.write(builder.toString());
				
			} catch ( FileNotFoundException | NullPointerException e) {
				CommonLog.debug(e, e.getClass(), "createWebTab");
			} finally {
				if(in!=null) in.close();
				if(sreader!=null) sreader.close();
				if(input!=null) input.close();
				if(writer!=null) writer.close();
				if(swriter!=null) swriter.close();
				if(output!=null) output.close();
			}
			
		}
		
		/**
		 * 연결 메뉴 정보 설정
		 *
		 * @param  cncMenuId 연결 메뉴 아이디
		 * @param  cnncMenuList 연결 메뉴 리스트
		 * @return menuInfo ( 연결메뉴 정보 )
		 * 
		 */
		//public synchronized static Map findCnncMenuInfo(List cnncMenuList, Object cncMenuId) {
		public static Map findCnncMenuInfo(List cnncMenuList, Object cncMenuId) {
			
			if(cnncMenuList == null || cncMenuId == null){
				return null;
			}
			
			for(int idx=0; idx<cnncMenuList.size(); idx++){
				Map menuInfo = (Map)cnncMenuList.get(idx);
				if(cncMenuId.equals(menuInfo.get("menuId"))){
					return menuInfo;
				}
			}
			
		 return null;
		}
	
	/**
	 * 메뉴 URL 생성
	 * @param menuInfo 해당 메뉴 정보
	 * @param cnncMenuList 연결 메뉴 리스트
	 * @return returnUrl
	 */
	//public synchronized static String createMenuUrl(Map menuInfo, List cnncMenuList) {
	public static String createMenuUrl(Map menuInfo, List cnncMenuList) {
		
		String returnUrl ="";
		
		if(menuInfo == null){
			return returnUrl;
		}
		
		// 연결메뉴가 있는경우
		Object cnnMenuId = menuInfo.get("cnncMenuId");
		if(cnnMenuId!=null && !cnnMenuId.equals("")){
			Map cnncMenuInfo = findCnncMenuInfo(cnncMenuList, cnnMenuId);
			if(cnncMenuInfo!=null){
				String currUrl = null;
				
				if (cnncMenuInfo.get("conectAuthor") != null) {
					String menuConectAuthor = (String) cnncMenuInfo.get("conectAuthor");
					
					if (!menuConectAuthor.equals("common=0") || !menuConectAuthor.contains("common=0")) {
						currUrl = "AuthorCheck";
					} else {
						currUrl = cnncMenuInfo.get("menuUrl")==null?"":""+cnncMenuInfo.get("menuUrl");
					}
				} else {
					currUrl = cnncMenuInfo.get("menuUrl")==null?"":""+cnncMenuInfo.get("menuUrl");
				}
				
				if(currUrl == null || currUrl.equals("null")){
					returnUrl = "";
				} else if ("AuthorCheck".equals(currUrl)) {
					returnUrl = "#check";
				} else {
					
					returnUrl = (String)cnncMenuInfo.get("menuUrl")+"?mi="+cnncMenuInfo.get("menuId");
					
					if(cnncMenuInfo.get("menuTy").equals("SUB")){
						returnUrl +="&cntntsId="+CommonUtil.nvl(cnncMenuInfo.get("cntntsId"));
					} else if(cnncMenuInfo.get("menuTy").equals("BBS")){
						returnUrl +="&bbsId="+CommonUtil.nvl(cnncMenuInfo.get("cntntsId"));
					} else if (cnncMenuInfo.get("menuTy").equals("CLUBHMPG")){
						returnUrl +="&clubHmpgId="+CommonUtil.nvl(cnncMenuInfo.get("cntntsId"));
					}else if (cnncMenuInfo.get("menuTy").equals("LINK")){
						returnUrl = (String)cnncMenuInfo.get("menuUrl");
					}
				}
			}
		} else {
			String currUrl = menuInfo.get("menuUrl")==null?"":""+menuInfo.get("menuUrl");
			
			if (menuInfo.get("conectAuthor") != null) {
				String menuConectAuthor = (String) menuInfo.get("conectAuthor");
				
				if (!menuConectAuthor.equals("common=0") || !menuConectAuthor.contains("common=0")) {
					currUrl = "AuthorCheck";
				} else {
					currUrl = menuInfo.get("menuUrl")==null?"":""+menuInfo.get("menuUrl");
				}
			} else {
				currUrl = menuInfo.get("menuUrl")==null?"":""+menuInfo.get("menuUrl");
			}			
			
			if(currUrl == null || currUrl.equals("null")){
				returnUrl = "";
			} else if ("AuthorCheck".equals(currUrl)) {
				returnUrl = "#check";
			} else {
				returnUrl = currUrl+"?mi="+menuInfo.get("menuId");
				if(menuInfo.get("menuTy").equals("SUB")){
					returnUrl +="&cntntsId="+CommonUtil.nvl(menuInfo.get("cntntsId"));
				} else if(menuInfo.get("menuTy").equals("BBS")){
					returnUrl +="&bbsId="+CommonUtil.nvl(menuInfo.get("cntntsId"));
				}else if (menuInfo.get("menuTy").equals("CLUBHMPG")){
					returnUrl +="&clubHmpgId="+CommonUtil.nvl(menuInfo.get("cntntsId"));
				}else if (menuInfo.get("menuTy").equals("LINK")){
					returnUrl = currUrl;
				}
			}
		}
		
		return returnUrl;
	}
	
	
	//public synchronized static void createMobileHeader(String sysId, List menuList, String tmplatId, List cnncMenuList) throws IOException{
	public static void createMobileHeader(String sysId, List menuList, String tmplatId, List cnncMenuList) throws IOException{
		// 헤더소스
		File fFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/header.jsp"));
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
	    	String rStr = null;
	    	String menuTarget = null;
			String prevMenuLev = null;
			String currMenuLev = null;
			String nextMenuLev = null;
			String menuId = null;
			String menuUrl1Lev = null;
			String menuBuilerGab = "\t\t\t\t\t\t";
			StringBuilder menuBuilder = null;
			Map menuMap = null;
			
	    	boolean createTag = false;
	    	while((rStr =in.readLine())!=null){
	    		// 모바일 메뉴 생성시작
    			if(rStr.indexOf("<!--M_START-->") > -1){
    			createTag = true;
    			builder.append(rStr+"\n");
    			
    				// 메뉴생성
	    			menuBuilder = new StringBuilder();
	    			prevMenuLev = "0";
	    			currMenuLev = "0";
	    			nextMenuLev = "0";
	    			
	    			int lev1MenuCnt = 1;
	    			menuBuilder.append(menuBuilerGab+"\t<ul>\n");
	    			
	    			for(int idx=0;menuList!=null&&idx<menuList.size();idx++){
	    				
	    	    		menuMap = (Map)menuList.get(idx);
	    	    		
	    	    		menuTarget = "";
	    	    		// 새창여부
	    	    		String newWinAt = AddonUtil.nvlEmpty(""+menuMap.get("newWinAt"));
	    	    		if(newWinAt.equals("Y")){
	    	    			menuTarget = " target=\"_blank\" ";
	    	    		}
	    	    		if(idx<menuList.size()-1)
	    	    			nextMenuLev = (String)((Map)menuList.get(idx+1)).get("menuLevel");
	    	    		else
	    	    			nextMenuLev = "0";
	    	    		currMenuLev = (String)menuMap.get("menuLevel");
	    	    		
	    	    		String menuUrl = createMenuUrl(menuMap, cnncMenuList);
	    	    		menuId = String.valueOf(menuMap.get("menuId"));
	    	    		String menuFnc = "";
	    	    		if ("#check".equals(menuUrl) && !(menuMap.get("menuTy").equals("MENU"))) {
	    	    			menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
						}
	    	    		
	    	    		if(currMenuLev.equals("1")){
	    	    			if(!prevMenuLev.equals("0")){
	    	    				if(!prevMenuLev.equals("1")){
	    	    					if(prevMenuLev.equals("2")){
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    					} else if(prevMenuLev.equals("3")){
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    					} else if(prevMenuLev.equals("4")){
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    					}
	    	    					
	    	    				}
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</li>\n");
	    	    			}
	    	    			menuUrl1Lev = createMenuUrl(menuMap, menuList);
	    	    			if ("#check".equals(menuUrl1Lev) && !(menuMap.get("menuTy").equals("MENU"))) {
		    	    			menuFnc = "onclick=\"menuAccessCheck('" + menuId + "', '" + sysId + "')\"";
							}
							//menuBuilder.append(menuBuilerGab+"\t\t<li><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+" class=\"dep\">"+menuMap.get("menuNm")+"</a>\n");
	    	    			// 프로그램의 경우 교직원일 경우 메뉴 다르게 가져감
	    	    			menuId = String.valueOf(menuMap.get("menuId"));	    	    			
	    	    			menuBuilder.append(menuBuilerGab+"\t<li><a class=\"dep\" href=\""+menuUrl1Lev+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a>\n");	    	    				
	    	    		
	    	    			lev1MenuCnt++;
	    	    		} else if(currMenuLev.equals("2")){
	    	    			if(prevMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t<ul>\n");
	    	    			}else if(prevMenuLev.equals("3")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    			}else if(prevMenuLev.equals("4")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    	    			}
	    	    			
    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t<li><a href=\""+menuUrl+"\"  "+menuFnc+" "+menuTarget+" class=\"dep2\">"+menuMap.get("menuNm")+"</a>\n");
	    	    		} else if(currMenuLev.equals("3")){
	    	    			if(prevMenuLev.equals("2")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t<ul>\n");
	    	    			}else if(prevMenuLev.equals("4")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    						menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    			}
    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t\t<li><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+" class=\"dep3\">"+menuMap.get("menuNm")+"</a>\n");
	    	    		} else if (currMenuLev.equals("4")){
	    	    			if(prevMenuLev.equals("3")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t<ul>\n");
	    	    			}
	    	    			
    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t\t<li><a href=\""+menuUrl+"\" "+menuFnc+" "+menuTarget+">"+menuMap.get("menuNm")+"</a></li>\n");
	    	    		}
	    	    		
	    	    		
	    	    		prevMenuLev = currMenuLev;
	    	    		// 마지막 메뉴일경우
	    	    		if(idx==menuList.size()-1){
	    	    			if(currMenuLev.equals("1")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</li>\n");
	    	    			} else if(currMenuLev.equals("2")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</li>\n");
	    	    			}else if(currMenuLev.equals("3")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</li>\n");
	    	    			}
	    	    			else if(currMenuLev.equals("4")){
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t\t</li>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t\t</ul>\n");
	    	    				menuBuilder.append(menuBuilerGab+"\t\t</li>\n");
	    	    			}
	    	    		}
	    	    	}
	    			
	    			menuBuilder.append(menuBuilerGab+"\t</ul>\n");
	    			builder.append(menuBuilder);
    			}    		
    			// 모바일 메뉴 생성종료
        		else if(rStr.indexOf("<!--M_END-->") > -1){
    				createTag = false;
        			builder.append(rStr+"\n");
        		}
        		else{
        			if(!createTag)
        				builder.append(rStr+"\n");
        		}
    		}
	    	
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+"/webapp/la/"+sysId+"/header.jsp"));
	    	output=new FileOutputStream(nFile,false);
	    	swriter=new OutputStreamWriter(output,"UTF-8");
	    	writer = new BufferedWriter(swriter);
	    	writer.write(builder.toString());
	    	
		} catch (FileNotFoundException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} catch (NullPointerException e) {
			log.debug(" CommonBuilderClass [createWebHeader] "+e.getClass().getName()+" : "+e.getMessage());
		} finally {
			if(in!=null) in.close();
			if(sreader!=null) sreader.close();
			if(input!=null) input.close();
			if(writer!=null) writer.close();
			if(swriter!=null) swriter.close();
			if(output!=null) output.close();
		}
    	
	}
	
	
}

	
