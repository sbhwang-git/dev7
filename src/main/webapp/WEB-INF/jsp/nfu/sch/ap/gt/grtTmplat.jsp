<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script>

$(function(){
	//윈도우 사이즈 체크 ( 팝업창 사이즈 조정  )
	var windowWidth = $( window ).width();
	if ( windowWidth > 2000) {
		$(".tmplatImg").css('height', '600px')
		
	} else {
		$(".tmplatImg").css('height', '400px')
	}
	
})

</script>
<c:set var="tmplatNm" value=""/>
<c:choose>
<c:when test="${gtMap.tmplatId eq 'A' }">
<c:set var="tmplateNm" value="greeting_tmp01.gif"/>
</c:when>
<c:when test="${gtMap.tmplatId eq 'B' }">
<c:set var="tmplateNm" value="greeting_tmp02.gif"/>
</c:when>
<c:when test="${gtMap.tmplatId eq 'C' }">
<c:set var="tmplateNm" value="greeting_tmp03.gif"/>
</c:when>
<c:when test="${gtMap.tmplatId eq 'D' }">
<c:set var="tmplateNm" value="greeting_tmp04.gif"/>
</c:when>
<c:when test="${gtMap.tmplatId eq 'E' }">
<c:set var="tmplateNm" value="greeting_tmp05.gif"/>
</c:when>
<c:when test="${gtMap.tmplatId eq 'F' }">
<c:set var="tmplateNm" value="greeting_tmp06.gif"/>
</c:when>

</c:choose>
                <!-- 오른쪽 -->
                   <!-- 템플릿 미리보기 -->
				   <div class="BD_table">
				   <form method="post" name="grtTmplatForm" id ="grtTmplatForm" method="post">
                         <h4 class="tit1">템플릿 미리보기 </h4>
                          <div class="ar mgt10">
                             <a href="javascript:" class="btn btn_dark b-close" id ="clseTmplatBtn">닫기</a>
                          </div>
                          <table class="BD_table">
                          	<colgroup>
	                            <col style="width:25%;">
	                            <col style="width:25%;">
	                            <col style="width:25%;">
	                            <col style="width:25%;">
                            </colgroup>
                          	<thead>
                                    <tr>
                                      <th class="ac">템플릿번호</th>
                                      <td scope="col" >
                            	    	<c:out value="${gtMap.tmplatId }"/>
		                              </td>
                               	   </tr>
                               	   <tr>
                               	   	<td colspan='4'>
                               	   	 	<img class='tmplatImg' src="/images/sch/ap/gt/<c:out value="${tmplateNm}"/>" width=95% height=600px  alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
                               	   	 </td>
                               	   </tr>
                            </thead>
                            <tbody>
                            </tbody>
                          </table>
				   </form>
				   </div>
				   <!-- //템플릿 미리보기 -->
<script>	
	//닫기
	$(document).on('click','.b-close',function(){
			$('.viewTmplatDiv').bPopup().close();
	});
</script>