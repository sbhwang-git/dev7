package egovframework.nfu.ad.ms.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface MSMberSbscrbSchService {

	public String list(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public String passwordCrtfc(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public String selectSbscrbInfoList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public void deleteSbscrb(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public void apply(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

	public void idpwdCheck(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;

}
