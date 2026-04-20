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
                            	    	<c:out value="${symbolMap.tmplatId }"/>
		                              </td>
                               	   </tr>
                               	   <tr>
                               	   	<td colspan='4'>
                               	   	 	<img class='tmplatImg' src="/images/sch/ap/ss/<c:out value="${symbolMap.tmplatNm }"/>" width=70% height=600px  alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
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