package egovframework.nfu.co.sv.service;

import java.io.FileNotFoundException;
import java.text.ParseException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface SvSchedulViewSchService {

	public String schdulCalendarView(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void selectSvList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public void selectWidgSvList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

	public String schdulDetailView(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String schdulInsertPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void insertSchdulInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws ParseException;

	public String schdulUpdatePage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void updateSchdulInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void deleteSchdulInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void schdulCrawling(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public void newSchdulCrawling(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public String schdulCrawling(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public String excelUploadPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void samepleExcelDownload(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap)throws FileNotFoundException;

	public void insertCalendarUpload(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

}
