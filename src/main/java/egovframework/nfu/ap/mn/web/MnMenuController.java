package egovframework.nfu.ap.mn.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.mn.service.MnMenuSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *  Class Name  : MnMenuController.java
 *  Description : 메뉴 관리
 *  Modification Information
 *
 *    수정일       수정자       수정내용
 *   -----------   -----------   ---------------------------
 *    2017. 6. 30.     kch     최초 생성
 *
 *
 *  @author kch
 *  @created  2017. 6. 30.
 *  @version 1.0
 */
@Controller
public class MnMenuController {
	
	@Resource(name = "MnMenuSchService")
	private MnMenuSchService mnMenuSchService;
	
	// 메뉴 접근
	@RequestMapping(value = "/{ctx}/mn/menu/menuAccess.do")
	public void menuAccess(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		
		mnMenuSchService.menuAccess(sysId, request, response, paramMap);
	}	
	
	 
	
}
