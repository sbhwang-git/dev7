<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.sysList tr th{text-align:center}
.sysList tbody tr td{text-align:center}
</style>
<script>
//서버에서 전달받은 값들{
var vueAppUrl = '${vueUrl}';
var sysId = '${sysId != null ? sysId : ""}';


function loadVueApp() {
    var iframe = document.getElementById('vueFrame');
    
    // iframe URL에 sysId 파라미터 추가
    var fullUrl = vueAppUrl;

    if (sysId && sysId.trim() !== '') {
        var separator = vueAppUrl.indexOf('?') > -1 ? '&' : '?';
        fullUrl = vueAppUrl + separator + 'sysId=' +  encodeURIComponent(sysId);
    }

    iframe.src = fullUrl;
    
    // iframe 로드 완료 후 postMessage로 데이터 전송
    iframe.onload = function() {
        if (sysId && sysId.trim() !== '') {
            setTimeout(function() {
                iframe.contentWindow.postMessage({
                    type: 'EGOV_DATA',
                    sysId: sysId,
                    
                }, '*');
            }, 300);
        }
    };
}
</script>
		<%-- 
		<div class="board-text">
			<table>
				<caption>
					<span>수험번호 조회</span>
				</caption>
				<colgroup>
					<col style="width:100%;" class="BD_tm_none">
				</colgroup>
				<thead>
					<tr>
						<th scope="col" class="BD_tm_none common_font_size_16">전체 목록 </th>
					</tr>
				</thead>
				<tbody>
				<c:set var="currIdx" value="${psexamList.maxIdx }" />
				<c:forEach var="list" items="${psexamList.list}" varStatus="status">
					<tr>
						<td class="al common_pl_px_10 common_font_size_13"><a href="/<c:out value='${ctx}'/>/ad/selectClPsexamInqireInfo.do?psexamInqireSn=<c:out value='${list.psexamInqireSn}'/>">${list.nttSj}</a></td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</table>
		</div>
		<!-- 페이징 -->
		<c:out value="${clasList.pageTag }" escapeXml="false" />
		<!-- //페이징 -->
		src="https://pst.cne.go.kr/class-assign?sysId=school"
		--%>


	<div class="board-text">
			<iframe id="vueFrame" name="vueFrame" width="100%" height="600" frameborder="0" allowfullscreen></iframe>
		</div>


<script>
loadVueApp();
</script>



