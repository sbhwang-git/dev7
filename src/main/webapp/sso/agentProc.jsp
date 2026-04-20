<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.net.*" %>
<%@ page import="java.io.*" %>
<%@ page import="org.json.simple.JSONObject" %>
<%@ page import="org.json.simple.parser.JSONParser" %>
<%@page import="egovframework.com.cmm.service.Globals"%>
<%@ include file="agentInfo.jsp"%>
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
	 * 쿠키 삭제
	 */
	private void deleteCookie(HttpServletResponse response, String cookieName) {
	    Cookie cookie = new Cookie(cookieName, "");
	    cookie.setPath("/");
	    cookie.setDomain("cne.go.kr");  // RFC 6265 표준 준수 (앞의 점 제거)
	    cookie.setMaxAge(0);
	    response.addCookie(cookie);
	}
	
	/**
	 * SSL 인증서 검증 비활성화 (개발/테스트 환경용)
	 */
	private void disableSSLVerification() throws Exception {
	    javax.net.ssl.TrustManager[] trustAllCerts = new javax.net.ssl.TrustManager[] {
	        new javax.net.ssl.X509TrustManager() {
	            public java.security.cert.X509Certificate[] getAcceptedIssuers() {
	                return null;
	            }
	            public void checkClientTrusted(java.security.cert.X509Certificate[] certs, String authType) {
	            }
	            public void checkServerTrusted(java.security.cert.X509Certificate[] certs, String authType) {
	            }
	        }
	    };

	    javax.net.ssl.SSLContext sc = javax.net.ssl.SSLContext.getInstance("SSL");
	    sc.init(null, trustAllCerts, new java.security.SecureRandom());
	    javax.net.ssl.HttpsURLConnection.setDefaultSSLSocketFactory(sc.getSocketFactory());

	    // 호스트 이름 검증 비활성화
	    javax.net.ssl.HostnameVerifier allHostsValid = new javax.net.ssl.HostnameVerifier() {
	        public boolean verify(String hostname, javax.net.ssl.SSLSession session) {
	            return true;
	        }
	    };
	    javax.net.ssl.HttpsURLConnection.setDefaultHostnameVerifier(allHostsValid);
	}
	
	
	/**
	 * SSO API 호출 (서버 측)
	 */
	private Map<String, Object> callSSOSessionInfoAPI(String sessionInfoUrl, String ssoSessionId, String requestData) throws Exception {
	    // SSL 검증 비활성화 (agentInfo.jsp 설정에 따라)
	    if (DISABLE_SSL_VERIFICATION) {
	        disableSSLVerification();
	    }
	    
		// URL 파라미터 구성
	    String urlParameters = "ssoSessionId=" + URLEncoder.encode(ssoSessionId, "UTF-8") +
	                           "&requestData=" + URLEncoder.encode(requestData, "UTF-8");

	    String fullUrl = sessionInfoUrl + "?" + urlParameters;

	    URL url = new URL(fullUrl);
	    HttpURLConnection conn = (HttpURLConnection) url.openConnection();
	    BufferedReader in = null;
	    try {
	        // HTTP 설정
	        conn.setRequestMethod("GET");
	        conn.setConnectTimeout(15000);
	        conn.setReadTimeout(15000);
	        conn.setRequestProperty("Accept", "application/json");
	        conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");

	        // 응답 코드 확인
	        int responseCode = conn.getResponseCode();

	        if (responseCode == HttpURLConnection.HTTP_OK) {
	            // 응답 읽기
	            in = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));

	            StringBuilder responseBody = new StringBuilder();
	            String inputLine = "";

	            while ((inputLine = in.readLine()) != null) {
	                responseBody.append(inputLine);
	            }
	            //in.close();

	            String jsonResponse = responseBody.toString();

	            // JSON 파싱
	            return parseJSONResponse(jsonResponse);

	        } else {
	            throw new Exception("SSO API 호출 실패: HTTP " + responseCode);
	        }

	    } finally {
	    	if(conn != null) {
	    		conn.disconnect();	
	    	}
	        if(in != null) {
	    		in.close();	
	    	}
	    }
	}
	
	/**
	 * JSON 응답 파싱
	 */
	private Map<String, Object> parseJSONResponse(String jsonResponse) {
	    Map<String, Object> result = new HashMap<String, Object>();

	    try {
	        JSONParser parser = new JSONParser();
	        JSONObject json = (JSONObject) parser.parse(jsonResponse);

	        // 모든 키-값 추출
	        for (Object keyObj : json.keySet()) {
	            String key = (String) keyObj;
	            Object value = json.get(key);
	            if (value != null) {
	                result.put(key, value.toString());
	            }
	        }

	    } catch (NullPointerException e) {
	        result.put("resultCode", "ERROR");
	        result.put("resultMessage", "응답 데이터 파싱 실패: " + e.getMessage());
	    } catch (Exception e) {
	        result.put("resultCode", "ERROR");
	        result.put("resultMessage", "응답 데이터 파싱 실패: " + e.getMessage());
	    }

	    return result;
	}
	
	/**
	 * 세션에 안전하게 저장 (화이트리스트 방식)
	 */
	private int saveToSession(HttpSession session, Map<String, Object> data) {
	    // 허용된 세션 속성 키 (화이트리스트)
	    String[] ALLOWED_SESSION_KEYS = {
	        "ID", "NAME_KOR", "NAME_ENG", "NAME_CHN",
	        "DEPARTCODE", "DI", "PKIDN", "BIRTHDAY",
	        "CRTDATE", "RE_AGREEMENT_DATE", "CERTIFICATION_VALUE",
	        "ONEPASS_GNE_STAFF", "resultCode", "resultMessage", "K_ID","G_ID","N_ID","I_ID"
	    };

	    int savedCount = 0;

	    for (String key : ALLOWED_SESSION_KEYS) {
	        Object value = data.get(key);
	        if (value != null && !value.toString().trim().isEmpty()) {
	            session.setAttribute(key, value.toString());
	            savedCount++;
	        }
	    }
	    
	    if(savedCount > 0) {
	    	session.setAttribute("SUCCESS_CODE", "1");	
	    }

	    return savedCount;
	}
%>

<%
	String serverName = (String)request.getServerName();
	String[] serverNameArr = serverName.split("\\.");
	String sid = serverNameArr[0];
	
	String SYSID = session.getAttribute("REFERER_SYSID")==null ? sid : session.getAttribute("REFERER_SYSID").toString();
	String CERTI_CALLURL = session.getAttribute("CERTI_CALLURL")==null ? "/index.jsp" : session.getAttribute("CERTI_CALLURL").toString();

	// ========================================
	// 서버 측 SSO 인증 처리 시작
	// ========================================

	String errorMessage = null;
	String errorCode = null;
	String returnUrl = null;  // 전역 변수로 선언

	try {
	    // 1. SSO_SESSION 쿠키 조회
	    String ssoSessionId = getCookieValue(request, "SSO_SESSION");

	    if (ssoSessionId == null || ssoSessionId.trim().isEmpty()) {
	        // SSO 세션 쿠키 없음
	        errorCode = "NO_SESSION";
	        errorMessage = "SSO 세션이 없습니다.";

	        // 메인 페이지로 리다이렉트
	        response.sendRedirect(CERTI_CALLURL);
	        return;
	    }

	    // 2. 서버 측에서 SSO API 호출
	    //Map<String, Object> ssoData = callSSOSessionInfoAPI(SESSION_INFO_URL, ssoSessionId, requestData);
	    Map<String, Object> ssoData = callSSOSessionInfoAPI(SESSION_INFO_POD_URL, ssoSessionId, requestData); // 내부통신으로 변경

	    String resultCode = (String) ssoData.get("resultCode");

	    if ("000000".equals(resultCode)) {
	        // 인증 성공 - 세션에 안전하게 저장
	        int savedCount = saveToSession(session, ssoData);

	        // returnUrl 확인 (우선순위: URL 파라미터 > 쿠키)
	        returnUrl = request.getParameter("returnUrl");
	        if (returnUrl == null || returnUrl.trim().isEmpty()) {
	            returnUrl = getCookieValue(request, "returnUrlCookie");
	        }

	        // returnUrlCookie 삭제
	        if (returnUrl != null && !returnUrl.trim().isEmpty()) {
	            deleteCookie(response, "returnUrlCookie");
	        }

	        // 로그: 리다이렉트 정보
	        String redirectUrl = (returnUrl != null && !returnUrl.trim().isEmpty())
	                             ? returnUrl
	                             : (request.getContextPath() + MAIN_PAGE);

	        // 리다이렉트 실행
	        response.sendRedirect("/"+SYSID+"/lo/login/loginProc.do");
	        return;

	    } else {
	        // 인증 실패
	        errorCode = resultCode;
	        errorMessage = (String) ssoData.get("resultMessage");
	        if (errorMessage == null || errorMessage.trim().isEmpty()) {
	            errorMessage = "인증에 실패했습니다.";
	        }

	        // SSO_SESSION 쿠키 삭제
	        deleteCookie(response, "SSO_SESSION");

	        // 로그 출력
	        //System.out.println("인증 실패: " + errorCode + " - " + errorMessage);

	        // business.jsp로 리다이렉트
	        response.sendRedirect("/sso/business.jsp");
	        return;
	    }

	} catch (IOException e) {
	    // API 호출 오류
	    errorCode = "ERROR";
	    errorMessage = "서버 오류가 발생했습니다: " + e.getMessage();

	    // SSO_SESSION 쿠키 삭제
	    String ssoSessionId = getCookieValue(request, "SSO_SESSION");
	    if (ssoSessionId != null) {
	        deleteCookie(response, "SSO_SESSION");
	    }

	    // 메인 페이지로 리다이렉트
	    response.sendRedirect(CERTI_CALLURL);
	    return;
	} catch (Exception e) {
	    // API 호출 오류
	    errorCode = "ERROR";
	    errorMessage = "서버 오류가 발생했습니다: " + e.getMessage();

	    // SSO_SESSION 쿠키 삭제
	    String ssoSessionId = getCookieValue(request, "SSO_SESSION");
	    if (ssoSessionId != null) {
	        deleteCookie(response, "SSO_SESSION");
	    }

	    // 메인 페이지로 리다이렉트
	    response.sendRedirect(CERTI_CALLURL);
	    return;
	}
	        
%>