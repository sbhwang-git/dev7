package egovframework.nfu.co.qr.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface QrQrspnsSchService {

	public String selectQrspnsList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model);

	public String selectQrspnsPage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model);

	public void insertQrspnsInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model);

	public String selectQrspnsResult(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model);

	public void downloadResult(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	public String selectQrspnsResultUser(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
	
	public void selectQetcList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

}
