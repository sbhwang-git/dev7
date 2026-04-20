package egovframework.nfu.ad.gl.service;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface GlCommonLinkSchService {
	/**
     * 퀵메뉴 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    public List selectLinkList(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
}
