package egovframework.nfu.ad.cv.service;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface CvCvplManageSchService {
	public String list(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public String info(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void message(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void message2(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void sendMessage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void sendMessage2(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void save(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void remove(String sysID, HttpServletRequest request,  HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void removeAll(String sysID, HttpServletRequest request,  HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public void fileDownload2(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, String sysID) throws IOException, SQLException, FileNotFoundException;
	
	public void cvCvplFileCheckForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException;
	
	public void cvCvplFileDownloadForSynap(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException;
}
