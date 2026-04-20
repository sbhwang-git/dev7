package egovframework.nfu.ad.qr.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import egovframework.nfu.utlsch.CommonMap;

public interface QRQestnarSchService {

	public String insertQrPage2(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception;

	public String insertQrPage(HttpServletRequest request, HttpServletResponse response) throws Exception;

	public String insertQrInfo2(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception;

}
