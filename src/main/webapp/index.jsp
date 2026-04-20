<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<% 
	// server info
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// port info 
	int serverPort = request.getServerPort();
	// domn info(scheme limit)
	String serverNames = serverName;
	if(serverPort>80 && serverPort != 443){
		serverNames += ":"+serverPort;
	}
	request.setAttribute("sNm",serverNames);
	
	// real/test server check
	String realServerAt = "Y";
	if(serverName.startsWith("localhost") || serverName.startsWith("192.")){
		realServerAt = "N";
	}
	request.setAttribute("realServerAt",realServerAt);
%>
<c:if test="${realServerAt eq 'Y'}">

<!--START-->
				<%--sync start:2026/02/02 13:04:56--%>
<c:choose>
<c:when test="${'4000namyang-p.cne.go.kr' eq sNm || 'www.namyang.es.kr' eq sNm || 'namyang.es.kr' eq sNm}">
<c:set var="dUrl" value="4000namyang-p.cne.go.kr/4000namyang-p/main.do"/>
</c:when>
<c:when test="${'agyang-p.cne.go.kr' eq sNm || 'akyang.es.kr' eq sNm || 'www.akyang.es.kr' eq sNm}">
<c:set var="dUrl" value="agyang-p.cne.go.kr/agyang-p/main.do"/>
</c:when>
<c:when test="${'aikwang-s.cne.go.kr' eq sNm || 'aikwang.sc.kr' eq sNm || 'www.aikwang.sc.kr' eq sNm}">
<c:set var="dUrl" value="aikwang-s.cne.go.kr/aikwang-s/main.do"/>
</c:when>
<c:when test="${'aju-p.cne.go.kr' eq sNm || 'www.aj.es.kr' eq sNm || 'aj.es.kr' eq sNm}">
<c:set var="dUrl" value="aju-p.cne.go.kr/aju-p/main.do"/>
</c:when>
<c:when test="${'akyang-m.cne.go.kr' eq sNm || 'www.akyang.ms.kr' eq sNm || 'akyang.ms.kr' eq sNm}">
<c:set var="dUrl" value="akyang-m.cne.go.kr/akyang-m/main.do"/>
</c:when>
<c:when test="${'ancheong-p.cne.go.kr' eq sNm || 'www.ancheong.es.kr' eq sNm || 'ancheong.es.kr' eq sNm}">
<c:set var="dUrl" value="ancheong-p.cne.go.kr/ancheong-p/main.do"/>
</c:when>
<c:when test="${'angolpo-m.cne.go.kr' eq sNm || 'agp.ms.kr' eq sNm || 'www.agp.ms.kr' eq sNm}">
<c:set var="dUrl" value="angolpo-m.cne.go.kr/angolpo-m/main.do"/>
</c:when>
<c:when test="${'angolpo-p.cne.go.kr' eq sNm || 'angolpo.es.kr' eq sNm || 'www.angolpo.es.kr' eq sNm}">
<c:set var="dUrl" value="angolpo-p.cne.go.kr/angolpo-p/main.do"/>
</c:when>
<c:when test="${'angye-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="angye-p.cne.go.kr/angye-p/main.do"/>
</c:when>
<c:when test="${'anmin-m.cne.go.kr' eq sNm || 'www.anmin.ms.kr' eq sNm || 'anmin.ms.kr' eq sNm}">
<c:set var="dUrl" value="anmin-m.cne.go.kr/anmin-m/main.do"/>
</c:when>
<c:when test="${'anmin-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="anmin-p.cne.go.kr/anmin-p/main.do"/>
</c:when>
<c:when test="${'anmyeong-p.cne.go.kr' eq sNm || 'anmyong.es.kr' eq sNm || 'www.anmyong.es.kr' eq sNm}">
<c:set var="dUrl" value="anmyeong-p.cne.go.kr/anmyeong-p/main.do"/>
</c:when>
<c:when test="${'annam-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="annam-m.cne.go.kr/annam-m/main.do"/>
</c:when>
<c:when test="${'annam-p.cne.go.kr' eq sNm || 'www.cwannam.es.kr' eq sNm || 'cwannam.es.kr' eq sNm}">
<c:set var="dUrl" value="annam-p.cne.go.kr/annam-p/main.do"/>
</c:when>
<c:when test="${'anui-h.cne.go.kr' eq sNm || 'anui.hs.kr' eq sNm || 'www.anui.hs.kr' eq sNm}">
<c:set var="dUrl" value="anui-h.cne.go.kr/anui-h/main.do"/>
</c:when>
<c:when test="${'anui-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="anui-m.cne.go.kr/anui-m/main.do"/>
</c:when>
<c:when test="${'anui-p.cne.go.kr' eq sNm || 'anui.es.kr' eq sNm || 'www.anui.es.kr' eq sNm}">
<c:set var="dUrl" value="anui-p.cne.go.kr/anui-p/main.do"/>
</c:when>
<c:when test="${'ara-p.cne.go.kr' eq sNm || 'www.ara.es.kr' eq sNm || 'ara.es.kr' eq sNm}">
<c:set var="dUrl" value="ara-p.cne.go.kr/ara-p/main.do"/>
</c:when>
<c:when test="${'arim-h.cne.go.kr' eq sNm || 'www.sangsalmi.hs.kr' eq sNm || 'sangsalmi.hs.kr' eq sNm}">
<c:set var="dUrl" value="arim-h.cne.go.kr/arim-h/main.do"/>
</c:when>
<c:when test="${'arim-p.cne.go.kr' eq sNm || 'www.arim.es.kr' eq sNm || 'arim.es.kr' eq sNm}">
<c:set var="dUrl" value="arim-p.cne.go.kr/arim-p/main.do"/>
</c:when>
<c:when test="${'arisol-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="arisol-s.cne.go.kr/arisol-s/main.do"/>
</c:when>
<c:when test="${'baekdong-p.cne.go.kr' eq sNm || 'baekdong.es.kr' eq sNm || 'www.baekdong.es.kr' eq sNm || '백동초등학교.한국' eq sNm}">
<c:set var="dUrl" value="baekdong-p.cne.go.kr/baekdong-p/main.do"/>
</c:when>
<c:when test="${'baekjeon-p.cne.go.kr' eq sNm || 'www.baekjeon.es.kr' eq sNm || 'baekjeon.es.kr' eq sNm}">
<c:set var="dUrl" value="baekjeon-p.cne.go.kr/baekjeon-p/main.do"/>
</c:when>
<c:when test="${'baeyo-p.cne.go.kr' eq sNm || 'www.baeyo.es.kr' eq sNm || 'baeyo.es.kr' eq sNm}">
<c:set var="dUrl" value="baeyo-p.cne.go.kr/baeyo-p/main.do"/>
</c:when>
<c:when test="${'bandong-p.cne.go.kr' eq sNm || 'www.bandong.es.kr' eq sNm || 'bandong.es.kr' eq sNm}">
<c:set var="dUrl" value="bandong-p.cne.go.kr/bandong-p/main.do"/>
</c:when>
<c:when test="${'bangsan-p.cne.go.kr' eq sNm || 'www.bangsan.es.kr' eq sNm || 'bangsan.es.kr' eq sNm}">
<c:set var="dUrl" value="bangsan-p.cne.go.kr/bangsan-p/main.do"/>
</c:when>
<c:when test="${'banrim-m.cne.go.kr' eq sNm || 'banrim.ms.kr' eq sNm || 'www.banrim.ms.kr' eq sNm}">
<c:set var="dUrl" value="banrim-m.cne.go.kr/banrim-m/main.do"/>
</c:when>
<c:when test="${'banseong-m.cne.go.kr' eq sNm || 'www.banseong.ms.kr' eq sNm || 'banseong.ms.kr' eq sNm}">
<c:set var="dUrl" value="banseong-m.cne.go.kr/banseong-m/main.do"/>
</c:when>
<c:when test="${'banseong-p.cne.go.kr' eq sNm || 'www.bansung.es.kr' eq sNm || 'bansung.es.kr' eq sNm}">
<c:set var="dUrl" value="banseong-p.cne.go.kr/banseong-p/main.do"/>
</c:when>
<c:when test="${'bansong-m.cne.go.kr' eq sNm || 'www.bansong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bansong-m.cne.go.kr/bansong-m/main.do"/>
</c:when>
<c:when test="${'bansong-p.cne.go.kr' eq sNm || 'b-s.es.kr' eq sNm || 'www.b-s.es.kr' eq sNm}">
<c:set var="dUrl" value="bansong-p.cne.go.kr/bansong-p/main.do"/>
</c:when>
<c:when test="${'beomeo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="beomeo-h.cne.go.kr/beomeo-h/main.do"/>
</c:when>
<c:when test="${'beomeo-m.cne.go.kr' eq sNm || 'beomeo.ms.kr' eq sNm || 'www.beomeo.ms.kr' eq sNm}">
<c:set var="dUrl" value="beomeo-m.cne.go.kr/beomeo-m/main.do"/>
</c:when>
<c:when test="${'beomeo-p.cne.go.kr' eq sNm || 'pomo-e.es.kr' eq sNm || 'www.pomo-e.es.kr' eq sNm}">
<c:set var="dUrl" value="beomeo-p.cne.go.kr/beomeo-p/main.do"/>
</c:when>
<c:when test="${'beopsu-m.cne.go.kr' eq sNm || 'bubsu.ms.kr' eq sNm || 'www.bubsu.ms.kr' eq sNm}">
<c:set var="dUrl" value="beopsu-m.cne.go.kr/beopsu-m/main.do"/>
</c:when>
<c:when test="${'bogwang-m.cne.go.kr' eq sNm || 'www.bokwangm.ms.kr' eq sNm || 'bokwangm.ms.kr' eq sNm}">
<c:set var="dUrl" value="bogwang-m.cne.go.kr/bogwang-m/main.do"/>
</c:when>
<c:when test="${'bokwang-h.cne.go.kr' eq sNm || 'bokwang.hs.kr' eq sNm || 'www.bokwang.hs.kr' eq sNm}">
<c:set var="dUrl" value="bokwang-h.cne.go.kr/bokwang-h/main.do"/>
</c:when>
<c:when test="${'bomulseom-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bomulseom-h.cne.go.kr/bomulseom-h/main.do"/>
</c:when>
<c:when test="${'bongdok-p.cne.go.kr' eq sNm || 'bongdok.es.kr' eq sNm || 'www.bongdok.es.kr' eq sNm}">
<c:set var="dUrl" value="bongdok-p.cne.go.kr/bongdok-p/main.do"/>
</c:when>
<c:when test="${'bonggang-p.cne.go.kr' eq sNm || 'bonggang.es.kr' eq sNm || 'www.bonggang.es.kr' eq sNm}">
<c:set var="dUrl" value="bonggang-p.cne.go.kr/bonggang-p/main.do"/>
</c:when>
<c:when test="${'bonggok-m.cne.go.kr' eq sNm || 'www.bonggok.ms.kr' eq sNm || 'bonggok.ms.kr' eq sNm}">
<c:set var="dUrl" value="bonggok-m.cne.go.kr/bonggok-m/main.do"/>
</c:when>
<c:when test="${'bonghwang-k-p.cne.go.kr' eq sNm || 'www.bonghwang-k.es.kr' eq sNm || 'bonghwang-k.es.kr' eq sNm}">
<c:set var="dUrl" value="bonghwang-k-p.cne.go.kr/bonghwang-k-p/main.do"/>
</c:when>
<c:when test="${'bongkog-p.cne.go.kr' eq sNm || 'bongkog.es.kr' eq sNm || 'www.bongkog.es.kr' eq sNm}">
<c:set var="dUrl" value="bongkog-p.cne.go.kr/bongkog-p/main.do"/>
</c:when>
<c:when test="${'bonglim-m.cne.go.kr' eq sNm || 'bonglim.ms.kr' eq sNm || 'www.bonglim.ms.kr' eq sNm}">
<c:set var="dUrl" value="bonglim-m.cne.go.kr/bonglim-m/main.do"/>
</c:when>
<c:when test="${'bongmyeong-m.cne.go.kr' eq sNm || 'ghbongmyeong.ms.kr' eq sNm || 'www.ghbongmyeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="bongmyeong-m.cne.go.kr/bongmyeong-m/main.do"/>
</c:when>
<c:when test="${'bongmyong-p.cne.go.kr' eq sNm || 'www.bongmyong.es.kr' eq sNm || 'bongmyong.es.kr' eq sNm}">
<c:set var="dUrl" value="bongmyong-p.cne.go.kr/bongmyong-p/main.do"/>
</c:when>
<c:when test="${'bongnae-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bongnae-p.cne.go.kr/bongnae-p/main.do"/>
</c:when>
<c:when test="${'bongrim-p.cne.go.kr' eq sNm || 'www.bongrim.es.kr' eq sNm || 'bongrim.es.kr' eq sNm}">
<c:set var="dUrl" value="bongrim-p.cne.go.kr/bongnim-p/main.do"/>
</c:when>
<c:when test="${'bongrim-h.cne.go.kr' eq sNm || 'bongrim.hs.kr' eq sNm || 'www.bongrim.hs.kr' eq sNm}">
<c:set var="dUrl" value="bongrim-h.cne.go.kr/bongrim-h/main.do"/>
</c:when>
<c:when test="${'bongsan-p.cne.go.kr' eq sNm || 'boongsan.es.kr' eq sNm || 'www.boongsan.es.kr' eq sNm}">
<c:set var="dUrl" value="bongsan-p.cne.go.kr/bongsan-p/main.do"/>
</c:when>
<c:when test="${'bongwon-m.cne.go.kr' eq sNm || 'jjbw.ms.kr' eq sNm || 'www.jjbw.ms.kr' eq sNm}">
<c:set var="dUrl" value="bongwon-m.cne.go.kr/bongwon-m/main.do"/>
</c:when>
<c:when test="${'bongwon-p.cne.go.kr' eq sNm || 'bongwon.es.kr' eq sNm || 'www.bongwon.es.kr' eq sNm}">
<c:set var="dUrl" value="bongwon-p.cne.go.kr/bongwon-p/main.do"/>
</c:when>
<c:when test="${'bsg-m.cne.go.kr' eq sNm || 'www.bsg.ms.kr' eq sNm || 'bsg.ms.kr' eq sNm}">
<c:set var="dUrl" value="bsg-m.cne.go.kr/bsg-m/main.do"/>
</c:when>
<c:when test="${'bubug-p.cne.go.kr' eq sNm || 'bubug.es.kr' eq sNm || 'www.bubug.es.kr' eq sNm}">
<c:set var="dUrl" value="bubug-p.cne.go.kr/bubug-p/main.do"/>
</c:when>
<c:when test="${'bugok-hakpo-p.cne.go.kr' eq sNm || 'bugok-hakpo.es.kr' eq sNm || 'www.bugok-hakpo.es.kr' eq sNm}">
<c:set var="dUrl" value="bugok-hakpo-p.cne.go.kr/bugok-hakpo-p/main.do"/>
</c:when>
<c:when test="${'bugok-m.cne.go.kr' eq sNm || 'bugok.ms.kr' eq sNm || 'www.bugok.ms.kr' eq sNm}">
<c:set var="dUrl" value="bugok-m.cne.go.kr/bugok-m/main.do"/>
</c:when>
<c:when test="${'bugok-p.cne.go.kr' eq sNm || 'bugok.es.kr' eq sNm || 'www.bugok.es.kr' eq sNm}">
<c:set var="dUrl" value="bugok-p.cne.go.kr/bugok-p/main.do"/>
</c:when>
<c:when test="${'bukcheon-p.cne.go.kr' eq sNm || 'www.bukcheon.es.kr' eq sNm || 'bukcheon.es.kr' eq sNm}">
<c:set var="dUrl" value="bukcheon-p.cne.go.kr/bukcheon-p/main.do"/>
</c:when>
<c:when test="${'bukjeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bukjeong-p.cne.go.kr/bukjeong-p/main.do"/>
</c:when>
<c:when test="${'bukmyon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bukmyon-m.cne.go.kr/bukmyon-m/main.do"/>
</c:when>
<c:when test="${'bukmyon-p.cne.go.kr' eq sNm || 'bukmyon.es.kr' eq sNm || 'www.bukmyon.es.kr' eq sNm}">
<c:set var="dUrl" value="bukmyon-p.cne.go.kr/bukmyon-p/main.do"/>
</c:when>
<c:when test="${'buksang-p.cne.go.kr' eq sNm || 'buksang.es.kr' eq sNm || 'www.buksang.es.kr' eq sNm}">
<c:set var="dUrl" value="buksang-p.cne.go.kr/buksang-p/main.do"/>
</c:when>
<c:when test="${'buksung-p.cne.go.kr' eq sNm || 'buksung.es.kr' eq sNm || 'www.buksung.es.kr' eq sNm}">
<c:set var="dUrl" value="buksung-p.cne.go.kr/buksung-p/main.do"/>
</c:when>
<c:when test="${'bunsung-h.cne.go.kr' eq sNm || 'www.bunsung.hs.kr' eq sNm || 'bunsung.hs.kr' eq sNm}">
<c:set var="dUrl" value="bunsung-h.cne.go.kr/bunsung-h/main.do"/>
</c:when>
<c:when test="${'bunsung-m.cne.go.kr' eq sNm || 'bunseong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bunsung-m.cne.go.kr/bunsung-m/main.do"/>
</c:when>
<c:when test="${'bunsung-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="bunsung-p.cne.go.kr/bunsung-p/main.do"/>
</c:when>
<c:when test="${'bupsu-p.cne.go.kr' eq sNm || 'bupsu.es.kr' eq sNm || 'www.bupsu.es.kr' eq sNm}">
<c:set var="dUrl" value="bupsu-p.cne.go.kr/bupsu-p/main.do"/>
</c:when>
<c:when test="${'burim-p.cne.go.kr' eq sNm || 'burim.es.kr' eq sNm || 'www.burim.es.kr' eq sNm}">
<c:set var="dUrl" value="burim-p.cne.go.kr/burim-p/main.do"/>
</c:when>
<c:when test="${'byeokbang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="byeokbang-p.cne.go.kr/byeokbang-p/main.do"/>
</c:when>
<c:when test="${'byounggok-p.cne.go.kr' eq sNm || 'www.byounggok.es.kr' eq sNm || 'byounggok.es.kr' eq sNm}">
<c:set var="dUrl" value="byounggok-p.cne.go.kr/byounggok-p/main.do"/>
</c:when>
<c:when test="${'cwds-m.cne.go.kr' eq sNm || 'cdws-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwds-m.cne.go.kr/cdws-m/main.do"/>
</c:when>
<c:when test="${'chahwang-p.cne.go.kr' eq sNm || 'www.chahwang.es.kr' eq sNm || 'chahwang.es.kr' eq sNm}">
<c:set var="dUrl" value="chahwang-p.cne.go.kr/chahwang-p/main.do"/>
</c:when>
<c:when test="${'changbuk-m.cne.go.kr' eq sNm || 'changbuk.ms.kr' eq sNm || 'www.changbuk.ms.kr' eq sNm}">
<c:set var="dUrl" value="changbuk-m.cne.go.kr/changbuk-m/main.do"/>
</c:when>
<c:when test="${'changdeok-m.cne.go.kr' eq sNm || 'www.changdeok-m.cne.go.kr' eq sNm || 'cd.ms.kr' eq sNm || 'www.cd.ms.kr' eq sNm}">
<c:set var="dUrl" value="changdeok-m.cne.go.kr/changdeok-m/main.do"/>
</c:when>
<c:when test="${'changdong-p.cne.go.kr' eq sNm || 'www.changdong.es.kr' eq sNm || 'changdong.es.kr' eq sNm}">
<c:set var="dUrl" value="changdong-p.cne.go.kr/changdong-p/main.do"/>
</c:when>
<c:when test="${'changho-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="changho-p.cne.go.kr/changho-p/main.do"/>
</c:when>
<c:when test="${'changnam-p.cne.go.kr' eq sNm || 'www.changnam.es.kr' eq sNm || 'changnam.es.kr' eq sNm}">
<c:set var="dUrl" value="changnam-p.cne.go.kr/changnam-p/main.do"/>
</c:when>
<c:when test="${'changnyeong-h.cne.go.kr' eq sNm || 'cnman.hs.kr' eq sNm || 'www.cnman.hs.kr' eq sNm}">
<c:set var="dUrl" value="changnyeong-h.cne.go.kr/changnyeong-h/main.do"/>
</c:when>
<c:when test="${'changnyeong-m.cne.go.kr' eq sNm || 'www.cn.ms.kr' eq sNm || 'cn.ms.kr' eq sNm}">
<c:set var="dUrl" value="changnyeong-m.cne.go.kr/changnyeong-m/main.do"/>
</c:when>
<c:when test="${'changnyeong-p.cne.go.kr' eq sNm || 'www.changnyeong.es.kr' eq sNm || 'changnyeong.es.kr' eq sNm}">
<c:set var="dUrl" value="changnyeong-p.cne.go.kr/changnyeong-p/main.do"/>
</c:when>
<c:when test="${'changnyeongyeo-h.cne.go.kr' eq sNm || 'www.changnyong.hs.kr' eq sNm || 'changnyong.hs.kr' eq sNm}">
<c:set var="dUrl" value="changnyeongyeo-h.cne.go.kr/changnyeongyeo-h/main.do"/>
</c:when>
<c:when test="${'changseon-h.cne.go.kr' eq sNm || 'www.changsun.hs.kr' eq sNm || 'changsun.hs.kr' eq sNm}">
<c:set var="dUrl" value="changseon-h.cne.go.kr/changseon-h/main.do"/>
</c:when>
<c:when test="${'changseon-m.cne.go.kr' eq sNm || 'www.changseon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="changseon-m.cne.go.kr/changseon-m/main.do"/>
</c:when>
<c:when test="${'changshin-h.cne.go.kr' eq sNm || 'changshin.hs.kr' eq sNm || 'www.changshin.hs.kr' eq sNm}">
<c:set var="dUrl" value="changshin-h.cne.go.kr/changshin-h/main.do"/>
</c:when>
<c:when test="${'changshin-m.cne.go.kr' eq sNm || 'www.changshin.ms.kr' eq sNm || 'changshin.ms.kr' eq sNm}">
<c:set var="dUrl" value="changshin-m.cne.go.kr/changshin-m/main.do"/>
</c:when>
<c:when test="${'changsun-p.cne.go.kr' eq sNm || 'www.changsun.es.kr' eq sNm || 'changsun.es.kr' eq sNm}">
<c:set var="dUrl" value="changsun-p.cne.go.kr/changsun-p/main.do"/>
</c:when>
<c:when test="${'changwon-h.cne.go.kr' eq sNm || 'changwon.hs.kr' eq sNm || 'www.changwon.hs.kr' eq sNm}">
<c:set var="dUrl" value="changwon-h.cne.go.kr/changwon-h/main.do"/>
</c:when>
<c:when test="${'changwon-m.cne.go.kr' eq sNm || 'www.changwon.ms.kr' eq sNm || 'changwon.ms.kr' eq sNm}">
<c:set var="dUrl" value="changwon-m.cne.go.kr/changwon-m/main.do"/>
</c:when>
<c:when test="${'changwon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="changwon-p.cne.go.kr/changwon-p/main.do"/>
</c:when>
<c:when test="${'changwon-t-h.cne.go.kr' eq sNm || 'changwon-t.hs.kr' eq sNm || 'www.changwon-t.hs.kr' eq sNm}">
<c:set var="dUrl" value="changwon-t-h.cne.go.kr/changwon-t-h/main.do"/>
</c:when>
<c:when test="${'changwonbukmyeon-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="changwonbukmyeon-h.cne.go.kr/changwonbukmyeon-h/main.do"/>
</c:when>
<c:when test="${'changwondong-m.cne.go.kr' eq sNm || 'www.cwe.ms.kr' eq sNm || 'cwe.ms.kr' eq sNm}">
<c:set var="dUrl" value="changwondong-m.cne.go.kr/changwondong-m/main.do"/>
</c:when>
<c:when test="${'changwongirl-m.cne.go.kr' eq sNm || 'www.changwongirl.ms.kr' eq sNm || 'changwongirl.ms.kr' eq sNm}">
<c:set var="dUrl" value="changwongirl-m.cne.go.kr/changwongirl-m/main.do"/>
</c:when>
<c:when test="${'changwonnam-m.cne.go.kr' eq sNm || 'cwnamjung.ms.kr' eq sNm || 'www.cwnamjung.ms.kr' eq sNm}">
<c:set var="dUrl" value="changwonnam-m.cne.go.kr/changwonnam-m/main.do"/>
</c:when>
<c:when test="${'changwonsup-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="changwonsup-k.cne.go.kr/changwonsup-k/main.do"/>
</c:when>
<c:when test="${'chego-h.cne.go.kr' eq sNm || 'chego.or.kr' eq sNm || 'www.chego.or.kr' eq sNm}">
<c:set var="dUrl" value="chego-h.cne.go.kr/chego-h/main.do"/>
</c:when>
<c:when test="${'cheolseong-h.cne.go.kr' eq sNm || 'www.cheolseong.hs.kr' eq sNm || 'cheolseong.hs.kr' eq sNm}">
<c:set var="dUrl" value="cheolseong-h.cne.go.kr/cheolseong-h/main.do"/>
</c:when>
<c:when test="${'cheolseong-m.cne.go.kr' eq sNm || 'www.cheolseong.ms.kr' eq sNm || 'cheolseong.ms.kr' eq sNm}">
<c:set var="dUrl" value="cheolseong-m.cne.go.kr/cheolseong-m/main.do"/>
</c:when>
<c:when test="${'cheolseong-p.cne.go.kr' eq sNm || 'cheolseong.es.kr' eq sNm || 'www.cheolseong.es.kr' eq sNm}">
<c:set var="dUrl" value="cheolseong-p.cne.go.kr/cheolseong-p/main.do"/>
</c:when>
<c:when test="${'cheongam-p.cne.go.kr' eq sNm || 'www.cheongam.es.kr' eq sNm || 'cheongam.es.kr' eq sNm}">
<c:set var="dUrl" value="cheongam-p.cne.go.kr/cheongam-p/main.do"/>
</c:when>
<c:when test="${'cheongdeok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cheongdeok-p.cne.go.kr/cheongdeok-p/main.do"/>
</c:when>
<c:when test="${'cheongwang-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cheongwang-s.cne.go.kr/cheongwang-s/main.do"/>
</c:when>
<c:when test="${'cheonryeong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cheonryeong-k.cne.go.kr/cheonryeong-k/main.do"/>
</c:when>
<c:when test="${'cheonseong-p.cne.go.kr' eq sNm || 'www.cheonseong.es.kr' eq sNm || 'cheonseong.es.kr' eq sNm}">
<c:set var="dUrl" value="cheonseong-p.cne.go.kr/cheonseong-p/main.do"/>
</c:when>
<c:when test="${'chilcheon-p.cne.go.kr' eq sNm || 'chilcheon.es.kr' eq sNm || 'www.chilcheon.es.kr' eq sNm}">
<c:set var="dUrl" value="chilcheon-p.cne.go.kr/chilcheon-p/main.do"/>
</c:when>
<c:when test="${'chilgok-p.cne.go.kr' eq sNm || 'chilgok.es.kr' eq sNm || 'www.chilgok.es.kr' eq sNm}">
<c:set var="dUrl" value="chilgok-p.cne.go.kr/chilgok-p/main.do"/>
</c:when>
<c:when test="${'chilsan-p.cne.go.kr' eq sNm || 'www.chilsan.es.kr' eq sNm || 'chilsan.es.kr' eq sNm}">
<c:set var="dUrl" value="chilsan-p.cne.go.kr/chilsan-p/main.do"/>
</c:when>
<c:when test="${'chilseo-p.cne.go.kr' eq sNm || 'www.chilseo.es.kr' eq sNm || 'chilseo.es.kr' eq sNm}">
<c:set var="dUrl" value="chilseo-p.cne.go.kr/chilseo-p/main.do"/>
</c:when>
<c:when test="${'chilseong-m.cne.go.kr' eq sNm || 'www.chilseong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chilseong-m.cne.go.kr/chilseong-m/main.do"/>
</c:when>
<c:when test="${'chilwon-m.cne.go.kr' eq sNm || 'chilwon.ms.kr' eq sNm || 'www.chilwon.ms.kr' eq sNm}">
<c:set var="dUrl" value="chilwon-m.cne.go.kr/chilwon-m/main.do"/>
</c:when>
<c:when test="${'chilwon-p.cne.go.kr' eq sNm || 'www.chilwon.es.kr' eq sNm || 'chilwon.es.kr' eq sNm}">
<c:set var="dUrl" value="chilwon-p.cne.go.kr/chilwon-p/main.do"/>
</c:when>
<c:when test="${'chirwon-h.cne.go.kr' eq sNm || 'www.chirwon-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chirwon-h.cne.go.kr/chirwon-h/main.do"/>
</c:when>
<c:when test="${'chodong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chodong-p.cne.go.kr/chodong-p/main.do"/>
</c:when>
<c:when test="${'chogye-h.cne.go.kr' eq sNm || 'www.chogye.hs.kr' eq sNm || 'chogye.hs.kr' eq sNm}">
<c:set var="dUrl" value="chogye-h.cne.go.kr/chogye-h/main.do"/>
</c:when>
<c:when test="${'chogye-m.cne.go.kr' eq sNm || 'chogye.ms.kr' eq sNm || 'www.chogye.ms.kr' eq sNm}">
<c:set var="dUrl" value="chogye-m.cne.go.kr/chogye-m/main.do"/>
</c:when>
<c:when test="${'chogye-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chogye-p.cne.go.kr/chogye-p/main.do"/>
</c:when>
<c:when test="${'chojeon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chojeon-p.cne.go.kr/chojeon-p/main.do"/>
</c:when>
<c:when test="${'chokseok-p.cne.go.kr' eq sNm || 'www.chokseok.es.kr' eq sNm || 'chokseok.es.kr' eq sNm}">
<c:set var="dUrl" value="chokseok-p.cne.go.kr/chokseok-p/main.do"/>
</c:when>
<c:when test="${'chukdong-p.cne.go.kr' eq sNm || 'www.chukdong.es.kr' eq sNm || 'chukdong.es.kr' eq sNm}">
<c:set var="dUrl" value="chukdong-p.cne.go.kr/chukdong-p/main.do"/>
</c:when>
<c:when test="${'chungam-m.cne.go.kr' eq sNm || 'www.chungam.ms.kr' eq sNm || 'chungam.ms.kr' eq sNm}">
<c:set var="dUrl" value="chungam-m.cne.go.kr/chungam-m/main.do"/>
</c:when>
<c:when test="${'chungdo-p.cne.go.kr' eq sNm || 'chungdo.es.kr' eq sNm || 'www.chungdo.es.kr' eq sNm}">
<c:set var="dUrl" value="chungdo-p.cne.go.kr/chungdo-p/main.do"/>
</c:when>
<c:when test="${'chungmu-h.cne.go.kr' eq sNm || 'www.chungmu.hs.kr' eq sNm || 'chungmu.hs.kr' eq sNm}">
<c:set var="dUrl" value="chungmu-h.cne.go.kr/chungmu-h/main.do"/>
</c:when>
<c:when test="${'chungmu-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chungmu-m.cne.go.kr/chungmu-m/main.do"/>
</c:when>
<c:when test="${'chungmu-p.cne.go.kr' eq sNm || 'chungmu.es.kr' eq sNm || 'www.chungmu.es.kr' eq sNm}">
<c:set var="dUrl" value="chungmu-p.cne.go.kr/chungmu-p/main.do"/>
</c:when>
<c:when test="${'chungmugong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chungmugong-p.cne.go.kr/chungmugong-p/main.do"/>
</c:when>
<c:when test="${'chungnyeolyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="chungnyeolyeo-m.cne.go.kr/chungnyeolyeo-m/main.do"/>
</c:when>
<c:when test="${'chungryol-h.cne.go.kr' eq sNm || 'chungryol.hs.kr' eq sNm || 'www.chungryol.hs.kr' eq sNm}">
<c:set var="dUrl" value="chungryol-h.cne.go.kr/chungryol-h/main.do"/>
</c:when>
<c:when test="${'chungryol-p.cne.go.kr' eq sNm || 'www.chungryol.es.kr' eq sNm || 'chungryol.es.kr' eq sNm}">
<c:set var="dUrl" value="chungryol-p.cne.go.kr/chungryol-p/main.do"/>
</c:when>
<c:when test="${'chunjun-p.cne.go.kr' eq sNm || 'www.chunjun.es.kr' eq sNm || 'chunjun.es.kr' eq sNm}">
<c:set var="dUrl" value="chunjun-p.cne.go.kr/chunjun-p/main.do"/>
</c:when>
<c:when test="${'cmgm-m.cne.go.kr' eq sNm || 'cmgm.ms.kr' eq sNm || 'www.cmgm.ms.kr' eq sNm}">
<c:set var="dUrl" value="cmgm-m.cne.go.kr/cmgm-m/main.do"/>
</c:when>
<c:when test="${'cms-h.cne.go.kr' eq sNm || 'www.cms.hs.kr' eq sNm || 'cms.hs.kr' eq sNm}">
<c:set var="dUrl" value="cms-h.cne.go.kr/cms-h/main.do"/>
</c:when>
<c:when test="${'cnds-h.cne.go.kr' eq sNm || 'www.cnds.hs.kr' eq sNm || 'cnds.hs.kr' eq sNm}">
<c:set var="dUrl" value="cnds-h.cne.go.kr/cnds-h/main.do"/>
</c:when>
<c:when test="${'cngs-m.cne.go.kr' eq sNm || 'www.cngs.ms.kr' eq sNm || 'cngs.ms.kr' eq sNm}">
<c:set var="dUrl" value="cngs-m.cne.go.kr/cngs-m/main.do"/>
</c:when>
<c:when test="${'cnjangcheon-p.cne.go.kr' eq sNm || 'jangcheon.es.kr' eq sNm || 'www.jangcheon.es.kr' eq sNm}">
<c:set var="dUrl" value="cnjangcheon-p.cne.go.kr/cnjangcheon-p/main.do"/>
</c:when>
<c:when test="${'cnkg.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cnkg.cne.go.kr/cnkg/main.do"/>
</c:when>
<c:when test="${'cnseongsan-p.cne.go.kr' eq sNm || 'www.cnss.es.kr' eq sNm || 'cnss.es.kr' eq sNm}">
<c:set var="dUrl" value="cnseongsan-p.cne.go.kr/cnseongsan-p/main.do"/>
</c:when>
<c:when test="${'cnsupertech-h.cne.go.kr' eq sNm || 'changnyong-j.hs.kr' eq sNm || 'www.changnyong-j.hs.kr' eq sNm}">
<c:set var="dUrl" value="cnsupertech-h.cne.go.kr/cnsupertech-h/main.do"/>
</c:when>
<c:when test="${'cschool01.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cschool01.cne.go.kr/cschool02/main.do"/>
</c:when>
<c:when test="${'csh-h.cne.go.kr' eq sNm || 'csh.hs.kr' eq sNm || 'www.csh.hs.kr' eq sNm}">
<c:set var="dUrl" value="csh-h.cne.go.kr/csh-h/main.do"/>
</c:when>
<c:when test="${'csinwol-p.cne.go.kr' eq sNm || 'www.csinwol.es.kr' eq sNm || 'csinwol.es.kr' eq sNm}">
<c:set var="dUrl" value="csinwol-p.cne.go.kr/csinwol-p/main.do"/>
</c:when>
<c:when test="${'ksths-h.cne.go.kr' eq sNm || 'www.cths.hs.kr' eq sNm || 'cths-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ksths-h.cne.go.kr/cths-h/main.do"/>
</c:when>
<c:when test="${'cwarts-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwarts-h.cne.go.kr/cwarts-h/main.do"/>
</c:when>
<c:when test="${'cwdaesan-p.cne.go.kr' eq sNm || 'dae-san.es.kr' eq sNm || 'www.dae-san.es.kr' eq sNm}">
<c:set var="dUrl" value="cwdaesan-p.cne.go.kr/cwdaesan-p/main.do"/>
</c:when>
<c:when test="${'cwdongsan-p.cne.go.kr' eq sNm || 'kds.es.kr' eq sNm || 'www.kds.es.kr' eq sNm}">
<c:set var="dUrl" value="cwdongsan-p.cne.go.kr/cwdongsan-p/main.do"/>
</c:when>
<c:when test="${'cwds-h.cne.go.kr' eq sNm || 'www.cwds.hs.kr' eq sNm || 'cwds.hs.kr' eq sNm}">
<c:set var="dUrl" value="cwds-h.cne.go.kr/cwds-h/main.do"/>
</c:when>
<c:when test="${'cwhanbyul-k.cne.go.kr' eq sNm || 'www.cwhanbyul-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwhanbyul-k.cne.go.kr/cwhanbyul-k/main.do"/>
</c:when>
<c:when test="${'cwjag-h.cne.go.kr' eq sNm || 'cwjag.hs.kr' eq sNm || 'www.cwjag.hs.kr' eq sNm}">
<c:set var="dUrl" value="cwjag-h.cne.go.kr/cwjag-h/main.do"/>
</c:when>
<c:when test="${'cwjayu-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwjayu-h.cne.go.kr/cwjayu-h/main.do"/>
</c:when>
<c:when test="${'cwjindallae-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwjindallae-k.cne.go.kr/cwjindallae-k/main.do"/>
</c:when>
<c:when test="${'cwjungang-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwjungang-h.cne.go.kr/cwjungang-h/main.do"/>
</c:when>
<c:when test="${'cwjungang-m.cne.go.kr' eq sNm || 'www.cwja-m.ms.kr' eq sNm || 'cwja-m.ms.kr' eq sNm}">
<c:set var="dUrl" value="cwjungang-m.cne.go.kr/cwjungang-m/main.do"/>
</c:when>
<c:when test="${'cwgyeongilg-h.cne.go.kr' eq sNm || 'www.kyungil-g.hs.kr' eq sNm || 'kyungil-g.hs.kr' eq sNm}">
<c:set var="dUrl" value="cwgyeongilg-h.cne.go.kr/cwkyungilg-h/main.do"/>
</c:when>
<c:when test="${'cwmg-h.cne.go.kr' eq sNm || 'myeonggok.hs.kr' eq sNm || 'www.myeonggok.hs.kr' eq sNm}">
<c:set var="dUrl" value="cwmg-h.cne.go.kr/cwmg-h/main.do"/>
</c:when>
<c:when test="${'cwmjyeo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwmjyeo-h.cne.go.kr/cwmjyeo-h/main.do"/>
</c:when>
<c:when test="${'cwnaedong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwnaedong-p.cne.go.kr/cwnaedong-p/main.do"/>
</c:when>
<c:when test="${'cwnam-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwnam-h.cne.go.kr/cwnam-h/main.do"/>
</c:when>
<c:when test="${'cwnamsan-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwnamsan-h.cne.go.kr/cwnamsan-h/main.do"/>
</c:when>
<c:when test="${'cwnamsan-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwnamsan-k.cne.go.kr/cwnamsan-k/main.do"/>
</c:when>
<c:when test="${'cwnamsan-p.cne.go.kr' eq sNm || 'cwns.es.kr' eq sNm || 'www.cwns.es.kr' eq sNm}">
<c:set var="dUrl" value="cwnamsan-p.cne.go.kr/cwnamsan-p/main.do"/>
</c:when>
<c:when test="${'cwoedong-p.cne.go.kr' eq sNm || 'www.oedong.es.kr' eq sNm || 'oedong.es.kr' eq sNm}">
<c:set var="dUrl" value="cwoedong-p.cne.go.kr/cwoedong-p/main.do"/>
</c:when>
<c:when test="${'cwpyeongsan-p.cne.go.kr' eq sNm || 'www.pyungsan.es.kr' eq sNm || 'pyungsan.es.kr' eq sNm}">
<c:set var="dUrl" value="cwpyeongsan-p.cne.go.kr/cwpyeongsan-p/main.do"/>
</c:when>
<c:when test="${'cwsangbuk-p.cne.go.kr' eq sNm || 'www.sangbuk.es.kr' eq sNm || 'sangbuk.es.kr' eq sNm}">
<c:set var="dUrl" value="cwsangbuk-p.cne.go.kr/cwsangbuk-p/main.do"/>
</c:when>
<c:when test="${'cwsangnam-m.cne.go.kr' eq sNm || 'www.cwsangnam-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwsangnam-m.cne.go.kr/cwsangnam-m/main.do"/>
</c:when>
<c:when test="${'cwsapa-h.cne.go.kr' eq sNm || 'sapa.hs.kr' eq sNm || 'www.sapa.hs.kr' eq sNm}">
<c:set var="dUrl" value="cwsapa-h.cne.go.kr/cwsapa-h/main.do"/>
</c:when>
<c:when test="${'cwsinwol-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwsinwol-h.cne.go.kr/cwsinwol-h/main.do"/>
</c:when>
<c:when test="${'cwsn-p.cne.go.kr' eq sNm || 'www.cwsn.es.kr' eq sNm || 'cwsn.es.kr' eq sNm}">
<c:set var="dUrl" value="cwsn-p.cne.go.kr/cwsn-p/main.do"/>
</c:when>
<c:when test="${'cwwooam-p.cne.go.kr' eq sNm || 'cwwooam.es.kr' eq sNm || 'www.cwwooam.es.kr' eq sNm}">
<c:set var="dUrl" value="cwwooam-p.cne.go.kr/cwwooam-p/main.do"/>
</c:when>
<c:when test="${'cwyeo-h.cne.go.kr' eq sNm || 'www.byultop.hs.kr' eq sNm || 'byultop.hs.kr' eq sNm}">
<c:set var="dUrl" value="cwyeo-h.cne.go.kr/cwyeo-h/main.do"/>
</c:when>
<c:when test="${'cwyh-e-p.cne.go.kr' eq sNm || 'www.cwyh-e.es.kr' eq sNm || 'cwyh-e.es.kr' eq sNm}">
<c:set var="dUrl" value="cwyh-e-p.cne.go.kr/cwyh-e-p/main.do"/>
</c:when>
<c:when test="${'cwyn-p.cne.go.kr' eq sNm || 'www.cwyn.es.kr' eq sNm || 'cwyn.es.kr' eq sNm}">
<c:set var="dUrl" value="cwyn-p.cne.go.kr/cwyn-p/main.do"/>
</c:when>
<c:when test="${'cwyongho-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cwyongho-h.cne.go.kr/cwyongho-h/main.do"/>
</c:when>
<c:when test="${'d-s-p.cne.go.kr' eq sNm || 'd-s.es.kr' eq sNm || 'www.d-s.es.kr' eq sNm}">
<c:set var="dUrl" value="d-s-p.cne.go.kr/d-s-p/main.do"/>
</c:when>
<c:when test="${'dae-heung-p.cne.go.kr' eq sNm || 'www.dae-heung.es.kr' eq sNm || 'dae-heung.es.kr' eq sNm}">
<c:set var="dUrl" value="dae-heung-p.cne.go.kr/dae-heung-p/main.do"/>
</c:when>
<c:when test="${'daea-h.cne.go.kr' eq sNm || 'www.daea.hs.kr' eq sNm || 'daea.hs.kr' eq sNm}">
<c:set var="dUrl" value="daea-h.cne.go.kr/daea-h/main.do"/>
</c:when>
<c:when test="${'daea-m.cne.go.kr' eq sNm || 'daea.ms.kr' eq sNm || 'www.daea.ms.kr' eq sNm}">
<c:set var="dUrl" value="daea-m.cne.go.kr/daea-m/main.do"/>
</c:when>
<c:when test="${'daeam-h.cne.go.kr' eq sNm || 'daeam.hs.kr' eq sNm || 'www.daeam.hs.kr' eq sNm}">
<c:set var="dUrl" value="daeam-h.cne.go.kr/daeam-h/main.do"/>
</c:when>
<c:when test="${'daeam-p.cne.go.kr' eq sNm || 'da2001.es.kr' eq sNm || 'www.da2001.es.kr' eq sNm}">
<c:set var="dUrl" value="daeam-p.cne.go.kr/daeam-p/main.do"/>
</c:when>
<c:when test="${'daebang-m.cne.go.kr' eq sNm || 'daebang.ms.kr' eq sNm || 'www.daebang.ms.kr' eq sNm}">
<c:set var="dUrl" value="daebang-m.cne.go.kr/daebang-m/main.do"/>
</c:when>
<c:when test="${'daebang-p.cne.go.kr' eq sNm || 'daebang.es.kr' eq sNm || 'www.daebang.es.kr' eq sNm}">
<c:set var="dUrl" value="daebang-p.cne.go.kr/daebang-p/main.do"/>
</c:when>
<c:when test="${'daebyung-m.cne.go.kr' eq sNm || 'www.daebyung.ms.kr' eq sNm || 'daebyung.ms.kr' eq sNm}">
<c:set var="dUrl" value="daebyung-m.cne.go.kr/daebyung-m/main.do"/>
</c:when>
<c:when test="${'daebyung-p.cne.go.kr' eq sNm || 'daebyung.es.kr' eq sNm || 'www.daebyung.es.kr' eq sNm}">
<c:set var="dUrl" value="daebyung-p.cne.go.kr/daebyung-p/main.do"/>
</c:when>
<c:when test="${'daecheong-m.cne.go.kr' eq sNm || 'www.daecheong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="daecheong-m.cne.go.kr/daecheong-m/main.do"/>
</c:when>
<c:when test="${'daecheong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="daecheong-p.cne.go.kr/daecheong-p/main.do"/>
</c:when>
<c:when test="${'daedong-p.cne.go.kr' eq sNm || 'www.daedong.es.kr' eq sNm || 'daedong.es.kr' eq sNm}">
<c:set var="dUrl" value="daedong-p.cne.go.kr/daedong-p/main.do"/>
</c:when>
<c:when test="${'daegok-h.cne.go.kr' eq sNm || 'daegok.hs.kr' eq sNm || 'www.daegok.hs.kr' eq sNm}">
<c:set var="dUrl" value="daegok-h.cne.go.kr/daegok-h/main.do"/>
</c:when>
<c:when test="${'daegok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="daegok-p.cne.go.kr/daegok-p/main.do"/>
</c:when>
<c:when test="${'daehap-p.cne.go.kr' eq sNm || 'www.daehap.es.kr' eq sNm || 'daehap.es.kr' eq sNm}">
<c:set var="dUrl" value="daehap-p.cne.go.kr/daehap-p/main.do"/>
</c:when>
<c:when test="${'daeheung-p.cne.go.kr' eq sNm || 'daeheung.es.kr' eq sNm || 'www.daeheung.es.kr' eq sNm}">
<c:set var="dUrl" value="daeheung-p.cne.go.kr/daeheung-p/main.do"/>
</c:when>
<c:when test="${'daeji-p.cne.go.kr' eq sNm || 'www.daeji.es.kr' eq sNm || 'daeji.es.kr' eq sNm}">
<c:set var="dUrl" value="daeji-p.cne.go.kr/daeji-p/main.do"/>
</c:when>
<c:when test="${'daejin-p.cne.go.kr' eq sNm || 'www.daejin.es.kr' eq sNm || 'daejin.es.kr' eq sNm}">
<c:set var="dUrl" value="daejin-p.cne.go.kr/daejin-p/main.do"/>
</c:when>
<c:when test="${'daejoong-p.cne.go.kr' eq sNm || 'www.daejoong.es.kr' eq sNm || 'daejoong.es.kr' eq sNm}">
<c:set var="dUrl" value="daejoong-p.cne.go.kr/daejoong-p/main.do"/>
</c:when>
<c:when test="${'daesan-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="daesan-m.cne.go.kr/daesan-m/main.do"/>
</c:when>
<c:when test="${'daesung-m.cne.go.kr' eq sNm || 'daesung.ms.kr' eq sNm || 'www.daesung.ms.kr' eq sNm}">
<c:set var="dUrl" value="daesung-m.cne.go.kr/daesung-m/main.do"/>
</c:when>
<c:when test="${'daesung-p.cne.go.kr' eq sNm || 'daesung.es.kr' eq sNm || 'www.daesung.es.kr' eq sNm}">
<c:set var="dUrl" value="daesung-p.cne.go.kr/daesung-p/main.do"/>
</c:when>
<c:when test="${'daeu-p.cne.go.kr' eq sNm || 'www.daewooch.es.kr' eq sNm || 'daewooch.es.kr' eq sNm}">
<c:set var="dUrl" value="daeu-p.cne.go.kr/daeu-p/main.do"/>
</c:when>
<c:when test="${'daeui-p.cne.go.kr' eq sNm || 'www.daeui.es.kr' eq sNm || 'daeui.es.kr' eq sNm}">
<c:set var="dUrl" value="daeui-p.cne.go.kr/daeui-p/main.do"/>
</c:when>
<c:when test="${'daeun-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="daeun-p.cne.go.kr/daeun-p/main.do"/>
</c:when>
<c:when test="${'daewon-p.cne.go.kr' eq sNm || 'daewon.es.kr' eq sNm || 'www.daewon.es.kr' eq sNm}">
<c:set var="dUrl" value="daewon-p.cne.go.kr/daewon-p/main.do"/>
</c:when>
<c:when test="${'daeya-p.cne.go.kr' eq sNm || 'www.daeya.es.kr' eq sNm || 'daeya.es.kr' eq sNm}">
<c:set var="dUrl" value="daeya-p.cne.go.kr/daeya-p/main.do"/>
</c:when>
<c:when test="${'daeyang-p.cne.go.kr' eq sNm || 'www.daeyang.es.kr' eq sNm || 'daeyang.es.kr' eq sNm}">
<c:set var="dUrl" value="daeyang-p.cne.go.kr/daeyang-p/main.do"/>
</c:when>
<c:when test="${'dangye-p.cne.go.kr' eq sNm || 'dangye.es.kr' eq sNm || 'www.dangye.es.kr' eq sNm}">
<c:set var="dUrl" value="dangye-p.cne.go.kr/dangye-p/main.do"/>
</c:when>
<c:when test="${'danseong-h.cne.go.kr' eq sNm || 'danseong.hs.kr' eq sNm || 'www.danseong.hs.kr' eq sNm}">
<c:set var="dUrl" value="danseong-h.cne.go.kr/danseong-h/main.do"/>
</c:when>
<c:when test="${'danseong-m.cne.go.kr' eq sNm || 'danseong.ms.kr' eq sNm || 'www.danseong.ms.kr' eq sNm}">
<c:set var="dUrl" value="danseong-m.cne.go.kr/danseong-m/main.do"/>
</c:when>
<c:when test="${'dansung-p.cne.go.kr' eq sNm || 'dansung.es.kr' eq sNm || 'www.dansung.es.kr' eq sNm}">
<c:set var="dUrl" value="dansung-p.cne.go.kr/dansung-p/main.do"/>
</c:when>
<c:when test="${'db-m.cne.go.kr' eq sNm || 'db.ms.kr' eq sNm || 'www.db.ms.kr' eq sNm}">
<c:set var="dUrl" value="db-m.cne.go.kr/db-m/main.do"/>
</c:when>
<c:when test="${'deabang-p.cne.go.kr' eq sNm || 'deabang.es.kr' eq sNm || 'www.deabang.es.kr' eq sNm}">
<c:set var="dUrl" value="deabang-p.cne.go.kr/deabang-p/main.do"/>
</c:when>
<c:when test="${'deocsan-p.cne.go.kr' eq sNm || 'deocsan.es.kr' eq sNm || 'www.deocsan.es.kr' eq sNm}">
<c:set var="dUrl" value="deocsan-p.cne.go.kr/deocsan-p/main.do"/>
</c:when>
<c:when test="${'deokgok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="deokgok-p.cne.go.kr/deokgok-p/main.do"/>
</c:when>
<c:when test="${'deokgye-p.cne.go.kr' eq sNm || 'www.tokkye.es.kr' eq sNm || 'tokkye.es.kr' eq sNm}">
<c:set var="dUrl" value="deokgye-p.cne.go.kr/deokgye-p/main.do"/>
</c:when>
<c:when test="${'deoksan-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="deoksan-m.cne.go.kr/deoksan-m/main.do"/>
</c:when>
<c:when test="${'deoksan-p.cne.go.kr' eq sNm || 'www.deoksan.es.kr' eq sNm || 'deoksan.es.kr' eq sNm}">
<c:set var="dUrl" value="deoksan-p.cne.go.kr/deoksan-p/main.do"/>
</c:when>
<c:when test="${'deokyu-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="deokyu-m.cne.go.kr/deokyu-m/main.do"/>
</c:when>
<c:when test="${'docheon-p.cne.go.kr' eq sNm || 'www.docheon.es.kr' eq sNm || 'docheon.es.kr' eq sNm}">
<c:set var="dUrl" value="docheon-p.cne.go.kr/docheon-p/main.do"/>
</c:when>
<c:when test="${'dochun-p.cne.go.kr' eq sNm || 'dochun.es.kr' eq sNm || 'www.dochun.es.kr' eq sNm}">
<c:set var="dUrl" value="dochun-p.cne.go.kr/dochun-p/main.do"/>
</c:when>
<c:when test="${'dodong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dodong-p.cne.go.kr/dodong-p/main.do"/>
</c:when>
<c:when test="${'dogye-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dogye-m.cne.go.kr/dogye-m/main.do"/>
</c:when>
<c:when test="${'dogye-p.cne.go.kr' eq sNm || 'www.dogae.es.kr' eq sNm || 'dogae.es.kr' eq sNm}">
<c:set var="dUrl" value="dogye-p.cne.go.kr/dogye-p/main.do"/>
</c:when>
<c:when test="${'doma-p.cne.go.kr' eq sNm || 'www.doma.es.kr' eq sNm || 'doma.es.kr' eq sNm}">
<c:set var="dUrl" value="doma-p.cne.go.kr/doma-p/main.do"/>
</c:when>
<c:when test="${'dongbaek-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dongbaek-s.cne.go.kr/dongbaek-s/main.do"/>
</c:when>
<c:when test="${'dongbu-p.cne.go.kr' eq sNm || 'dongbu.es.kr' eq sNm || 'www.dongbu.es.kr' eq sNm}">
<c:set var="dUrl" value="dongbu-p.cne.go.kr/dongbu-p/main.do"/>
</c:when>
<c:when test="${'donggwang-p.cne.go.kr' eq sNm || 'www.donggwang.es.kr' eq sNm || 'donggwang.es.kr' eq sNm}">
<c:set var="dUrl" value="donggwang-p.cne.go.kr/donggwang-p/main.do"/>
</c:when>
<c:when test="${'donghae-m.cne.go.kr' eq sNm || 'donghae.ms.kr' eq sNm || 'www.donghae.ms.kr' eq sNm}">
<c:set var="dUrl" value="donghae-m.cne.go.kr/donghae-m/main.do"/>
</c:when>
<c:when test="${'donghae-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="donghae-p.cne.go.kr/donghae-p/main.do"/>
</c:when>
<c:when test="${'dongjin-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dongjin-m.cne.go.kr/dongjin-m/main.do"/>
</c:when>
<c:when test="${'dongjinyeo-m.cne.go.kr' eq sNm || 'www.dongjin-g.ms.kr' eq sNm || 'dongjin-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="dongjinyeo-m.cne.go.kr/dongjinyeo-m/main.do"/>
</c:when>
<c:when test="${'dongmyeon-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dongmyeon-k.cne.go.kr/dongmyeon-k/main.do"/>
</c:when>
<c:when test="${'dongmyon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dongmyon-p.cne.go.kr/dongmyon-p/main.do"/>
</c:when>
<c:when test="${'dongpo-p.cne.go.kr' eq sNm || 'dongpo.es.kr' eq sNm || 'www.dongpo.es.kr' eq sNm}">
<c:set var="dUrl" value="dongpo-p.cne.go.kr/dongpo-p/main.do"/>
</c:when>
<c:when test="${'dongwon-hs.cne.go.kr' eq sNm || 'www.dongwon-hs.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dongwon-hs.cne.go.kr/dongwon-hs/main.do"/>
</c:when>
<c:when test="${'dongwon-ms.cne.go.kr' eq sNm || 'www.dongwon-ms.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dongwon-ms.cne.go.kr/dongwon-ms/main.do"/>
</c:when>
<c:when test="${'dooryong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dooryong-k.cne.go.kr/dooryong-k/main.do"/>
</c:when>
<c:when test="${'dooryong-p.cne.go.kr' eq sNm || 'dooryong.es.kr' eq sNm || 'www.dooryong.es.kr' eq sNm}">
<c:set var="dUrl" value="dooryong-p.cne.go.kr/dooryong-p/main.do"/>
</c:when>
<c:when test="${'dosan-m.cne.go.kr' eq sNm || 'dosan.ms.kr' eq sNm || 'www.dosan.ms.kr' eq sNm}">
<c:set var="dUrl" value="dosan-m.cne.go.kr/dosan-m/main.do"/>
</c:when>
<c:when test="${'ds-m.cne.go.kr' eq sNm || 'ds.ms.kr' eq sNm || 'www.ds.ms.kr' eq sNm}">
<c:set var="dUrl" value="ds-m.cne.go.kr/ds-m/main.do"/>
</c:when>
<c:when test="${'deoksan-h.cne.go.kr' eq sNm || 'duksan-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="deoksan-h.cne.go.kr/duksan-h/main.do"/>
</c:when>
<c:when test="${'dundeok-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dundeok-m.cne.go.kr/dundeok-m/main.do"/>
</c:when>
<c:when test="${'eobang-p.cne.go.kr' eq sNm || 'www.obang.es.kr' eq sNm || 'obang.es.kr' eq sNm}">
<c:set var="dUrl" value="eobang-p.cne.go.kr/eobang-p/main.do"/>
</c:when>
<c:when test="${'eogok-p.cne.go.kr' eq sNm || 'www.eogok.es.kr' eq sNm || 'eogok.es.kr' eq sNm}">
<c:set var="dUrl" value="eogok-p.cne.go.kr/eogok-p/main.do"/>
</c:when>
<c:when test="${'eoulrim-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="eoulrim-m.cne.go.kr/eoulrim-m/main.do"/>
</c:when>
<c:when test="${'eungwang-s.cne.go.kr' eq sNm || 'ek.ac.kr' eq sNm || 'www.ek.ac.kr' eq sNm}">
<c:set var="dUrl" value="eungwang-s.cne.go.kr/eungwang-s/main.do"/>
</c:when>
<c:when test="${'eunhasu-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="eunhasu-p.cne.go.kr/eunhasu-p/main.do"/>
</c:when>
<c:when test="${'eunhye-s.cne.go.kr' eq sNm || 'eunhye.sc.kr' eq sNm || 'www.eunhye.sc.kr' eq sNm}">
<c:set var="dUrl" value="eunhye-s.cne.go.kr/eunhye-s/main.do"/>
</c:when>
<c:when test="${'gabuk-p.cne.go.kr' eq sNm || 'www.gabuk-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gabuk-p.cne.go.kr/gabuk-p/main.do"/>
</c:when>
<c:when test="${'gachon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gachon-p.cne.go.kr/gachon-p/main.do"/>
</c:when>
<c:when test="${'gaecheon-p.cne.go.kr' eq sNm || 'gaecheon.es.kr' eq sNm || 'www.gaecheon.es.kr' eq sNm}">
<c:set var="dUrl" value="gaecheon-p.cne.go.kr/gaecheon-p/main.do"/>
</c:when>
<c:when test="${'gaeun-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gaeun-m.cne.go.kr/gaeun-m/main.do"/>
</c:when>
<c:when test="${'gaeyang-m.cne.go.kr' eq sNm || 'www.gaeyang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gaeyang-m.cne.go.kr/gaeyang-m/main.do"/>
</c:when>
<c:when test="${'gagopa-p.cne.go.kr' eq sNm || 'www.gagopa-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gagopa-p.cne.go.kr/gagopa-p/main.do"/>
</c:when>
<c:when test="${'gahoe-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gahoe-m.cne.go.kr/gahoe-m/main.do"/>
</c:when>
<c:when test="${'gahoe-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gahoe-p.cne.go.kr/gahoe-p/main.do"/>
</c:when>
<c:when test="${'gajo-m.cne.go.kr' eq sNm || 'gajo.ms.kr' eq sNm || 'www.gajo.ms.kr' eq sNm}">
<c:set var="dUrl" value="gajo-m.cne.go.kr/gajo-m/main.do"/>
</c:when>
<c:when test="${'gajo-p.cne.go.kr' eq sNm || 'www.gajo.es.kr' eq sNm || 'gajo.es.kr' eq sNm}">
<c:set var="dUrl" value="gajo-p.cne.go.kr/gajo-p/main.do"/>
</c:when>
<c:when test="${'gajwa-p.cne.go.kr' eq sNm || 'www.gajwa.es.kr' eq sNm || 'gajwa.es.kr' eq sNm}">
<c:set var="dUrl" value="gajwa-p.cne.go.kr/gajwa-p/main.do"/>
</c:when>
<c:when test="${'galjeon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="galjeon-p.cne.go.kr/galjeon-p/main.do"/>
</c:when>
<c:when test="${'galyuk-p.cne.go.kr' eq sNm || 'www.galyuk.es.kr' eq sNm || 'galyuk.es.kr' eq sNm}">
<c:set var="dUrl" value="galyuk-p.cne.go.kr/galyuk-p/main.do"/>
</c:when>
<c:when test="${'gamcheon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gamcheon-p.cne.go.kr/gamcheon-p/main.do"/>
</c:when>
<c:when test="${'gamgye-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gamgye-m.cne.go.kr/gamgye-m/main.do"/>
</c:when>
<c:when test="${'gamgye-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gamgye-p.cne.go.kr/gamgye-p/main.do"/>
</c:when>
<c:when test="${'ganam-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ganam-p.cne.go.kr/ganam-p/main.do"/>
</c:when>
<c:when test="${'gandhi-h.cne.go.kr' eq sNm || 'www.gandhischool.net' eq sNm || 'gandhischool.net' eq sNm}">
<c:set var="dUrl" value="gandhi-h.cne.go.kr/gandhi-h/main.do"/>
</c:when>
<c:when test="${'gapo-p.cne.go.kr' eq sNm || 'www.gapo.es.kr' eq sNm || 'gapo.es.kr' eq sNm}">
<c:set var="dUrl" value="gapo-p.cne.go.kr/gapo-p/main.do"/>
</c:when>
<c:when test="${'garam-p.cne.go.kr' eq sNm || 'www.garam.es.kr' eq sNm || 'garam.es.kr' eq sNm}">
<c:set var="dUrl" value="garam-p.cne.go.kr/garam-p/main.do"/>
</c:when>
<c:when test="${'garambyul-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="garambyul-k.cne.go.kr/garambyul-k/main.do"/>
</c:when>
<c:when test="${'garye-p.cne.go.kr' eq sNm || 'garye.es.kr' eq sNm || 'www.garye.es.kr' eq sNm}">
<c:set var="dUrl" value="garye-p.cne.go.kr/garye-p/main.do"/>
</c:when>
<c:when test="${'gasan-p.cne.go.kr' eq sNm || 'g-s.es.kr' eq sNm || 'www.g-s.es.kr' eq sNm}">
<c:set var="dUrl" value="gasan-p.cne.go.kr/gasan-p/main.do"/>
</c:when>
<c:when test="${'gaya-m.cne.go.kr' eq sNm || 'www.gaya.ms.kr' eq sNm || 'gaya.ms.kr' eq sNm}">
<c:set var="dUrl" value="gaya-m.cne.go.kr/gaya-m/main.do"/>
</c:when>
<c:when test="${'gaya-p.cne.go.kr' eq sNm || 'www.gaya.es.kr' eq sNm || 'gaya.es.kr' eq sNm}">
<c:set var="dUrl" value="gaya-p.cne.go.kr/gaya-p/main.do"/>
</c:when>
<c:when test="${'gayang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gayang-p.cne.go.kr/gayang-p/main.do"/>
</c:when>
<c:when test="${'gcdaeseong-h.cne.go.kr' eq sNm || 'www.gcdaeseong-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gcdaeseong-h.cne.go.kr/gcdaeseong-h/main.do"/>
</c:when>
<c:when test="${'gcgh-h.cne.go.kr' eq sNm || 'gcgh.hs.kr' eq sNm || 'www.gcgh.hs.kr' eq sNm}">
<c:set var="dUrl" value="gcgh-h.cne.go.kr/gcgh-h/main.do"/>
</c:when>
<c:when test="${'gcjoongang-h.cne.go.kr' eq sNm || 'gcjungang-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gcjoongang-h.cne.go.kr/gcjoongang-h/main.do"/>
</c:when>
<c:when test="${'gcnarae-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gcnarae-s.cne.go.kr/gcnarae-s/main.do"/>
</c:when>
<c:when test="${'gcu-k.cne.go.kr' eq sNm || 'gcu.or.kr' eq sNm || 'www.gcu.or.kr' eq sNm}">
<c:set var="dUrl" value="gcu-k.cne.go.kr/gcu-k/main.do"/>
</c:when>
<c:when test="${'gd-p.cne.go.kr' eq sNm || 'gd.es.kr' eq sNm || 'www.gd.es.kr' eq sNm}">
<c:set var="dUrl" value="gd-p.cne.go.kr/gd-p/main.do"/>
</c:when>
<c:when test="${'geochang-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geochang-h.cne.go.kr/geochang-h/main.do"/>
</c:when>
<c:when test="${'geochang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geochang-m.cne.go.kr/geochang-m/main.do"/>
</c:when>
<c:when test="${'geochang-p.cne.go.kr' eq sNm || 'geochang.es.kr' eq sNm || 'www.geochang.es.kr' eq sNm}">
<c:set var="dUrl" value="geochang-p.cne.go.kr/geochang-p/main.do"/>
</c:when>
<c:when test="${'geochang-elev-h.cne.go.kr' eq sNm || 'geochang-tech-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geochang-elev-h.cne.go.kr/geochang-tech-h/main.do"/>
</c:when>
<c:when test="${'geochayeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geochayeo-m.cne.go.kr/geochayeo-m/main.do"/>
</c:when>
<c:when test="${'geoje-h.cne.go.kr' eq sNm || 'geoje.hs.kr' eq sNm || 'www.geoje.hs.kr' eq sNm}">
<c:set var="dUrl" value="geoje-h.cne.go.kr/geoje-h/main.do"/>
</c:when>
<c:when test="${'geoje-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geoje-k.cne.go.kr/geoje-k/main.do"/>
</c:when>
<c:when test="${'geoje-m.cne.go.kr' eq sNm || 'geoje.ms.kr' eq sNm || 'www.geoje.ms.kr' eq sNm}">
<c:set var="dUrl" value="geoje-m.cne.go.kr/geoje-m/main.do"/>
</c:when>
<c:when test="${'geoje-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geoje-p.cne.go.kr/geoje-p/main.do"/>
</c:when>
<c:when test="${'geoje-th-h.cne.go.kr' eq sNm || 'www.geoje-th.hs.kr' eq sNm || 'geoje-th.hs.kr' eq sNm}">
<c:set var="dUrl" value="geoje-th-h.cne.go.kr/geoje-th-h/main.do"/>
</c:when>
<c:when test="${'geojejeil-h.cne.go.kr' eq sNm || 'geojejeil.hs.kr' eq sNm || 'www.geojejeil.hs.kr' eq sNm}">
<c:set var="dUrl" value="geojejeil-h.cne.go.kr/geojejeil-h/main.do"/>
</c:when>
<c:when test="${'geojejeil-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geojejeil-m.cne.go.kr/geojejeil-m/main.do"/>
</c:when>
<c:when test="${'geojesangmoon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geojesangmoon-m.cne.go.kr/geojesangmoon-m/main.do"/>
</c:when>
<c:when test="${'georyu-p.cne.go.kr' eq sNm || 'georyu.es.kr' eq sNm || 'www.georyu.es.kr' eq sNm}">
<c:set var="dUrl" value="georyu-p.cne.go.kr/georyu-p/main.do"/>
</c:when>
<c:when test="${'geumbit-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geumbit-p.cne.go.kr/geumbit-p/main.do"/>
</c:when>
<c:when test="${'geumgok-m.cne.go.kr' eq sNm || 'www.geumgok-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geumgok-m.cne.go.kr/geumgok-m/main.do"/>
</c:when>
<c:when test="${'geumnam-h.cne.go.kr' eq sNm || 'www.geumnam.hs.kr' eq sNm || 'geumnam.hs.kr' eq sNm}">
<c:set var="dUrl" value="geumnam-h.cne.go.kr/geumnam-h/main.do"/>
</c:when>
<c:when test="${'geumnam-m.cne.go.kr' eq sNm || 'geumnam.ms.kr' eq sNm || 'www.geumnam.ms.kr' eq sNm}">
<c:set var="dUrl" value="geumnam-m.cne.go.kr/geumnam-m/main.do"/>
</c:when>
<c:when test="${'geumo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geumo-m.cne.go.kr/geumo-m/main.do"/>
</c:when>
<c:when test="${'geumo-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geumo-p.cne.go.kr/geumo-p/main.do"/>
</c:when>
<c:when test="${'geumsan-p.cne.go.kr' eq sNm || 'www.geumsan.es.kr' eq sNm || 'geumsan.es.kr' eq sNm}">
<c:set var="dUrl" value="geumsan-p.cne.go.kr/geumsan-p/main.do"/>
</c:when>
<c:when test="${'geumseo-p.cne.go.kr' eq sNm || 'geumseo.es.kr' eq sNm || 'www.geumseo.es.kr' eq sNm}">
<c:set var="dUrl" value="geumseo-p.cne.go.kr/geumseo-p/main.do"/>
</c:when>
<c:when test="${'geumseong-p.cne.go.kr' eq sNm || 'geumseong.es.kr' eq sNm || 'www.geumseong.es.kr' eq sNm}">
<c:set var="dUrl" value="geumseong-p.cne.go.kr/geumseong-p/main.do"/>
</c:when>
<c:when test="${'geumsong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geumsong-m.cne.go.kr/geumsong-m/main.do"/>
</c:when>
<c:when test="${'geumsong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="geumsong-p.cne.go.kr/geumsong-p/main.do"/>
</c:when>
<c:when test="${'ggch-h.cne.go.kr' eq sNm || 'www.ggch.hs.kr' eq sNm || 'ggch.hs.kr' eq sNm}">
<c:set var="dUrl" value="ggch-h.cne.go.kr/ggch-h/main.do"/>
</c:when>
<c:when test="${'gguji-p.cne.go.kr' eq sNm || 'www.gguji.es.kr' eq sNm || 'gguji.es.kr' eq sNm}">
<c:set var="dUrl" value="gguji-p.cne.go.kr/gguji-p/main.do"/>
</c:when>
<c:when test="${'gh-boogok-p.cne.go.kr' eq sNm || 'gh-boogok.es.kr' eq sNm || 'www.gh-boogok.es.kr' eq sNm}">
<c:set var="dUrl" value="gh-boogok-p.cne.go.kr/gh-boogok-p/main.do"/>
</c:when>
<c:when test="${'gh-kwandong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gh-kwandong-p.cne.go.kr/gh-kwandong-p/main.do"/>
</c:when>
<c:when test="${'ghdaecheong-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghdaecheong-h.cne.go.kr/ghdaecheong-h/main.do"/>
</c:when>
<c:when test="${'ghdaedong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghdaedong-m.cne.go.kr/ghdaedong-m/main.do"/>
</c:when>
<c:when test="${'ghdaegok-m.cne.go.kr' eq sNm || 'gdaegok.ms.kr' eq sNm || 'www.gdaegok.ms.kr' eq sNm}">
<c:set var="dUrl" value="ghdaegok-m.cne.go.kr/ghdaegok-m/main.do"/>
</c:when>
<c:when test="${'ghdeokjeong-p.cne.go.kr' eq sNm || 'www.dukjung.es.kr' eq sNm || 'dukjung.es.kr' eq sNm}">
<c:set var="dUrl" value="ghdeokjeong-p.cne.go.kr/ghdeokjeong-p/main.do"/>
</c:when>
<c:when test="${'ghdongkwang-p.cne.go.kr' eq sNm || 'dongkwang.es.kr' eq sNm || 'www.dongkwang.es.kr' eq sNm}">
<c:set var="dUrl" value="ghdongkwang-p.cne.go.kr/ghdongkwang-p/main.do"/>
</c:when>
<c:when test="${'ghgaya-h.cne.go.kr' eq sNm || 'www.ghgaya.hs.kr' eq sNm || 'ghgaya.hs.kr' eq sNm}">
<c:set var="dUrl" value="ghgaya-h.cne.go.kr/ghgaya-h/main.do"/>
</c:when>
<c:when test="${'ghgeonseol-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghgeonseol-h.cne.go.kr/ghgeonseol-h/main.do"/>
</c:when>
<c:when test="${'ghhapseong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghhapseong-p.cne.go.kr/ghhapseong-p/main.do"/>
</c:when>
<c:when test="${'ghhwalcheon-p.cne.go.kr' eq sNm || 'hoalchun.es.kr' eq sNm || 'www.hoalchun.es.kr' eq sNm}">
<c:set var="dUrl" value="ghhwalcheon-p.cne.go.kr/ghhwalcheon-p/main.do"/>
</c:when>
<c:when test="${'ghja-h.cne.go.kr' eq sNm || 'www.khja.hs.kr' eq sNm || 'khja.hs.kr' eq sNm}">
<c:set var="dUrl" value="ghja-h.cne.go.kr/ghja-h/main.do"/>
</c:when>
<c:when test="${'ghmosan-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghmosan-m.cne.go.kr/ghmosan-m/main.do"/>
</c:when>
<c:when test="${'ghmosan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghmosan-p.cne.go.kr/ghmosan-p/main.do"/>
</c:when>
<c:when test="${'ghoedong-p.cne.go.kr' eq sNm || 'ghoedong.es.kr' eq sNm || 'www.ghoedong.es.kr' eq sNm}">
<c:set var="dUrl" value="ghoedong-p.cne.go.kr/ghoedong-p/main.do"/>
</c:when>
<c:when test="${'ghsambang-h.cne.go.kr' eq sNm || 'www.ghsambang.hs.kr' eq sNm || 'ghsambang.hs.kr' eq sNm}">
<c:set var="dUrl" value="ghsambang-h.cne.go.kr/ghsambang-h/main.do"/>
</c:when>
<c:when test="${'ghsamseong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghsamseong-p.cne.go.kr/ghsamseong-p/main.do"/>
</c:when>
<c:when test="${'ghsinan-p.cne.go.kr' eq sNm || 'ghsinan.es.kr' eq sNm || 'www.ghsinan.es.kr' eq sNm}">
<c:set var="dUrl" value="ghsinan-p.cne.go.kr/ghsinan-p/main.do"/>
</c:when>
<c:when test="${'ghsunam-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghsunam-h.cne.go.kr/ghsunam-h/main.do"/>
</c:when>
<c:when test="${'ghyeongun-h.cne.go.kr' eq sNm || 'yeongun.hs.kr' eq sNm || 'www.yeongun.hs.kr' eq sNm}">
<c:set var="dUrl" value="ghyeongun-h.cne.go.kr/ghyeongun-h/main.do"/>
</c:when>
<c:when test="${'ghyeongun-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghyeongun-p.cne.go.kr/ghyeongun-p/main.do"/>
</c:when>
<c:when test="${'ghyulha-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghyulha-k.cne.go.kr/ghyulha-k/main.do"/>
</c:when>
<c:when test="${'ghyulha-p.cne.go.kr' eq sNm || 'www.ghyulha.es.kr' eq sNm || 'ghyulha.es.kr' eq sNm}">
<c:set var="dUrl" value="ghyulha-p.cne.go.kr/ghyulha-p/main.do"/>
</c:when>
<c:when test="${'ghyulsan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ghyulsan-p.cne.go.kr/ghyulsan-p/main.do"/>
</c:when>
<c:when test="${'gilgok-p.cne.go.kr' eq sNm || 'www.gilgok.es.kr' eq sNm || 'gilgok.es.kr' eq sNm}">
<c:set var="dUrl" value="gilgok-p.cne.go.kr/gilgok-p/main.do"/>
</c:when>
<c:when test="${'gimfl-h.cne.go.kr' eq sNm || 'www.gimfl.hs.kr' eq sNm || 'gimfl.hs.kr' eq sNm}">
<c:set var="dUrl" value="gimfl-h.cne.go.kr/gimfl-h/main.do"/>
</c:when>
<c:when test="${'gimhae-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gimhae-h.cne.go.kr/gimhae-h/main.do"/>
</c:when>
<c:when test="${'gimhae-k.cne.go.kr' eq sNm || 'www.kimhae.kg.kr' eq sNm || 'kimhae.kg.kr' eq sNm}">
<c:set var="dUrl" value="gimhae-k.cne.go.kr/gimhae-k/main.do"/>
</c:when>
<c:when test="${'gimhaejeil-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gimhaejeil-h.cne.go.kr/gimhaejeil-h/main.do"/>
</c:when>
<c:when test="${'gimhaeseo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gimhaeseo-m.cne.go.kr/gimhaeseo-m/main.do"/>
</c:when>
<c:when test="${'gimhaeyeo-m.cne.go.kr' eq sNm || 'www.kimhaeg.ms.kr' eq sNm || 'kimhaeg.ms.kr' eq sNm}">
<c:set var="dUrl" value="gimhaeyeo-m.cne.go.kr/gimhaeyeo-m/main.do"/>
</c:when>
<c:when test="${'gimhaeyulha-h.cne.go.kr' eq sNm || 'yulha.hs.kr' eq sNm || 'www.yulha.hs.kr' eq sNm}">
<c:set var="dUrl" value="gimhaeyulha-h.cne.go.kr/gimhaeyulha-h/main.do"/>
</c:when>
<c:when test="${'giseong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="giseong-p.cne.go.kr/giseong-p/main.do"/>
</c:when>
<c:when test="${'gj-sangmoon-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gj-sangmoon-h.cne.go.kr/gj-sangmoon-h/main.do"/>
</c:when>
<c:when test="${'gjdongbu-p.cne.go.kr' eq sNm || 'www.gjdongbu.es.kr' eq sNm || 'gjdongbu.es.kr' eq sNm}">
<c:set var="dUrl" value="gjdongbu-p.cne.go.kr/gjdongbu-p/main.do"/>
</c:when>
<c:when test="${'gjgohyeon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjgohyeon-m.cne.go.kr/gjgohyeon-m/main.do"/>
</c:when>
<c:when test="${'gjgohyeon-p.cne.go.kr' eq sNm || 'www.goh.es.kr' eq sNm || 'goh.es.kr' eq sNm}">
<c:set var="dUrl" value="gjgohyeon-p.cne.go.kr/gjgohyeon-p/main.do"/>
</c:when>
<c:when test="${'gjja-p.cne.go.kr' eq sNm || 'www.gjja.es.kr' eq sNm || 'gjja.es.kr' eq sNm}">
<c:set var="dUrl" value="gjja-p.cne.go.kr/gjja-p/main.do"/>
</c:when>
<c:when test="${'gjjungang-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjjungang-h.cne.go.kr/gjjungang-h/main.do"/>
</c:when>
<c:when test="${'gjjungang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjjungang-m.cne.go.kr/gjjungang-m/main.do"/>
</c:when>
<c:when test="${'gjmajeon-p.cne.go.kr' eq sNm || 'majeon.es.kr' eq sNm || 'www.majeon.es.kr' eq sNm}">
<c:set var="dUrl" value="gjmajeon-p.cne.go.kr/gjmajeon-p/main.do"/>
</c:when>
<c:when test="${'gjp-m.cne.go.kr' eq sNm || 'gjp.ms.kr' eq sNm || 'www.gjp.ms.kr' eq sNm}">
<c:set var="dUrl" value="gjp-m.cne.go.kr/gjp-m/main.do"/>
</c:when>
<c:when test="${'gjsangdong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjsangdong-p.cne.go.kr/gjsangdong-p/main.do"/>
</c:when>
<c:when test="${'gjsongjeong-p.cne.go.kr' eq sNm || 'www.gjsongjeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjsongjeong-p.cne.go.kr/gjsongjeong-p/main.do"/>
</c:when>
<c:when test="${'gjyangjeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjyangjeong-p.cne.go.kr/gjyangjeong-p/main.do"/>
</c:when>
<c:when test="${'gjyangji-p.cne.go.kr' eq sNm || 'www.gjyangji.es.kr' eq sNm || 'gjyangji.es.kr' eq sNm}">
<c:set var="dUrl" value="gjyangji-p.cne.go.kr/gjyangji-p/main.do"/>
</c:when>
<c:when test="${'gjyongsan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjyongsan-p.cne.go.kr/gjyongsan-p/main.do"/>
</c:when>
<c:when test="${'gjyongso-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gjyongso-p.cne.go.kr/gjyongso-p/main.do"/>
</c:when>
<c:when test="${'gmj-m.cne.go.kr' eq sNm || 'www.gmj.ms.kr' eq sNm || 'gmj.ms.kr' eq sNm}">
<c:set var="dUrl" value="gmj-m.cne.go.kr/gmj-m/main.do"/>
</c:when>
<c:when test="${'gnautomobile-h.cne.go.kr' eq sNm || 'www.gnautomobile.hs.kr' eq sNm || 'gnautomobile.hs.kr' eq sNm}">
<c:set var="dUrl" value="gnautomobile-h.cne.go.kr/gnautomobile-h/main.do"/>
</c:when>
<c:when test="${'cneonline-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="cneonline-h.cne.go.kr/cneonline-h/main.do"/>
</c:when>
<c:when test="${'gngseumak-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gngseumak-h.cne.go.kr/gngseumak-h/main.do"/>
</c:when>
<c:when test="${'gni-h.cne.go.kr' eq sNm || 'www.gni.hs.kr' eq sNm || 'gni.hs.kr' eq sNm}">
<c:set var="dUrl" value="gni-h.cne.go.kr/gni-h/main.do"/>
</c:when>
<c:when test="${'gnjayeong-h.cne.go.kr' eq sNm || 'jayoung.hs.kr' eq sNm || 'www.jayoung.hs.kr' eq sNm}">
<c:set var="dUrl" value="gnjayeong-h.cne.go.kr/gnjayeong-h/main.do"/>
</c:when>
<c:when test="${'gnkkumkium-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gnkkumkium-m.cne.go.kr/gnkkumkium-m/main.do"/>
</c:when>
<c:when test="${'gnms-h.cne.go.kr' eq sNm || 'gnms.hs.kr' eq sNm || 'www.gnms.hs.kr' eq sNm}">
<c:set var="dUrl" value="gnms-h.cne.go.kr/gnms-h/main.do"/>
</c:when>
<c:when test="${'gntour-h.cne.go.kr' eq sNm || 'www.gntour.hs.kr' eq sNm || 'gntour.hs.kr' eq sNm}">
<c:set var="dUrl" value="gntour-h.cne.go.kr/gntour-h/main.do"/>
</c:when>
<c:when test="${'gnubs-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gnubs-h.cne.go.kr/gnubs-h/main.do"/>
</c:when>
<c:when test="${'gnubs-m.cne.go.kr' eq sNm || 'www.gnubs.ms.kr' eq sNm || 'gnubs.ms.kr' eq sNm}">
<c:set var="dUrl" value="gnubs-m.cne.go.kr/gnubs-m/main.do"/>
</c:when>
<c:when test="${'goam-p.cne.go.kr' eq sNm || 'www.goam.es.kr' eq sNm || 'goam.es.kr' eq sNm}">
<c:set var="dUrl" value="goam-p.cne.go.kr/goam-p/main.do"/>
</c:when>
<c:when test="${'gohyanguibom-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gohyanguibom-k.cne.go.kr/gohyanguibom-k/main.do"/>
</c:when>
<c:when test="${'gohyeon-m.cne.go.kr' eq sNm || 'www.gohyun.ms.kr' eq sNm || 'gohyun.ms.kr' eq sNm}">
<c:set var="dUrl" value="gohyeon-m.cne.go.kr/gohyeon-m/main.do"/>
</c:when>
<c:when test="${'gohyun-p.cne.go.kr' eq sNm || 'www.gohyun.es.kr' eq sNm || 'gohyun.es.kr' eq sNm}">
<c:set var="dUrl" value="gohyun-p.cne.go.kr/gohyun-p/main.do"/>
</c:when>
<c:when test="${'goje-m.cne.go.kr' eq sNm || 'www.goje.ms.kr' eq sNm || 'goje.ms.kr' eq sNm}">
<c:set var="dUrl" value="goje-m.cne.go.kr/goje-m/main.do"/>
</c:when>
<c:when test="${'goje-p.cne.go.kr' eq sNm || 'goje.es.kr' eq sNm || 'www.goje.es.kr' eq sNm}">
<c:set var="dUrl" value="goje-p.cne.go.kr/goje-p/main.do"/>
</c:when>
<c:when test="${'gojeon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gojeon-p.cne.go.kr/gojeon-p/main.do"/>
</c:when>
<c:when test="${'gomnae-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gomnae-k.cne.go.kr/gomnae-k/main.do"/>
</c:when>
<c:when test="${'gonam-p.cne.go.kr' eq sNm || 'gonam.es.kr' eq sNm || 'www.gonam.es.kr' eq sNm}">
<c:set var="dUrl" value="gonam-p.cne.go.kr/gonam-p/main.do"/>
</c:when>
<c:when test="${'gonmyeong-p.cne.go.kr' eq sNm || 'www.gonmyeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gonmyeong-p.cne.go.kr/gonmyeong-p/main.do"/>
</c:when>
<c:when test="${'gonri-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gonri-p.cne.go.kr/gonri-p/main.do"/>
</c:when>
<c:when test="${'gonyang-h.cne.go.kr' eq sNm || 'gonyango.hs.kr' eq sNm || 'www.gonyango.hs.kr' eq sNm}">
<c:set var="dUrl" value="gonyang-h.cne.go.kr/gonyang-h/main.do"/>
</c:when>
<c:when test="${'gonyang-m.cne.go.kr' eq sNm || 'www.gonyang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gonyang-m.cne.go.kr/gonyang-m/main.do"/>
</c:when>
<c:when test="${'gonyang-p.cne.go.kr' eq sNm || 'www.gonyang.es.kr' eq sNm || 'gonyang.es.kr' eq sNm}">
<c:set var="dUrl" value="gonyang-p.cne.go.kr/gonyang-p/main.do"/>
</c:when>
<c:when test="${'goobong-p.cne.go.kr' eq sNm || 'goobong.es.kr' eq sNm || 'www.goobong.es.kr' eq sNm}">
<c:set var="dUrl" value="goobong-p.cne.go.kr/goobong-p/main.do"/>
</c:when>
<c:when test="${'goseong-k.cne.go.kr' eq sNm || 'goseong.kg.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="goseong-k.cne.go.kr/goseong/main.do"/>
</c:when>
<c:when test="${'goseong-h.cne.go.kr' eq sNm || 'www.goseong-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="goseong-h.cne.go.kr/goseong-h/main.do"/>
</c:when>
<c:when test="${'goseong-m.cne.go.kr' eq sNm || 'goseong.ms.kr' eq sNm || 'www.goseong-m.cne.go.kr' eq sNm || 'www.goseong.ms.kr' eq sNm}">
<c:set var="dUrl" value="goseong-m.cne.go.kr/goseong-m/main.do"/>
</c:when>
<c:when test="${'goseong-p.cne.go.kr' eq sNm || 'goseong.es.kr' eq sNm || 'www.goseong.es.kr' eq sNm}">
<c:set var="dUrl" value="goseong-p.cne.go.kr/goseong-p/main.do"/>
</c:when>
<c:when test="${'goseongdong-m.cne.go.kr' eq sNm || 'goseongdong.ms.kr' eq sNm || 'www.goseongdong.ms.kr' eq sNm}">
<c:set var="dUrl" value="goseongdong-m.cne.go.kr/goseongdong-m/main.do"/>
</c:when>
<c:when test="${'goseongyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="goseongyeo-m.cne.go.kr/goseongyeo-m/main.do"/>
</c:when>
<c:when test="${'gr-h.cne.go.kr' eq sNm || 'gr.hs.kr' eq sNm || 'www.gr.hs.kr' eq sNm || 'hadswww.hads.hs.kr.hs.kr' eq sNm || 'hads.hs.kr' eq sNm}">
<c:set var="dUrl" value="gr-h.cne.go.kr/gr-h/main.do"/>
</c:when>
<c:when test="${'gr-m.cne.go.kr' eq sNm || 'www.gr.ms.kr' eq sNm || 'gr.ms.kr' eq sNm}">
<c:set var="dUrl" value="gr-m.cne.go.kr/gr-m/main.do"/>
</c:when>
<c:when test="${'gsdaeseong-p.cne.go.kr' eq sNm || 'www.daeseong.es.kr' eq sNm || 'daeseong.es.kr' eq sNm}">
<c:set var="dUrl" value="gsdaeseong-p.cne.go.kr/gsdaeseong-p/main.do"/>
</c:when>
<c:when test="${'gsh-h.cne.go.kr' eq sNm || 'gsh.hs.kr' eq sNm || 'www.gsh.hs.kr' eq sNm}">
<c:set var="dUrl" value="gsh-h.cne.go.kr/gsh-h/main.do"/>
</c:when>
<c:when test="${'gshs-h.cne.go.kr' eq sNm || 'gshs.hs.kr' eq sNm || 'www.gshs.hs.kr' eq sNm}">
<c:set var="dUrl" value="gshs-h.cne.go.kr/gshs-h/main.do"/>
</c:when>
<c:when test="${'gsjung-m.cne.go.kr' eq sNm || 'www.gsjung.ms.kr' eq sNm || 'gsjung.ms.kr' eq sNm}">
<c:set var="dUrl" value="gsjung-m.cne.go.kr/gsjung-m/main.do"/>
</c:when>
<c:when test="${'gssamsan-p.cne.go.kr' eq sNm || 'www.gssamsan.es.kr' eq sNm || 'gssamsan.es.kr' eq sNm}">
<c:set var="dUrl" value="gssamsan-p.cne.go.kr/gssamsan-p/main.do"/>
</c:when>
<c:when test="${'gths-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gths-h.cne.go.kr/gths-h/main.do"/>
</c:when>
<c:when test="${'gtshs-h.cne.go.kr' eq sNm || 'gtshs.hs.kr' eq sNm || 'www.gtshs.hs.kr' eq sNm}">
<c:set var="dUrl" value="gtshs-h.cne.go.kr/gtshs-h/main.do"/>
</c:when>
<c:when test="${'guam-m.cne.go.kr' eq sNm || 'guam.ms.kr' eq sNm || 'www.guam.ms.kr' eq sNm}">
<c:set var="dUrl" value="guam-m.cne.go.kr/guam-m/main.do"/>
</c:when>
<c:when test="${'guam-p.cne.go.kr' eq sNm || 'guam.es.kr' eq sNm || 'www.guam.es.kr' eq sNm}">
<c:set var="dUrl" value="guam-p.cne.go.kr/guam-p/main.do"/>
</c:when>
<c:when test="${'guksan-p.cne.go.kr' eq sNm || 'www.guksan.es.kr' eq sNm || 'guksan.es.kr' eq sNm}">
<c:set var="dUrl" value="guksan-p.cne.go.kr/guksan-p/main.do"/>
</c:when>
<c:when test="${'guman-p.cne.go.kr' eq sNm || 'www.guman.es.kr' eq sNm || 'guman.es.kr' eq sNm}">
<c:set var="dUrl" value="guman-p.cne.go.kr/guman-p/main.do"/>
</c:when>
<c:when test="${'gumban-p.cne.go.kr' eq sNm || 'www.gumban.es.kr' eq sNm || 'gumban.es.kr' eq sNm}">
<c:set var="dUrl" value="gumban-p.cne.go.kr/gumban-p/main.do"/>
</c:when>
<c:when test="${'gumho-p.cne.go.kr' eq sNm || 'www.gumho.es.kr' eq sNm || 'gumho.es.kr' eq sNm}">
<c:set var="dUrl" value="gumho-p.cne.go.kr/gumho-p/main.do"/>
</c:when>
<c:when test="${'gunbs-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gunbs-m.cne.go.kr/gunbs-m/main.do"/>
</c:when>
<c:when test="${'gunbuk-h.cne.go.kr' eq sNm || 'www.gunbuk-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gunbuk-h.cne.go.kr/gunbuk-h/main.do"/>
</c:when>
<c:when test="${'gunbuk-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gunbuk-m.cne.go.kr/gunbuk-m/main.do"/>
</c:when>
<c:when test="${'gunbuk-p.cne.go.kr' eq sNm || 'gunbuk.es.kr' eq sNm || 'www.gunbuk.es.kr' eq sNm}">
<c:set var="dUrl" value="gunbuk-p.cne.go.kr/gunbuk-p/main.do"/>
</c:when>
<c:when test="${'gunghang-p.cne.go.kr' eq sNm || 'www.gunghang.es.kr' eq sNm || 'gunghang.es.kr' eq sNm}">
<c:set var="dUrl" value="gunghang-p.cne.go.kr/gunghang-p/main.do"/>
</c:when>
<c:when test="${'gungryu-p.cne.go.kr' eq sNm || 'gungryu.es.kr' eq sNm || 'www.gungryu.es.kr' eq sNm}">
<c:set var="dUrl" value="gungryu-p.cne.go.kr/gungryu-p/main.do"/>
</c:when>
<c:when test="${'gusan-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gusan-h.cne.go.kr/gusan-h/main.do"/>
</c:when>
<c:when test="${'gusan-p.cne.go.kr' eq sNm || 'guseo-p.cne.go.kr' eq sNm || 'kusan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gusan-p.cne.go.kr/gusan-p/main.do"/>
</c:when>
<c:when test="${'gwanbong-p.cne.go.kr' eq sNm || 'kwanbong.es.kr' eq sNm || 'www.kwanbong.es.kr' eq sNm}">
<c:set var="dUrl" value="gwanbong-p.cne.go.kr/gwanbong-p/main.do"/>
</c:when>
<c:when test="${'gwangdo-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gwangdo-k.cne.go.kr/gwangdo-k/main.do"/>
</c:when>
<c:when test="${'gwangdo-p.cne.go.kr' eq sNm || 'www.gwangdo.es.kr' eq sNm || 'gwangdo.es.kr' eq sNm}">
<c:set var="dUrl" value="gwangdo-p.cne.go.kr/gwangdo-p/main.do"/>
</c:when>
<c:when test="${'gwangryeo-m.cne.go.kr' eq sNm || 'www.gwangryeo.ms.kr' eq sNm || 'gwangryeo.ms.kr' eq sNm}">
<c:set var="dUrl" value="gwangryeo-m.cne.go.kr/gwangryeo-m/main.do"/>
</c:when>
<c:when test="${'gwangryeo-p.cne.go.kr' eq sNm || 'www.gwangryeo.es.kr' eq sNm || 'gwangryeo.es.kr' eq sNm}">
<c:set var="dUrl" value="gwangryeo-p.cne.go.kr/gwangryeo-p/main.do"/>
</c:when>
<c:when test="${'gwon-h.cne.go.kr' eq sNm || 'www.gwon.hs.kr' eq sNm || 'gwon.hs.kr' eq sNm}">
<c:set var="dUrl" value="gwon-h.cne.go.kr/gwon-h/main.do"/>
</c:when>
<c:when test="${'gyearyong-p.cne.go.kr' eq sNm || 'gyearyong.es.kr' eq sNm || 'www.gyearyong.es.kr' eq sNm}">
<c:set var="dUrl" value="gyearyong-p.cne.go.kr/gyearyong-p/main.do"/>
</c:when>
<c:when test="${'gyechang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gyechang-p.cne.go.kr/gyechang-p/main.do"/>
</c:when>
<c:when test="${'gyedong-p.cne.go.kr' eq sNm || 'gyedong.es.kr' eq sNm || 'www.gyedong.es.kr' eq sNm}">
<c:set var="dUrl" value="gyedong-p.cne.go.kr/gyedong-p/main.do"/>
</c:when>
<c:when test="${'gyeonghae-h.cne.go.kr' eq sNm || 'gyeonghae.hs.kr' eq sNm || 'www.gyeonghae.hs.kr' eq sNm}">
<c:set var="dUrl" value="gyeonghae-h.cne.go.kr/gyeonghae-h/main.do"/>
</c:when>
<c:when test="${'gyeonghaeyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gyeonghaeyeo-m.cne.go.kr/gyeonghaeyeo-m/main.do"/>
</c:when>
<c:when test="${'gyeonghwa-p.cne.go.kr' eq sNm || 'www.gyeonghwa-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gyeonghwa-p.cne.go.kr/gyeonghwa-p/main.do"/>
</c:when>
<c:when test="${'gyeongil-h.cne.go.kr' eq sNm || 'www.kyungil.hs.kr' eq sNm || 'kyungil.hs.kr' eq sNm}">
<c:set var="dUrl" value="gyeongil-h.cne.go.kr/gyeongil-h/main.do"/>
</c:when>
<c:when test="${'gyeongjin-h.cne.go.kr' eq sNm || 'www.gyeongjin-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gyeongjin-h.cne.go.kr/gyeongjin-h/main.do"/>
</c:when>
<c:when test="${'gyeongun-m.cne.go.kr' eq sNm || 'kyeongun.ms.kr' eq sNm || 'www.kyeongun.ms.kr' eq sNm}">
<c:set var="dUrl" value="gyeongun-m.cne.go.kr/gyeongun-m/main.do"/>
</c:when>
<c:when test="${'gyeongun-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gyeongun-p.cne.go.kr/gyeongun-p/main.do"/>
</c:when>
<c:when test="${'gyobang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="gyobang-p.cne.go.kr/gyobang-p/main.do"/>
</c:when>
<c:when test="${'gyphyun-p.cne.go.kr' eq sNm || 'gyphyun.es.kr' eq sNm || 'www.gyphyun.es.kr' eq sNm}">
<c:set var="dUrl" value="gyphyun-p.cne.go.kr/gyphyun-p/main.do"/>
</c:when>
<c:when test="${'habook.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="habook.cne.go.kr/habook/main.do"/>
</c:when>
<c:when test="${'hacheong-m.cne.go.kr' eq sNm || 'hacheong.ms.kr' eq sNm || 'hacheing-m.cne.go.kr' eq sNm || 'www.hacheong.ms.kr' eq sNm}">
<c:set var="dUrl" value="hacheong-m.cne.go.kr/hacheong-m/main.do"/>
</c:when>
<c:when test="${'hachon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hachon-p.cne.go.kr/hachon-p/main.do"/>
</c:when>
<c:when test="${'hadaesan-p.cne.go.kr' eq sNm || 'daesan.es.kr' eq sNm || 'www.daesan.es.kr' eq sNm}">
<c:set var="dUrl" value="hadaesan-p.cne.go.kr/hadaesan-p/main.do"/>
</c:when>
<c:when test="${'hadong-h.cne.go.kr' eq sNm || 'hadong.hs.kr' eq sNm || 'www.hadong.hs.kr' eq sNm}">
<c:set var="dUrl" value="hadong-h.cne.go.kr/hadong-h/main.do"/>
</c:when>
<c:when test="${'hadong-kg.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hadong-kg.cne.go.kr/hadong-kg/main.do"/>
</c:when>
<c:when test="${'hadong-m.cne.go.kr' eq sNm || 'hadong.ms.kr' eq sNm || 'www.hadong.ms.kr' eq sNm}">
<c:set var="dUrl" value="hadong-m.cne.go.kr/hadong-m/main.do"/>
</c:when>
<c:when test="${'hadong-p.cne.go.kr' eq sNm || 'www.hadong.es.kr' eq sNm || 'hadong.es.kr' eq sNm}">
<c:set var="dUrl" value="hadong-p.cne.go.kr/hadong-p/main.do"/>
</c:when>
<c:when test="${'hadongjungang-m.cne.go.kr' eq sNm || 'www.hadongjungang.ms.kr' eq sNm || 'hadongjungang.ms.kr' eq sNm}">
<c:set var="dUrl" value="hadongjungang-m.cne.go.kr/hadongjungang-m/main.do"/>
</c:when>
<c:when test="${'haein-m.cne.go.kr' eq sNm || 'www.haein.ms.kr' eq sNm || 'haein.ms.kr' eq sNm}">
<c:set var="dUrl" value="haein-m.cne.go.kr/haein-m/main.do"/>
</c:when>
<c:when test="${'haein-p.cne.go.kr' eq sNm || 'haein.es.kr' eq sNm || 'www.haein.es.kr' eq sNm}">
<c:set var="dUrl" value="haein-p.cne.go.kr/haein-p/main.do"/>
</c:when>
<c:when test="${'haeseong-h.cne.go.kr' eq sNm || 'haeseong.kr' eq sNm || 'www.haeseong.kr' eq sNm}">
<c:set var="dUrl" value="haeseong-h.cne.go.kr/haeseong-h/main.do"/>
</c:when>
<c:when test="${'haeun-m.cne.go.kr' eq sNm || 'www.haeun.ms.kr' eq sNm || 'haeun.ms.kr' eq sNm}">
<c:set var="dUrl" value="haeun-m.cne.go.kr/haeun-m/main.do"/>
</c:when>
<c:when test="${'haeun-p.cne.go.kr' eq sNm || 'www.haeun.es.kr' eq sNm || 'haeun.es.kr' eq sNm}">
<c:set var="dUrl" value="haeun-p.cne.go.kr/haeun-p/main.do"/>
</c:when>
<c:when test="${'haewonkkotsup-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="haewonkkotsup-k.cne.go.kr/haewonkkotsup-k/main.do"/>
</c:when>
<c:when test="${'haeyang-p.cne.go.kr' eq sNm || 'haeyang.es.kr' eq sNm || 'www.haeyang.es.kr' eq sNm}">
<c:set var="dUrl" value="haeyang-p.cne.go.kr/haeyang-p/main.do"/>
</c:when>
<c:when test="${'hai-p.cne.go.kr' eq sNm || 'www.hai.es.kr' eq sNm || 'hai.es.kr' eq sNm}">
<c:set var="dUrl" value="hai-p.cne.go.kr/hai-p/main.do"/>
</c:when>
<c:when test="${'hail-p.cne.go.kr' eq sNm || 'hail.es.kr' eq sNm || 'www.hail.es.kr' eq sNm}">
<c:set var="dUrl" value="hail-p.cne.go.kr/hail-p/main.do"/>
</c:when>
<c:when test="${'hakrim-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hakrim-p.cne.go.kr/hakrim-p/main.do"/>
</c:when>
<c:when test="${'hallim-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hallim-m.cne.go.kr/hallim-m/main.do"/>
</c:when>
<c:when test="${'haman-h.cne.go.kr' eq sNm || 'www.hamango.hs.kr' eq sNm || 'hamango.hs.kr' eq sNm}">
<c:set var="dUrl" value="haman-h.cne.go.kr/haman-h/main.do"/>
</c:when>
<c:when test="${'haman-m.cne.go.kr' eq sNm || 'www.haman.ms.kr' eq sNm || 'haman.ms.kr' eq sNm}">
<c:set var="dUrl" value="haman-m.cne.go.kr/haman-m/main.do"/>
</c:when>
<c:when test="${'haman-p.cne.go.kr' eq sNm || 'www.haman.es.kr' eq sNm || 'haman.es.kr' eq sNm}">
<c:set var="dUrl" value="haman-p.cne.go.kr/haman-p/main.do"/>
</c:when>
<c:when test="${'hamangirl-m.cne.go.kr' eq sNm || 'hamgirl.ms.kr' eq sNm || 'www.hamgirl.ms.kr' eq sNm}">
<c:set var="dUrl" value="hamangirl-m.cne.go.kr/hamangirl-m/main.do"/>
</c:when>
<c:when test="${'hamanyou-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hamanyou-k.cne.go.kr/hamanyou-k/main.do"/>
</c:when>
<c:when test="${'hamsung-m.cne.go.kr' eq sNm || 'hamsung.ms.kr' eq sNm || 'www.hamsung.ms.kr' eq sNm}">
<c:set var="dUrl" value="hamsung-m.cne.go.kr/hamsung-m/main.do"/>
</c:when>
<c:when test="${'hamyang-h.cne.go.kr' eq sNm || 'www.hamyang.hs.kr' eq sNm || 'hamyang.hs.kr' eq sNm}">
<c:set var="dUrl" value="hamyang-h.cne.go.kr/hamyang-h/main.do"/>
</c:when>
<c:when test="${'hamyang-m.cne.go.kr' eq sNm || 'hamyang.ms.kr' eq sNm || 'www.hamyang.ms.kr' eq sNm}">
<c:set var="dUrl" value="hamyang-m.cne.go.kr/hamyang-m/main.do"/>
</c:when>
<c:when test="${'hamyang-p.cne.go.kr' eq sNm || 'hamyang.es.kr' eq sNm || 'www.hamyang.es.kr' eq sNm}">
<c:set var="dUrl" value="hamyang-p.cne.go.kr/hamyang-p/main.do"/>
</c:when>
<c:when test="${'hamyangjeil-h.cne.go.kr' eq sNm || 'www.hamyangjeil.hs.kr' eq sNm || 'hamyangjeil.hs.kr' eq sNm}">
<c:set var="dUrl" value="hamyangjeil-h.cne.go.kr/hamyangjeil-h/main.do"/>
</c:when>
<c:when test="${'hamyangyeo-m.cne.go.kr' eq sNm || 'www.hamyang-g.ms.kr' eq sNm || 'hamyang-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="hamyangyeo-m.cne.go.kr/hamyangyeo-m/main.do"/>
</c:when>
<c:when test="${'hanarum-k.cne.go.kr' eq sNm || 'www.hanarum.kg.kr' eq sNm || 'hanarum.kg.kr' eq sNm}">
<c:set var="dUrl" value="hanarum-k.cne.go.kr/hanarum-k/main.do"/>
</c:when>
<c:when test="${'handasa-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="handasa-m.cne.go.kr/handasa-m/main.do"/>
</c:when>
<c:when test="${'handeul-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="handeul-p.cne.go.kr/handeul-p/main.do"/>
</c:when>
<c:when test="${'haneul-m.cne.go.kr' eq sNm || 'haneul.ms.kr' eq sNm || 'www.haneul.ms.kr' eq sNm}">
<c:set var="dUrl" value="haneul-m.cne.go.kr/haneul-m/main.do"/>
</c:when>
<c:when test="${'hanggong-h.cne.go.kr' eq sNm || 'hanggong.hs.kr' eq sNm || 'www.hanggong.hs.kr' eq sNm}">
<c:set var="dUrl" value="hanggong-h.cne.go.kr/hanggong-h/main.do"/>
</c:when>
<c:when test="${'hanlim-p.cne.go.kr' eq sNm || 'hanlim.es.kr' eq sNm || 'www.hanlim.es.kr' eq sNm}">
<c:set var="dUrl" value="hanlim-p.cne.go.kr/hanlim-p/main.do"/>
</c:when>
<c:when test="${'hanmaum-h.cne.go.kr' eq sNm || 'hanmaum.hs.kr' eq sNm || 'www.hanmaum.hs.kr' eq sNm}">
<c:set var="dUrl" value="hanmaum-h.cne.go.kr/hanmaum-h/main.do"/>
</c:when>
<c:when test="${'hanryo-p.cne.go.kr' eq sNm || 'hanryo.es.kr' eq sNm || 'www.hanryo.es.kr' eq sNm}">
<c:set var="dUrl" value="hanryo-p.cne.go.kr/hanryo-p/main.do"/>
</c:when>
<c:when test="${'hansan-pm.cne.go.kr' eq sNm || 'hansan.ms.kr' eq sNm || 't-hansan.es.kr' eq sNm || 'www.hansan.ms.kr' eq sNm || 'www.t-hansan.es.kr' eq sNm}">
<c:set var="dUrl" value="hansan-pm.cne.go.kr/hansan-pm/main.do"/>
</c:when>
<c:when test="${'hanwool-k.cne.go.kr' eq sNm || 'hanwool.kg.kr' eq sNm || 'www.hanwool.kg.kr' eq sNm}">
<c:set var="dUrl" value="hanwool-k.cne.go.kr/hanwool-k/main.do"/>
</c:when>
<c:when test="${'hapcheon-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hapcheon-h.cne.go.kr/hapcheon-h/main.do"/>
</c:when>
<c:when test="${'hapcheon-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hapcheon-k.cne.go.kr/hapcheon-k/main.do"/>
</c:when>
<c:when test="${'hapcheon-m.cne.go.kr' eq sNm || 'www.hapcheon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hapcheon-m.cne.go.kr/hapcheon-m/main.do"/>
</c:when>
<c:when test="${'hapcheon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hapcheon-p.cne.go.kr/hapcheon-p/main.do"/>
</c:when>
<c:when test="${'hapcheonyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hapcheonyeo-m.cne.go.kr/hapcheonyeo-m/main.do"/>
</c:when>
<c:when test="${'happo-h.cne.go.kr' eq sNm || 'happo.hs.kr' eq sNm || 'www.happo.hs.kr' eq sNm}">
<c:set var="dUrl" value="happo-h.cne.go.kr/happo-h/main.do"/>
</c:when>
<c:when test="${'happo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="happo-m.cne.go.kr/happo-m/main.do"/>
</c:when>
<c:when test="${'happo-p.cne.go.kr' eq sNm || 'www.happo.es.kr' eq sNm || 'happo.es.kr' eq sNm}">
<c:set var="dUrl" value="happo-p.cne.go.kr/happo-p/main.do"/>
</c:when>
<c:when test="${'happoyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="happoyeo-m.cne.go.kr/happoyeo-m/main.do"/>
</c:when>
<c:when test="${'hapseong-p.cne.go.kr' eq sNm || 'www.hapseong.es.kr' eq sNm || 'hapseong.es.kr' eq sNm}">
<c:set var="dUrl" value="hapseong-p.cne.go.kr/hapseong-p/main.do"/>
</c:when>
<c:when test="${'hc-p.cne.go.kr' eq sNm || 'www.hacheong.es.kr' eq sNm || 'hacheong.es.kr' eq sNm}">
<c:set var="dUrl" value="hc-p.cne.go.kr/hc-p/main.do"/>
</c:when>
<c:when test="${'hcgaya-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hcgaya-p.cne.go.kr/hcgaya-p/main.do"/>
</c:when>
<c:when test="${'hcnj-p.cne.go.kr' eq sNm || 'hcnj.es.kr' eq sNm || 'www.hcnj.es.kr' eq sNm}">
<c:set var="dUrl" value="hcnj-p.cne.go.kr/hcnj-p/main.do"/>
</c:when>
<c:when test="${'hcyeo-h.cne.go.kr' eq sNm || 'www.hcyeo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hcyeo-h.cne.go.kr/hcyeo-h/main.do"/>
</c:when>
<c:when test="${'heongcheon-p.cne.go.kr' eq sNm || 'www.heongcheon.es.kr' eq sNm || 'heongcheon.es.kr' eq sNm}">
<c:set var="dUrl" value="heongcheon-p.cne.go.kr/heongcheon-p/main.do"/>
</c:when>
<c:when test="${'hi-h.cne.go.kr' eq sNm || 'www.hi.hs.kr' eq sNm || 'hi.hs.kr' eq sNm}">
<c:set var="dUrl" value="hi-h.cne.go.kr/hi-h/main.do"/>
</c:when>
<c:when test="${'hoam-m.cne.go.kr' eq sNm || 'www.hoam.ms.kr' eq sNm || 'hoam.ms.kr' eq sNm}">
<c:set var="dUrl" value="hoam-m.cne.go.kr/hoam-m/main.do"/>
</c:when>
<c:when test="${'hoam-p.cne.go.kr' eq sNm || 'www.hoam-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hoam-p.cne.go.kr/hoam-p/main.do"/>
</c:when>
<c:when test="${'hoehwa-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hoehwa-m.cne.go.kr/hoehwa-m/main.do"/>
</c:when>
<c:when test="${'hoehwa-p.cne.go.kr' eq sNm || 'hoehwa.es.kr' eq sNm || 'www.hoehwa.es.kr' eq sNm}">
<c:set var="dUrl" value="hoehwa-p.cne.go.kr/hoehwa-p/main.do"/>
</c:when>
<c:when test="${'hoewon-p.cne.go.kr' eq sNm || 'www.hoewon.es.kr' eq sNm || 'hoewon.es.kr' eq sNm}">
<c:set var="dUrl" value="hoewon-p.cne.go.kr/hoewon-p/main.do"/>
</c:when>
<c:when test="${'hoeya-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hoeya-p.cne.go.kr/hoeya-p/main.do"/>
</c:when>
<c:when test="${'hogye-m.cne.go.kr' eq sNm || 'mshg.ms.kr' eq sNm || 'www.mshg.ms.kr' eq sNm}">
<c:set var="dUrl" value="hogye-m.cne.go.kr/hogye-m/main.do"/>
</c:when>
<c:when test="${'hongje-m.cne.go.kr' eq sNm || 'www.hongje.ms.kr' eq sNm || 'hongje.ms.kr' eq sNm}">
<c:set var="dUrl" value="hongje-m.cne.go.kr/hongje-m/main.do"/>
</c:when>
<c:when test="${'hsgd-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hsgd-k.cne.go.kr/hsgd-k/main.do"/>
</c:when>
<c:when test="${'huimang-s.cne.go.kr' eq sNm || 'www.huimang-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="huimang-s.cne.go.kr/huimang-s/main.do"/>
</c:when>
<c:when test="${'hwagae-m.cne.go.kr' eq sNm || 'hwagae.ms.kr' eq sNm || 'www.hwagae.ms.kr' eq sNm}">
<c:set var="dUrl" value="hwagae-m.cne.go.kr/hwagae-m/main.do"/>
</c:when>
<c:when test="${'hwagae-p.cne.go.kr' eq sNm || 'hwagae.es.kr' eq sNm || 'www.hwagae.es.kr' eq sNm}">
<c:set var="dUrl" value="hwagae-p.cne.go.kr/hwagae-p/main.do"/>
</c:when>
<c:when test="${'hwaje-p.cne.go.kr' eq sNm || 'www.hwaje.es.kr' eq sNm || 'hwaje.es.kr' eq sNm}">
<c:set var="dUrl" value="hwaje-p.cne.go.kr/hwaje-p/main.do"/>
</c:when>
<c:when test="${'hwajung-p.cne.go.kr' eq sNm || 'hwajung.es.kr' eq sNm || 'www.hwajung.es.kr' eq sNm}">
<c:set var="dUrl" value="hwajung-p.cne.go.kr/hwajung-p/main.do"/>
</c:when>
<c:when test="${'hwalcheon-m.cne.go.kr' eq sNm || 'hwalcheon.ms.kr' eq sNm || 'www.hwalcheon.ms.kr' eq sNm}">
<c:set var="dUrl" value="hwalcheon-m.cne.go.kr/hwalcheon-m/main.do"/>
</c:when>
<c:when test="${'hwangsan-p.cne.go.kr' eq sNm || 'yshwangsan.es.kr' eq sNm || 'www.yshwangsan.es.kr' eq sNm}">
<c:set var="dUrl" value="hwangsan-p.cne.go.kr/hwangsan-p/main.do"/>
</c:when>
<c:when test="${'hwayang-p.cne.go.kr' eq sNm || 'www.hwayang.es.kr' eq sNm || 'hwayang.es.kr' eq sNm}">
<c:set var="dUrl" value="hwayang-p.cne.go.kr/hwayang-p/main.do"/>
</c:when>
<c:when test="${'hyegwang-s.cne.go.kr' eq sNm || 'www.hyegwang-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hyegwang-s.cne.go.kr/hyegwang-s/main.do"/>
</c:when>
<c:when test="${'hyeondongsup-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hyeondongsup-k.cne.go.kr/hyeondongsup-k/main.do"/>
</c:when>
<c:when test="${'hyerim-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hyerim-s.cne.go.kr/hyerim-s/main.do"/>
</c:when>
<c:when test="${'hyeseong-m.cne.go.kr' eq sNm || 'hyeseong-g.ms.kr' eq sNm || 'www.hyeseong-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="hyeseong-m.cne.go.kr/hyeseong-m/main.do"/>
</c:when>
<c:when test="${'hyoam-h.cne.go.kr' eq sNm || 'hyoam.hs.kr' eq sNm || 'www.hyoam.hs.kr' eq sNm}">
<c:set var="dUrl" value="hyoam-h.cne.go.kr/hyoam-h/main.do"/>
</c:when>
<c:when test="${'hysesang-p.cne.go.kr' eq sNm || 'www.hysesang.es.kr' eq sNm || 'hysesang.es.kr' eq sNm}">
<c:set var="dUrl" value="hysesang-p.cne.go.kr/hysesang-p/main.do"/>
</c:when>
<c:when test="${'hyundong-p.cne.go.kr' eq sNm || 'hyundong.es.kr' eq sNm || 'www.hyundong.es.kr' eq sNm}">
<c:set var="dUrl" value="hyundong-p.cne.go.kr/hyundong-p/main.do"/>
</c:when>
<c:when test="${'ibang-p.cne.go.kr' eq sNm || 'ibang.es.kr' eq sNm || 'www.ibang.es.kr' eq sNm}">
<c:set var="dUrl" value="ibang-p.cne.go.kr/ibang-p/main.do"/>
</c:when>
<c:when test="${'ibanseong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ibanseong-p.cne.go.kr/ibanseong-p/main.do"/>
</c:when>
<c:when test="${'ibuk-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ibuk-p.cne.go.kr/ibuk-p/main.do"/>
</c:when>
<c:when test="${'ice-p.cne.go.kr' eq sNm || 'ice.es.kr' eq sNm || 'www.ice.es.kr' eq sNm}">
<c:set var="dUrl" value="ice-p.cne.go.kr/ice-p/main.do"/>
</c:when>
<c:when test="${'idong-p.cne.go.kr' eq sNm || 'idong.es.kr' eq sNm || 'www.idong.es.kr' eq sNm}">
<c:set var="dUrl" value="idong-p.cne.go.kr/idong-p/main.do"/>
</c:when>
<c:when test="${'ijak-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ijak-p.cne.go.kr/ijak-p/main.do"/>
</c:when>
<c:when test="${'ildong-p.cne.go.kr' eq sNm || 'www.ildong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ildong-p.cne.go.kr/ildong-p/main.do"/>
</c:when>
<c:when test="${'ilsin-h.cne.go.kr' eq sNm || 'ilsin.hs.kr' eq sNm || 'www.ilsin.hs.kr' eq sNm}">
<c:set var="dUrl" value="ilsin-h.cne.go.kr/ilsin-h/main.do"/>
</c:when>
<c:when test="${'ilwoon-p.cne.go.kr' eq sNm || 'www.ilwoon.es.kr' eq sNm || 'ilwoon.es.kr' eq sNm}">
<c:set var="dUrl" value="ilwoon-p.cne.go.kr/ilwoon-p/main.do"/>
</c:when>
<c:when test="${'imho-m.cne.go.kr' eq sNm || 'imho.ms.kr' eq sNm || 'www.imho.ms.kr' eq sNm}">
<c:set var="dUrl" value="imho-m.cne.go.kr/imho-m/main.do"/>
</c:when>
<c:when test="${'imho-p.cne.go.kr' eq sNm || 'www.imho.es.kr' eq sNm || 'imho.es.kr' eq sNm}">
<c:set var="dUrl" value="imho-p.cne.go.kr/imho-p/main.do"/>
</c:when>
<c:when test="${'inpyong-p.cne.go.kr' eq sNm || 'inpyong.es.kr' eq sNm || 'www.inpyong.es.kr' eq sNm}">
<c:set var="dUrl" value="inpyong-p.cne.go.kr/inpyong-p/main.do"/>
</c:when>
<c:when test="${'ja-yeo-p.cne.go.kr' eq sNm || 'www.ja-yeo.es.kr' eq sNm || 'ja-yeo.es.kr' eq sNm}">
<c:set var="dUrl" value="ja-yeo-p.cne.go.kr/ja-yeo-p/main.do"/>
</c:when>
<c:when test="${'jaeun.cne.go.kr' eq sNm || 'www.jaeun.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jaeun.cne.go.kr/jaeun/main.do"/>
</c:when>
<c:when test="${'jangbok-p.cne.go.kr' eq sNm || 'jangbok.es.kr' eq sNm || 'www.jangbok.es.kr' eq sNm}">
<c:set var="dUrl" value="jangbok-p.cne.go.kr/jangbok-p/main.do"/>
</c:when>
<c:when test="${'jangjae-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jangjae-p.cne.go.kr/jangjae-p/main.do"/>
</c:when>
<c:when test="${'jangmok-m.cne.go.kr' eq sNm || 'www.jangmok-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jangmok-m.cne.go.kr/jangmok-m/main.do"/>
</c:when>
<c:when test="${'jangmok-p.cne.go.kr' eq sNm || 'www.jangmok.es.kr' eq sNm || 'jangmok.es.kr' eq sNm}">
<c:set var="dUrl" value="jangmok-p.cne.go.kr/jangmok-p/main.do"/>
</c:when>
<c:when test="${'jangpyung-p.cne.go.kr' eq sNm || 'www.jangpyung.es.kr' eq sNm || 'jangpyung.es.kr' eq sNm}">
<c:set var="dUrl" value="jangpyung-p.cne.go.kr/jangpyung-p/main.do"/>
</c:when>
<c:when test="${'jangyu-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jangyu-h.cne.go.kr/jangyu-h/main.do"/>
</c:when>
<c:when test="${'jangyu-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jangyu-k.cne.go.kr/jangyu-k/main.do"/>
</c:when>
<c:when test="${'jangyu-m.cne.go.kr' eq sNm || 'www.jangyu.ms.kr' eq sNm || 'jangyu.ms.kr' eq sNm}">
<c:set var="dUrl" value="jangyu-m.cne.go.kr/jangyu-m/main.do"/>
</c:when>
<c:when test="${'jangyu-p.cne.go.kr' eq sNm || 'jangyu.es.kr' eq sNm || 'www.jangyu.es.kr' eq sNm}">
<c:set var="dUrl" value="jangyu-p.cne.go.kr/jangyu-p/main.do"/>
</c:when>
<c:when test="${'jdmhs-h.cne.go.kr' eq sNm || 'www.jdmhs.or.kr' eq sNm || 'jdmhs.or.kr' eq sNm}">
<c:set var="dUrl" value="jdmhs-h.cne.go.kr/jdmhs-h/main.do"/>
</c:when>
<c:when test="${'jehwang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jehwang-p.cne.go.kr/jehwang-p/main.do"/>
</c:when>
<c:when test="${'jeil-m.cne.go.kr' eq sNm || 'jeil.ms.kr' eq sNm || 'www.jeil.ms.kr' eq sNm}">
<c:set var="dUrl" value="jeil-m.cne.go.kr/jeil-m/main.do"/>
</c:when>
<c:when test="${'jeogjung-p.cne.go.kr' eq sNm || 'jeogjung.es.kr' eq sNm || 'www.jeogjung.es.kr' eq sNm}">
<c:set var="dUrl" value="jeogjung-p.cne.go.kr/jeogjung-p/main.do"/>
</c:when>
<c:when test="${'jeokyang-p.cne.go.kr' eq sNm || 'jeokyang.es.kr' eq sNm || 'www.jeokyang.es.kr' eq sNm}">
<c:set var="dUrl" value="jeokyang-p.cne.go.kr/jeokyang-p/main.do"/>
</c:when>
<c:when test="${'jeonan-p.cne.go.kr' eq sNm || 'jeonan.es.kr' eq sNm || 'www.jeonan.es.kr' eq sNm}">
<c:set var="dUrl" value="jeonan-p.cne.go.kr/jeonan-p/main.do"/>
</c:when>
<c:when test="${'jeongchon-p.cne.go.kr' eq sNm || 'www.jeongchon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jeongchon-p.cne.go.kr/jeongchon-p/main.do"/>
</c:when>
<c:when test="${'jeonggok-m.cne.go.kr' eq sNm || 'www.jeonggok.ms.kr' eq sNm || 'jeonggok.ms.kr' eq sNm}">
<c:set var="dUrl" value="jeonggok-m.cne.go.kr/jeonggok-m/main.do"/>
</c:when>
<c:when test="${'jeonggok-p.cne.go.kr' eq sNm || 'jeonggok.es.kr' eq sNm || 'www.jeonggok.es.kr' eq sNm}">
<c:set var="dUrl" value="jeonggok-p.cne.go.kr/jeonggok-p/main.do"/>
</c:when>
<c:when test="${'nano-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="nano-h.cne.go.kr/jeonja-h/main.do"/>
</c:when>
<c:when test="${'jesan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jesan-p.cne.go.kr/jesan-p/main.do"/>
</c:when>
<c:when test="${'jeungsan-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jeungsan-h.cne.go.kr/jeungsan-h/main.do"/>
</c:when>
<c:when test="${'jeungsan-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jeungsan-m.cne.go.kr/jeungsan-m/main.do"/>
</c:when>
<c:when test="${'jeungsan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jeungsan-p.cne.go.kr/jeungsan-p/main.do"/>
</c:when>
<c:when test="${'jh-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jh-m.cne.go.kr/jh-m/main.do"/>
</c:when>
<c:when test="${'jhja-h.cne.go.kr' eq sNm || 'www.jhja.hs.kr' eq sNm || 'jhja.hs.kr' eq sNm}">
<c:set var="dUrl" value="jhja-h.cne.go.kr/jhja-h/main.do"/>
</c:when>
<c:when test="${'jhjangcheon-p.cne.go.kr' eq sNm || 'www.jangchun.es.kr' eq sNm || 'jangchun.es.kr' eq sNm}">
<c:set var="dUrl" value="jhjangcheon-p.cne.go.kr/jhjangcheon-p/main.do"/>
</c:when>
<c:when test="${'jhjungang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jhjungang-p.cne.go.kr/jhjungang-p/main.do"/>
</c:when>
<c:when test="${'jhnaengcheon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jhnaengcheon-m.cne.go.kr/jhnaengcheon-m/main.do"/>
</c:when>
<c:when test="${'jhnamsan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jhnamsan-p.cne.go.kr/jhnamsan-p/main.do"/>
</c:when>
<c:when test="${'jhsehwayeo-h.cne.go.kr' eq sNm || 'www.jhsehwayeo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jhsehwayeo-h.cne.go.kr/jhsehwayeo-h/main.do"/>
</c:when>
<c:when test="${'jhsinhang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jhsinhang-m.cne.go.kr/jhsinhang-m/main.do"/>
</c:when>
<c:when test="${'jhsinhang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jhsinhang-p.cne.go.kr/jhsinhang-p/main.do"/>
</c:when>
<c:when test="${'jigok-p.cne.go.kr' eq sNm || 'jigok.es.kr' eq sNm || 'www.jigok.es.kr' eq sNm}">
<c:set var="dUrl" value="jigok-p.cne.go.kr/jigok-p/main.do"/>
</c:when>
<c:when test="${'jijeong-m.cne.go.kr' eq sNm || 'www.jijeong.ms.kr' eq sNm || 'jijeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="jijeong-m.cne.go.kr/jijeong-m/main.do"/>
</c:when>
<c:when test="${'jijeong-p.cne.go.kr' eq sNm || 'jijeong.es.kr' eq sNm || 'www.jijeong.es.kr' eq sNm}">
<c:set var="dUrl" value="jijeong-p.cne.go.kr/jijeong-p/main.do"/>
</c:when>
<c:when test="${'jijok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jijok-p.cne.go.kr/jijok-p/main.do"/>
</c:when>
<c:when test="${'jillye-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jillye-m.cne.go.kr/jillye-m/main.do"/>
</c:when>
<c:when test="${'jillye-p.cne.go.kr' eq sNm || 'jillye.es.kr' eq sNm || 'www.jillye.es.kr' eq sNm}">
<c:set var="dUrl" value="jillye-p.cne.go.kr/jillye-p/main.do"/>
</c:when>
<c:when test="${'jindong-p.cne.go.kr' eq sNm || 'www.jindong.es.kr' eq sNm || 'jindong.es.kr' eq sNm}">
<c:set var="dUrl" value="jindong-p.cne.go.kr/jindong-p/main.do"/>
</c:when>
<c:when test="${'jingyo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jingyo-h.cne.go.kr/jingyo-h/main.do"/>
</c:when>
<c:when test="${'jingyo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jingyo-m.cne.go.kr/jingyo-m/main.do"/>
</c:when>
<c:when test="${'jingyo-p.cne.go.kr' eq sNm || 'www.jingyo.es.kr' eq sNm || 'jingyo.es.kr' eq sNm}">
<c:set var="dUrl" value="jingyo-p.cne.go.kr/jingyo-p/main.do"/>
</c:when>
<c:when test="${'jinhae-h.cne.go.kr' eq sNm || 'jinhae.hs.kr' eq sNm || 'www.jinhae.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinhae-h.cne.go.kr/jinhae-h/main.do"/>
</c:when>
<c:when test="${'jinhae-k.cne.go.kr' eq sNm || 'jinhae.kg.kr' eq sNm || 'www.jinhae.kg.kr' eq sNm}">
<c:set var="dUrl" value="jinhae-k.cne.go.kr/jinhae-k/main.do"/>
</c:when>
<c:when test="${'jinhae-m.cne.go.kr' eq sNm || 'jinhae.ms.kr' eq sNm || 'www.jinhae.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinhae-m.cne.go.kr/jinhae-m/main.do"/>
</c:when>
<c:when test="${'jinhaegirl-m.cne.go.kr' eq sNm || 'jinhaegirl.ms.kr' eq sNm || 'www.jinhaegirl.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinhaegirl-m.cne.go.kr/jinhaegirl-m/main.do"/>
</c:when>
<c:when test="${'jinhaegirls-h.cne.go.kr' eq sNm || 'jinhaegirls.hs.kr' eq sNm || 'www.jinhaegirls.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinhaegirls-h.cne.go.kr/jinhaegirls-h/main.do"/>
</c:when>
<c:when test="${'jinhaenam-m.cne.go.kr' eq sNm || 'jinhaenam.ms.kr' eq sNm || 'www.jinhaenam.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinhaenam-m.cne.go.kr/jinhaenam-m/main.do"/>
</c:when>
<c:when test="${'jinjeon-m.cne.go.kr' eq sNm || 'jinjun.ms.kr' eq sNm || 'www.jinjun.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinjeon-m.cne.go.kr/jinjeon-m/main.do"/>
</c:when>
<c:when test="${'jinjeon-p.cne.go.kr' eq sNm || 'jinjeon.es.kr' eq sNm || 'www.jinjeon.es.kr' eq sNm}">
<c:set var="dUrl" value="jinjeon-p.cne.go.kr/jinjeon-p/main.do"/>
</c:when>
<c:when test="${'jinjeong-p.cne.go.kr' eq sNm || 'jinjeong.es.kr' eq sNm || 'www.jinjeong.es.kr' eq sNm}">
<c:set var="dUrl" value="jinjeong-p.cne.go.kr/jinjeong-p/main.do"/>
</c:when>
<c:when test="${'jinju-f-h.cne.go.kr' eq sNm || 'jinju-f.hs.kr' eq sNm || 'www.jinju-f.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinju-f-h.cne.go.kr/jinju-f-h/main.do"/>
</c:when>
<c:when test="${'jinju-h.cne.go.kr' eq sNm || 'jinju.hs.kr' eq sNm || 'www.jinju.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinju-h.cne.go.kr/jinju-h/main.do"/>
</c:when>
<c:when test="${'jinju-jungang-m.cne.go.kr' eq sNm || 'www.jinju-jungang.ms.kr' eq sNm || 'jinju-jungang.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinju-jungang-m.cne.go.kr/jinju-jungang-m/main.do"/>
</c:when>
<c:when test="${'jinju-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jinju-k.cne.go.kr/jinju-k/main.do"/>
</c:when>
<c:when test="${'jinju-m.cne.go.kr' eq sNm || 'jinju.ms.kr' eq sNm || 'www.jinju.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinju-m.cne.go.kr/jinju-m/main.do"/>
</c:when>
<c:when test="${'jinju-mt-h.cne.go.kr' eq sNm || 'www.jinju-mt.hs.kr' eq sNm || 'jinju-mt.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinju-mt-h.cne.go.kr/jinju-mt-h/main.do"/>
</c:when>
<c:when test="${'jinju-p.cne.go.kr' eq sNm || 'jinjucho.es.kr' eq sNm || 'www.jinjucho.es.kr' eq sNm}">
<c:set var="dUrl" value="jinju-p.cne.go.kr/jinju-p/main.do"/>
</c:when>
<c:when test="${'cuees-p.cne.go.kr' eq sNm || 'buseol-p.cne.go.kr' eq sNm || 'buseol.es.kr' eq sNm || 'www.buseol.es.kr' eq sNm}">
<c:set var="dUrl" value="cuees-p.cne.go.kr/jinjubs-p/main.do"/>
</c:when>
<c:when test="${'jinjudong-m.cne.go.kr' eq sNm || 'jinjudong.ms.kr' eq sNm || 'www.jinjudong.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinjudong-m.cne.go.kr/jinjudong-m/main.do"/>
</c:when>
<c:when test="${'jinjudongjin-p.cne.go.kr' eq sNm || 'jinjudongjin.es.kr' eq sNm || 'www.jinjudongjin.es.kr' eq sNm}">
<c:set var="dUrl" value="jinjudongjin-p.cne.go.kr/jinjudongjin-p/main.do"/>
</c:when>
<c:when test="${'jinjudongmyeong-m.cne.go.kr' eq sNm || 'jinjudongmyeong.ms.kr' eq sNm || 'www.jinjudongmyeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinjudongmyeong-m.cne.go.kr/jinjudongmyeong-m/main.do"/>
</c:when>
<c:when test="${'jinjutop-m.cne.go.kr' eq sNm || 'jinjutop.ms.kr' eq sNm || 'www.jinjutop.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinjutop-m.cne.go.kr/jinjutop-m/main.do"/>
</c:when>
<c:when test="${'jinmok-p.cne.go.kr' eq sNm || 'www.jinmok.es.kr' eq sNm || 'jinmok.es.kr' eq sNm}">
<c:set var="dUrl" value="jinmok-p.cne.go.kr/jinmok-p/main.do"/>
</c:when>
<c:when test="${'jinmyeong-m.cne.go.kr' eq sNm || 'jinmyeong.ms.kr' eq sNm || 'www.jinmyeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinmyeong-m.cne.go.kr/jinmyeong-m/main.do"/>
</c:when>
<c:when test="${'jinnam-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jinnam-p.cne.go.kr/jinnam-p/main.do"/>
</c:when>
<c:when test="${'jinseo-m.cne.go.kr' eq sNm || 'www.jinseo.hs.kr' eq sNm || 'jinseo-h.cne.go.kr' eq sNm || 'jinseo.ms.kr' eq sNm || 'www.jinseo.ms.kr' eq sNm || 'jinseo.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinseo-m.cne.go.kr/jinseo-m/main.do"/>
</c:when>
<c:when test="${'jinseongcho-p.cne.go.kr' eq sNm || 'jinseongcho.es.kr' eq sNm || 'www.jinseongcho.es.kr' eq sNm}">
<c:set var="dUrl" value="jinseongcho-p.cne.go.kr/jinseongcho-p/main.do"/>
</c:when>
<c:when test="${'jinyang-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jinyang-h.cne.go.kr/jinyang-h/main.do"/>
</c:when>
<c:when test="${'jinyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jinyeo-m.cne.go.kr/jinyeo-m/main.do"/>
</c:when>
<c:when test="${'jinyeong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jinyeong-k.cne.go.kr/jinyeong-k/main.do"/>
</c:when>
<c:when test="${'jinyeong-m.cne.go.kr' eq sNm || 'www.jinyeong.ms.kr' eq sNm || 'jinyeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="jinyeong-m.cne.go.kr/jinyeong-m/main.do"/>
</c:when>
<c:when test="${'jyjangdeung-m.cne.go.kr' eq sNm || 'jinyong.ms.kr' eq sNm || 'www.jinyong.ms.kr' eq sNm}">
<c:set var="dUrl" value="jyjangdeung-m.cne.go.kr/jinyong-m/main.do"/>
</c:when>
<c:when test="${'jinyoung-h.cne.go.kr' eq sNm || 'jinyoung.hs.kr' eq sNm || 'www.jinyoung.hs.kr' eq sNm}">
<c:set var="dUrl" value="jinyoung-h.cne.go.kr/jinyoung-h/main.do"/>
</c:when>
<c:when test="${'jirisan-h.cne.go.kr' eq sNm || 'jirisan.hs.kr' eq sNm || 'www.jirisan.hs.kr' eq sNm}">
<c:set var="dUrl" value="jirisan-h.cne.go.kr/jirisan-h/main.do"/>
</c:when>
<c:when test="${'jisepo-m.cne.go.kr' eq sNm || 'www.jisepo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jisepo-m.cne.go.kr/jisepo-m/main.do"/>
</c:when>
<c:when test="${'jisu-m.cne.go.kr' eq sNm || 'jisu.ms.kr' eq sNm || 'www.jisu.ms.kr' eq sNm}">
<c:set var="dUrl" value="jisu-m.cne.go.kr/jisu-m/main.do"/>
</c:when>
<c:when test="${'jisu-p.cne.go.kr' eq sNm || 'jisu.es.kr' eq sNm || 'www.jisu.es.kr' eq sNm}">
<c:set var="dUrl" value="jisu-p.cne.go.kr/jisu-p/main.do"/>
</c:when>
<c:when test="${'jjdaegok-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jjdaegok-m.cne.go.kr/jjdaegok-m/main.do"/>
</c:when>
<c:when test="${'jjdaegok-p.cne.go.kr' eq sNm || 'daegok-e.es.kr' eq sNm || 'www.daegok-e.es.kr' eq sNm}">
<c:set var="dUrl" value="jjdaegok-p.cne.go.kr/jjdaegok-p/main.do"/>
</c:when>
<c:when test="${'jjfirst-h.cne.go.kr' eq sNm || 'www.jjfirst.hs.kr' eq sNm || 'jjfirst.hs.kr' eq sNm}">
<c:set var="dUrl" value="jjfirst-h.cne.go.kr/jjfirst-h/main.do"/>
</c:when>
<c:when test="${'jjja-h.cne.go.kr' eq sNm || 'jjja.hs.kr' eq sNm || 'www.jjja.hs.kr' eq sNm}">
<c:set var="dUrl" value="jjja-h.cne.go.kr/jjja-h/main.do"/>
</c:when>
<c:when test="${'jjnaedong-p.cne.go.kr' eq sNm || 'naedong.es.kr' eq sNm || 'www.naedong.es.kr' eq sNm}">
<c:set var="dUrl" value="jjnaedong-p.cne.go.kr/jjnaedong-p/main.do"/>
</c:when>
<c:when test="${'jjnam-m.cne.go.kr' eq sNm || 'www.jjnam.ms.kr' eq sNm || 'jjnam.ms.kr' eq sNm}">
<c:set var="dUrl" value="jjnam-m.cne.go.kr/jjnam-m/main.do"/>
</c:when>
<c:when test="${'jjnuri-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jjnuri-k.cne.go.kr/jjnuri-k/main.do"/>
</c:when>
<c:when test="${'jm-p.cne.go.kr' eq sNm || 'www.jangma.es.kr' eq sNm || 'jangma.es.kr' eq sNm}">
<c:set var="dUrl" value="jm-p.cne.go.kr/jm-p/main.do"/>
</c:when>
<c:when test="${'joodong-p.cne.go.kr' eq sNm || 'joodong.es.kr' eq sNm || 'www.joodong.es.kr' eq sNm}">
<c:set var="dUrl" value="joodong-p.cne.go.kr/joodong-p/main.do"/>
</c:when>
<c:when test="${'joongdong-p.cne.go.kr' eq sNm || 'joongdong.es.kr' eq sNm || 'www.joongdong.es.kr' eq sNm}">
<c:set var="dUrl" value="joongdong-p.cne.go.kr/joongdong-p/main.do"/>
</c:when>
<c:when test="${'jsp-p.cne.go.kr' eq sNm || 'www.jangseungpo.es.kr' eq sNm || 'jangseungpo.es.kr' eq sNm}">
<c:set var="dUrl" value="jsp-p.cne.go.kr/jsp-p/main.do"/>
</c:when>
<c:when test="${'juchon-p.cne.go.kr' eq sNm || 'juchon.es.kr' eq sNm || 'www.juchon.es.kr' eq sNm}">
<c:set var="dUrl" value="juchon-p.cne.go.kr/juchon-p/main.do"/>
</c:when>
<c:when test="${'judong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="judong-k.cne.go.kr/judong-k/main.do"/>
</c:when>
<c:when test="${'judong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="judong-p.cne.go.kr/judong-p/main.do"/>
</c:when>
<c:when test="${'juklim-p.cne.go.kr' eq sNm || 'www.juklim.es.kr' eq sNm || 'juklim.es.kr' eq sNm}">
<c:set var="dUrl" value="juklim-p.cne.go.kr/juklim-p/main.do"/>
</c:when>
<c:when test="${'jungang-p.cne.go.kr' eq sNm || 'www.jungang.es.kr' eq sNm || 'jungang.es.kr' eq sNm}">
<c:set var="dUrl" value="jungang-p.cne.go.kr/jungang-p/main.do"/>
</c:when>
<c:when test="${'junggok-p.cne.go.kr' eq sNm || 'junggok.es.kr' eq sNm || 'www.junggok.es.kr' eq sNm}">
<c:set var="dUrl" value="junggok-p.cne.go.kr/junggok-p/main.do"/>
</c:when>
<c:when test="${'jungri-p.cne.go.kr' eq sNm || 'www.jungri-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jungri-p.cne.go.kr/jungri-p/main.do"/>
</c:when>
<c:when test="${'jusang-p.cne.go.kr' eq sNm || 'www.jusang.es.kr' eq sNm || 'jusang.es.kr' eq sNm}">
<c:set var="dUrl" value="jusang-p.cne.go.kr/jusang-p/main.do"/>
</c:when>
<c:when test="${'juseok-p.cne.go.kr' eq sNm || 'www.juseok.es.kr' eq sNm || 'juseok.es.kr' eq sNm}">
<c:set var="dUrl" value="juseok-p.cne.go.kr/juseok-p/main.do"/>
</c:when>
<c:when test="${'juyak-p.cne.go.kr' eq sNm || 'juyak.es.kr' eq sNm || 'www.juyak.es.kr' eq sNm}">
<c:set var="dUrl" value="juyak-p.cne.go.kr/juyak-p/main.do"/>
</c:when>
<c:when test="${'jwasam-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jwasam-p.cne.go.kr/jwasam-p/main.do"/>
</c:when>
<c:when test="${'jydaechang-p.cne.go.kr' eq sNm || 'daechang.es.kr' eq sNm || 'www.daechang.es.kr' eq sNm}">
<c:set var="dUrl" value="jydaechang-p.cne.go.kr/jydaechang-p/main.do"/>
</c:when>
<c:when test="${'jygeumbyeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jygeumbyeong-p.cne.go.kr/jygeumbyeong-p/main.do"/>
</c:when>
<c:when test="${'jangdeung-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jangdeung-p.cne.go.kr/jyjangdeung-p/main.do"/>
</c:when>
<c:when test="${'jyjeil-h.cne.go.kr' eq sNm || 'www.jyjeil-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jyjeil-h.cne.go.kr/jyjeil-h/main.do"/>
</c:when>
<c:when test="${'jyjungang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="jyjungang-p.cne.go.kr/jyjungang-p/main.do"/>
</c:when>
<c:when test="${'karts-h.cne.go.kr' eq sNm || 'www.karts.hs.kr' eq sNm || 'karts.hs.kr' eq sNm}">
<c:set var="dUrl" value="karts-h.cne.go.kr/karts-h/main.do"/>
</c:when>
<c:when test="${'kaya-p.cne.go.kr' eq sNm || 'kaya.es.kr' eq sNm || 'www.kaya.es.kr' eq sNm}">
<c:set var="dUrl" value="kaya-p.cne.go.kr/kaya-p/main.do"/>
</c:when>
<c:when test="${'kbh2003-h.cne.go.kr' eq sNm || 'kbh2003.hs.kr' eq sNm || 'www.kbh2003.hs.kr' eq sNm}">
<c:set var="dUrl" value="kbh2003-h.cne.go.kr/kbh2003-h/main.do"/>
</c:when>
<c:when test="${'kcds-h.cne.go.kr' eq sNm || 'kcds.hs.kr' eq sNm || 'www.kcds.hs.kr' eq sNm}">
<c:set var="dUrl" value="kcds-h.cne.go.kr/kcds-h/main.do"/>
</c:when>
<c:when test="${'kgrb-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="kgrb-h.cne.go.kr/kgrb-h/main.do"/>
</c:when>
<c:when test="${'kgusan-p.cne.go.kr' eq sNm || 'www.kgusan.es.kr' eq sNm || 'kgusan.es.kr' eq sNm}">
<c:set var="dUrl" value="kgusan-p.cne.go.kr/kgusan-p/main.do"/>
</c:when>
<c:when test="${'khanil-h.cne.go.kr' eq sNm || 'khanil.kr' eq sNm || 'www.khanil.hs.kr' eq sNm || 'khanil.hs.kr' eq sNm || 'xn--299a9hwy29q70wtecbe898iva3v.kr' eq sNm || '김해한일여자고등학교.kr' eq sNm}">
<c:set var="dUrl" value="khanil-h.cne.go.kr/khanil-h/main.do"/>
</c:when>
<c:when test="${'khbsg-h.cne.go.kr' eq sNm || 'khbsg.hs.kr' eq sNm || 'www.khbsg.hs.kr' eq sNm}">
<c:set var="dUrl" value="khbsg-h.cne.go.kr/khbsg-h/main.do"/>
</c:when>
<c:when test="${'khimho-h.cne.go.kr' eq sNm || 'www.khimho-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="khimho-h.cne.go.kr/khimho-h/main.do"/>
</c:when>
<c:when test="${'kimhae-agh-h.cne.go.kr' eq sNm || 'kimhae-agh.hs.kr' eq sNm || 'www.kimhae-agh.hs.kr' eq sNm}">
<c:set var="dUrl" value="kimhae-agh-h.cne.go.kr/kimhae-agh-h/main.do"/>
</c:when>
<c:when test="${'kimhae-m.cne.go.kr' eq sNm || 'kimhae.ms.kr' eq sNm || 'www.kimhae.ms.kr' eq sNm}">
<c:set var="dUrl" value="kimhae-m.cne.go.kr/kimhae-m/main.do"/>
</c:when>
<c:when test="${'kimhaenaedong-p.cne.go.kr' eq sNm || 'www.kimhaenaedong.es.kr' eq sNm || 'kimhaenaedong.es.kr' eq sNm}">
<c:set var="dUrl" value="kimhaenaedong-p.cne.go.kr/kimhaenaedong-p/main.do"/>
</c:when>
<c:when test="${'kjgm-m.cne.go.kr' eq sNm || 'www.kjgm.ms.kr' eq sNm || 'kjgm.ms.kr' eq sNm}">
<c:set var="dUrl" value="kjgm-m.cne.go.kr/kjgm-m/main.do"/>
</c:when>
<c:when test="${'kkonnae-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="kkonnae-m.cne.go.kr/kkonnae-m/main.do"/>
</c:when>
<c:when test="${'knfl-h.cne.go.kr' eq sNm || 'knfl.hs.kr' eq sNm || 'www.knfl.hs.kr' eq sNm}">
<c:set var="dUrl" value="knfl-h.cne.go.kr/knfl-h/main.do"/>
</c:when>
<c:when test="${'kninfo-h.cne.go.kr' eq sNm || 'www.kninfo.hs.kr' eq sNm || 'kninfo.hs.kr' eq sNm}">
<c:set var="dUrl" value="kninfo-h.cne.go.kr/kninfo-h/main.do"/>
</c:when>
<c:when test="${'kosung-h.cne.go.kr' eq sNm || 'www.kosung-g.hs.kr' eq sNm || 'kosung-g.hs.kr' eq sNm}">
<c:set var="dUrl" value="kosung-h.cne.go.kr/kosung-h/main.do"/>
</c:when>
<c:when test="${'kpn-h.cne.go.kr' eq sNm || 'kpn.hs.kr' eq sNm || 'www.kpn.hs.kr' eq sNm}">
<c:set var="dUrl" value="kpn-h.cne.go.kr/kpn-h/main.do"/>
</c:when>
<c:when test="${'ksamgye-m.cne.go.kr' eq sNm || 'www.ksamgye.ms.kr' eq sNm || 'ksamgye.ms.kr' eq sNm}">
<c:set var="dUrl" value="ksamgye-m.cne.go.kr/ksamgye-m/main.do"/>
</c:when>
<c:when test="${'kumbul-h.cne.go.kr' eq sNm || 'kumbul.hs.kr' eq sNm || 'www.kumbul.hs.kr' eq sNm}">
<c:set var="dUrl" value="kumbul-h.cne.go.kr/kumbul-h/main.do"/>
</c:when>
<c:when test="${'kumgok-p.cne.go.kr' eq sNm || 'kumgok.es.kr' eq sNm || 'www.kumgok.es.kr' eq sNm}">
<c:set var="dUrl" value="kumgok-p.cne.go.kr/kumgok-p/main.do"/>
</c:when>
<c:when test="${'kumsan-p.cne.go.kr' eq sNm || 'kumsan.es.kr' eq sNm || 'www.kumsan.es.kr' eq sNm}">
<c:set var="dUrl" value="kumsan-p.cne.go.kr/kumsan-p/main.do"/>
</c:when>
<c:when test="${'kwandong-m.cne.go.kr' eq sNm || 'kwandong.ms.kr' eq sNm || 'www.kwandong.ms.kr' eq sNm}">
<c:set var="dUrl" value="kwandong-m.cne.go.kr/kwandong-m/main.do"/>
</c:when>
<c:when test="${'kwolcheon-p.cne.go.kr' eq sNm || 'kwolcheon.es.kr' eq sNm || 'www.kwolcheon.es.kr' eq sNm}">
<c:set var="dUrl" value="kwolcheon-p.cne.go.kr/kwolcheon-p/main.do"/>
</c:when>
<c:when test="${'kyeongnam-el-h.cne.go.kr' eq sNm || 'kyeongnam-el.hs.kr' eq sNm || 'www.kyeongnam-el.hs.kr' eq sNm}">
<c:set var="dUrl" value="kyeongnam-el-h.cne.go.kr/kyeongnam-el-h/main.do"/>
</c:when>
<c:when test="${'kyodong-p.cne.go.kr' eq sNm || 'kyodong.es.kr' eq sNm || 'www.kyodong.es.kr' eq sNm}">
<c:set var="dUrl" value="kyodong-p.cne.go.kr/kyodong-p/main.do"/>
</c:when>
<c:when test="${'kyungwon-m.cne.go.kr' eq sNm || 'www.kyungwon.ms.kr' eq sNm || 'kyungwon.ms.kr' eq sNm}">
<c:set var="dUrl" value="kyungwon-m.cne.go.kr/kyungwon-m/main.do"/>
</c:when>
<c:when test="${'idong-m.cne.go.kr' eq sNm || 'leedong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="idong-m.cne.go.kr/leedong-m/main.do"/>
</c:when>
<c:when test="${'maam-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="maam-p.cne.go.kr/maam-p/main.do"/>
</c:when>
<c:when test="${'macheon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="macheon-m.cne.go.kr/macheon-m/main.do"/>
</c:when>
<c:when test="${'macheon-p.cne.go.kr' eq sNm || 'www.macheon.es.kr' eq sNm || 'macheon.es.kr' eq sNm}">
<c:set var="dUrl" value="macheon-p.cne.go.kr/macheon-p/main.do"/>
</c:when>
<c:when test="${'mado-b.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mado-b.cne.go.kr/mado-b/main.do"/>
</c:when>
<c:when test="${'magong-h.cne.go.kr' eq sNm || 'magong.hs.kr' eq sNm || 'www.magong.hs.kr' eq sNm}">
<c:set var="dUrl" value="magong-h.cne.go.kr/magong-h/main.do"/>
</c:when>
<c:when test="${'manggyeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="manggyeong-p.cne.go.kr/manggyeong-p/main.do"/>
</c:when>
<c:when test="${'mari-p.cne.go.kr' eq sNm || 'www.mari.es.kr' eq sNm || 'mari.es.kr' eq sNm}">
<c:set var="dUrl" value="mari-p.cne.go.kr/mari-p/main.do"/>
</c:when>
<c:when test="${'masan-h.cne.go.kr' eq sNm || 'www.masan.hs.kr' eq sNm || 'masan.hs.kr' eq sNm}">
<c:set var="dUrl" value="masan-h.cne.go.kr/masan-h/main.do"/>
</c:when>
<c:when test="${'masan-m.cne.go.kr' eq sNm || 'www.ms.ms.kr' eq sNm || 'ms.ms.kr' eq sNm}">
<c:set var="dUrl" value="masan-m.cne.go.kr/masan-m/main.do"/>
</c:when>
<c:when test="${'masandong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="masandong-m.cne.go.kr/masandong-m/main.do"/>
</c:when>
<c:when test="${'masanguam-h.cne.go.kr' eq sNm || 'www.masanguam.hs.kr' eq sNm || 'masanguam.hs.kr' eq sNm}">
<c:set var="dUrl" value="masanguam-h.cne.go.kr/masanguam-h/main.do"/>
</c:when>
<c:when test="${'masanhansarang-k.cne.go.kr' eq sNm || 'masanhansarang.kg.kr' eq sNm || 'www.masanhansarang.kg.kr' eq sNm}">
<c:set var="dUrl" value="masanhansarang-k.cne.go.kr/masanhansarang-k/main.do"/>
</c:when>
<c:when test="${'masanja-m.cne.go.kr' eq sNm || 'masanja.ms.kr' eq sNm || 'www.masanja.ms.kr' eq sNm}">
<c:set var="dUrl" value="masanja-m.cne.go.kr/masanja-m/main.do"/>
</c:when>
<c:when test="${'masanjeil-h.cne.go.kr' eq sNm || 'www.masanjeil.hs.kr' eq sNm || 'masanjeil.hs.kr' eq sNm}">
<c:set var="dUrl" value="masanjeil-h.cne.go.kr/masanjeil-h/main.do"/>
</c:when>
<c:when test="${'masanseo-m.cne.go.kr' eq sNm || 'www.masanseo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="masanseo-m.cne.go.kr/masanseo-m/main.do"/>
</c:when>
<c:when test="${'masanyeo-h.cne.go.kr' eq sNm || 'masangirl.hs.kr' eq sNm || 'www.masangirl.hs.kr' eq sNm}">
<c:set var="dUrl" value="masanyeo-h.cne.go.kr/masanyeo-h/main.do"/>
</c:when>
<c:when test="${'masanyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="masanyeo-m.cne.go.kr/masanyeo-m/main.do"/>
</c:when>
<c:when test="${'md-p.cne.go.kr' eq sNm || 'myeongdeok.es.kr' eq sNm || 'www.myeongdeok.es.kr' eq sNm}">
<c:set var="dUrl" value="md-p.cne.go.kr/md-p/main.do"/>
</c:when>
<c:when test="${'mdm-h.cne.go.kr' eq sNm || 'www.mdm.hs.kr' eq sNm || 'mdm.hs.kr' eq sNm}">
<c:set var="dUrl" value="mdm-h.cne.go.kr/mdm-h/main.do"/>
</c:when>
<c:when test="${'mdm-m.cne.go.kr' eq sNm || 'www.mdm.ms.kr' eq sNm || 'mdm.ms.kr' eq sNm}">
<c:set var="dUrl" value="mdm-m.cne.go.kr/mdm-m/main.do"/>
</c:when>
<c:when test="${'mgs-m.cne.go.kr' eq sNm || 'mgs.ms.kr' eq sNm || 'www.mgs.ms.kr' eq sNm}">
<c:set var="dUrl" value="mgs-m.cne.go.kr/mgs-m/main.do"/>
</c:when>
<c:when test="${'micheon-p.cne.go.kr' eq sNm || 'michon.es.kr' eq sNm || 'www.michon.es.kr' eq sNm}">
<c:set var="dUrl" value="micheon-p.cne.go.kr/micheon-p/main.do"/>
</c:when>
<c:when test="${'mijo-m.cne.go.kr' eq sNm || 'www.mijo.ms.kr' eq sNm || 'mijo.ms.kr' eq sNm}">
<c:set var="dUrl" value="mijo-m.cne.go.kr/mijo-m/main.do"/>
</c:when>
<c:when test="${'mijo-p.cne.go.kr' eq sNm || 'mijo.es.kr' eq sNm || 'www.mijo.es.kr' eq sNm}">
<c:set var="dUrl" value="mijo-p.cne.go.kr/mijo-p/main.do"/>
</c:when>
<c:when test="${'milgo-h.cne.go.kr' eq sNm || 'milgo.org' eq sNm || 'www.milgo.org' eq sNm}">
<c:set var="dUrl" value="milgo-h.cne.go.kr/milgo-h/main.do"/>
</c:when>
<c:when test="${'milju-p.cne.go.kr' eq sNm || 'milju.es.kr' eq sNm || 'www.milju.es.kr' eq sNm}">
<c:set var="dUrl" value="milju-p.cne.go.kr/milju-p/main.do"/>
</c:when>
<c:when test="${'milsangnam-p.cne.go.kr' eq sNm || 'milsangnam.es.kr' eq sNm || 'www.milsangnam.es.kr' eq sNm}">
<c:set var="dUrl" value="milsangnam-p.cne.go.kr/milsangnam-p/main.do"/>
</c:when>
<c:when test="${'milseong-h.cne.go.kr' eq sNm || 'www.milseong.hs.kr' eq sNm}">
<c:set var="dUrl" value="milseong-h.cne.go.kr/milseong-h/main.do"/>
</c:when>
<c:when test="${'milseong-m.cne.go.kr' eq sNm || 'www.msmiddle.ms.kr' eq sNm || 'msmiddle.ms.kr' eq sNm}">
<c:set var="dUrl" value="milseong-m.cne.go.kr/milseong-m/main.do"/>
</c:when>
<c:when test="${'milseongyeo-m.cne.go.kr' eq sNm || 'www.milseong-g.ms.kr' eq sNm || 'milseong-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="milseongyeo-m.cne.go.kr/milseongyeo-m/main.do"/>
</c:when>
<c:when test="${'milsung-p.cne.go.kr' eq sNm || 'www.milsung.es.kr' eq sNm || 'milsung.es.kr' eq sNm}">
<c:set var="dUrl" value="milsung-p.cne.go.kr/milsung-p/main.do"/>
</c:when>
<c:when test="${'milyang-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="milyang-k.cne.go.kr/milyang-k/main.do"/>
</c:when>
<c:when test="${'milyeogo-h.cne.go.kr' eq sNm || 'milyeogo.hs.kr' eq sNm || 'www.milyeogo.hs.kr' eq sNm}">
<c:set var="dUrl" value="milyeogo-h.cne.go.kr/milyeogo-h/main.do"/>
</c:when>
<c:when test="${'miribeol-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="miribeol-m.cne.go.kr/miribeol-m/main.do"/>
</c:when>
<c:when test="${'miribeol-p.cne.go.kr' eq sNm || 'miribeol.es.kr' eq sNm || 'www.miribeol.es.kr' eq sNm}">
<c:set var="dUrl" value="miribeol-p.cne.go.kr/miribeol-p/main.do"/>
</c:when>
<c:when test="${'miryang-m.cne.go.kr' eq sNm || 'www.miryang.ms.kr' eq sNm || 'miryang.ms.kr' eq sNm}">
<c:set var="dUrl" value="miryang-m.cne.go.kr/miryang-m/main.do"/>
</c:when>
<c:when test="${'miryang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="miryang-p.cne.go.kr/miryang-p/main.do"/>
</c:when>
<c:when test="${'mlsangdong-p.cne.go.kr' eq sNm || 'mlsangdong.es.kr' eq sNm || 'www.mlsangdong.es.kr' eq sNm}">
<c:set var="dUrl" value="mlsangdong-p.cne.go.kr/mlsangdong-p/main.do"/>
</c:when>
<c:when test="${'msgapo-h.cne.go.kr' eq sNm || 'gapo.hs.kr' eq sNm || 'www.gapo.hs.kr' eq sNm}">
<c:set var="dUrl" value="msgapo-h.cne.go.kr/msgapo-h/main.do"/>
</c:when>
<c:when test="${'msgowoon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="msgowoon-p.cne.go.kr/msgowoon-p/main.do"/>
</c:when>
<c:when test="${'msgunam-m.cne.go.kr' eq sNm || 'msgunam.ms.kr' eq sNm || 'www.msgunam.ms.kr' eq sNm}">
<c:set var="dUrl" value="msgunam-m.cne.go.kr/msgunam-m/main.do"/>
</c:when>
<c:when test="${'msgusan-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="msgusan-m.cne.go.kr/msgusan-m/main.do"/>
</c:when>
<c:when test="${'mshogye-p.cne.go.kr' eq sNm || 'www.mshogye.es.kr' eq sNm || 'mshogye.es.kr' eq sNm}">
<c:set var="dUrl" value="mshogye-p.cne.go.kr/mshogye-p/main.do"/>
</c:when>
<c:when test="${'msja-h.cne.go.kr' eq sNm || 'www.msja.hs.kr' eq sNm || 'msja.hs.kr' eq sNm}">
<c:set var="dUrl" value="msja-h.cne.go.kr/msja-h/main.do"/>
</c:when>
<c:when test="${'msjeil-h.cne.go.kr' eq sNm || 'msjeil-g.hs.kr' eq sNm || 'www.msjeil-g.hs.kr' eq sNm}">
<c:set var="dUrl" value="msjeil-h.cne.go.kr/msjeil-h/main.do"/>
</c:when>
<c:when test="${'msji-h.cne.go.kr' eq sNm || 'www.msj.hs.kr' eq sNm || 'msj.hs.kr' eq sNm}">
<c:set var="dUrl" value="msji-h.cne.go.kr/msji-h/main.do"/>
</c:when>
<c:when test="${'msjungang-p.cne.go.kr' eq sNm || 'www.msjungang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="msjungang-p.cne.go.kr/msjungang-p/main.do"/>
</c:when>
<c:when test="${'msnsg-h.cne.go.kr' eq sNm || 'msnsg.hs.kr' eq sNm || 'www.msnsg.hs.kr' eq sNm}">
<c:set var="dUrl" value="msnsg-h.cne.go.kr/msnsg-h/main.do"/>
</c:when>
<c:when test="${'mssamgye-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mssamgye-p.cne.go.kr/mssamgye-p/main.do"/>
</c:when>
<c:when test="${'mssangnam-p.cne.go.kr' eq sNm || 'www.sangnam.es.kr' eq sNm || 'sangnam.es.kr' eq sNm}">
<c:set var="dUrl" value="mssangnam-p.cne.go.kr/mssangnam-p/main.do"/>
</c:when>
<c:when test="${'mssinwol-p.cne.go.kr' eq sNm || 'sinwol.es.kr' eq sNm || 'www.sinwol.es.kr' eq sNm}">
<c:set var="dUrl" value="mssinwol-p.cne.go.kr/mssinwol-p/main.do"/>
</c:when>
<c:when test="${'euisin-m.cne.go.kr' eq sNm || 'msuisinyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="euisin-m.cne.go.kr/msuisinyeo-m/main.do"/>
</c:when>
<c:when test="${'msyongma-h.cne.go.kr' eq sNm || 'www.yongma.hs.kr' eq sNm || 'yongma.hs.kr' eq sNm}">
<c:set var="dUrl" value="msyongma-h.cne.go.kr/msyongma-h/main.do"/>
</c:when>
<c:when test="${'muan-m.cne.go.kr' eq sNm || 'www.muan.ms.kr' eq sNm || 'muan.ms.kr' eq sNm}">
<c:set var="dUrl" value="muan-m.cne.go.kr/muan-m/main.do"/>
</c:when>
<c:when test="${'muan-p.cne.go.kr' eq sNm || 'muan-edu.es.kr' eq sNm || 'www.muan-edu.es.kr' eq sNm}">
<c:set var="dUrl" value="muan-p.cne.go.kr/muan-p/main.do"/>
</c:when>
<c:when test="${'mudong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mudong-p.cne.go.kr/mudong-p/main.do"/>
</c:when>
<c:when test="${'mudongkkum-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mudongkkum-k.cne.go.kr/mudongkkum-k/main.do"/>
</c:when>
<c:when test="${'muhak-g-h.cne.go.kr' eq sNm || 'www.muhak-g.hs.kr' eq sNm || 'muhak-g.hs.kr' eq sNm}">
<c:set var="dUrl" value="muhak-g-h.cne.go.kr/muhak-g-h/main.do"/>
</c:when>
<c:when test="${'muhak-m.cne.go.kr' eq sNm || 'www.muhak.ms.kr' eq sNm || 'muhak.ms.kr' eq sNm}">
<c:set var="dUrl" value="muhak-m.cne.go.kr/muhak-m/main.do"/>
</c:when>
<c:when test="${'muhak-p.cne.go.kr' eq sNm || 'muhak.es.kr' eq sNm || 'www.muhak.es.kr' eq sNm}">
<c:set var="dUrl" value="muhak-p.cne.go.kr/muhak-p/main.do"/>
</c:when>
<c:when test="${'mujigae-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mujigae-p.cne.go.kr/mujigae-p/main.do"/>
</c:when>
<c:when test="${'mukgye-p.cne.go.kr' eq sNm || 'mukgye.es.kr' eq sNm || 'www.mukgye.es.kr' eq sNm}">
<c:set var="dUrl" value="mukgye-p.cne.go.kr/mukgye-p/main.do"/>
</c:when>
<c:when test="${'mulgeon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mulgeon-m.cne.go.kr/mulgeon-m/main.do"/>
</c:when>
<c:when test="${'mulgeum-donga-m.cne.go.kr' eq sNm || 'mulgeum-donga.ms.kr' eq sNm || 'www.mulgeum-donga.ms.kr' eq sNm}">
<c:set var="dUrl" value="mulgeum-donga-m.cne.go.kr/mulgeum-donga-m/main.do"/>
</c:when>
<c:when test="${'mulgeum-h.cne.go.kr' eq sNm || 'www.mulgeum.hs.kr' eq sNm || 'mulgeum.hs.kr' eq sNm}">
<c:set var="dUrl" value="mulgeum-h.cne.go.kr/mulgeum-h/main.do"/>
</c:when>
<c:when test="${'mulgeum-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mulgeum-k.cne.go.kr/mulgeum-k/main.do"/>
</c:when>
<c:when test="${'mulgeum-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mulgeum-m.cne.go.kr/mulgeum-m/main.do"/>
</c:when>
<c:when test="${'mulgeum-p.cne.go.kr' eq sNm || 'www.mulgeum-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="mulgeum-p.cne.go.kr/mulgeum-p/main.do"/>
</c:when>
<c:when test="${'munam-p.cne.go.kr' eq sNm || 'www.munam.es.kr' eq sNm || 'munam.es.kr' eq sNm}">
<c:set var="dUrl" value="munam-p.cne.go.kr/munam-p/main.do"/>
</c:when>
<c:when test="${'munsan-m.cne.go.kr' eq sNm || 'munsan.ms.kr' eq sNm || 'www.munsan.ms.kr' eq sNm}">
<c:set var="dUrl" value="munsan-m.cne.go.kr/munsan-m/main.do"/>
</c:when>
<c:when test="${'munsan-p.cne.go.kr' eq sNm || 'www.munsan.es.kr' eq sNm || 'munsan.es.kr' eq sNm}">
<c:set var="dUrl" value="munsan-p.cne.go.kr/munsan-p/main.do"/>
</c:when>
<c:when test="${'munsun-p.cne.go.kr' eq sNm || 'munsun.es.kr' eq sNm || 'www.munsun.es.kr' eq sNm}">
<c:set var="dUrl" value="munsun-p.cne.go.kr/munsun-p/main.do"/>
</c:when>
<c:when test="${'myeongdeok-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="myeongdeok-h.cne.go.kr/myeongdeok-h/main.do"/>
</c:when>
<c:when test="${'myeongdong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="myeongdong-k.cne.go.kr/myeongdong-k/main.do"/>
</c:when>
<c:when test="${'myeonggok-p.cne.go.kr' eq sNm || 'knmyeonggok.es.kr' eq sNm || 'elect.knmyeonggok.es.kr' eq sNm || 'www.knmyeonggok.es.kr' eq sNm}">
<c:set var="dUrl" value="myeonggok-p.cne.go.kr/myeonggok-p/main.do"/>
</c:when>
<c:when test="${'myeongseo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="myeongseo-m.cne.go.kr/myeongseo-m/main.do"/>
</c:when>
<c:when test="${'myeongseok-m.cne.go.kr' eq sNm || 'myeongseog.ms.kr' eq sNm || 'www.myeongseog.ms.kr' eq sNm}">
<c:set var="dUrl" value="myeongseok-m.cne.go.kr/myeongseok-m/main.do"/>
</c:when>
<c:when test="${'myeongseok-p.cne.go.kr' eq sNm || 'www.myeongseok.es.kr' eq sNm || 'myeongseok.es.kr' eq sNm}">
<c:set var="dUrl" value="myeongseok-p.cne.go.kr/myeongseok-p/main.do"/>
</c:when>
<c:when test="${'myongsa-p.cne.go.kr' eq sNm || 'www.myongsa.es.kr' eq sNm || 'myongsa.es.kr' eq sNm}">
<c:set var="dUrl" value="myongsa-p.cne.go.kr/myongsa-p/main.do"/>
</c:when>
<c:when test="${'myosan-m.cne.go.kr' eq sNm || 'www.myosan.ms.kr' eq sNm || 'myosan.ms.kr' eq sNm}">
<c:set var="dUrl" value="myosan-m.cne.go.kr/myosan-m/main.do"/>
</c:when>
<c:when test="${'myosan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="myosan-p.cne.go.kr/myosan-p/main.do"/>
</c:when>
<c:when test="${'myoungseo-p.cne.go.kr' eq sNm || 'myoungseo.es.kr' eq sNm || 'www.myoungseo.es.kr' eq sNm}">
<c:set var="dUrl" value="myoungseo-p.cne.go.kr/myoungseo-p/main.do"/>
</c:when>
<c:when test="${'myungdo-p.cne.go.kr' eq sNm || 'myungdo.es.kr' eq sNm || 'www.myungdo.es.kr' eq sNm}">
<c:set var="dUrl" value="myungdo-p.cne.go.kr/myungdo-p/main.do"/>
</c:when>
<c:when test="${'myunggok-m.cne.go.kr' eq sNm || 'www.myunggok.ms.kr' eq sNm || 'myunggok.ms.kr' eq sNm}">
<c:set var="dUrl" value="myunggok-m.cne.go.kr/myunggok-m/main.do"/>
</c:when>
<c:when test="${'myungshin-h.cne.go.kr' eq sNm || 'myungshin.hs.kr' eq sNm || 'www.myungshin.hs.kr' eq sNm}">
<c:set var="dUrl" value="myungshin-h.cne.go.kr/myungshin-h/main.do"/>
</c:when>
<c:when test="${'myyeonghwa-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="myyeonghwa-h.cne.go.kr/myyeonghwa-h/main.do"/>
</c:when>
<c:when test="${'naedeok-m.cne.go.kr' eq sNm || 'www.naedeok.ms.kr' eq sNm || 'naedeok.ms.kr' eq sNm}">
<c:set var="dUrl" value="naedeok-m.cne.go.kr/naedeok-m/main.do"/>
</c:when>
<c:when test="${'naedeok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="naedeok-p.cne.go.kr/naedeok-p/main.do"/>
</c:when>
<c:when test="${'naedong-m.cne.go.kr' eq sNm || 'www.naedong.ms.kr' eq sNm || 'naedong.ms.kr' eq sNm}">
<c:set var="dUrl" value="naedong-m.cne.go.kr/naedong-m/main.do"/>
</c:when>
<c:when test="${'naegok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="naegok-p.cne.go.kr/naegok-p/main.do"/>
</c:when>
<c:when test="${'naengcheon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="naengcheon-p.cne.go.kr/naengcheon-p/main.do"/>
</c:when>
<c:when test="${'naeseo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="naeseo-m.cne.go.kr/naeseo-m/main.do"/>
</c:when>
<c:when test="${'naeseo-p.cne.go.kr' eq sNm || 'www.naese.es.kr' eq sNm || 'naese.es.kr' eq sNm}">
<c:set var="dUrl" value="naeseo-p.cne.go.kr/naeseo-p/main.do"/>
</c:when>
<c:when test="${'nakseo-p.cne.go.kr' eq sNm || 'www.nakseo.es.kr' eq sNm || 'nakseo.es.kr' eq sNm}">
<c:set var="dUrl" value="nakseo-p.cne.go.kr/nakseo-p/main.do"/>
</c:when>
<c:when test="${'namha-p.cne.go.kr' eq sNm || 'namha.es.kr' eq sNm || 'www.namha.es.kr' eq sNm}">
<c:set var="dUrl" value="namha-p.cne.go.kr/namha-p/main.do"/>
</c:when>
<c:when test="${'namhae-g-m.cne.go.kr' eq sNm || 'www.namhae-g.ms.kr' eq sNm || 'namhae-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="namhae-g-m.cne.go.kr/namhae-g-m/main.do"/>
</c:when>
<c:when test="${'namhae-h.cne.go.kr' eq sNm || 'www.namhae.hs.kr' eq sNm || 'namhae.hs.kr' eq sNm}">
<c:set var="dUrl" value="namhae-h.cne.go.kr/namhae-h/main.do"/>
</c:when>
<c:when test="${'namhae-k.cne.go.kr' eq sNm || 'www.namhae.kg.kr' eq sNm || 'namhae.kg.kr' eq sNm}">
<c:set var="dUrl" value="namhae-k.cne.go.kr/namhae-k/main.do"/>
</c:when>
<c:when test="${'namhae-m.cne.go.kr' eq sNm || 'namhae.ms.kr' eq sNm || 'www.namhae.ms.kr' eq sNm}">
<c:set var="dUrl" value="namhae-m.cne.go.kr/namhae-m/main.do"/>
</c:when>
<c:when test="${'namhae-p.cne.go.kr' eq sNm || 'www.namhae.es.kr' eq sNm || 'namhae.es.kr' eq sNm}">
<c:set var="dUrl" value="namhae-p.cne.go.kr/namhae-p/main.do"/>
</c:when>
<c:when test="${'namhae11-h.cne.go.kr' eq sNm || 'namhae11.hs.kr' eq sNm || 'www.namhae11.hs.kr' eq sNm}">
<c:set var="dUrl" value="namhae11-h.cne.go.kr/namhae11-h/main.do"/>
</c:when>
<c:when test="${'namhaei-h.cne.go.kr' eq sNm || 'e-namhae.hs.kr' eq sNm || 'www.e-namhae.hs.kr' eq sNm}">
<c:set var="dUrl" value="namhaei-h.cne.go.kr/namhaei-h/main.do"/>
</c:when>
<c:when test="${'namji-g-m.cne.go.kr' eq sNm || 'www.namji-g.ms.kr' eq sNm || 'namji-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="namji-g-m.cne.go.kr/namji-g-m/main.do"/>
</c:when>
<c:when test="${'namji-h.cne.go.kr' eq sNm || 'namji.hs.kr' eq sNm || 'www.namji.hs.kr' eq sNm}">
<c:set var="dUrl" value="namji-h.cne.go.kr/namji-h/main.do"/>
</c:when>
<c:when test="${'namji-m.cne.go.kr' eq sNm || 'www.namji.ms.kr' eq sNm || 'namji.ms.kr' eq sNm}">
<c:set var="dUrl" value="namji-m.cne.go.kr/namji-m/main.do"/>
</c:when>
<c:when test="${'namji-p.cne.go.kr' eq sNm || 'namji.es.kr' eq sNm || 'www.namji.es.kr' eq sNm}">
<c:set var="dUrl" value="namji-p.cne.go.kr/namji-p/main.do"/>
</c:when>
<c:when test="${'namjung-p.cne.go.kr' eq sNm || 'www.namjung.es.kr' eq sNm || 'namjung.es.kr' eq sNm}">
<c:set var="dUrl" value="namjung-p.cne.go.kr/namjung-p/main.do"/>
</c:when>
<c:when test="${'namkang-p.cne.go.kr' eq sNm || 'namkang.es.kr' eq sNm || 'www.namkang.es.kr' eq sNm}">
<c:set var="dUrl" value="namkang-p.cne.go.kr/namkang-p/main.do"/>
</c:when>
<c:when test="${'nammyeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="nammyeong-p.cne.go.kr/nammyeong-p/main.do"/>
</c:when>
<c:when test="${'nampo-p.cne.go.kr' eq sNm || 'nampo.es.kr' eq sNm || 'www.nampo.es.kr' eq sNm}">
<c:set var="dUrl" value="nampo-p.cne.go.kr/nampo-p/main.do"/>
</c:when>
<c:when test="${'namsan-m.cne.go.kr' eq sNm || 'www.namsanm.ms.kr' eq sNm || 'namsanm.ms.kr' eq sNm}">
<c:set var="dUrl" value="namsan-m.cne.go.kr/namsan-m/main.do"/>
</c:when>
<c:when test="${'namsang-p.cne.go.kr' eq sNm || 'namsang.es.kr' eq sNm || 'www.namsang.es.kr' eq sNm}">
<c:set var="dUrl" value="namsang-p.cne.go.kr/namsang-p/main.do"/>
</c:when>
<c:when test="${'namsu-m.cne.go.kr' eq sNm || 'www.namsu.ms.kr' eq sNm || 'namsu.ms.kr' eq sNm}">
<c:set var="dUrl" value="namsu-m.cne.go.kr/namsu-m/main.do"/>
</c:when>
<c:when test="${'namyang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="namyang-m.cne.go.kr/namyang-m/main.do"/>
</c:when>
<c:when test="${'namyang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="namyang-p.cne.go.kr/namyang-p/main.do"/>
</c:when>
<c:when test="${'neungdong-m.cne.go.kr' eq sNm || 'www.ndm.ms.kr' eq sNm || 'ndm.ms.kr' eq sNm}">
<c:set var="dUrl" value="neungdong-m.cne.go.kr/neungdong-m/main.do"/>
</c:when>
<c:when test="${'neungdong-p.cne.go.kr' eq sNm || 'neungdong.es.kr' eq sNm || 'www.neungdong.es.kr' eq sNm}">
<c:set var="dUrl" value="neungdong-p.cne.go.kr/neungdong-p/main.do"/>
</c:when>
<c:when test="${'neungpo-p.cne.go.kr' eq sNm || 'neungpo.es.kr' eq sNm || 'www.neungpo.es.kr' eq sNm}">
<c:set var="dUrl" value="neungpo-p.cne.go.kr/neungpo-p/main.do"/>
</c:when>
<c:when test="${'nhaesung-h.cne.go.kr' eq sNm || 'www.nhaesung.hs.kr' eq sNm || 'nhaesung.hs.kr' eq sNm}">
<c:set var="dUrl" value="nhaesung-h.cne.go.kr/nhaesung-h/main.do"/>
</c:when>
<c:when test="${'nhhaeseong-m.cne.go.kr' eq sNm || 'www.haesung.ms.kr' eq sNm || 'haesung.ms.kr' eq sNm}">
<c:set var="dUrl" value="nhhaeseong-m.cne.go.kr/nhhaeseong-m/main.do"/>
</c:when>
<c:when test="${'noryang-p.cne.go.kr' eq sNm || 'www.noryang.es.kr' eq sNm || 'noryang.es.kr' eq sNm}">
<c:set var="dUrl" value="noryang-p.cne.go.kr/noryang-p/main.do"/>
</c:when>
<c:when test="${'nosan-p.cne.go.kr' eq sNm || 'nosan.es.kr' eq sNm || 'www.nosan.es.kr' eq sNm}">
<c:set var="dUrl" value="nosan-p.cne.go.kr/nosan-p/main.do"/>
</c:when>
<c:when test="${'ob-p.cne.go.kr' eq sNm || 'ob.es.kr' eq sNm || 'www.ob.es.kr' eq sNm}">
<c:set var="dUrl" value="ob-p.cne.go.kr/ob-p/main.do"/>
</c:when>
<c:when test="${'obong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="obong-k.cne.go.kr/obong-k/main.do"/>
</c:when>
<c:when test="${'obu-p.cne.go.kr' eq sNm || 'obu.es.kr' eq sNm || 'www.obu.es.kr' eq sNm}">
<c:set var="dUrl" value="obu-p.cne.go.kr/obu-p/main.do"/>
</c:when>
<c:when test="${'oegan-p.cne.go.kr' eq sNm || 'www.oegan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="oegan-p.cne.go.kr/oegan-p/main.do"/>
</c:when>
<c:when test="${'oepo-m.cne.go.kr' eq sNm || 'oepo.ms.kr' eq sNm || 'www.oepo.ms.kr' eq sNm}">
<c:set var="dUrl" value="oepo-m.cne.go.kr/oepo-m/main.do"/>
</c:when>
<c:when test="${'ogya-h.cne.go.kr' eq sNm || 'www.okya.hs.kr' eq sNm || 'okya.hs.kr' eq sNm}">
<c:set var="dUrl" value="ogya-h.cne.go.kr/ogya-h/main.do"/>
</c:when>
<c:when test="${'ogya-m.cne.go.kr' eq sNm || 'www.ogya.ms.kr' eq sNm || 'ogya.ms.kr' eq sNm}">
<c:set var="dUrl" value="ogya-m.cne.go.kr/ogya-m/main.do"/>
</c:when>
<c:when test="${'okjong-h.cne.go.kr' eq sNm || 'www.okjong.hs.kr' eq sNm || 'okjong.hs.kr' eq sNm}">
<c:set var="dUrl" value="okjong-h.cne.go.kr/okjong-h/main.do"/>
</c:when>
<c:when test="${'okjong-m.cne.go.kr' eq sNm || 'okjong.ms.kr' eq sNm || 'www.okjong.ms.kr' eq sNm}">
<c:set var="dUrl" value="okjong-m.cne.go.kr/okjong-m/main.do"/>
</c:when>
<c:when test="${'okjong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="okjong-p.cne.go.kr/okjong-p/main.do"/>
</c:when>
<c:when test="${'okpo-h.cne.go.kr' eq sNm || 'www.okpo.hs.kr' eq sNm || 'okpo.hs.kr' eq sNm}">
<c:set var="dUrl" value="okpo-h.cne.go.kr/okpo-h/main.do"/>
</c:when>
<c:when test="${'okpo-m.cne.go.kr' eq sNm || 'www.okpo.ms.kr' eq sNm || 'okpo.ms.kr' eq sNm}">
<c:set var="dUrl" value="okpo-m.cne.go.kr/okpo-m/main.do"/>
</c:when>
<c:when test="${'okpo-p.cne.go.kr' eq sNm || 'www.okpo.es.kr' eq sNm || 'okpo.es.kr' eq sNm}">
<c:set var="dUrl" value="okpo-p.cne.go.kr/okpo-p/main.do"/>
</c:when>
<c:when test="${'okposeongji-m.cne.go.kr' eq sNm || 'www.okposeongji.ms.kr' eq sNm || 'okposeongji.ms.kr' eq sNm}">
<c:set var="dUrl" value="okposeongji-m.cne.go.kr/okposeongji-m/main.do"/>
</c:when>
<c:when test="${'oncheon-p.cne.go.kr' eq sNm || 'www.oncheon.es.kr' eq sNm || 'oncheon.es.kr' eq sNm}">
<c:set var="dUrl" value="oncheon-p.cne.go.kr/oncheon-p/main.do"/>
</c:when>
<c:when test="${'oryang-p.cne.go.kr' eq sNm || 'www.oryang.es.kr' eq sNm || 'oryang.es.kr' eq sNm}">
<c:set var="dUrl" value="oryang-p.cne.go.kr/oryang-p/main.do"/>
</c:when>
<c:when test="${'pallyong-p.cne.go.kr' eq sNm || 'pallyong.es.kr' eq sNm || 'www.pallyong.es.kr' eq sNm}">
<c:set var="dUrl" value="pallyong-p.cne.go.kr/pallyong-p/main.do"/>
</c:when>
<c:when test="${'palryong-m.cne.go.kr' eq sNm || 'palryong.ms.kr' eq sNm || 'www.palryong.ms.kr' eq sNm}">
<c:set var="dUrl" value="palryong-m.cne.go.kr/palryong-m/main.do"/>
</c:when>
<c:when test="${'peonger-p.cne.go.kr' eq sNm || 'www.peonger.es.kr' eq sNm || 'peonger.es.kr' eq sNm}">
<c:set var="dUrl" value="peonger-p.cne.go.kr/peonger-p/main.do"/>
</c:when>
<c:when test="${'pungho-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="pungho-p.cne.go.kr/pungho-p/main.do"/>
</c:when>
<c:when test="${'punghwa-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="punghwa-p.cne.go.kr/punghwa-p/main.do"/>
</c:when>
<c:when test="${'sabong-p.cne.go.kr' eq sNm || 'www.sabong.es.kr' eq sNm || 'sabong.es.kr' eq sNm}">
<c:set var="dUrl" value="sabong-p.cne.go.kr/sabong-p/main.do"/>
</c:when>
<c:when test="${'sabryang-p.cne.go.kr' eq sNm || 'www.sabryang.es.kr' eq sNm || 'sabryang.es.kr' eq sNm}">
<c:set var="dUrl" value="sabryang-p.cne.go.kr/sabryang-p/main.do"/>
</c:when>
<c:when test="${'sacheon-h.cne.go.kr' eq sNm || 'www.sacheon-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sacheon-h.cne.go.kr/sacheon-h/main.do"/>
</c:when>
<c:when test="${'sacheon-k.cne.go.kr' eq sNm || 'www.sacheon.kg.kr' eq sNm || 'sacheon.kg.kr' eq sNm}">
<c:set var="dUrl" value="sacheon-k.cne.go.kr/sacheon-k/main.do"/>
</c:when>
<c:when test="${'sacheon-m.cne.go.kr' eq sNm || 'sacheon.ms.kr' eq sNm || 'www.sacheon.ms.kr' eq sNm}">
<c:set var="dUrl" value="sacheon-m.cne.go.kr/sacheon-m/main.do"/>
</c:when>
<c:when test="${'sacheon-p.cne.go.kr' eq sNm || 'www.sacheon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sacheon-p.cne.go.kr/sacheon-p/main.do"/>
</c:when>
<c:when test="${'sacheonyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sacheonyeo-m.cne.go.kr/sacheonyeo-m/main.do"/>
</c:when>
<c:when test="${'sadeung-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sadeung-k.cne.go.kr/sadeung-k/main.do"/>
</c:when>
<c:when test="${'sadeung-p.cne.go.kr' eq sNm || 'sadeung.es.kr' eq sNm || 'www.sadeung.es.kr' eq sNm}">
<c:set var="dUrl" value="sadeung-p.cne.go.kr/sadeung-p/main.do"/>
</c:when>
<c:when test="${'saengbiryang-p.cne.go.kr' eq sNm || 'saengbiryang.es.kr' eq sNm || 'www.saengbiryang.es.kr' eq sNm}">
<c:set var="dUrl" value="saengbiryang-p.cne.go.kr/saengbiryang-p/main.do"/>
</c:when>
<c:when test="${'saengcho-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="saengcho-p.cne.go.kr/saengcho-p/main.do"/>
</c:when>
<c:when test="${'saengnim-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="saengnim-p.cne.go.kr/saengnim-p/main.do"/>
</c:when>
<c:when test="${'saengrim-m.cne.go.kr' eq sNm || 'saengrim.ms.kr' eq sNm || 'www.saengrim.ms.kr' eq sNm}">
<c:set var="dUrl" value="saengrim-m.cne.go.kr/saengrim-m/main.do"/>
</c:when>
<c:when test="${'saetbyeol-m.cne.go.kr' eq sNm || 'www.saetbyeol-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="saetbyeol-m.cne.go.kr/saetbyeol-m/main.do"/>
</c:when>
<c:when test="${'saetbyeol-p.cne.go.kr' eq sNm || 'www.saetbyeol.es.kr' eq sNm || 'saetbyeol.es.kr' eq sNm}">
<c:set var="dUrl" value="saetbyeol-p.cne.go.kr/saetbyeol-p/main.do"/>
</c:when>
<c:when test="${'sahwa-p.cne.go.kr' eq sNm || 'sahwa.es.kr' eq sNm || 'www.sahwa.es.kr' eq sNm}">
<c:set var="dUrl" value="sahwa-p.cne.go.kr/sahwa-p/main.do"/>
</c:when>
<c:when test="${'sambang-p.cne.go.kr' eq sNm || 'www.sambang.es.kr' eq sNm || 'sambang.es.kr' eq sNm}">
<c:set var="dUrl" value="sambang-p.cne.go.kr/sambang-p/main.do"/>
</c:when>
<c:when test="${'samcheonpo-h.cne.go.kr' eq sNm || 'www.samcheonpo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samcheonpo-h.cne.go.kr/samcheonpo-h/main.do"/>
</c:when>
<c:when test="${'samcheonpo-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samcheonpo-k.cne.go.kr/samcheonpo-k/main.do"/>
</c:when>
<c:when test="${'samcheonpo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samcheonpo-m.cne.go.kr/samcheonpo-m/main.do"/>
</c:when>
<c:when test="${'samcheonpo-p.cne.go.kr' eq sNm || 'samchunpo.es.kr' eq sNm || 'www.samchunpo.es.kr' eq sNm}">
<c:set var="dSId" value="samcheonpo-p"/>
<c:if test="${not empty ctx && fn:indexOf(',samcheonpo-p,samcheonpo-p-s,',',${ctx},') > -1 }">
<c:set var="dSId" value="${ctx}"/>
</c:if>
<c:set var="dUrl" value="samcheonpo-p.cne.go.kr/${dSId}/main.do"/>
</c:when>
<c:when test="${'samcheonpoyeo-h.cne.go.kr' eq sNm || 'samcheonpo-g.hs.kr' eq sNm || 'www.samcheonpo-g.hs.kr' eq sNm || 'samcheonpog-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samcheonpoyeo-h.cne.go.kr/samcheonpoyeo-h/main.do"/>
</c:when>
<c:when test="${'samdong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samdong-p.cne.go.kr/samdong-p/main.do"/>
</c:when>
<c:when test="${'samga-h.cne.go.kr' eq sNm || 'www.samga-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samga-h.cne.go.kr/samga-h/main.do"/>
</c:when>
<c:when test="${'samga-m.cne.go.kr' eq sNm || 'www.samga-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samga-m.cne.go.kr/samga-m/main.do"/>
</c:when>
<c:when test="${'samga-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samga-p.cne.go.kr/samga-p/main.do"/>
</c:when>
<c:when test="${'samgo-h.cne.go.kr' eq sNm || 'samgo.hs.kr' eq sNm || 'www.samgo.hs.kr' eq sNm}">
<c:set var="dUrl" value="samgo-h.cne.go.kr/samgo-h/main.do"/>
</c:when>
<c:when test="${'samgong-h.cne.go.kr' eq sNm || 'samgong.hs.kr' eq sNm || 'www.samgong.hs.kr' eq sNm}">
<c:set var="dUrl" value="samgong-h.cne.go.kr/samgong-h/main.do"/>
</c:when>
<c:when test="${'samgye-m.cne.go.kr' eq sNm || 'www.samgye.ms.kr' eq sNm || 'samgye.ms.kr' eq sNm}">
<c:set var="dUrl" value="samgye-m.cne.go.kr/samgye-m/main.do"/>
</c:when>
<c:when test="${'samhyeon-m.cne.go.kr' eq sNm || 'www.samhyeon.ms.kr' eq sNm || 'samhyeon.ms.kr' eq sNm}">
<c:set var="dUrl" value="samhyeon-m.cne.go.kr/samhyeon-m/main.do"/>
</c:when>
<c:when test="${'samhyun-h.cne.go.kr' eq sNm || 'samhyun.hs.kr' eq sNm || 'www.samhyun.hs.kr' eq sNm}">
<c:set var="dUrl" value="samhyun-h.cne.go.kr/samhyun-h/main.do"/>
</c:when>
<c:when test="${'samjang-p.cne.go.kr' eq sNm || 'www.samjang.es.kr' eq sNm || 'samjang.es.kr' eq sNm}">
<c:set var="dUrl" value="samjang-p.cne.go.kr/samjang-p/main.do"/>
</c:when>
<c:when test="${'samjeongja-m.cne.go.kr' eq sNm || 'www.samjeongja-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samjeongja-m.cne.go.kr/samjeongja-m/main.do"/>
</c:when>
<c:when test="${'samjeongja-p.cne.go.kr' eq sNm || 'sjj.es.kr' eq sNm || 'www.sjj.es.kr' eq sNm}">
<c:set var="dUrl" value="samjeongja-p.cne.go.kr/samjeongja-p/main.do"/>
</c:when>
<c:when test="${'samjin-h.cne.go.kr' eq sNm || 'www.samjin.hs.kr' eq sNm || 'samjin.hs.kr' eq sNm}">
<c:set var="dUrl" value="samjin-h.cne.go.kr/samjin-h/main.do"/>
</c:when>
<c:when test="${'samjin-m.cne.go.kr' eq sNm || 'samjin.ms.kr' eq sNm || 'www.samjin.ms.kr' eq sNm}">
<c:set var="dUrl" value="samjin-m.cne.go.kr/samjin-m/main.do"/>
</c:when>
<c:when test="${'samjung-m.cne.go.kr' eq sNm || 'www.samjung.ms.kr' eq sNm || 'samjung.ms.kr' eq sNm}">
<c:set var="dUrl" value="samjung-m.cne.go.kr/samjung-m/main.do"/>
</c:when>
<c:when test="${'samkae-p.cne.go.kr' eq sNm || 'www.samkae.es.kr' eq sNm || 'samkae.es.kr' eq sNm}">
<c:set var="dUrl" value="samkae-p.cne.go.kr/samkae-p/main.do"/>
</c:when>
<c:when test="${'sammoon-h.cne.go.kr' eq sNm || 'www.sammoon.hs.kr' eq sNm || 'sammoon.hs.kr' eq sNm}">
<c:set var="dUrl" value="sammoon-h.cne.go.kr/sammoon-h/main.do"/>
</c:when>
<c:when test="${'sammun-p.cne.go.kr' eq sNm || 'www.sammun.es.kr' eq sNm || 'sammun.es.kr' eq sNm}">
<c:set var="dUrl" value="sammun-p.cne.go.kr/sammun-p/main.do"/>
</c:when>
<c:when test="${'samnangjin-p.cne.go.kr' eq sNm || 'samsch.es.kr' eq sNm || 'www.samsch.es.kr' eq sNm}">
<c:set var="dUrl" value="samnangjin-p.cne.go.kr/samnangjin-p/main.do"/>
</c:when>
<c:when test="${'samnangjin-m.cne.go.kr' eq sNm || 'www.samrangjin.ms.kr' eq sNm || 'samrangjin.ms.kr' eq sNm || 'samrangjin-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samnangjin-m.cne.go.kr/samrangjin-m/main.do"/>
</c:when>
<c:when test="${'samseong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="samseong-m.cne.go.kr/samseong-m/main.do"/>
</c:when>
<c:when test="${'samsung-p.cne.go.kr' eq sNm || 'www.samsung-e.es.kr' eq sNm || 'samsung-e.es.kr' eq sNm}">
<c:set var="dUrl" value="samsung-p.cne.go.kr/samsung-p/main.do"/>
</c:when>
<c:when test="${'sanam-p.cne.go.kr' eq sNm || 'www.sa-nam.es.kr' eq sNm || 'sa-nam.es.kr' eq sNm}">
<c:set var="dUrl" value="sanam-p.cne.go.kr/sanam-p/main.do"/>
</c:when>
<c:when test="${'sancheong-h.cne.go.kr' eq sNm || 'sancheong.hs.kr' eq sNm || 'www.sancheong.hs.kr' eq sNm}">
<c:set var="dUrl" value="sancheong-h.cne.go.kr/sancheong-h/main.do"/>
</c:when>
<c:when test="${'sancheong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sancheong-k.cne.go.kr/sancheong-k/main.do"/>
</c:when>
<c:when test="${'sancheong-m.cne.go.kr' eq sNm || 'sancheong.ms.kr' eq sNm || 'www.sancheong.ms.kr' eq sNm}">
<c:set var="dUrl" value="sancheong-m.cne.go.kr/sancheong-m/main.do"/>
</c:when>
<c:when test="${'sancheong-p.cne.go.kr' eq sNm || 'sancheong.es.kr' eq sNm || 'www.sancheong.es.kr' eq sNm}">
<c:set var="dUrl" value="sancheong-p.cne.go.kr/sancheong-p/main.do"/>
</c:when>
<c:when test="${'sandong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sandong-p.cne.go.kr/sandong-p/main.do"/>
</c:when>
<c:when test="${'sangil-p.cne.go.kr' eq sNm || 'sangil.es.kr' eq sNm || 'www.sangil.es.kr' eq sNm}">
<c:set var="dUrl" value="sangil-p.cne.go.kr/sangil-p/main.do"/>
</c:when>
<c:when test="${'sangju-m.cne.go.kr' eq sNm || 'www.sangju.ms.kr' eq sNm || 'sangju.ms.kr' eq sNm}">
<c:set var="dUrl" value="sangju-m.cne.go.kr/sangju-m/main.do"/>
</c:when>
<c:when test="${'sangju-p.cne.go.kr' eq sNm || 'sangju.es.kr' eq sNm || 'www.sangju.es.kr' eq sNm}">
<c:set var="dUrl" value="sangju-p.cne.go.kr/sangju-p/main.do"/>
</c:when>
<c:when test="${'sangri-p.cne.go.kr' eq sNm || 'sangri.es.kr' eq sNm || 'www.sangri.es.kr' eq sNm}">
<c:set var="dUrl" value="sangri-p.cne.go.kr/sangri-p/main.do"/>
</c:when>
<c:when test="${'sanho-p.cne.go.kr' eq sNm || 'www.sanho.es.kr' eq sNm || 'sanho.es.kr' eq sNm}">
<c:set var="dUrl" value="sanho-p.cne.go.kr/sanho-p/main.do"/>
</c:when>
<c:when test="${'sanin-p.cne.go.kr' eq sNm || 'www.sanin.es.kr' eq sNm || 'sanin.es.kr' eq sNm}">
<c:set var="dUrl" value="sanin-p.cne.go.kr/sanin-p/main.do"/>
</c:when>
<c:when test="${'sannae-p.cne.go.kr' eq sNm || 'www.sannae.es.kr' eq sNm || 'sannae.es.kr' eq sNm}">
<c:set var="dUrl" value="sannae-p.cne.go.kr/sannae-p/main.do"/>
</c:when>
<c:when test="${'sanwoe-p.cne.go.kr' eq sNm || 'www.sanwoe.es.kr' eq sNm || 'sanwoe.es.kr' eq sNm}">
<c:set var="dUrl" value="sanwoe-p.cne.go.kr/sanwoe-p/main.do"/>
</c:when>
<c:when test="${'sanyang-m.cne.go.kr' eq sNm || 'www.sanyang.ms.kr' eq sNm || 'sanyang.ms.kr' eq sNm}">
<c:set var="dUrl" value="sanyang-m.cne.go.kr/sanyang-m/main.do"/>
</c:when>
<c:when test="${'sanyang-p.cne.go.kr' eq sNm || 'www.sanyang.es.kr' eq sNm || 'sanyang.es.kr' eq sNm}">
<c:set var="dUrl" value="sanyang-p.cne.go.kr/sanyang-p/main.do"/>
</c:when>
<c:when test="${'sapa-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sapa-m.cne.go.kr/sapa-m/main.do"/>
</c:when>
<c:when test="${'sapa-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sapa-p.cne.go.kr/sapa-p/main.do"/>
</c:when>
<c:when test="${'sapo-p.cne.go.kr' eq sNm || 'www.sapo.es.kr' eq sNm || 'sapo.es.kr' eq sNm}">
<c:set var="dUrl" value="sapo-p.cne.go.kr/sapo-p/main.do"/>
</c:when>
<c:when test="${'saryang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="saryang-m.cne.go.kr/saryang-m/main.do"/>
</c:when>
<c:when test="${'saryang-p.cne.go.kr' eq sNm || 'saryang.es.kr' eq sNm || 'www.saryang.es.kr' eq sNm}">
<c:set var="dUrl" value="saryang-p.cne.go.kr/saryang-p/main.do"/>
</c:when>
<c:when test="${'sasong-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sasong-h.cne.go.kr/sasong-h/main.do"/>
</c:when>
<c:when test="${'sasong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sasong-k.cne.go.kr/sasong-k/main.do"/>
</c:when>
<c:when test="${'sasong-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sasong-m.cne.go.kr/sasong-m/main.do"/>
</c:when>
<c:when test="${'sasong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sasong-p.cne.go.kr/sasong-p/main.do"/>
</c:when>
<c:when test="${'sc-h.cne.go.kr' eq sNm || 'sc.hs.kr' eq sNm || 'www.sc.hs.kr' eq sNm}">
<c:set var="dUrl" value="sc-h.cne.go.kr/sc-h/main.do"/>
</c:when>
<c:when test="${'scdosan-p.cne.go.kr' eq sNm || 'scdosan.es.kr' eq sNm || 'www.scdosan.es.kr' eq sNm}">
<c:set var="dUrl" value="scdosan-p.cne.go.kr/scdosan-p/main.do"/>
</c:when>
<c:when test="${'scgh-h.cne.go.kr' eq sNm || 'scgh.hs.kr' eq sNm || 'www.scgh.hs.kr' eq sNm}">
<c:set var="dUrl" value="scgh-h.cne.go.kr/scgh-h/main.do"/>
</c:when>
<c:when test="${'school.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="helpsc.cne.go.kr/school/main.do"/>
</c:when>
<c:when test="${'schsinan-p.cne.go.kr' eq sNm || 'www.schsinan.es.kr' eq sNm || 'schsinan.es.kr' eq sNm}">
<c:set var="dUrl" value="schsinan-p.cne.go.kr/schsinan-p/main.do"/>
</c:when>
<c:when test="${'scpg-m.cne.go.kr' eq sNm || 'scpg.ms.kr' eq sNm || 'www.scpg.ms.kr' eq sNm}">
<c:set var="dUrl" value="scpg-m.cne.go.kr/scpg-m/main.do"/>
</c:when>
<c:when test="${'scpjeil-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="scpjeil-m.cne.go.kr/scpjeil-m/main.do"/>
</c:when>
<c:when test="${'scpjungang-h.cne.go.kr' eq sNm || 'www.scpj.hs.kr' eq sNm || 'scpj.hs.kr' eq sNm}">
<c:set var="dUrl" value="scpjungang-h.cne.go.kr/scpjungang-h/main.do"/>
</c:when>
<c:when test="${'scpjungangyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="scpjungangyeo-m.cne.go.kr/scpjungangyeo-m/main.do"/>
</c:when>
<c:when test="${'scsamseong-p.cne.go.kr' eq sNm || 'www.scsamseong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="scsamseong-p.cne.go.kr/scsamseong-p/main.do"/>
</c:when>
<c:when test="${'seastar-m.cne.go.kr' eq sNm || 'seastar.ms.kr' eq sNm || 'www.seastar.ms.kr' eq sNm}">
<c:set var="dUrl" value="seastar-m.cne.go.kr/seastar-m/main.do"/>
</c:when>
<c:when test="${'sejong-h.cne.go.kr' eq sNm || 'www.sejong.hs.kr' eq sNm || 'sejong.hs.kr' eq sNm}">
<c:set var="dUrl" value="sejong-h.cne.go.kr/sejong-h/main.do"/>
</c:when>
<c:when test="${'sejong-m.cne.go.kr' eq sNm || 'www.sejong.ms.kr' eq sNm || 'sejong.ms.kr' eq sNm}">
<c:set var="dUrl" value="sejong-m.cne.go.kr/sejong-m/main.do"/>
</c:when>
<c:when test="${'seochang-m.cne.go.kr' eq sNm || 'seochang.ms.kr' eq sNm || 'www.seochang.ms.kr' eq sNm}">
<c:set var="dUrl" value="seochang-m.cne.go.kr/seochang-m/main.do"/>
</c:when>
<c:when test="${'seochang-p.cne.go.kr' eq sNm || 'seochang.es.kr' eq sNm || 'www.seochang.es.kr' eq sNm}">
<c:set var="dUrl" value="seochang-p.cne.go.kr/seochang-p/main.do"/>
</c:when>
<c:when test="${'seoha-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seoha-p.cne.go.kr/seoha-p/main.do"/>
</c:when>
<c:when test="${'seojin-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seojin-p.cne.go.kr/seojin-p/main.do"/>
</c:when>
<c:when test="${'seokbong-p.cne.go.kr' eq sNm || 'www.sukbong.es.kr' eq sNm || 'sukbong.es.kr' eq sNm}">
<c:set var="dUrl" value="seokbong-p.cne.go.kr/seokbong-p/main.do"/>
</c:when>
<c:when test="${'seokdong-m.cne.go.kr' eq sNm || 'www.seokdong.ms.kr' eq sNm || 'seokdong.ms.kr' eq sNm}">
<c:set var="dUrl" value="seokdong-m.cne.go.kr/seokdong-m/main.do"/>
</c:when>
<c:when test="${'seokdong-p.cne.go.kr' eq sNm || 'seokdong.es.kr' eq sNm || 'www.seokdong.es.kr' eq sNm}">
<c:set var="dUrl" value="seokdong-p.cne.go.kr/seokdong-p/main.do"/>
</c:when>
<c:when test="${'seokjeon-p.cne.go.kr' eq sNm || 'www.sukjun.es.kr' eq sNm || 'sukjun.es.kr' eq sNm}">
<c:set var="dUrl" value="seokjeon-p.cne.go.kr/seokjeon-p/main.do"/>
</c:when>
<c:when test="${'seoksan-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seoksan-p.cne.go.kr/seoksan-p/main.do"/>
</c:when>
<c:when test="${'seolcheon-m.cne.go.kr' eq sNm || 'www.seolcheon.ms.kr' eq sNm || 'seolcheon.ms.kr' eq sNm}">
<c:set var="dUrl" value="seolcheon-m.cne.go.kr/seolcheon-m/main.do"/>
</c:when>
<c:when test="${'seonam-p.cne.go.kr' eq sNm || 'seonam.es.kr' eq sNm || 'www.seonam.es.kr' eq sNm}">
<c:set var="dUrl" value="seonam-p.cne.go.kr/seonam-p/main.do"/>
</c:when>
<c:when test="${'seongho-p.cne.go.kr' eq sNm || 'songho.es.kr' eq sNm || 'www.songho.es.kr' eq sNm}">
<c:set var="dUrl" value="seongho-p.cne.go.kr/seongho-p/main.do"/>
</c:when>
<c:when test="${'seongju-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seongju-p.cne.go.kr/seongju-p/main.do"/>
</c:when>
<c:when test="${'seongmyeong-p.cne.go.kr' eq sNm || 'seongmyeong.es.kr' eq sNm || 'www.seongmyeong.es.kr' eq sNm}">
<c:set var="dUrl" value="seongmyeong-p.cne.go.kr/seongmyeong-p/main.do"/>
</c:when>
<c:when test="${'seongpo-m.cne.go.kr' eq sNm || 'www.seongpo.ms.kr' eq sNm || 'seongpo.ms.kr' eq sNm}">
<c:set var="dUrl" value="seongpo-m.cne.go.kr/seongpo-m/main.do"/>
</c:when>
<c:when test="${'seongsan-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seongsan-m.cne.go.kr/seongsan-m/main.do"/>
</c:when>
<c:when test="${'seonjin-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seonjin-k.cne.go.kr/seonjin-k/main.do"/>
</c:when>
<c:when test="${'seopo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seopo-m.cne.go.kr/seopo-m/main.do"/>
</c:when>
<c:when test="${'seopo-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="seopo-p.cne.go.kr/seopo-p/main.do"/>
</c:when>
<c:when test="${'seosang-h.cne.go.kr' eq sNm || 'seosang.ms.kr' eq sNm || 'seosang.hs.kr' eq sNm || 'www.seosang.hs.kr' eq sNm || 'www.seosang.ms.kr' eq sNm}">
<c:set var="dUrl" value="seosang-h.cne.go.kr/seosang-h/main.do"/>
</c:when>
<c:when test="${'shinan-p.cne.go.kr' eq sNm || 'shinan.es.kr' eq sNm || 'www.shinan.es.kr' eq sNm}">
<c:set var="dUrl" value="shinan-p.cne.go.kr/shinan-p/main.do"/>
</c:when>
<c:when test="${'shinmun-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="shinmun-p.cne.go.kr/shinmun-p/main.do"/>
</c:when>
<c:when test="${'shino-p.cne.go.kr' eq sNm || 'shino.es.kr' eq sNm || 'www.shino.es.kr' eq sNm}">
<c:set var="dUrl" value="shino-p.cne.go.kr/shino-p/main.do"/>
</c:when>
<c:when test="${'shinuh-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="shinuh-m.cne.go.kr/shinuh-m/main.do"/>
</c:when>
<c:when test="${'sinban-h.cne.go.kr' eq sNm || 'sinban.hs.kr' eq sNm || 'www.sinban.hs.kr' eq sNm}">
<c:set var="dUrl" value="sinban-h.cne.go.kr/sinban-h/main.do"/>
</c:when>
<c:when test="${'sinban-m.cne.go.kr' eq sNm || 'sinban.ms.kr' eq sNm || 'www.sinban.ms.kr' eq sNm}">
<c:set var="dUrl" value="sinban-m.cne.go.kr/sinban-m/main.do"/>
</c:when>
<c:when test="${'sinbang-p.cne.go.kr' eq sNm || 'sec.sinbang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sinbang-p.cne.go.kr/sinbang-p/main.do"/>
</c:when>
<c:when test="${'sinchang-m.cne.go.kr' eq sNm || 'sinchang.ms.kr' eq sNm || 'www.sinchang.ms.kr' eq sNm}">
<c:set var="dUrl" value="sinchang-m.cne.go.kr/sinchang-m/main.do"/>
</c:when>
<c:when test="${'sincheon-p.cne.go.kr' eq sNm || 'www.sincheon.es.kr' eq sNm || 'sincheon.es.kr' eq sNm}">
<c:set var="dUrl" value="sincheon-p.cne.go.kr/sincheon-p/main.do"/>
</c:when>
<c:when test="${'sind-p.cne.go.kr' eq sNm || 'sind.es.kr' eq sNm || 'www.sind.es.kr' eq sNm}">
<c:set var="dUrl" value="sind-p.cne.go.kr/sind-p/main.do"/>
</c:when>
<c:when test="${'sindeung-mh.cne.go.kr' eq sNm || 'sindeung.hs.kr' eq sNm || 'www.sindeung.hs.kr' eq sNm}">
<c:set var="dUrl" value="sindeung-mh.cne.go.kr/sindeung-mh/main.do"/>
</c:when>
<c:when test="${'sinhyeon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sinhyeon-m.cne.go.kr/sinhyeon-m/main.do"/>
</c:when>
<c:when test="${'sinhyeon-p.cne.go.kr' eq sNm || 'sinhyeon.es.kr' eq sNm || 'www.sinhyeon.es.kr' eq sNm}">
<c:set var="dUrl" value="sinhyeon-p.cne.go.kr/sinhyeon-p/main.do"/>
</c:when>
<c:when test="${'sinjin-jj-p.cne.go.kr' eq sNm || 'sinjin-jj.es.kr' eq sNm || 'www.sinjin-jj.es.kr' eq sNm}">
<c:set var="dUrl" value="sinjin-jj-p.cne.go.kr/sinjin-jj-p/main.do"/>
</c:when>
<c:when test="${'sinju-m.cne.go.kr' eq sNm || 'www.sinju-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sinju-m.cne.go.kr/sinju-m/main.do"/>
</c:when>
<c:when test="${'sinju-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sinju-p.cne.go.kr/sinju-p/main.do"/>
</c:when>
<c:when test="${'sinwol-m.cne.go.kr' eq sNm || 'sinwol.ms.kr' eq sNm || 'www.sinwol.ms.kr' eq sNm}">
<c:set var="dUrl" value="sinwol-m.cne.go.kr/sinwol-m/main.do"/>
</c:when>
<c:when test="${'sinwon-m.cne.go.kr' eq sNm || 'www.sinwon.ms.kr' eq sNm || 'sinwon.ms.kr' eq sNm}">
<c:set var="dUrl" value="sinwon-m.cne.go.kr/sinwon-m/main.do"/>
</c:when>
<c:when test="${'sinwon-p.cne.go.kr' eq sNm || 'sinwon.es.kr' eq sNm || 'www.sinwon.es.kr' eq sNm}">
<c:set var="dUrl" value="sinwon-p.cne.go.kr/sinwon-p/main.do"/>
</c:when>
<c:when test="${'sjd-p.cne.go.kr' eq sNm || 'sjd.es.kr' eq sNm || 'www.sjd.es.kr' eq sNm}">
<c:set var="dUrl" value="sjd-p.cne.go.kr/sjd-p/main.do"/>
</c:when>
<c:when test="${'sm-e-p.cne.go.kr' eq sNm || 'sm-e.es.kr' eq sNm || 'www.sm-e.es.kr' eq sNm}">
<c:set var="dUrl" value="sm-e-p.cne.go.kr/sm-e-p/main.do"/>
</c:when>
<c:when test="${'sns-p.cne.go.kr' eq sNm || 'www.sns.es.kr' eq sNm || 'sns.es.kr' eq sNm}">
<c:set var="dUrl" value="sns-p.cne.go.kr/sns-p/main.do"/>
</c:when>
<c:when test="${'sodab-p.cne.go.kr' eq sNm || 'www.sodab.es.kr' eq sNm || 'sodab.es.kr' eq sNm}">
<c:set var="dUrl" value="sodab-p.cne.go.kr/sodab-p/main.do"/>
</c:when>
<c:when test="${'sogaya-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sogaya-m.cne.go.kr/sogaya-m/main.do"/>
</c:when>
<c:when test="${'solchon-p.cne.go.kr' eq sNm || 'www.solchon.es.kr' eq sNm || 'solchon.es.kr' eq sNm}">
<c:set var="dUrl" value="solchon-p.cne.go.kr/solchon-p/main.do"/>
</c:when>
<c:when test="${'songjin-p.cne.go.kr' eq sNm || 'www.songjin-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="songjin-p.cne.go.kr/songjin-p/main.do"/>
</c:when>
<c:when test="${'soongjin-p.cne.go.kr' eq sNm || 'soongjin.es.kr' eq sNm || 'www.soongjin.es.kr' eq sNm}">
<c:set var="dUrl" value="soongjin-p.cne.go.kr/soongjin-p/main.do"/>
</c:when>
<c:when test="${'soowol-m.cne.go.kr' eq sNm || 'soowol.ms.kr' eq sNm || 'www.soowol.ms.kr' eq sNm}">
<c:set var="dUrl" value="soowol-m.cne.go.kr/soowol-m/main.do"/>
</c:when>
<c:when test="${'soto-p.cne.go.kr' eq sNm || 'www.soto.es.kr' eq sNm || 'soto.es.kr' eq sNm}">
<c:set var="dUrl" value="soto-p.cne.go.kr/soto-p/main.do"/>
</c:when>
<c:when test="${'ssangbaek-p.cne.go.kr' eq sNm || 'ssangback.es.kr' eq sNm || 'www.ssangback.es.kr' eq sNm}">
<c:set var="dUrl" value="ssangbaek-p.cne.go.kr/ssangbaek-p/main.do"/>
</c:when>
<c:when test="${'ssangchaek-p.cne.go.kr' eq sNm || 'www.ssangchack.es.kr' eq sNm || 'ssangchack.es.kr' eq sNm}">
<c:set var="dUrl" value="ssangchaek-p.cne.go.kr/ssangchaek-p/main.do"/>
</c:when>
<c:when test="${'ssanggye-p.cne.go.kr' eq sNm || 'www.ssanggye.es.kr' eq sNm || 'ssanggye.es.kr' eq sNm}">
<c:set var="dUrl" value="ssanggye-p.cne.go.kr/ssanggye-p/main.do"/>
</c:when>
<c:when test="${'su-dong-m.cne.go.kr' eq sNm || 'www.su-dong.ms.kr' eq sNm || 'su-dong.ms.kr' eq sNm}">
<c:set var="dUrl" value="su-dong-m.cne.go.kr/su-dong-m/main.do"/>
</c:when>
<c:when test="${'sudong-p.cne.go.kr' eq sNm || 'www.sudong.es.kr' eq sNm || 'sudong.es.kr' eq sNm}">
<c:set var="dUrl" value="sudong-p.cne.go.kr/sudong-p/main.do"/>
</c:when>
<c:when test="${'sugok-p.cne.go.kr' eq sNm || 'sugok.es.kr' eq sNm || 'www.sugok.es.kr' eq sNm}">
<c:set var="dUrl" value="sugok-p.cne.go.kr/sugok-p/main.do"/>
</c:when>
<c:when test="${'sujeong-p.cne.go.kr' eq sNm || 'sujeong.es.kr' eq sNm || 'www.sujeong.es.kr' eq sNm}">
<c:set var="dUrl" value="sujeong-p.cne.go.kr/sujeong-p/main.do"/>
</c:when>
<c:when test="${'sunam-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="sunam-m.cne.go.kr/sunam-m/main.do"/>
</c:when>
<c:when test="${'sunam-p.cne.go.kr' eq sNm || 'www.soonam.es.kr' eq sNm || 'soonam.es.kr' eq sNm}">
<c:set var="dUrl" value="sunam-p.cne.go.kr/sunam-p/main.do"/>
</c:when>
<c:when test="${'sungduck-p.cne.go.kr' eq sNm || 'sungduck.es.kr' eq sNm || 'www.sungduck.es.kr' eq sNm}">
<c:set var="dUrl" value="sungduck-p.cne.go.kr/sungduck-p/main.do"/>
</c:when>
<c:when test="${'sungji-h.cne.go.kr' eq sNm || 'www.sungji.hs.kr' eq sNm || 'sungji.hs.kr' eq sNm}">
<c:set var="dUrl" value="sungji-h.cne.go.kr/sungji-h/main.do"/>
</c:when>
<c:when test="${'sungji-m.cne.go.kr' eq sNm || 'www.sungji.ms.kr' eq sNm || 'sungji.ms.kr' eq sNm}">
<c:set var="dUrl" value="sungji-m.cne.go.kr/sungji-m/main.do"/>
</c:when>
<c:when test="${'sungmin-h.cne.go.kr' eq sNm || 'sungmin.hs.kr' eq sNm || 'www.sungmin.hs.kr' eq sNm}">
<c:set var="dUrl" value="sungmin-h.cne.go.kr/sungmin-h/main.do"/>
</c:when>
<c:when test="${'sungsan-p.cne.go.kr' eq sNm || 'soungsan.es.kr' eq sNm || 'www.soungsan.es.kr' eq sNm}">
<c:set var="dUrl" value="sungsan-p.cne.go.kr/sungsan-p/main.do"/>
</c:when>
<c:when test="${'sunhakj-p.cne.go.kr' eq sNm || 'www.sunhakj.es.kr' eq sNm || 'sunhakj.es.kr' eq sNm}">
<c:set var="dUrl" value="sunhakj-p.cne.go.kr/sunhakj-p/main.do"/>
</c:when>
<c:when test="${'suningukje-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="suningukje-m.cne.go.kr/suningukje-m/main.do"/>
</c:when>
<c:when test="${'sunmyung-h.cne.go.kr' eq sNm || 'www.sunmyung.hs.kr' eq sNm || 'sunmyung.hs.kr' eq sNm}">
<c:set var="dUrl" value="sunmyung-h.cne.go.kr/sunmyung-h/main.do"/>
</c:when>
<c:when test="${'susan-p.cne.go.kr' eq sNm || 'www.susan.es.kr' eq sNm || 'susan.es.kr' eq sNm}">
<c:set var="dUrl" value="susan-p.cne.go.kr/susan-p/main.do"/>
</c:when>
<c:when test="${'suweol-p.cne.go.kr' eq sNm || 'www.suweol.es.kr' eq sNm || 'suweol.es.kr' eq sNm}">
<c:set var="dUrl" value="suweol-p.cne.go.kr/suweol-p/main.do"/>
</c:when>
<c:when test="${'suyang-p.cne.go.kr' eq sNm || 'www.suyang.es.kr' eq sNm || 'suyang.es.kr' eq sNm}">
<c:set var="dUrl" value="suyang-p.cne.go.kr/suyang-p/main.do"/>
</c:when>
<c:when test="${'taebong-h.cne.go.kr' eq sNm || 'taebong.hs.kr' eq sNm || 'www.taebong.hs.kr' eq sNm}">
<c:set var="dUrl" value="taebong-h.cne.go.kr/taebong-h/main.do"/>
</c:when>
<c:when test="${'taegam-p.cne.go.kr' eq sNm || 'taegam.es.kr' eq sNm || 'www.taegam.es.kr' eq sNm}">
<c:set var="dUrl" value="taegam-p.cne.go.kr/taegam-p/main.do"/>
</c:when>
<c:when test="${'taeryong-p.cne.go.kr' eq sNm || 'taeryong.es.kr' eq sNm || 'www.taeryong.es.kr' eq sNm}">
<c:set var="dUrl" value="taeryong-p.cne.go.kr/taeryong-p/main.do"/>
</c:when>
<c:when test="${'donggang-m.cne.go.kr' eq sNm || 'tongkang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="donggang-m.cne.go.kr/tongkang-m/main.do"/>
</c:when>
<c:when test="${'tongyeong-k.cne.go.kr' eq sNm || 'www.tongyeong.kg.cne.go.kr' eq sNm || 'tongyeong.kg.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="tongyeong-k.cne.go.kr/tongyeong/main.do"/>
</c:when>
<c:when test="${'tongyeong-h.cne.go.kr' eq sNm || 'www.tongyeong.hs.kr' eq sNm || 'tongyeong.hs.kr' eq sNm}">
<c:set var="dUrl" value="tongyeong-h.cne.go.kr/tongyeong-h/main.do"/>
</c:when>
<c:when test="${'tongyeong-m.cne.go.kr' eq sNm || 'tongyeong.ms.kr' eq sNm || 'www.tongyeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="tongyeong-m.cne.go.kr/tongyeong-m/main.do"/>
</c:when>
<c:when test="${'tongyeongyeo-m.cne.go.kr' eq sNm || 'www.tongyeongyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="tongyeongyeo-m.cne.go.kr/tongyeongyeo-m/main.do"/>
</c:when>
<c:when test="${'tongyeong-p.cne.go.kr' eq sNm || 'tongyong.es.kr' eq sNm || 'www.tongyong.es.kr' eq sNm || 'tongyong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="tongyeong-p.cne.go.kr/tongyong-p/main.do"/>
</c:when>
<c:when test="${'towol.cne.go.kr' eq sNm || 'www.towol.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="towol.cne.go.kr/towol/main.do"/>
</c:when>
<c:when test="${'towol-h.cne.go.kr' eq sNm || 'towol.hs.kr' eq sNm || 'www.towol.hs.kr' eq sNm}">
<c:set var="dUrl" value="towol-h.cne.go.kr/towol-h/main.do"/>
</c:when>
<c:when test="${'towol-m.cne.go.kr' eq sNm || 'www.towol-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="towol-m.cne.go.kr/towol-m/main.do"/>
</c:when>
<c:when test="${'towol-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="towol-p.cne.go.kr/towol-p/main.do"/>
</c:when>
<c:when test="${'tydosan-p.cne.go.kr' eq sNm || 'do-san.es.kr' eq sNm || 'www.do-san.es.kr' eq sNm}">
<c:set var="dUrl" value="tydosan-p.cne.go.kr/tydosan-p/main.do"/>
</c:when>
<c:when test="${'tygh-h.cne.go.kr' eq sNm || 'www.tygh.hs.kr' eq sNm || 'tygh.hs.kr' eq sNm}">
<c:set var="dUrl" value="tygh-h.cne.go.kr/tygh-h/main.do"/>
</c:when>
<c:when test="${'tyja-m.cne.go.kr' eq sNm || 'www.tyja.ms.kr' eq sNm || 'tyja.ms.kr' eq sNm}">
<c:set var="dUrl" value="tyja-m.cne.go.kr/tyja-m/main.do"/>
</c:when>
<c:when test="${'tyjampo-s.cne.go.kr' eq sNm || 'www.tyjampo-s.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="tyjampo-s.cne.go.kr/tyjampo-s/main.do"/>
</c:when>
<c:when test="${'tyjs-p.cne.go.kr' eq sNm || 'www.tyjs.es.kr' eq sNm || 'tyjs.es.kr' eq sNm}">
<c:set var="dUrl" value="tyjs-p.cne.go.kr/tyjs-p/main.do"/>
</c:when>
<c:when test="${'tyyongnam-p.cne.go.kr' eq sNm || 'yongnam.es.kr' eq sNm || 'www.yongnam.es.kr' eq sNm}">
<c:set var="dUrl" value="tyyongnam-p.cne.go.kr/tyyongnam-p/main.do"/>
</c:when>
<c:when test="${'uam-p.cne.go.kr' eq sNm || 'uam.es.kr' eq sNm || 'www.uam.es.kr' eq sNm}">
<c:set var="dUrl" value="uam-p.cne.go.kr/uam-p/main.do"/>
</c:when>
<c:when test="${'ud-m.cne.go.kr' eq sNm || 'ud.ms.kr' eq sNm || 'www.ud.ms.kr' eq sNm}">
<c:set var="dUrl" value="ud-m.cne.go.kr/ud-m/main.do"/>
</c:when>
<c:when test="${'uichang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="uichang-p.cne.go.kr/uichang-p/main.do"/>
</c:when>
<c:when test="${'uiryeong-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="uiryeong-h.cne.go.kr/uiryeong-h/main.do"/>
</c:when>
<c:when test="${'uiryeong-k.cne.go.kr' eq sNm || 'www.uiryeong-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="uiryeong-k.cne.go.kr/uiryeong-k/main.do"/>
</c:when>
<c:when test="${'uiryeong-m.cne.go.kr' eq sNm || 'www.uiryeong.ms.kr' eq sNm || 'uiryeong.ms.kr' eq sNm}">
<c:set var="dUrl" value="uiryeong-m.cne.go.kr/uiryeong-m/main.do"/>
</c:when>
<c:when test="${'uiryeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="uiryeong-p.cne.go.kr/uiryeong-p/main.do"/>
</c:when>
<c:when test="${'uiryeongyeo-m.cne.go.kr' eq sNm || 'www.uiryeongyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="uiryeongyeo-m.cne.go.kr/uiryeongyeo-m/main.do"/>
</c:when>
<c:when test="${'ungchon-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ungchon-m.cne.go.kr/ungchon-m/main.do"/>
</c:when>
<c:when test="${'ungchon-p.cne.go.kr' eq sNm || 'ungchon.es.kr' eq sNm || 'www.ungchon.es.kr' eq sNm}">
<c:set var="dUrl" value="ungchon-p.cne.go.kr/ungchon-p/main.do"/>
</c:when>
<c:when test="${'ungdong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ungdong-p.cne.go.kr/ungdong-p/main.do"/>
</c:when>
<c:when test="${'ungnam-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ungnam-m.cne.go.kr/ungnam-m/main.do"/>
</c:when>
<c:when test="${'ungnam-p.cne.go.kr' eq sNm || 'ungnam.es.kr' eq sNm || 'www.ungnam.es.kr' eq sNm}">
<c:set var="dUrl" value="ungnam-p.cne.go.kr/ungnam-p/main.do"/>
</c:when>
<c:when test="${'ungsang-h.cne.go.kr' eq sNm || 'www.ungsang-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ungsang-h.cne.go.kr/ungsang-h/main.do"/>
</c:when>
<c:when test="${'ungsang-m.cne.go.kr' eq sNm || 'www.ungsang-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ungsang-m.cne.go.kr/ungsang-m/main.do"/>
</c:when>
<c:when test="${'ungsang-p.cne.go.kr' eq sNm || 'ungsang.es.kr' eq sNm || 'www.ungsang.es.kr' eq sNm}">
<c:set var="dUrl" value="ungsang-p.cne.go.kr/ungsang-p/main.do"/>
</c:when>
<c:when test="${'ungsangyeo-m.cne.go.kr' eq sNm || 'www.ws-g.ms.kr' eq sNm || 'ws-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="ungsangyeo-m.cne.go.kr/ungsangyeo-m/main.do"/>
</c:when>
<c:when test="${'ungyang-m.cne.go.kr' eq sNm || 'www.ungyang.ms.kr' eq sNm || 'ungyang.ms.kr' eq sNm}">
<c:set var="dUrl" value="ungyang-m.cne.go.kr/ungyang-m/main.do"/>
</c:when>
<c:when test="${'urhwajeong-p.cne.go.kr' eq sNm || 'www.hwajeong.es.kr' eq sNm || 'hwajeong.es.kr' eq sNm}">
<c:set var="dUrl" value="urhwajeong-p.cne.go.kr/urhwajeong-p/main.do"/>
</c:when>
<c:when test="${'urnamsan-p.cne.go.kr' eq sNm || 'www.urnamsan.es.kr' eq sNm || 'urnamsan.es.kr' eq sNm}">
<c:set var="dUrl" value="urnamsan-p.cne.go.kr/urnamsan-p/main.do"/>
</c:when>
<c:when test="${'uryeo-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="uryeo-h.cne.go.kr/uryeo-h/main.do"/>
</c:when>
<c:when test="${'wangseong-p.cne.go.kr' eq sNm || 'wangseong.es.kr' eq sNm || 'www.wangseong.es.kr' eq sNm}">
<c:set var="dUrl" value="wangseong-p.cne.go.kr/wangseong-p/main.do"/>
</c:when>
<c:when test="${'wanwol-p.cne.go.kr' eq sNm || 'www.wanwol-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="wanwol-p.cne.go.kr/wanwol-p/main.do"/>
</c:when>
<c:when test="${'weiam-p.cne.go.kr' eq sNm || 'weiam.es.kr' eq sNm || 'www.weiam.es.kr' eq sNm}">
<c:set var="dUrl" value="weiam-p.cne.go.kr/weiam-p/main.do"/>
</c:when>
<c:when test="${'weolsan-m.cne.go.kr' eq sNm || 'weolsan.ms.kr' eq sNm || 'www.weolsan.ms.kr' eq sNm}">
<c:set var="dUrl" value="weolsan-m.cne.go.kr/weolsan-m/main.do"/>
</c:when>
<c:when test="${'wepo-p.cne.go.kr' eq sNm || 'www.wepo.es.kr' eq sNm || 'wepo.es.kr' eq sNm}">
<c:set var="dUrl" value="wepo-p.cne.go.kr/wepo-p/main.do"/>
</c:when>
<c:when test="${'wicheon-p.cne.go.kr' eq sNm || 'www.wicheon.es.kr' eq sNm || 'wicheon.es.kr' eq sNm}">
<c:set var="dUrl" value="wicheon-p.cne.go.kr/wicheon-p/main.do"/>
</c:when>
<c:when test="${'wirim-p.cne.go.kr' eq sNm || 'www.wirim.es.kr' eq sNm || 'wirim.es.kr' eq sNm}">
<c:set var="dUrl" value="wirim-p.cne.go.kr/wirim-p/main.do"/>
</c:when>
<c:when test="${'wisung-p.cne.go.kr' eq sNm || 'www.wisung.es.kr' eq sNm || 'wisung.es.kr' eq sNm}">
<c:set var="dUrl" value="wisung-p.cne.go.kr/wisung-p/main.do"/>
</c:when>
<c:when test="${'wolchon-p.cne.go.kr' eq sNm || 'www.wolchon.es.kr' eq sNm || 'wolchon.es.kr' eq sNm}">
<c:set var="dUrl" value="wolchon-p.cne.go.kr/wolchon-p/main.do"/>
</c:when>
<c:when test="${'wolpo-p.cne.go.kr' eq sNm || 'www.wolpo-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="wolpo-p.cne.go.kr/wolpo-p/main.do"/>
</c:when>
<c:when test="${'wolsan-p.cne.go.kr' eq sNm || 'www.weolsan.es.kr' eq sNm || 'weolsan.es.kr' eq sNm}">
<c:set var="dUrl" value="wolsan-p.cne.go.kr/wolsan-p/main.do"/>
</c:when>
<c:when test="${'wolseong-p.cne.go.kr' eq sNm || 'www.wolsung.es.kr' eq sNm || 'wolsung.es.kr' eq sNm}">
<c:set var="dUrl" value="wolseong-p.cne.go.kr/wolseong-p/main.do"/>
</c:when>
<c:when test="${'wolyoung-p.cne.go.kr' eq sNm || 'wolyoung.es.kr' eq sNm || 'www.wolyoung.es.kr' eq sNm}">
<c:set var="dUrl" value="wolyoung-p.cne.go.kr/wolyoung-p/main.do"/>
</c:when>
<c:when test="${'wondong-m.cne.go.kr' eq sNm || 'wondong.ms.kr' eq sNm || 'www.wondong.ms.kr' eq sNm}">
<c:set var="dUrl" value="wondong-m.cne.go.kr/wondong-m/main.do"/>
</c:when>
<c:when test="${'wondong-p.cne.go.kr' eq sNm || 'www.wondong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="wondong-p.cne.go.kr/wondong-p/main.do"/>
</c:when>
<c:when test="${'hcpyeonghwa-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="hcpyeonghwa-h.cne.go.kr/wonkyung-h/main.do"/>
</c:when>
<c:when test="${'wonpyeong-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="wonpyeong-p.cne.go.kr/wonpyeong-p/main.do"/>
</c:when>
<c:when test="${'yokji-p.cne.go.kr' eq sNm || 'www.wonryang.es.kr' eq sNm || 'wonryang-p.cne.go.kr' eq sNm || 'wonryang.es.kr' eq sNm}">
<c:set var="dUrl" value="yokji-p.cne.go.kr/wonryang-p/main.do"/>
</c:when>
<c:when test="${'woongcheon-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="woongcheon-h.cne.go.kr/woongcheon-h/main.do"/>
</c:when>
<c:when test="${'woongyang-p.cne.go.kr' eq sNm || 'woongyang.es.kr' eq sNm || 'www.woongyang.es.kr' eq sNm}">
<c:set var="dUrl" value="woongyang-p.cne.go.kr/woongyang-p/main.do"/>
</c:when>
<c:when test="${'wosan-p.cne.go.kr' eq sNm || 'www.wosan.es.kr' eq sNm || 'wosan.es.kr' eq sNm}">
<c:set var="dUrl" value="wosan-p.cne.go.kr/wosan-p/main.do"/>
</c:when>
<c:when test="${'y-sinyang-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="y-sinyang-p.cne.go.kr/y-sinyang-p/main.do"/>
</c:when>
<c:when test="${'yangbo-p.cne.go.kr' eq sNm || 'yangbo.es.kr' eq sNm || 'www.yangbo.es.kr' eq sNm}">
<c:set var="dUrl" value="yangbo-p.cne.go.kr/yangbo-p/main.do"/>
</c:when>
<c:when test="${'yangdeokyeo-m.cne.go.kr' eq sNm || 'www.yangdeogyeo-m.cne.go.kr' eq sNm || 'yangdeogyeo-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yangdeokyeo-m.cne.go.kr/yangdeogyeo-m/main.do"/>
</c:when>
<c:when test="${'yangdeok-m.cne.go.kr' eq sNm || 'yangdok.ms.kr' eq sNm || 'www.yangdok.ms.kr' eq sNm}">
<c:set var="dUrl" value="yangdeok-m.cne.go.kr/yangdeok-m/main.do"/>
</c:when>
<c:when test="${'yangdeok-p.cne.go.kr' eq sNm || 'msyd.es.kr' eq sNm || 'www.msyd.es.kr' eq sNm}">
<c:set var="dUrl" value="yangdeok-p.cne.go.kr/yangdeok-p/main.do"/>
</c:when>
<c:when test="${'yanggok-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yanggok-m.cne.go.kr/yanggok-m/main.do"/>
</c:when>
<c:when test="${'yanggok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yanggok-p.cne.go.kr/yanggok-p/main.do"/>
</c:when>
<c:when test="${'yangju-m.cne.go.kr' eq sNm || 'yangju.ms.kr' eq sNm || 'www.yangju.ms.kr' eq sNm}">
<c:set var="dUrl" value="yangju-m.cne.go.kr/yangju-m/main.do"/>
</c:when>
<c:when test="${'yangju-p.cne.go.kr' eq sNm || 'yangju.es.kr' eq sNm || 'www.yangju.es.kr' eq sNm}">
<c:set var="dUrl" value="yangju-p.cne.go.kr/yangju-p/main.do"/>
</c:when>
<c:when test="${'yangsan-g-h.cne.go.kr' eq sNm || 'www.yangsan-g.hs.kr' eq sNm || 'yangsan-g.hs.kr' eq sNm}">
<c:set var="dUrl" value="yangsan-g-h.cne.go.kr/yangsan-g-h/main.do"/>
</c:when>
<c:when test="${'yangsan-g-m.cne.go.kr' eq sNm || 'yangsan-g.ms.kr' eq sNm || 'www.yangsan-g.ms.kr' eq sNm}">
<c:set var="dUrl" value="yangsan-g-m.cne.go.kr/yangsan-g-m/main.do"/>
</c:when>
<c:when test="${'yangsan-h.cne.go.kr' eq sNm || 'www.yangsan-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yangsan-h.cne.go.kr/yangsan-h/main.do"/>
</c:when>
<c:when test="${'yangsan-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yangsan-k.cne.go.kr/yangsan-k/main.do"/>
</c:when>
<c:when test="${'yangsan-m.cne.go.kr' eq sNm || 'www.ysmidd.ms.kr' eq sNm || 'ysmidd.ms.kr' eq sNm}">
<c:set var="dUrl" value="yangsan-m.cne.go.kr/yangsan-m/main.do"/>
</c:when>
<c:when test="${'yangsan-p.cne.go.kr' eq sNm || 'www.yangsan.es.kr' eq sNm || 'yangsan.es.kr' eq sNm}">
<c:set var="dUrl" value="yangsan-p.cne.go.kr/yangsan-p/main.do"/>
</c:when>
<c:when test="${'yaro-h.cne.go.kr' eq sNm || 'yaro.hs.kr' eq sNm || 'www.yaro.hs.kr' eq sNm}">
<c:set var="dUrl" value="yaro-h.cne.go.kr/yaro-h/main.do"/>
</c:when>
<c:when test="${'yaro-m.cne.go.kr' eq sNm || 'www.yaro.ms.kr' eq sNm || 'yaro.ms.kr' eq sNm}">
<c:set var="dUrl" value="yaro-m.cne.go.kr/yaro-m/main.do"/>
</c:when>
<c:when test="${'yaro-p.cne.go.kr' eq sNm || 'www.yaro-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yaro-p.cne.go.kr/yaro-p/main.do"/>
</c:when>
<c:when test="${'ydsolbit-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ydsolbit-k.cne.go.kr/ydsolbit-k/main.do"/>
</c:when>
<c:when test="${'yegok-p.cne.go.kr' eq sNm || 'www.yegok.es.kr' eq sNm || 'yegok.es.kr' eq sNm}">
<c:set var="dUrl" value="yegok-p.cne.go.kr/yegok-p/main.do"/>
</c:when>
<c:when test="${'yeha-p.cne.go.kr' eq sNm || 'yeha.es.kr' eq sNm || 'www.yeha.es.kr' eq sNm}">
<c:set var="dUrl" value="yeha-p.cne.go.kr/yeha-p/main.do"/>
</c:when>
<c:when test="${'yeoncho-h.cne.go.kr' eq sNm || 'yeoncho.hs.kr' eq sNm || 'www.yeoncho.hs.kr' eq sNm}">
<c:set var="dUrl" value="yeoncho-h.cne.go.kr/yeoncho-h/main.do"/>
</c:when>
<c:when test="${'yeoncho-m.cne.go.kr' eq sNm || 'www.yeoncho-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yeoncho-m.cne.go.kr/yeoncho-m/main.do"/>
</c:when>
<c:when test="${'yeoncho-p.cne.go.kr' eq sNm || 'www.yeoncho.es.kr' eq sNm || 'yeoncho.es.kr' eq sNm}">
<c:set var="dUrl" value="yeoncho-p.cne.go.kr/yeoncho-p/main.do"/>
</c:when>
<c:when test="${'yeongcheon-p.cne.go.kr' eq sNm || 'www.youngchn.es.kr' eq sNm || 'youngchn.es.kr' eq sNm}">
<c:set var="dUrl" value="yeongcheon-p.cne.go.kr/yeongcheon-p/main.do"/>
</c:when>
<c:when test="${'yeongjeon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yeongjeon-p.cne.go.kr/yeongjeon-p/main.do"/>
</c:when>
<c:when test="${'yeongsan-m.cne.go.kr' eq sNm || 'yeongsan.ms.kr' eq sNm || 'www.yeongsan.ms.kr' eq sNm}">
<c:set var="dUrl" value="yeongsan-m.cne.go.kr/yeongsan-m/main.do"/>
</c:when>
<c:when test="${'yeongsan-p.cne.go.kr' eq sNm || 'ys.es.kr' eq sNm || 'www.ys.es.kr' eq sNm}">
<c:set var="dUrl" value="yeongsan-p.cne.go.kr/yeongsan-p/main.do"/>
</c:when>
<c:when test="${'yeongun-m.cne.go.kr' eq sNm || 'www.yeongun.ms.kr' eq sNm || 'yeongun.ms.kr' eq sNm}">
<c:set var="dUrl" value="yeongun-m.cne.go.kr/yeongun-m/main.do"/>
</c:when>
<c:when test="${'yerim-p.cne.go.kr' eq sNm || 'yerim.es.kr' eq sNm || 'www.yerim.es.kr' eq sNm}">
<c:set var="dUrl" value="yerim-p.cne.go.kr/yerim-p/main.do"/>
</c:when>
<c:when test="${'yokji-m.cne.go.kr' eq sNm || 'yokji.ms.kr' eq sNm || 'www.yokji.ms.kr' eq sNm}">
<c:set var="dUrl" value="yokji-m.cne.go.kr/yokji-m/main.do"/>
</c:when>
<c:when test="${'yongcheon-m.cne.go.kr' eq sNm || 'yongcheon.ms.kr' eq sNm || 'www.yongcheon.ms.kr' eq sNm}">
<c:set var="dUrl" value="yongcheon-m.cne.go.kr/yongcheon-m/main.do"/>
</c:when>
<c:when test="${'yongdeok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yongdeok-p.cne.go.kr/yongdeok-p/main.do"/>
</c:when>
<c:when test="${'yongho-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yongho-k.cne.go.kr/yongho-k/main.do"/>
</c:when>
<c:when test="${'yonghyun-p.cne.go.kr' eq sNm || 'yonghyun.es.kr' eq sNm || 'www.yonghyun.es.kr' eq sNm}">
<c:set var="dUrl" value="yonghyun-p.cne.go.kr/yonghyun-p/main.do"/>
</c:when>
<c:when test="${'yongji-p.cne.go.kr' eq sNm || 'yongji.es.kr' eq sNm || 'www.yongji.es.kr' eq sNm}">
<c:set var="dUrl" value="yongji-p.cne.go.kr/yongji-p/main.do"/>
</c:when>
<c:when test="${'yongma-p.cne.go.kr' eq sNm || 'yongma.es.kr' eq sNm || 'www.yongma.es.kr' eq sNm}">
<c:set var="dUrl" value="yongma-p.cne.go.kr/yongma-p/main.do"/>
</c:when>
<c:when test="${'yongnam-h.cne.go.kr' eq sNm || 'yongnamgo.hs.kr' eq sNm || 'www.yongnamgo.hs.kr' eq sNm}">
<c:set var="dUrl" value="yongnam-h.cne.go.kr/yongnam-h/main.do"/>
</c:when>
<c:when test="${'yongnam-m.cne.go.kr' eq sNm || 'www.yongnam.ms.kr' eq sNm || 'yongnam.ms.kr' eq sNm}">
<c:set var="dUrl" value="yongnam-m.cne.go.kr/yongnam-m/main.do"/>
</c:when>
<c:when test="${'yongo-p.cne.go.kr' eq sNm || 'www.yongo.es.kr' eq sNm || 'yongo.es.kr' eq sNm}">
<c:set var="dUrl" value="yongo-p.cne.go.kr/yongo-p/main.do"/>
</c:when>
<c:when test="${'yongsan-k.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yongsan-k.cne.go.kr/yongsan-k/main.do"/>
</c:when>
<c:when test="${'yongsan-p.cne.go.kr' eq sNm || 'www.yongsan.es.kr' eq sNm || 'yongsan.es.kr' eq sNm}">
<c:set var="dUrl" value="yongsan-p.cne.go.kr/yongsan-p/main.do"/>
</c:when>
<c:when test="${'yongwon-h.cne.go.kr' eq sNm || 'www.yongwon.hs.kr' eq sNm || 'yongwon.hs.kr' eq sNm}">
<c:set var="dUrl" value="yongwon-h.cne.go.kr/yongwon-h/main.do"/>
</c:when>
<c:when test="${'yongwon-m.cne.go.kr' eq sNm || 'www.yongwon.ms.kr' eq sNm || 'yongwon.ms.kr' eq sNm}">
<c:set var="dUrl" value="yongwon-m.cne.go.kr/yongwon-m/main.do"/>
</c:when>
<c:when test="${'yongwon-p.cne.go.kr' eq sNm || 'yongwon.es.kr' eq sNm}">
<c:set var="dUrl" value="yongwon-p.cne.go.kr/yongwon-p/main.do"/>
</c:when>
<c:when test="${'yongyeon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yongyeon-p.cne.go.kr/yongyeon-p/main.do"/>
</c:when>
<c:when test="${'yongzi-h.cne.go.kr' eq sNm || 'www.yongzi.hs.kr' eq sNm || 'yongzi.hs.kr' eq sNm}">
<c:set var="dUrl" value="yongzi-h.cne.go.kr/yongzi-h/main.do"/>
</c:when>
<c:when test="${'younghyeon-p.cne.go.kr' eq sNm || 'www.younghyeon.es.kr' eq sNm || 'younghyeon.es.kr' eq sNm}">
<c:set var="dUrl" value="younghyeon-p.cne.go.kr/younghyeon-p/main.do"/>
</c:when>
<c:when test="${'youngju-p.cne.go.kr' eq sNm || 'youngju.es.kr' eq sNm || 'www.youngju.es.kr' eq sNm}">
<c:set var="dUrl" value="youngju-p.cne.go.kr/youngju-p/main.do"/>
</c:when>
<c:when test="${'youngsan-h.cne.go.kr' eq sNm || 'www.youngsan.hs.kr' eq sNm || 'youngsan.hs.kr' eq sNm}">
<c:set var="dUrl" value="youngsan-h.cne.go.kr/youngsan-h/main.do"/>
</c:when>
<c:when test="${'ys-sungsan-p.cne.go.kr' eq sNm || 'ys-sungsan.es.kr' eq sNm || 'www.ys-sungsan.es.kr' eq sNm}">
<c:set var="dUrl" value="ys-sungsan-p.cne.go.kr/ys-sungsan-p/main.do"/>
</c:when>
<c:when test="${'ysai-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ysai-h.cne.go.kr/ysai-h/main.do"/>
</c:when>
<c:when test="${'ysan-p.cne.go.kr' eq sNm || 'www.ysan.es.kr' eq sNm || 'ysan.es.kr' eq sNm}">
<c:set var="dUrl" value="ysan-p.cne.go.kr/ysan-p/main.do"/>
</c:when>
<c:when test="${'ysdongsan-p.cne.go.kr' eq sNm || 'ysdongsan.es.kr' eq sNm || 'www.ysdongsan.es.kr' eq sNm}">
<c:set var="dUrl" value="ysdongsan-p.cne.go.kr/ysdongsan-p/main.do"/>
</c:when>
<c:when test="${'yshabuk-p.cne.go.kr' eq sNm || 'www.yshabuk-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yshabuk-p.cne.go.kr/yshabuk-p/main.do"/>
</c:when>
<c:when test="${'ysja-m.cne.go.kr' eq sNm || 'www.ysja.ms.kr' eq sNm || 'ysja.ms.kr' eq sNm}">
<c:set var="dUrl" value="ysja-m.cne.go.kr/ysja-m/main.do"/>
</c:when>
<c:when test="${'ysjb-p.cne.go.kr' eq sNm || 'ysjb.es.kr' eq sNm || 'www.ysjb.es.kr' eq sNm}">
<c:set var="dUrl" value="ysjb-p.cne.go.kr/ysjb-p/main.do"/>
</c:when>
<c:when test="${'ysjeil-h.cne.go.kr' eq sNm || 'ysj.hs.kr' eq sNm || 'www.ysj.hs.kr' eq sNm}">
<c:set var="dUrl" value="ysjeil-h.cne.go.kr/ysjeil-h/main.do"/>
</c:when>
<c:when test="${'ysnambu-h.cne.go.kr' eq sNm || 'www.ysnambu-h.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ysnambu-h.cne.go.kr/ysnambu-h/main.do"/>
</c:when>
<c:when test="${'ysob-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="ysob-p.cne.go.kr/ysob-p/main.do"/>
</c:when>
<c:when test="${'ysps-p.cne.go.kr' eq sNm || 'www.ysps.es.kr' eq sNm || 'ysps.es.kr' eq sNm}">
<c:set var="dUrl" value="ysps-p.cne.go.kr/ysps-p/main.do"/>
</c:when>
<c:when test="${'yssangbuk-p.cne.go.kr' eq sNm || 'www.yassangbuk.es.kr' eq sNm || 'yassangbuk.es.kr' eq sNm}">
<c:set var="dUrl" value="yssangbuk-p.cne.go.kr/yssangbuk-p/main.do"/>
</c:when>
<c:when test="${'yssingi-p.cne.go.kr' eq sNm || 'www.singy.es.kr' eq sNm || 'singy.es.kr' eq sNm}">
<c:set var="dUrl" value="yssingi-p.cne.go.kr/yssingi-p/main.do"/>
</c:when>
<c:when test="${'yssm-p.cne.go.kr' eq sNm || 'yssm.es.kr' eq sNm || 'www.yssm.es.kr' eq sNm}">
<c:set var="dUrl" value="yssm-p.cne.go.kr/yssm-p/main.do"/>
</c:when>
<c:when test="${'yugok-p.cne.go.kr' eq sNm || 'yugok.es.kr' eq sNm || 'www.yugok.es.kr' eq sNm}">
<c:set var="dUrl" value="yugok-p.cne.go.kr/yugok-p/main.do"/>
</c:when>
<c:when test="${'yulcheon-p.cne.go.kr' eq sNm || 'yulcheon.es.kr' eq sNm || 'www.yulcheon.es.kr' eq sNm}">
<c:set var="dUrl" value="yulcheon-p.cne.go.kr/yulcheon-p/main.do"/>
</c:when>
<c:when test="${'yulha-m.cne.go.kr' eq sNm || 'www.yulha-m.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yulha-m.cne.go.kr/yulha-m/main.do"/>
</c:when>
<c:when test="${'yumok-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yumok-p.cne.go.kr/yumok-p/main.do"/>
</c:when>
<c:when test="${'yuo-p.cne.go.kr' eq sNm || 'www.yuo.es.kr' eq sNm || 'yuo.es.kr' eq sNm}">
<c:set var="dUrl" value="yuo-p.cne.go.kr/yuo-p/main.do"/>
</c:when>
<c:when test="${'yurim-p.cne.go.kr' eq sNm || 'www.yurim.es.kr' eq sNm || 'yurim.es.kr' eq sNm}">
<c:set var="dUrl" value="yurim-p.cne.go.kr/yurim-p/main.do"/>
</c:when>
<c:when test="${'yuwon-p.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="yuwon-p.cne.go.kr/yuwon-p/main.do"/>
</c:when>
<c:when test="${'yuyeong-p.cne.go.kr' eq sNm || 'yuyeong.es.kr' eq sNm || 'www.yuyeong.es.kr' eq sNm}">
<c:set var="dUrl" value="yuyeong-p.cne.go.kr/yuyeong-p/main.do"/>
</c:when>
<c:when test="${'dreameon.cne.go.kr' eq sNm}">
<c:set var="dUrl" value="dreameon.cne.go.kr/dreameon/main.do"/>
</c:when>
<c:otherwise>
<%-- domn etc --%>
<c:set var="dUrl" value=""/>
</c:otherwise>
</c:choose>
<%--sync end:2026/02/02 13:04:56--%>
<!--END-->

</c:if>

<% 
	// 메인 리다이렉트 처리
	if("Y".equals(realServerAt)) {
		String dUrl = (String)pageContext.getAttribute("dUrl");
		if(dUrl != null && !dUrl.isEmpty()) {
		    String protocol = (serverNames != null && (serverNames.contains("localhost") || serverNames.contains("127.0.0.1"))) ? "http://" : "https://";
		    response.sendRedirect(protocol + dUrl);
		    return;
		}
	}
%>


<%-- basic process --%>
<%
	// old domn
	String sso_logoutRealReturnDomnInfo = AddonUtil.nvlEmpty((String)session.getAttribute("sso_logoutRealReturnDomnInfo"));
	// old sysId
	String sso_logoutRealReqSysId = AddonUtil.nvlEmpty((String)session.getAttribute("sso_logoutRealReqSysId"));
	// logout Info exits : old system move
	if(!sso_logoutRealReturnDomnInfo.equals("") && !sso_logoutRealReqSysId.equals("")){
		session.setAttribute("sso_logoutRealReturnDomnInfo",null);
		session.setAttribute("sso_logoutRealReqSysId",null);
		out.println("<script>location.href = '"+sso_logoutRealReturnDomnInfo+"/"+sso_logoutRealReqSysId+"/main.do';</script>");
	}
%>
<script src="/js/sch/web/common/common.js"></script>
<c:set var="returnSysId" value="help"/>
<%-- real server help system move --%>
<c:if test="${not empty ctx && ctx ne '' && ctx ne 'apple' && sNm ne 'helpsc.cne.go.kr'}">
	<c:set var="returnSysId" value="${ctx}"/>
</c:if>
<script>
if(bnSessionStorageUse()){
	var r_loginTy = getSessionStorageItm("loginTy");
	var r_domnInfo = getSessionStorageItm("domnInfo");
	var r_sysIdInfo = getSessionStorageItm("sysIdInfo");
	if(r_loginTy == "sessionStorageUse_logout"){
		if(r_domnInfo != "" && r_sysIdInfo != ""){
			setSessionStorageItm("domnInfo","");
			setSessionStorageItm("sysIdInfo","");
			setSessionStorageItm("loginTy","");
			setInterval(function(){ location.href = r_domnInfo+"/"+r_sysIdInfo+"/main.do"; }, 1000);
		}else{
			location.href="/${returnSysId}/main.do";
		}
	}else{
		location.href="/${returnSysId}/main.do";
	}
}else{
	location.href="/${returnSysId}/main.do";
}
</script>
