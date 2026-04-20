<%@ page language="java" import="java.util.*"
		contentType="text/html; charset=UTF-8"%>	
<%@page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%
    response.setHeader("Pragma", "no-cache" );
    response.setDateHeader("Expires", 0);
    response.setHeader("Pragma", "no-store");
    response.setHeader("Cache-Control", "no-cache" );
%>

<%
    // 변수 -------------------------------------------------------------------------------------------------------------
	String retInfo      = "";       
	String encPara      = "";
	String decPara      = "";

    String encMsg       = "";                                                        // HMAC 메세지

    String reqNum       = "";                                                        // 요청번호(복호화)
    String vDiscrNo     = "";                                                        // 가상식별번호
    String name         = "";                                                        // 성명
    String result       = "";                                                        // 결과값 (1인경우에만 정상)
	String age          = "";
    String sex          = "";
	String ip           = "";
    String authInfo     = "";														 // 발급수단정보
    String birth        = "";
    String fgn          = "";                                                        // 외국인구분
	String discrHash    = "";                                                        // 중복가입확인정보

	String msgChk       = "N";                                                    // 위조/변조 검증 결과

    //-----------------------------------------------------------------------------------------------------------------

    try{


    	reqNum = "" + session.getAttribute("reqNum");

        // Parameter 수신 --------------------------------------------------------------------
        retInfo  = request.getParameter("retInfo").trim();
        //out.println(retInfo);
        // ----------------------------------------------------------------------------------


        // 1. 암호화 모듈 (jar) Loading
        com.sci.v2.ipin.secu.SciSecuManager sciSecuMg = new com.sci.v2.ipin.secu.SciSecuManager();

        retInfo  = sciSecuMg.getDec(retInfo, reqNum);

        StringBuffer retInfoTemp    = new StringBuffer("");

        // 2.1차 파싱---------------------------------------------------------------
        int inf1 = retInfo.indexOf("/",0);
        int inf2 = retInfo.indexOf("/",inf1+1);

		encPara  = retInfo.substring(0,inf1);         //암호화된 통합 파라미터
        encMsg   = retInfo.substring(inf1+1,inf2);    //암호화된 통합 파라미터의 Hash값

        // 3.위/변조 검증 ---------------------------------------------------------------
        if(sciSecuMg.getMsg(encPara).equals(encMsg)){
            msgChk="Y";
        }

		if(msgChk.equals("N")){
        %>
		    <script language=javascript>
            alert("비정상적인 접근입니다.!!");
		    </script>
		<%
			return;
		}

        // 4.파라미터별 값 가져오기 ---------------------------------------------------------------
        decPara  = sciSecuMg.getDec(encPara, reqNum);

		int info1 = decPara.indexOf("/",0);
        int info2 = decPara.indexOf("/",info1+1);
        int info3 = decPara.indexOf("/",info2+1);
        int info4 = decPara.indexOf("/",info3+1);
    	int info5 = decPara.indexOf("/",info4+1);
        int info6 = decPara.indexOf("/",info5+1);
        int info7 = decPara.indexOf("/",info6+1);
        int info8 = decPara.indexOf("/",info7+1);
        int info9 = decPara.indexOf("/",info8+1);
        int info10 = decPara.indexOf("/",info9+1);
        int info11 = decPara.indexOf("/",info10+1);
        int info12 = decPara.indexOf("/",info11+1);
        int info13 = decPara.indexOf("/",info12+1);

		reqNum     = decPara.substring(0,info1);
        vDiscrNo   = decPara.substring(info1+1,info2);
        name       = decPara.substring(info2+1,info3);
        result     = decPara.substring(info3+1,info4);
        age        = decPara.substring(info4+1,info5);
        sex        = decPara.substring(info5+1,info6);
        ip         = decPara.substring(info6+1,info7);
        authInfo   = decPara.substring(info7+1,info8);
        birth      = decPara.substring(info8+1,info9);
        fgn        = decPara.substring(info9+1,info10);
        discrHash  = decPara.substring(info10+1,info11);
		
		discrHash  = sciSecuMg.getDec(discrHash, reqNum); //중복가입확인정보는 한번더 복호화
 		
		//name = java.net.URLDecoder.decode(name,"UTF-8");
		
		session.setAttribute("GPIN_REAL_NAME", name);
		session.setAttribute("GPIN_DUP_INFO", discrHash);
		session.setAttribute("GPIN_BIRTHDATE", birth);	

    }catch (NullPointerException ex) {
    	System.out.println("[IPIN] Receive Test Error -"+ex.getMessage());
    }catch(Exception ex){
 		System.out.println("[IPIN] Receive Test Error -"+ex.getMessage());
    }
    
	// 리턴페이지정보
	String target_domainName = AddonUtil.nvlEmpty(""+session.getAttribute("target_domainName"));
	// 시스템아이디
	String target_sysId = AddonUtil.nvlEmpty(""+session.getAttribute("target_sysId"));
	
	if(!target_domainName.equals("")){
		target_domainName = CommonUtil.decryptAes(target_domainName);
	}
	if(!target_sysId.equals("")){
		target_sysId = CommonUtil.decryptAes(target_sysId);
	}
	
	// 인증정보	
	String mberNm = CommonUtil.encryptAes(AddonUtil.nvlEmpty(name));
	String mberId = CommonUtil.encryptAes(AddonUtil.nvlEmpty(discrHash));
	String mberBirth = CommonUtil.encryptAes(AddonUtil.nvlEmpty(birth));
	
%>


<script>
	<% if(msgChk.equals("Y") && !target_domainName.equals("") && !target_sysId.equals("")) {  %>
		window.opener.location="<%=target_domainName%>/<%=target_sysId%>/lo/login/certiProc.do?ntx=<%=mberNm%>&ntp=<%=mberId%>&ntl=<%=mberBirth%>";
		window.close();
	<% } else  { %>	
		window.opener.location.reload();
		alert("시스템 오류입니다. 1577-1006(실명인증센터)로 문의하세요");
		self.close();
	<% } %>	
</script>