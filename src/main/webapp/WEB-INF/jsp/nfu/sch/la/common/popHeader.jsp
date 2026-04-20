<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

			<!-- 리스트 팝업  -->
<%-- 		<c:if test="${!empty popCallAt && popListCnt > 0}"> --%>
		<c:if test="${sysPopupCall eq 'L'}">
			<c:if test="${ onlyPopupListCnt > 0}">
						<div class="pop_header">
						<div class="pop_wrap listPopDiv">
<%-- 						<p class="p_txt_1"><c:out value="${hiHmpginfoNm}"/> 팝업이 <c:out value="${popListCnt}"/> 건이 존재합니다.</p> --%>
						<p class="p_txt_1"><c:out value="${hiHmpginfoNm}"/> 팝업이 <c:out value="${onlyPopupListCnt}"/> 건이 존재합니다.</p>
						  <ul class="notice_btn">
						  	<li><a class="noticePopShow viewPopListBtn"  id="view" href="javascript:" title="팝업보기">팝업보기</a></li>
            				<li><a class="noticePopHide viewPopListBtn" id="close" href="javascript:" >닫기</a></li>
						  </ul>
						</div>
						</div>
			</c:if> 
		</c:if>
			<!-- /리스트 팝업  -->