package egovframework.nfu.co.sm.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFHyperlink;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("smMainSchedulSchService")
public class SmMainSchedulSchServiceImpl implements SmMainSchedulSchService{

	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
    /**
	 * 일정관리 홈페이지 목록 리스트
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
     * @throws SQLException 
     * @throws IOException 
	 */
	public String mainSchedulInfo(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		List deptList = null;
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String year = CommonUtil.getYear();
		Map clasMap = new HashMap<>();
		String infoTy =AddonUtil.nvlEmpty(""+commonMap.get("infoTy"));
		commonMap.put("year", year);
		try{
			commonMap.put("sysId", sysID);
			
			String sysId = AddonUtil.nvlEmpty(""+commonMap.get("sysId"));
			String weeks = AddonUtil.nvlEmpty(""+commonMap.get("weeks"));
			String clasGradeCode = AddonUtil.nvlEmpty(""+commonMap.get("clasGradeCode"));
			String clasNm = AddonUtil.nvlEmpty(""+commonMap.get("clasNm"));
			String clasCode="";
			
			
			if(!sysId.equals("") && !clasGradeCode.equals("") && !clasNm.equals("") && !weeks.equals("")){
					clasMap = commonService.selectMap("sch_sm_schdul.selectAllClasCode", commonMap.getMap());
					clasCode = AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
					commonMap.put("clasCode", clasCode);
					Map schdulInfo = commonService.selectMap("sch_sm_schdul.selectMainSchdul", commonMap.getMap());
					model.addAttribute("schdulInfo",schdulInfo);
			}
			if(!sysId.equals("") &&  !clasGradeCode.equals("")){
				commonMap.put("clasNm", "");
				List clasNmList = commonService.selectList("sch_sm_schdul.selectClasNm", commonMap.getMap());
				model.addAttribute("clasNmList",clasNmList);
			}
			if(!clasNm.equals("")){
				commonMap.put("clasNm", clasNm);
			}
			
			if(userInfo != null){
//				if(CommonAuth.hasHomeAdminAuth(userInfo,sysID)){
					deptList = commonService.selectList("sch_sm_schdul.selectClasAllList", commonMap.getMap());
//				}else{
//					commonMap.put("mberId", userInfo.get("mberId"));
//					deptList = commonService.selectList("sch_sm_schdul.selectTcherClasCode", commonMap.getMap());
					
//				}
			}
		} catch (IOException e) {
			log.debug(" mainSchedul[mainSchedul] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" mainSchedul[mainSchedul] SQLException : " + e.getMessage());
		}
					
		model.addAttribute("deptList",deptList);
		model.addAttribute("sysMap", commonMap.getMap());
		if(infoTy.equals("update")){
			model.addAttribute("content", "nfu/sch/co/sm/mainSchdulUpdate.jsp");
		}else{
		model.addAttribute("content", "nfu/sch/co/sm/mainSchdulInfo.jsp");
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
     * @throws SQLException 
     * @throws IOException 
	 */
	public String mainSchedulAllInsert(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		List deptList = null;
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String year = CommonUtil.getYear();
		Map clasMap = new HashMap<>();
		
		commonMap.put("year", year);
		try{
			commonMap.put("sysId", sysID);
			
			String sysId = AddonUtil.nvlEmpty(""+commonMap.get("sysId"));
			String weeks = AddonUtil.nvlEmpty(""+commonMap.get("weeks"));
			String clasGradeCode = AddonUtil.nvlEmpty(""+commonMap.get("clasGradeCode"));
			String clasNm = AddonUtil.nvlEmpty(""+commonMap.get("clasNm"));
			String clasCode="";
			
			if(!sysId.equals("") && !clasGradeCode.equals("") && !clasNm.equals("") && !weeks.equals("")){
					clasMap = commonService.selectMap("sch_sm_schdul.selectAllClasCode", commonMap.getMap());
					clasCode = AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
					commonMap.put("clasCode", clasCode);
					Map schdulInfo = commonService.selectMap("sch_sm_schdul.selectMainSchdul", commonMap.getMap());
					model.addAttribute("schdulInfo",schdulInfo);
			}
			if(!sysId.equals("") &&  !clasGradeCode.equals("")){
				commonMap.put("clasNm", "");
				List clasNmList = commonService.selectList("sch_sm_schdul.selectClasNm", commonMap.getMap());
				model.addAttribute("clasNmList",clasNmList);
			}
			if(!clasNm.equals("")){
				commonMap.put("clasNm", clasNm);
			}
			
			if(userInfo != null){
//				if(CommonAuth.hasHomeAdminAuth(userInfo,sysID)){
					deptList = commonService.selectList("sch_sm_schdul.selectClasAllList", commonMap.getMap());
//				}else{
//					commonMap.put("mberId", userInfo.get("mberId"));
//					deptList = commonService.selectList("sch_sm_schdul.selectTcherClasCode", commonMap.getMap());
					
//				}
			}
		} catch (IOException e) {
			log.debug(" mainSchedul[mainSchedul] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" mainSchedul[mainSchedul] SQLException : " + e.getMessage());
		}
					
		model.addAttribute("deptList",deptList);
		model.addAttribute("sysMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/co/sm/schdulAllInsert.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
     * @throws SQLException 
     * @throws IOException 
	 */
	public String mainSchedulPopupCall(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		commonMap.put("sysId", sysID);
		Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
		model.addAttribute("sysInfo", sysInfo);
		model.addAttribute("sysMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/co/sm/schdulPopupCall.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	public void updateSchdulPopupCall(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
			PrintWriter out = null;
			HashMap<String, String> retMap = new HashMap<String, String>();
			retMap.put("resultAt", "N");
			commonMap.put("sysId", sysID);
	        response.setCharacterEncoding("utf-8");
	        out = response.getWriter();
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			try{
		             commonService.updateQuery("sch_sm_schdul.updateSchdulPopupCall", commonMap.getMap());
		             
		             retMap.put("resultAt", "Y");
			}catch (IOException e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] IOException : " + e.getMessage());
			}catch (Exception e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] Exception : " + e.getMessage());
			}finally {
				
				 Gson gson = new Gson();
		            String json = gson.toJson(retMap);
		            out.print(json);
		            out.flush();
		            out.close();
			}
			
	}
	
	public String mainSchedul(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		List deptList = null;
		Map clasMap = new HashMap<>();
		String insertAuth = "N";
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String clasCode="";
		try{
			commonMap.put("sysId", sysID);
			deptList = commonService.selectList("sch_sm_schdul.selectClasCodeList", commonMap.getMap());
			
			String sysId = AddonUtil.nvlEmpty(""+commonMap.get("sysId"));
			String weeks = AddonUtil.nvlEmpty(""+commonMap.get("weeks"));
			String clasGradeCode = AddonUtil.nvlEmpty(""+commonMap.get("clasGradeCode"),AddonUtil.nvlEmpty(""+commonMap.get("schdulClasGradeCode")));
			String clasNm = AddonUtil.nvlEmpty(""+commonMap.get("clasNm"),AddonUtil.nvlEmpty(""+commonMap.get("schdulClasNm")));
			
			if(!sysId.equals("") && !clasGradeCode.equals("") && !clasNm.equals("")){
				commonMap.put("clasGradeCode",clasGradeCode);
				commonMap.put("clasNm",clasNm);
				if(!weeks.equals("")){
					clasMap = commonService.selectMap("sch_sm_schdul.selectClasCode", commonMap.getMap());
					clasCode = AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
					commonMap.put("clasCode", clasCode);
					Map schdulInfo = commonService.selectMap("sch_sm_schdul.selectMainSchdul", commonMap.getMap());
					model.addAttribute("schdulInfo",schdulInfo);
				}else{
					clasMap = commonService.selectMap("sch_sm_schdul.selectClasCode", commonMap.getMap());
					clasCode = AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
					commonMap.put("clasCode", clasCode);
					Map schdulInfo = commonService.selectMap("sch_sm_schdul.schdulExistClasInfo", commonMap.getMap());
					commonMap.put("weeks", AddonUtil.nvlEmpty(""+schdulInfo.get("weeks")));
					model.addAttribute("schdulInfo",schdulInfo);
				}
			}
			
			if(!sysId.equals("") &&  !clasGradeCode.equals("")){
				commonMap.put("clasNm", "");
				List clasNmList = commonService.selectList("sch_sm_schdul.selectClasCode", commonMap.getMap());
				model.addAttribute("clasNmList",clasNmList);
			}
			if(!clasNm.equals("")){
				commonMap.put("clasNm", clasNm);
			}
			
			if(!sysId.equals("") &&  !clasCode.equals("")){
				List weekList = commonService.selectList("sch_sm_schdul.selectWeeks", commonMap.getMap());
				model.addAttribute("weekList",weekList);
			}
			
			if(userInfo != null){
				String mberTy = AddonUtil.nvlEmpty(""+userInfo.get("mberTy"));
				String year = CommonUtil.getYear();
				if(mberTy.equals("8")){
					userInfo.put("clasYear", year);
					List clasAuthor = commonService.selectList("sch_cl_clas.selectclasAuthor", userInfo);
					if(clasAuthor.size()>0){
						insertAuth = "Y";
						
					}
				}
			}
			
				
		} catch (IOException e) {
			log.debug(" mainSchedul[mainSchedul] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" mainSchedul[mainSchedul] SQLException : " + e.getMessage());
		}
		model.addAttribute("insertAuth",insertAuth);
		model.addAttribute("deptList",deptList);
		model.addAttribute("sysMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/co/sm/mainSchdul.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	public void mainSchedulDelete(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
			PrintWriter out = null;
			HashMap<String, String> retMap = new HashMap<String, String>();
			retMap.put("resultAt", "N");
			commonMap.put("sysId", sysID);
	        response.setCharacterEncoding("utf-8");
	        out = response.getWriter();
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			 int schedulCnt = 0;
			try{ 
				if (userInfo == null){
					retMap.put("resultAt", "N");
					return;
				}else{
					String schdulManageSn = AddonUtil.nvlEmpty(""+commonMap.get("schdulManageSn"));
					if(schdulManageSn.equals("")){
						retMap.put("resultAt", "N");
						return;
					}else{
					String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
					 commonMap.put("histTy", "D");
		             commonMap.put("histGroupSeq",histGroupSeq);
		             commonMap.put("histUserId", ""+userInfo.get("mberId"));
		             commonMap.put("histUserNm", ""+userInfo.get("mberNm"));
		             commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
		             commonService.updateQuery("sch_sm_schdul.insertMainSchdulHist", commonMap.getMap());
		             
		             commonService.deleteQuery("sch_sm_schdul.deleteMainSchdul", commonMap.getMap());
		             
		             
		             retMap.put("resultAt", "Y");
					}
				}
			}catch (IOException e) {
				CommonLog.debug(e, this.getClass(), "downloadHmHistFile");
			}catch (Exception e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] Exception : " + e.getMessage());
			}finally {
				
				 Gson gson = new Gson();
		            String json = gson.toJson(retMap);
		            out.print(json);
		            out.flush();
		            out.close();
			}
			
	}
	
	public void selectMainClasNm(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
			
			commonMap.put("resultAt", "N");
			commonMap.put("sysId", sysID);
	        response.setCharacterEncoding("utf-8");
	        PrintWriter out = null;
	        out = response.getWriter();
			try{ 
				
				String page =AddonUtil.nvlEmpty(""+commonMap.get("insert"));
				if(page.equals("Y")){
					commonMap.put("srchGradeCode",commonMap.get("clasGradeCode"));
					List clasNmList = commonService.selectList("sch_sm_schdul.selectClasNm", commonMap.getMap());
		            commonMap.put("clasNmList", clasNmList);
				}else{
					List clasNmList = commonService.selectList("sch_sm_schdul.selectClasCode", commonMap.getMap());
		            commonMap.put("clasNmList", clasNmList);	
				}
				
	            commonMap.put("resultAt", "Y");
			}catch (IOException e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] IOException : " + e.getMessage());
			}catch (Exception e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] Exception : " + e.getMessage());
			}finally {
				response.setCharacterEncoding("utf-8");
				Gson gson = new Gson();
				out = response.getWriter();
				String result = gson.toJson(commonMap.getMap()); 
				out.print(result);
				if ( out != null ) {
		             out.flush();
				     out.close();
				}
			}	
	}
	
	
	
	public void selectMainWeeks(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws IOException, SQLException {
			
			commonMap.put("resultAt", "N");
			commonMap.put("sysId", sysID);
	        response.setCharacterEncoding("utf-8");
	        PrintWriter out = null;
	        out = response.getWriter();
			try{ 
	            Map clasMap = commonService.selectMap("sch_sm_schdul.selectClasCode", commonMap.getMap());
	            String clasCode= AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
	            commonMap.put("clasCode", clasCode);
	            List weeksList = commonService.selectList("sch_sm_schdul.selectWeeks", commonMap.getMap());
	            commonMap.put("weeksList", weeksList);
	            commonMap.put("resultAt", "Y");
			}catch (IOException e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] IOException : " + e.getMessage());
			}catch (Exception e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] Exception : " + e.getMessage());
			}finally {
				response.setCharacterEncoding("utf-8");
				Gson gson = new Gson();
				out = response.getWriter();
				String result = gson.toJson(commonMap.getMap()); 
				out.print(result);
				if ( out != null ) {
		             out.flush();
				     out.close();
				}
			}	
			
	}
	
	public void selectMainMaxWeeks(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws IOException, SQLException {
			
			commonMap.put("resultAt", "N");
			commonMap.put("sysId", sysID);
	        response.setCharacterEncoding("utf-8");
	        PrintWriter out = null;
	        out = response.getWriter();
			try{ 
	            Map clasMap = commonService.selectMap("sch_sm_schdul.selectAllClasCode", commonMap.getMap());
	            String clasCode= AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
	            commonMap.put("clasCode", clasCode);
	            int maxWeek =  (int) commonService.selectObject("sch_sm_schdul.selectMaxWeek", commonMap.getMap());
	            commonMap.put("maxWeek", maxWeek);
	            commonMap.put("resultAt", "Y");
			}catch (IOException e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] IOException : " + e.getMessage());
			}catch (Exception e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] Exception : " + e.getMessage());
			}finally {
				response.setCharacterEncoding("utf-8");
				Gson gson = new Gson();
				out = response.getWriter();
				String result = gson.toJson(commonMap.getMap()); 
				out.print(result);
				if ( out != null ) {
		             out.flush();
				     out.close();
				}
			}	
			
	}
	
	
	
	public void mainSchedulInsert(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws IOException, SQLException {
			PrintWriter out = null;
			HashMap<String, String> retMap = new HashMap<String, String>();
			retMap.put("resultAt", "N");
			commonMap.put("sysId", sysID);
	        response.setCharacterEncoding("utf-8");
	        out = response.getWriter();
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map clasMap = new HashMap<>();
			int schedulCnt = 0;
			String clasAll = AddonUtil.nvlEmpty(""+commonMap.get("clasAll"));
			 String sysId = AddonUtil.nvlEmpty(""+commonMap.get("sysId"));
	         String weeks = AddonUtil.nvlEmpty(""+commonMap.get("weeks"));
			 String clasGradeCode = AddonUtil.nvlEmpty(""+commonMap.get("clasGradeCode"));
			 String clasNm = AddonUtil.nvlEmpty(""+commonMap.get("clasNm"));
			 String clasCode="";
			 Object schdulManageSn = 0;
			try{ 
				if (userInfo == null){
					retMap.put("resultAt", "N");
					return;
				}else{
					if(clasAll.equals("N")){
					 
			        
					 
					 if(!sysId.equals("") && !clasGradeCode.equals("") && !clasNm.equals("") && !weeks.equals("")){
							clasMap = commonService.selectMap("sch_sm_schdul.selectAllClasCode", commonMap.getMap());
							clasCode = AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
							commonMap.put("clasCode", clasCode);
							schedulCnt = (int)commonService.selectObject("sch_sm_schdul.selectSchedulCnt", commonMap.getMap());
							 
							 if(schedulCnt>0){
						    	 commonService.updateQuery("sch_sm_schdul.updateMainSchdul", commonMap.getMap());
						     }else{
					             commonMap.put("regId", ""+userInfo.get("mberId"));
					             commonMap.put("regNm", ""+userInfo.get("mberNm"));
					             commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
					             schdulManageSn = commonService.selectObject("sch_sm_schdul.selectMainSeq", commonMap.getMap());
					             commonMap.put("schdulManageSn", schdulManageSn);
					             
					             commonService.insertQuery("sch_sm_schdul.insertMainSchdul", commonMap.getMap());
						     }
						     retMap.put("schdulManageSn", ""+schdulManageSn);
				             retMap.put("resultAt", "Y");
					}
					}else{
						 
						 if(!sysId.equals("") && !clasGradeCode.equals("")){
							 List clasCodeList = commonService.selectList("sch_sm_schdul.selectClasCodeAll", commonMap.getMap());
							 Map clasCodeMap = new HashMap<>();
							 commonMap.put("clasCode", clasCode);
							 commonMap.put("regId", ""+userInfo.get("mberId"));
				             commonMap.put("regNm", ""+userInfo.get("mberNm"));
				             commonMap.put("regIp", CommonUtil.getPublicIpByUser(request));
				             String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
							 commonMap.put("histTy", "I");
					         commonMap.put("histGroupSeq",histGroupSeq);
					         commonMap.put("histUserId", ""+userInfo.get("mberId"));
					         commonMap.put("histUserNm", ""+userInfo.get("mberNm"));
					         commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
					         
							 for(int i=0; i<clasCodeList.size(); i++){
								 clasCodeMap = (Map) clasCodeList.get(i);
								 commonMap.put("clasCode", clasCodeMap.get("clasCode"));
								 int maxWeeks = (int) commonService.selectObject("sch_sm_schdul.selectMaxWeek", commonMap.getMap());
								 maxWeeks++;
								 commonMap.put("weeks", maxWeeks);
					             schdulManageSn = commonService.selectObject("sch_sm_schdul.selectMainSeq", commonMap.getMap());
					             commonMap.put("schdulManageSn", schdulManageSn);
					             commonService.insertQuery("sch_sm_schdul.insertMainSchdul", commonMap.getMap());
					             commonService.updateQuery("sch_sm_schdul.insertMainSchdulHist", commonMap.getMap());
							 }
							 
				             retMap.put("resultAt", "Y");
						 }else{
							 retMap.put("resultAt", "N");
						 }
					}
					 
				    
				}
			}catch (IOException e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] IOException : " + e.getMessage());
			}catch (Exception e) {
				log.debug(" mainSchedulInsert[mainSchedulInsert] Exception : " + e.getMessage());
			}finally {
				try{
					if(clasAll.equals("N")){
					String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
					if(schedulCnt >0){
						commonMap.put("histTy","U");
					}else{
						commonMap.put("histTy", "I");
					}
		             commonMap.put("histGroupSeq",histGroupSeq);
		             commonMap.put("histUserId", ""+userInfo.get("mberId"));
		             commonMap.put("histUserNm", ""+userInfo.get("mberNm"));
		             commonMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
		             commonService.updateQuery("sch_sm_schdul.insertMainSchdulHist", commonMap.getMap());
					}
				}catch (IOException e) {
					log.debug(" mainSchedulInsert[mainSchedulInsert] IOException :-finally " + e.getMessage());
				}catch (Exception e) {
					log.debug(" mainSchedulInsert[mainSchedulInsert] Exception :-finally " + e.getMessage());
				}
				 Gson gson = new Gson();
		            String json = gson.toJson(retMap);
		            out.print(json);
		            out.flush();
		            out.close();
			}
			
	}
     
	
	/**
	 * 일괄등록 양식 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
	 * @throws SQLException 
	 * @throws IOException 
	 */
	public void schduldwldFile(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws IOException, SQLException {

		/*
		 * 파일경로 : filePath 파일이름 : fileName
		 */
		String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath") + "/co/sm/schdulInfo.xlsx"), "");		
		String fileName = Objects.toString("schdulInfo.xlsx", "");
		File file = new File(filePath);
		
			//데이터가 없을때
			if (!"".equals(filePath)) {
				String mimetype = "application/octet-stream";

				response.setContentType(mimetype);

				OutputStream out = null;
				FileInputStream fis = null;

				try {

					setDisposition(fileName, request, response);
					out = response.getOutputStream();
					fis = new FileInputStream(filePath);
					FileCopyUtils.copy(fis, out);

				} catch (IOException e) {
					CommonLog.debug(e, this.getClass(), "downloadHmHistFile");
				} finally {

					if (fis != null) {
						try {
							fis.close();
							out.flush();
						} catch (IOException e) {
							log.error(e.getMessage());
						}
					}

				}

			} else {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}
		}
	
	/**
	 * 브라우저 세팅
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException {

		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("IE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();

			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);

				if (c > '~') {
					sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();

		} else {
			throw new IOException("Not supported browser");
		}

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
	
	
	/**
	 * 일괄 등록
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	
	public void mainSchdulinsertAllForm(HttpServletRequest request, String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
				int ret = 0;
				Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
				Map clasMap = new HashMap<>();
				int schedulCnt = 0;
				commonMap.put("sysId", sysID);
				Object schdulManageSn = 0;
				String sysId = AddonUtil.nvlEmpty(""+commonMap.get("sysId"));
				String weeks = AddonUtil.nvlEmpty(""+commonMap.get("weeks"));
				String clasGradeCode = AddonUtil.nvlEmpty(""+commonMap.get("clasGradeCode"));
				String clasNm = AddonUtil.nvlEmpty(""+commonMap.get("clasNm"));
				String clasCode="";
				List clasCodeList = null;
				String clasAll = AddonUtil.nvlEmpty(""+commonMap.get("clasAll"));
				 Map clasCodeMap = new HashMap<>();
				 
				 
				if(!sysId.equals("") && !clasGradeCode.equals("") && !clasNm.equals("") && !weeks.equals("") && clasAll.equals("N")){
					 clasMap = commonService.selectMap("sch_sm_schdul.selectAllClasCode", commonMap.getMap());
					 clasCode = AddonUtil.nvlEmpty(""+clasMap.get("clasCode"));
				}
				if(clasAll.equals("Y")){
					 if(!sysId.equals("") && !clasGradeCode.equals("")){
						clasCodeList = commonService.selectList("sch_sm_schdul.selectClasCodeAll", commonMap.getMap());
					 }
				}
				if(clasCode.equals("") && clasAll.equals("N")){
					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					return;
				}
				//파일 업로드
				if ( commonMap.get("fileName") == null ) {
					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					return;

				} else {

					String fileName = (String) commonMap.get("fileName");
					String filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);

					if ( !filesExt.equals("xlsx") ) {
 						CommonUtil.alertException(response, "올바른 양식이 아닙니다.\n일괄등록양식을 확인해주세요.");
 						return;

 					} else {
 						// 파일 업로드
 						String fileExtFolder = "sm";// 파일 확장 폴더
 						commonMap.put("fileExtFolder", fileExtFolder);
 						commonMap.put("fileSavePath", "common");

 						MultipartRequest multipartReq = (MultipartRequest) request;
 						List<Map<String, Object>> fileList = null;
 						fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
 						
 						// 첨부파일업로드
 						String fileId = "";
 						// 파일 정보 DB 입력
 						if (fileList.size() > 0) {

 							//파일 아이디 조회
 							fileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
 							commonMap.put("fileId", fileId);

 							//팝업 첨부파일 아이디 설정
 							commonMap.put("pssrpWinAditCol2", fileId);

 							//파일 그룹 정보 입력
 							commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());

 							// 파일 디테일 테이블 입력
 							for (int i = 0; i < fileList.size(); i++) {
 								
 								commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));

 								// 파일 PATH 세팅
 								String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
 								commonMap.put("fileStreCours", fileStreCours); 

 								commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
 							}
 							
 							Map fileMap = (Map)fileList.get(0);
 							String filePath = (String)fileMap.get("fileStreCours");
 							
 							//경로 필터링
 							filePath = WebFilterUtil.getFilePathFilter(filePath);
 							
 							//엑셀 파일 읽기
 							List<Map<String,String>> xlsxList = xlsxToList(response, filePath);
 							
 							Map xlsxMap = new HashMap(); 
 						
 							
 							if ( xlsxList.size() > 0 ) {
 									xlsxMap = (Map)xlsxList.get(0);
									xlsxMap.put("sysId",sysID);
									xlsxMap.put("beginDt",commonMap.get("beginDt"));
									xlsxMap.put("endDt",commonMap.get("endDt"));
 									xlsxMap.put("regId", ""+userInfo.get("mberId"));
 									xlsxMap.put("regNm", ""+userInfo.get("mberNm"));
 									xlsxMap.put("regIp", CommonUtil.getPublicIpByUser(request));
 									xlsxMap.put("histTy", "I");
 									xlsxMap.put("histUserId", ""+userInfo.get("mberId"));
 									xlsxMap.put("histUserNm", ""+userInfo.get("mberNm"));
 						            xlsxMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
 								if(clasAll.equals("Y")){
 								if(clasCodeList.size()>0){
 									for(int i =0; i < clasCodeList.size(); i++){
 										clasCodeMap = (Map) clasCodeList.get(i);
 										xlsxMap.put("clasCode", clasCodeMap.get("clasCode"));
 										 schdulManageSn = commonService.selectObject("sch_sm_schdul.selectMainSeq", commonMap.getMap());
 										 xlsxMap.put("schdulManageSn", schdulManageSn);
 										 int maxWeeks = (int) commonService.selectObject("sch_sm_schdul.selectMaxWeek", xlsxMap);
 										 maxWeeks++;
 										xlsxMap.put("weeks",maxWeeks);
 	 						            ret += commonService.insertQuery("sch_sm_schdul.insertMainSchdul", xlsxMap);
 	 						          
 	 						            String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
 	 						          xlsxMap.put("histGroupSeq",histGroupSeq);
 	 						          commonService.updateQuery("sch_sm_schdul.insertMainSchdulHist", xlsxMap);
 									}
 								}
 									
 								}else{
 									xlsxMap.put("weeks",weeks);
 									xlsxMap.put("clasCode", clasCode);
 						            schdulManageSn = commonService.selectObject("sch_sm_schdul.selectMainSeq", commonMap.getMap());
 						            xlsxMap.put("schdulManageSn", schdulManageSn);
 						            ret += commonService.insertQuery("sch_sm_schdul.insertMainSchdul", xlsxMap);
 									
 									String histGroupSeq = (String) commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
 									xlsxMap.put("histGroupSeq",histGroupSeq);
 						             commonService.updateQuery("sch_sm_schdul.insertMainSchdulHist", xlsxMap);
 									
 									
 									
 								}
 							} else {
 								ret = 0;
 							}
 						} else {
 							CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
 							return;
 						}
 					}
				}

				//결과값 설정
				if ( ret != 0 ) {
					commonMap.put("resultAt", "Y");

				} else {
					commonMap.put("resultAt", "N");
				}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertHistAllForm] " + e.getClass().getName() + " " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[insertHistAllForm] " + e.getClass().getName() + " " + e.getMessage());
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());

		try {

			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertHistAllForm] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}

	/**
	 * XLSX 파일을 분석
	 * @param filePath
	 * @return
	 */
	public List xlsxToList(HttpServletResponse response, String filePath) {
		List xlsxList = new ArrayList();
		Map listMap = new HashMap();
		
		FileInputStream fis = null;
		XSSFWorkbook workbook = null;
		
		try {
			//엑셀파일 호출 
			fis=new FileInputStream(filePath);
			workbook = new XSSFWorkbook(fis);
			
			int rowindex= 0;
			int columnindex= 0;
			String classCount = "0"; 
			String valueTy = "";

			//시트 수 (첫번째에만 존재하므로 0)
			//만약 각 시트를 읽기위해서는 FOR문을 한번더 돌려준다
			XSSFSheet sheet=workbook.getSheetAt(0);

			//행의 수
			int rows= sheet.getLastRowNum();
			for( rowindex = 1; rowindex <= rows; rowindex++ ) {
				int rowCount = rowindex % 4;
				if(rowCount == 1){
					classCount = ""+(Integer.parseInt(classCount)+1);
					if(Integer.parseInt(classCount) < 10){
						classCount = "0"+classCount;
					}
					valueTy ="Schdul"; 
				}else if(rowCount == 2){
					valueTy ="Info";
				}else if(rowCount == 3){
					valueTy ="LinkTitle";
				}else if(rowCount == 0){
					valueTy ="Link";
				}
				
				//행을읽는다
				XSSFRow row = sheet.getRow(rowindex);
				if ( row == null ) {
					break;
					
					
				} else {
					
					//셀의 수
					int cells=row.getLastCellNum();
					System.out.println("celrowlsasdadada"+rows);
					for( columnindex=2; columnindex < cells; columnindex++ ){
						//셀값을 읽는다
						XSSFCell cell = row.getCell(columnindex);
						String value = "";
						if ( cell == null ) {
							value = "";

						} else {

							//타입별로 내용 읽기
							switch (cell.getCellType()){
							case FORMULA:
								value=cell.getCellFormula();
								break;
							case NUMERIC:
								value=cell.getNumericCellValue()+"";
								break;
							case STRING:
								value=cell.getStringCellValue()+"";
								break;
							case BLANK:
								value=cell.getBooleanCellValue()+"";
								break;
							case ERROR:
								value=cell.getErrorCellValue()+""; 
								break;
							}

						}

						//식단일
						if ( columnindex == 2 ) {
							
							if (value.equals("") || value.equals("false")) {
								break;

							} else {
								value = value.trim();
								listMap.put("mon"+valueTy+classCount, value);
								value = "";
							}
							//식단 내용
						}  else if ( columnindex == 3) {
						
							if (value.equals("") || value.equals("false")) {
								break;

							} else {
								value = value.trim();
								listMap.put("tues"+valueTy+classCount, value);
								value = "";
							}

						} else if ( columnindex == 4 ){
							
							if (value.equals("") || value.equals("false")) {
								break;
							} else {
								value = value.trim();
								listMap.put("wed"+valueTy+classCount, value);
								value = "";
							}
		
						}else if ( columnindex == 5 ){
								if (value.equals("") || value.equals("false")) {
									break;
						} else {
							value = value.trim();
							listMap.put("thur"+valueTy+classCount, value);
							value = "";
								
								}
						}else if ( columnindex == 6 ){
							if (value.equals("") || value.equals("false")) {
								break;
							} else {
								value = value.trim();
								listMap.put("fri"+valueTy+classCount, value);
								value = "";
							}
						}else {
							break;
						}
					}
				}
			}
			//리스트에 엑셀 파일 값 설정
			if ( !listMap.isEmpty() ) {
				xlsxList.add(listMap);
				listMap = new HashMap();
			} else {
				return xlsxList;
			} 

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[xlsxToList] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			try {
		        if (workbook != null) workbook.close();
		    } catch (IOException e) {
		    	log.debug(this.getClass().getName() + "[xlsxToList] " + e.getClass().getName() + " " + e.getMessage());
		    }

		    try {
		        if (fis != null) fis.close();
		    } catch (IOException e) {
		    	log.debug(this.getClass().getName() + "[xlsxToList] " + e.getClass().getName() + " " + e.getMessage());
		    }
		}

		return xlsxList;
	}
    
	
	/**
	 * 일괄등록 양식 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public void dwldSchdulForm(CommonMap paramMap, String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws FileNotFoundException {

		/*
		 * 파일경로 : filePath 파일이름 : fileName
		 */

		String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath") + "/co/sm/schdulView.xlsx"), "");		
		commonMap.put("sysId",sysID);
		String fileName = Objects.toString("schdulView.xlsx", "");
		File file = new File(filePath);
		List<Map<String,String>> histList = null;
		Map schdulInfo = new HashMap<>();
		try {
			schdulInfo = commonService.selectMap("sch_sm_schdul.selectMainSchdulDown", commonMap.getMap());
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "downloadHmHistFile");
		}
		//연혁 데이터 존재할때
		if(schdulInfo!=null){
			OutputStream outputStream = null;
			
			if (filePath == null || filePath.contains("..")) {
		        throw new SecurityException("Invalid file path");
		    }
			
			try (
			    FileInputStream fileIn = new FileInputStream(filePath);
			    XSSFWorkbook workbook = new XSSFWorkbook(fileIn)
			) {
				
				// 워크시트 생성
				XSSFSheet sheet = workbook.getSheetAt(0);
				 XSSFHyperlink hLink = null;
				// 행 생성
				XSSFRow row;
				// 셀 생성
				XSSFCell cell;
				// 스타일
				sheet.addMergedRegion(new CellRangeAddress(1,4,0,0));
				sheet.addMergedRegion(new CellRangeAddress(5,8,0,0));
				sheet.addMergedRegion(new CellRangeAddress(9,12,0,0));
				sheet.addMergedRegion(new CellRangeAddress(13,16,0,0));
				sheet.addMergedRegion(new CellRangeAddress(17,20,0,0));
				sheet.addMergedRegion(new CellRangeAddress(21,24,0,0));
				sheet.addMergedRegion(new CellRangeAddress(25,28,0,0));
				sheet.addMergedRegion(new CellRangeAddress(29,32,0,0));
				sheet.addMergedRegion(new CellRangeAddress(33,36,0,0));
				sheet.addMergedRegion(new CellRangeAddress(37,40,0,0));
				sheet.addMergedRegion(new CellRangeAddress(41,44,0,0));
				sheet.addMergedRegion(new CellRangeAddress(45,48,0,0));
				sheet.addMergedRegion(new CellRangeAddress(49,52,0,0));
				sheet.addMergedRegion(new CellRangeAddress(53,56,0,0));
				sheet.addMergedRegion(new CellRangeAddress(57,60,0,0));
				CellStyle cellStyle0 = workbook.createCellStyle();
				cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
				cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
				Font font0 = workbook.createFont(); // 글꼴
				font0.setFontName("맑은고딕");
				cellStyle0.setFont(font0);
				cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
				cellStyle0.setBorderLeft(BorderStyle.THIN);
				cellStyle0.setBorderRight(BorderStyle.THIN);
				cellStyle0.setBorderBottom(BorderStyle.THIN);
				cellStyle0.setWrapText(true);
				int rowindex= 0;
				int columnindex= 0;
				String classCount = "0"; 
				String valueTy = "";
				String clas = "";
				String ckIndex ="0";
				int cnt = 0;
				for (int j=1; j<=15; j++){
					ckIndex = ""+(Integer.parseInt(ckIndex)+1);
					if(j < 10){
						ckIndex = "0"+ckIndex;
					}
					String ck = AddonUtil.nvlEmpty(""+schdulInfo.get("monSchdul"+ckIndex));
					if(!ck.equals("")){
						cnt++;
					}else{
						break;
					}
				}
				cnt = cnt*4;
				for(int i=0; i < cnt; i++){
					rowindex++;
					row = sheet.createRow(i+1);//다음 열을 만들어서
					
					int rowCount = rowindex % 4;
					if(rowCount == 1){
						classCount = ""+(Integer.parseInt(classCount)+1);
						clas = classCount+"교시";
						if(Integer.parseInt(classCount) < 10){
							classCount = "0"+classCount;
						}
						valueTy ="Schdul"; 
					}else if(rowCount == 2){
						valueTy ="Info";
					}else if(rowCount == 3){
						valueTy ="LinkTitle";
					}else if(rowCount == 0){
						valueTy ="Link";
					}
					cell = row.createCell(0);
					cell.setCellValue(clas);
					cell.setCellStyle(cellStyle0);
					
					
					cell = row.createCell(1);// 열의 첫번쨰 칸을 넣고
					String value1 = AddonUtil.nvlEmpty(""+schdulInfo.get("mon"+valueTy+classCount));
					cell.setCellValue(value1);
					cell.setCellStyle(cellStyle0);
					

					cell = row.createCell(2);
					String value2 = AddonUtil.nvlEmpty(""+schdulInfo.get("tues"+valueTy+classCount));
						cell.setCellValue(value2);
					cell.setCellStyle(cellStyle0);


					cell = row.createCell(3);// 열의 첫번쨰 칸을 넣고
					String value3 = AddonUtil.nvlEmpty(""+schdulInfo.get("wed"+valueTy+classCount));
					cell.setCellValue(value3);
					cell.setCellStyle(cellStyle0);
					
					cell = row.createCell(4);// 열의 첫번쨰 칸을 넣고
					String value4 = AddonUtil.nvlEmpty(""+schdulInfo.get("thur"+valueTy+classCount));
					cell.setCellValue(value4);
					cell.setCellStyle(cellStyle0);
					
					cell = row.createCell(5);// 열의 첫번쨰 칸을 넣고
					String value5 =AddonUtil.nvlEmpty(""+schdulInfo.get("fri"+valueTy+classCount));
					cell.setCellValue(value5);
					cell.setCellStyle(cellStyle0);
				}

				try {
					String header = request.getHeader("User-Agent");
					String web = "MSIE";

					if (header.contains("Chrome"))
						web = "Chrome";
					else if (header.contains("Opera"))
						web = "Opera";
					else if (header.contains("Firefox"))
						web = "Firefox";

					String docName = fileName;
					response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(docName, "UTF-8").replaceAll("\\+", "%20") + ";");

					if (web.contains("Firefox")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					} else if (web.contains("Opera")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					} else if (header.contains("Chrome")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					}

					String mimetype = "application/vnd.ms-excel";

					response.setContentType(mimetype);

					outputStream = response.getOutputStream();

					workbook.write(outputStream);

					outputStream.flush();
					outputStream.close();
				} catch (IOException e) {
					CommonLog.debug(e, this.getClass(), "dwldSchdulForm");
				}

			} catch (IOException e) {
				CommonLog.debug(e, this.getClass(), "dwldSchdulForm");
			} catch (Exception e) {
				CommonLog.debug(e, this.getClass(), "dwldSchdulForm");
			}
		
		}else{
			CommonUtil.alertException(response, "데이터가 없습니다.");
			return;
		}
	}
    

}