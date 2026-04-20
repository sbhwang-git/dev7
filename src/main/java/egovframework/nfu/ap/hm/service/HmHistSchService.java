package egovframework.nfu.ap.hm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface HmHistSchService {


	/**
	 * 연혁 조회
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectHistList(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, Model model, @PathVariable("ctx") String sysId);
}
