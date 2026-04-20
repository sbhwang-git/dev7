package egovframework.nfu.ad.ce.web;

import java.io.PrintWriter;
import java.util.StringTokenizer;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.ce.service.CeCommonErrorSchService;
import egovframework.nfu.com.service.CommonService;

@Controller
public class CeCommonErrorController {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonService")
	private CommonService commonService;
   	
   	@Resource(name = "CeCommonErrorSchService")
	private CeCommonErrorSchService ceCommonErrorSchService;
   	
    // 웹 취약점 필터링 (차단)
    @RequestMapping(value="/{ctx}/limitAccess.do")
    public String LimitAccessAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID)
    		throws Exception {


    	return ceCommonErrorSchService.LimitAccessAction(request, response, sysID);
    }
    
    // 접근시스템 필터링 (차단)
    @RequestMapping(value="/{ctx}/system/limitAccess.do")
    public String LimitSystemAccessAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID)
    		throws Exception {
       	
    	return ceCommonErrorSchService.LimitSystemAccessAction(request, response, sysID);
    }
    
	public static void htmlPrint(HttpServletResponse res, String message)
			throws Exception {
		res.setContentType("text/html; charset=UTF-8");
		PrintWriter out = res.getWriter();

		if (message.length() > 100) { // 100자 이상의 메시지일 경우 한줄로 잘라낸다.
			StringTokenizer tokenMessage = new StringTokenizer(message, "\n");
			message = tokenMessage.nextToken();
		}
		message = str2alert(message);
		out.println("<script language='javascript'>");
		out.println("alert('" + message + "');");
		out.println("history.back();");
		out.println("</script>");
		out.flush();
	}

	public static String str2alert(String s) {
		if (s == null) {
			return null;
		}
		StringBuffer buf = new StringBuffer();
		char[] c = s.toCharArray();
		int len = c.length;
		for (int i = 0; i < len; i++) {
			if (c[i] == '\n') {
				buf.append("\\n");
			} else if (c[i] == '\t') {
				buf.append("\\t");
			} else if (c[i] == '"') {
				buf.append(" ");
			} else if (c[i] == '\'') {
				buf.append("\\'");
			} else if (c[i] == '\r') {
				buf.append("\\r");
			} else {
				buf.append(c[i]);
			}
		}
		return buf.toString();
	}
}
