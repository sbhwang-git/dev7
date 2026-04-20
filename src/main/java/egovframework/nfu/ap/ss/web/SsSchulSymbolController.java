package egovframework.nfu.ap.ss.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.ss.service.SsSchulSymbolSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *  Class Name  : SsSchulSymbolController
 *  Description : 학교상징 관리
 *
 *    수정일                 수정자                 수정내용
 *   -----------   -----------   ---------------------------
 *    
 *  @author yswon
 *  @created  2018.08.01
 *  @version 3.0
 */
@Controller
public class SsSchulSymbolController {
	
	@Resource(name = "ssSchulSymbolSchService")
	SsSchulSymbolSchService ssSchulSymbolSchService;
	
	/**
	 * 학교상징 조회
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping("/{ctx}/ss/schulSymbol/selectSchulSymbolInfo.do")
	public String selectSchulSymbolInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		
		return ssSchulSymbolSchService.selectSchulSymbolInfo(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 학교상징 + 교가 조회
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping("/{ctx}/ss/schulSymbol/selectSongSymbolInfo.do")
	public String selectSongSymbolInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
			
		return ssSchulSymbolSchService.selectSongSymbolInfo(sysID, request, response, commonMap, model);
		
	}
}
