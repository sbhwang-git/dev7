<%@ page language="java" import="java.util.*"
		contentType="text/html; charset=UTF-8"%>	
<%@page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>

<%
	String path = request.getContextPath();
    // 변수 -------------------------------------------------------------------------------------------------------------
    String retInfo  = "";                                                                   // 결과정보    


	String result           = "";                                                           // 본인확인결과 (Y/N)(필수)
	String name             = "";                                                           // 성명(필수)
	String sex			= "";																// 성별(필수)
	String birYMD		= "";																// 생년월일(필수)
	String fgnGbn		= "";																// 내외국인 구분값(내국인 1 / 외국인 2)(필수)
	String certGb		= "";                                                               // 인증수단(필수)
	String certDate		= "";                                                               // 검증시간(필수)

    String discrHash        = "";                                                           // 중복가입확인정보
	String ciscrHash1		= "";                                                           // CI연계값1
	String ciscrHash2		= "";                                                           // CI연계값2
	String civersion    = "";                                                               // CI Version
	String cellNo		= "";																// 핸드폰 번호
	String cellCorp		= "";																// 이동통신사
	String encPara	= "";
	String encMsg	= "";
	String msgChk       = "N";  
	String addVar	="";

    //-----------------------------------------------------------------------------------------------------------------
    
    String reqNum = "" + session.getAttribute("reqNum");
	
    try{

        // Parameter 수신 --------------------------------------------------------------------
        retInfo  = request.getParameter("retInfo").trim();

		System.out.println("실제 값 : " + retInfo);

		System.out.println("reqNum 값 : " + reqNum);
        // 1. 암호화 모듈 (jar) Loading
        com.sci.v2.pcc.secu.SciSecuManager sciSecuMg = new com.sci.v2.pcc.secu.SciSecuManager();
        //쿠키에서 생성한 값을 Key로 생성 한다.
        retInfo  = sciSecuMg.getDec(retInfo, reqNum);
		
        System.out.println("reqNum 값2 : " + retInfo);
        // 2.1차 파싱---------------------------------------------------------------
       
		String[] aRetInfo1 = retInfo.split("\\^");

		encPara  = aRetInfo1[0];         //암호화된 통합 파라미터
        encMsg   = aRetInfo1[1];    //암호화된 통합 파라미터의 Hash값

		String  encMsg2   = sciSecuMg.getMsg(encPara);
			// 3.위/변조 검증 ---------------------------------------------------------------
        if(encMsg2.equals(encMsg)){
            msgChk="Y";
        }

		if(msgChk.equals("N")){
        %>
		    <script language=javascript>
            alert("비정상적인 접근입니다,.<%=msgChk%>");
		    </script>
		<%
			return;
		}

        // 복호화 및 위/변조 검증 ---------------------------------------------------------------
		retInfo  = sciSecuMg.getDec(encPara, reqNum);

		//out.println(retInfo);
		String[] aRetInfo = retInfo.split("\\^");

		name		= aRetInfo[0]; //성명
		birYMD		= aRetInfo[1]; //생년월일
		sex			= aRetInfo[2]; //성별
		fgnGbn		= aRetInfo[3]; //내외국인 구분값
		discrHash	= aRetInfo[4]; //중복가입확인정보
		ciscrHash1	= aRetInfo[5]; //CI연계값1
		ciscrHash2	= aRetInfo[6]; //CI연계값2
		civersion	= aRetInfo[7]; //CI 버전
		reqNum		= aRetInfo[8]; //본인확인 요청번호
		result		= aRetInfo[9]; //본인확인결과
		certGb		= aRetInfo[10]; //인증수단
		cellNo		= aRetInfo[11]; //핸드폰 번호
		cellCorp	= aRetInfo[12]; //이동통신사
		certDate	= aRetInfo[13]; //검증시간
	
		session.setAttribute("GPIN_REAL_NAME", name);
		session.setAttribute("GPIN_DUP_INFO", discrHash);
		session.setAttribute("GPIN_BIRTHDATE", birYMD);
		
		
	}catch (NullPointerException ex) {
		System.out.println("[vname] Receive Error -"+ex.getMessage());
    }catch(Exception ex){
		System.out.println("[vname] Receive Error -"+ex.getMessage());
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
	String mberBirth = CommonUtil.encryptAes(AddonUtil.nvlEmpty(birYMD));
	
%>
<script>
	<% if(msgChk.equals("Y") && !target_domainName.equals("") && !target_sysId.equals("")) {  %>
		window.opener.location="<%=target_domainName%>/<%=target_sysId%>/lo/login/pCertiProc.do?ntx=<%=mberNm%>&ntp=<%=mberId%>&ntl=<%=mberBirth%>";
		window.close();
	<% } else  { %>	
		window.opener.location.reload();
		alert("시스템 오류입니다. 1577-1006(실명인증센터)로 문의하세요");
		self.close();
	<% } %>	
</script>