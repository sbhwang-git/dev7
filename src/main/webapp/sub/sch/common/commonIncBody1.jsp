<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%-- header에 iframe 및 input 태그 존재로 웹접근성 error. commonInc2.jsp에서 이동됨 --%>
<iframe name="filterCheckIframe" id="filterCheckIframe" title="필터체크용아이프레임" style="display:none;width:0px;height:0px;"></iframe>
<input id="filterCheck1"  type="hidden" value="ready"/>
<input id="filterCheck2" type="hidden" value="ready"/>
<input id="filterCheck3" type="hidden" value="ready"/>
<input id="filterCheck4" type="hidden" value="ready"/>
<input id="filterCheck5" type="hidden" value="ready"/>

    <!-- 리스트 팝업 헤더 -->
<%--     <c:import url="../common/popHeader.jsp" />  --%>
    <c:import url="/WEB-INF/jsp/nfu/sch/la/common/popHeader.jsp" />
    <!-- //리스트 팝업 헤더 -->
    <%--
    1 대방초등학교마도분교장(사천) - 통폐합 mado-b
	2 주동초등학교(김해) - 통폐합 joodong-p
	3 고현중학교(남해) - 통폐합 gohyeon-m
	4 남수중학교(남해) - 통폐합 namsu-m
	5 물건중학교(남해) - 통폐합 mulgeon-m
	6 가산초등학교(합천) - 통폐합 gasan-p
	7 숭산초등학교(합천) - 통폐합 sungsan-p
	8 해인초등학교(합천) - 통폐합 haein-p
	9 구남중학교(창원) - 분교장개편 msgunam-m
	10 고남초등학교(하동) - 분교장 개편 gonam-p
    --%>
    <c:if test="${ctx eq 'mado-b' || ctx eq 'joodong-p' || ctx eq 'gohyeon-m' 
    || ctx eq 'namsu-m' || ctx eq 'mulgeon-m' || ctx eq 'gasan-p' || ctx eq 'sungsan-p'
    || ctx eq 'haein-p' || ctx eq 'msgunam-m' || ctx eq 'gonam-p'}">
    <c:import url="/sub/sch/popup/20190214/main_popup.jsp"/>
    </c:if>
    