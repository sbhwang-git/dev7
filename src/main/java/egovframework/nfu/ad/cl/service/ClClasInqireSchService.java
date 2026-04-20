package egovframework.nfu.ad.cl.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface ClClasInqireSchService {
	public String selectNormalClClasInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model);

	public String selectNormalClPsexamInqireList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model);
}
