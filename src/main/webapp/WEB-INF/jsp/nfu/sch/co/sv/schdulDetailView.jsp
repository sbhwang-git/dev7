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
                        <form method="post"  name="schdulUpdateForm" id ="schdulUpdateForm" >
                        <input type="hidden" name ="bgnde"  value="<c:out value="${schdulInfo.endde}"/>">
                        <input type="hidden" name ="endde"  value="<c:out value="${schdulInfo.bgnde}"/>">
                        <input type="hidden" name ="mi"  value="<c:out value="${mi }"/>">
                        <input type="hidden" name ="sysId" id ="sysId" value="<c:out value="${ctx }"/>">
                        <input type="hidden" name ="schdulSeq" id ="schdulSeq" value="<c:out value="${schdulInfo.schdulSeq}"/>">
	                        <table class="BD_table">
	                        <caption>일정제목, 일정내용, 기간, 시간을 포함한 일정 상세 정보를 제공합니다.</caption>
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
                        	<c:if test="${isAuth}">
                        	
	                        	<c:if test='${!fn:containsIgnoreCase(schdulInfo.schdulSeq,"holiday") }'>
			  						<button type="button" onclick =" location.href='javascript:schdulUpdate();' " title="수정" class="btn btn_yellow">수정</button>
		                            <button type="button" onclick =" location.href='javascript:schdulDelete();' " title="삭제" class="btn btn_red">삭제</button>
		  						</c:if>
	  						</c:if>
                            <button type="button" onclick ="javascript:schdulCancle()" title="돌아가기" class="btn btn_dark">돌아가기</button>
                        </div>
<script type="text/javascript">

//일정 수정
function schdulUpdate() {
	if (!confirm("일정을 수정하시겠습니까?"))
		return;
	$("#schdulUpdateForm").attr('action',"/<c:out value="${ctx}"/>/sv/schdulView/schdulUpdatePage.do").submit();
}

//삭제하기 
function schdulDelete() {
	if ( !confirm("일정을 삭제하시겠습니까?"))return;
	var sysId = $('#sysId').val();
	var forms = document.schdulUpdateForm;
	
	//삭제
	$.ajax({
	   type : "POST",
   datatype : "json",
	   data : $("#schdulUpdateForm").serialize(),
		url : "/<c:out value="${ctx}"/>/sv/schdulView/deleteSchdulInfo.do",
	success : function(result) {
			  var result = JSON.parse(result);
			  if ( result.resultAt == 'Y' ) {
				   alert("삭제되었습니다.");
				   $("#schdulUpdateForm").attr('action',"/<c:out value="${ctx}"/>/sv/schdulView/schdulCalendarView.do").submit();
				   
			  } else {
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		},
	 error : function(result) {
			  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
}


// 돌아가기 
function schdulCancle() {
	
	$("#schdulUpdateForm").attr('action', "/<c:out value="${ctx}"/>/sv/schdulView/schdulCalendarView.do").submit();
}
</script>
</html>