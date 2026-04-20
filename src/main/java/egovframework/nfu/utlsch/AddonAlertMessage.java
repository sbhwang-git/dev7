package egovframework.nfu.utlsch;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.StringTokenizer;

import javax.servlet.http.HttpServletResponse;

public class AddonAlertMessage {

	static Class thisClass = AddonAlertMessage.class;
	
	public static void htmlPrint(HttpServletResponse res, String message)
			throws Exception {
		res.setContentType("text/html; charset=UTF-8");
		PrintWriter out = res.getWriter();

		AddonViewLog.getLog(thisClass,message);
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
	
	public static void htmlPrint2(HttpServletResponse res, String message, String url)
			throws Exception {
		res.setContentType("text/html; charset=UTF-8");
		PrintWriter out = res.getWriter();

		AddonViewLog.getLog(thisClass,message);
		if (message.length() > 100) { // 100자 이상의 메시지일 경우 한줄로 잘라낸다.
			StringTokenizer tokenMessage = new StringTokenizer(message, "\n");
			message = tokenMessage.nextToken();
		}
		message = str2alert(message);
		out.println("<script language='javascript'>");
		out.println("alert('" + message + "');");
		out.println("location.href = '"+url+"'");
		out.println("</script>");
		out.flush();
	}
	
	// 메시지출력길이에 제한을 두지 않는다.
	public static void htmlPrint3(HttpServletResponse res, String message)
			throws Exception {
		res.setContentType("text/html; charset=UTF-8");
		PrintWriter out = res.getWriter();

		message = str2alert(message);
		out.println("<script language='javascript'>");
		out.println("alert('" + message + "');");
		//out.println("history.back();");
		out.println("location.reload();");
		out.println("</script>");
		out.flush();
	}
	
	public static void goAlertNHref(HttpServletResponse res, String message, String url)
	throws Exception {
	    res.setContentType("text/html; charset=UTF-8");
            PrintWriter out = res.getWriter();
            
            AddonViewLog.getLog(thisClass,message);
            if (message.length() > 100) { // 100자 이상의 메시지일 경우 한줄로 잘라낸다.
            	StringTokenizer tokenMessage = new StringTokenizer(message, "\n");
            	message = tokenMessage.nextToken();
            }
            message = str2alert(message);
    		out.println("<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\" \"http://www.w3.org/TR/html4/loose.dtd\">");		
    		out.println("<html xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"ko\" lang=\"ko\">");
    		out.println("<head>");            
            out.println("<script language='javascript'>");
            out.println("alert('" + message + "');");
            out.println("location.href='" + url + "';");
            out.println("</script>");
    		out.println("</head>");	 
    		out.println("</html>");	     		
            out.flush();
	}

	public static void htmlForm(HttpServletResponse res, String message,
			String actionUrl, String nextUrl) throws IOException {
		res.setContentType("text/html; charset=UTF-8");
		PrintWriter out = res.getWriter();  
		out.println("<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\" \"http://www.w3.org/TR/html4/loose.dtd\">");		
		out.println("<html xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"ko\" lang=\"ko\">");
		out.println("<head>");		
		out.println("<script>");
		out.println("function goNext(){");
		out.println("document.signForm.submit();");
		out.println("}</script>");
		out.println("</head>");			
		out.println("<body onload='goNext();'>");
		out.println("<form name='signForm' action='" + actionUrl
				+ "' method='POST'>");
		out.println("<input type='hidden' name='message' value='" + message
				+ "'>");
		out.println("<input type='hidden' name='nextUrl' value='" + nextUrl
				+ "'>");
		out.println("</form>");
		out.println("</body></html>");
	}
	
	public static void menuAlert(HttpServletResponse res, String message,
		String actionUrl) throws IOException {
	res.setContentType("text/html; charset=UTF-8");
	PrintWriter out = res.getWriter();
	out.println("<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\" \"http://www.w3.org/TR/html4/loose.dtd\">");		
	out.println("<html xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"ko\" lang=\"ko\">");
	out.println("<head>");	
	out.println("<script>");
	out.println("function goNext(){");
	out.println("document.signForm.submit();");
	out.println("}</script>");
	out.println("</head>");		
	out.println("<body onload='goNext();'>");
	out.println("<form name='signForm' action='" + actionUrl
			+ "' method='POST'>");
	out.println("<input type='hidden' name='message' value='" + message
			+ "'>");
	out.println("</form>");
	out.println("</body></html>");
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
