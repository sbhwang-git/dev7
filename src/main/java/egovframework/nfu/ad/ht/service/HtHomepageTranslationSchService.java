package egovframework.nfu.ad.ht.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

public interface HtHomepageTranslationSchService {

	public String ClassMarkAction(HttpServletRequest request, HttpServletResponse response, String sysID, ModelMap model) throws Exception ;

}
