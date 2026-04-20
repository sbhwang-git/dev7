package egovframework.nfu.ad.oa.service;

import java.io.FileNotFoundException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface OpenApiSchService {

	public String OpenApiMain(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception;

	public void selectQrCodeSysList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) throws FileNotFoundException;

}
