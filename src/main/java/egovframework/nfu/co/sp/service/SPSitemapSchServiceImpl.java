package egovframework.nfu.co.sp.service;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("sPSitemapSchService")
public class SPSitemapSchServiceImpl implements SPSitemapSchService{
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	public String sitemapAction(HttpServletRequest request, CommonMap commonMap, String sysId, ModelMap model) throws Exception{
		
		commonMap.put("sysId", sysId);
		//menuTitle
		model.addAttribute("menuTitle","사이트맵");
		
		List menuList = commonService.selectList("sch_mn_menu.selectMenuList2", commonMap.getMap());
		for(int i=0; i<menuList.size(); i++) {
			Map<String, Object> menu = (Map<String, Object>) menuList.get(i);
			String menuNm = menu.get("menuNm") != null ? menu.get("menuNm").toString() : "";
			menu.put("menuNm", WebFilterUtil.getSecReverseTxt(menuNm));
		}
		model.addAttribute("menuList", menuList);   
		model.addAttribute("content", "nfu/sch/co/sp/sitemap.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysId);
	}
}