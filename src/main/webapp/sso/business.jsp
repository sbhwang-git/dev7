<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ include file="agentInfo.jsp"%>
<%@ page import="egovframework.nfu.utlsch.WebFilterUtil" %>
<%@ page import="egovframework.nfu.utlsch.CommonLog" %>
<%	
	String refererUrl = request.getHeader("REFERER");
	if (refererUrl == null) {
	    refererUrl = "";
	}
	
	// CRLF 제거 (응답 분할 대비)
	refererUrl = refererUrl.replaceAll("[\r\n]", "");
	
	// XSS 필터
	if (WebFilterUtil.referrerXssMatch(refererUrl)) {
	    refererUrl = "";
	}
  
	try {
		if(refererUrl != null){
			String[] reqUriArr = refererUrl.split("/");
			if(!reqUriArr[2].equals("login.cne.go.kr")) {
				if(refererUrl.indexOf("lo/login/loginCertiPage.do") < 0) {
					session.setAttribute("CERTI_CALLURL", refererUrl);
				}
				session.setAttribute("REFERER_URL", reqUriArr[2]);
				//System.out.println("[[[ REFERER_URL ]]] : " + reqUriArr[2]);
				session.setAttribute("REFERER_SYSID", reqUriArr[3]);
				//System.out.println("[[[ REFERER_SYSID ]]] : " + reqUriArr[3]);
			}	
		}
  	} catch(IllegalStateException e1) {
  		CommonLog.debug("business.jsp", "IllegalStateException");
  	} catch(Exception e1) {
  		CommonLog.debug("business.jsp", "Exception");
  	}

	if(session.getAttribute("loginCertiPageREFERER") != null) {
		if(refererUrl.indexOf("lo/login/loginCertiPage.do") < 0) {
			refererUrl = (String)session.getAttribute("loginCertiPageREFERER");
			// XSS 대상이 있다면 보안처리
			if(WebFilterUtil.referrerXssMatch(refererUrl)){
				refererUrl = "";
			}
			session.setAttribute("CERTI_CALLURL", refererUrl);
			//System.out.println("[[[ CERTI_CALLURL ]]] : " + refererUrl);
			session.removeValue("loginCertiPageREFERER");
		}
	}

%>	 

<%!
/**
 * 쿠키 값 조회
 */
private String getCookieValue(HttpServletRequest request, String cookieName) {
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if (cookieName.equals(cookie.getName())) {
                return cookie.getValue();
            }
        }
    }
    return null;
}

/**
 * 쿠키 설정
 */
private void setCookieValue(HttpServletResponse response, String name, String value, int maxAge) {
    try {
        Cookie cookie = new Cookie(name, java.net.URLEncoder.encode(value, "UTF-8"));
        cookie.setPath("/");
        cookie.setDomain("cne.go.kr");
        cookie.setMaxAge(maxAge);
        response.addCookie(cookie);
    }  catch (UnsupportedEncodingException e) {
    	CommonLog.debug("business.jsp setCookieValue", "UnsupportedEncodingException");
    }  catch (Exception e) {
    	CommonLog.debug("business.jsp setCookieValue", "Exception");
    }
}

/**
 * returnUrl 저장
 */
private void saveReturnUrl(HttpServletRequest request, HttpServletResponse response) {
    String referrer = request.getHeader("Referer");
    if (referrer != null && !referrer.trim().isEmpty()) {
        try {
            java.net.URL referrerUrl = new java.net.URL(referrer);
            String referrerPath = referrerUrl.getPath();

            // SSO 관련 페이지 제외
            String[] excludePaths = {
                "agentProc.jsp",
                "business.jsp",
                "logout.jsp",
                "/sso/login",
                "/sso/join",
                "/sso/pw-confirm"
            };

            boolean isExcluded = false;
            for (String path : excludePaths) {
                if (referrerPath.contains(path)) {
                    isExcluded = true;
                    break;
                }
            }

            if (!isExcluded) {
                setCookieValue(response, "returnUrlCookie", referrer, 3600);
            }
        } catch (NullPointerException e) {
        	CommonLog.debug("business.jsp saveReturnUrl", "NullPointerException");
        } catch (Exception e) {
        	CommonLog.debug("business.jsp saveReturnUrl", "Exception");
        }
    }
}
%>

<%
// SSO 세션 확인
String ssoSessionId = getCookieValue(request, "SSO_SESSION");

if (ssoSessionId == null || ssoSessionId.trim().isEmpty()) {
    // SSO 세션이 없으면 returnUrl 저장 후 로그인 페이지로
    saveReturnUrl(request, response);
    response.sendRedirect(AUTH_LOGIN_PAGE + "?agentId=" + agentId);
} else {
    // SSO 세션이 있으면 바로 agentProc.jsp로 이동
    response.sendRedirect("/sso/agentProc.jsp");
}
%>
