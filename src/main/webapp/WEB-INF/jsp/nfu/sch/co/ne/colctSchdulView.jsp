<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% request.setCharacterEncoding("utf-8"); %>
<% response.setContentType("text/html; charset=utf-8"); %>

<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
	pageContext.setAttribute("sp", " ");
</jsp:scriptlet>

<style>
.BD_table{border: 2px solid #0b4d93;}
</style>
        <link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
        <script src="/js/sch/jquery-ui.min.js"></script>
	 
                        <h4 class="tit1 mgt30">일정 상세 정보</h4>
                        <!-- 디테일Table -->
                        <form method="post"  name="colctSchulForm" id ="colctSchulForm" >
                        <input type="hidden" name ="mi"  value="<c:out value="${mi }"/>">
                        <input type="hidden" name ="sysId" id ="sysId" value="<c:out value="${ctx }"/>">
                        <input type="hidden" name ="schdulSeq" id ="schdulSeq" value="<c:out value="${schdulInfo.schdulSeq}"/>">
	                        <table class="BD_table">
	                            <colgroup>
	                            <col style="width:20%">
	                            <col style="width:80%">
	                            </colgroup>
	                            <tbody>
	                                <tr>
	                                    <th scope="row">일정제목</th>
	                                    <td class="font_b">
	                                    ${fn:replace(fn:replace(schdulInfo.schdulTitle , lf, "<br/>"), sp, "&nbsp")}
	                                    </td>
	                                </tr>      
	                               	<tr>
                                    <th scope="row">일정내용 </th>
                                    <td class="font_b">
                                    ${fn:replace(fn:replace(schdulInfo.schdulCn , lf, "<br/>"), sp, "&nbsp")}
                                    </td>
                                </tr>                          
	                                <tr>
	                                    <th scope="row">기간</th>
	                                     <td class="font_b"><c:out value="${schdulInfo.bgnde}"/>&nbsp;&nbsp;~&nbsp;&nbsp;<c:out value="${schdulInfo.endde}"/>
	                                     </td>
	                                </tr> 
		                    		  <tr class = "time">
			                                <th scope="row">시간</th>
				                                <td class="font_b">
				                                <c:choose>
				                                	<c:when test="${schdulInfo.alldayAt eq 'Y' }">
				                                	00시&nbsp;&nbsp;00분&nbsp;&nbsp;~&nbsp;&nbsp;
						            				00시&nbsp;&nbsp;00분
				                                	</c:when>
				                                	<c:otherwise>
				                                	<c:set var="btimeSplit" value="${fn:split(schdulInfo.bgndeTime,':') }" />
				                                	<c:set var="etimeSplit" value="${fn:split(schdulInfo.enddeTime,':') }" />
												 	<c:out value="${btimeSplit[0]}"/>&nbsp;시&nbsp;&nbsp;<c:out value="${btimeSplit[1] }"/>&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp;
						            				<c:out value="${etimeSplit[0]}"/>&nbsp;시&nbsp;&nbsp;<c:out value="${etimeSplit[1] }"/>&nbsp;분
				                                	</c:otherwise>	
				                                </c:choose>
						            			</td>
			                           </tr>
	                            </tbody>
	                        </table>
                        </form> 
                        <div class="ar mgt20">
                            <button type="button" onclick ="javascript:schdulCancle()" title="취소" class="btn btn_dark">돌아가기</button>
                        </div>
<script type="text/javascript">


// 돌아가기 
function schdulCancle() {
	
	$("#colctSchulForm").attr('action', "/<c:out value="${ctx}"/>/co/colct/selectColctList.do").submit();
}
</script>
</html>