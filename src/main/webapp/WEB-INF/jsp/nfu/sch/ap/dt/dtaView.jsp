<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!-- confirm -->
<link href="/css/sch/com/jquery/jquery-confirm.min.css" rel="stylesheet">
<script src="/js/sch/jquery-confirm.min.js"></script>

<!--  자료관리자 수정 화면 (사용자페이지 팝업) -->
	<c:if test="${!empty siteMenuDtaList }">
	<link rel="stylesheet" href="/css/sch/ap/dt/dtaView.css" media="all">
		
		<div class="dta_form">
			<p>게재된 내용 및 운영에 대한 개선사항이 있으면 자료관리 담당자에게 연락하시기 바랍니다.</p>
			<c:forEach var="dta" items="${siteMenuDtaList}">
				<ul class="dta_info">
					<li><i class="xi-home" aria-hidden="true"></i><strong>소속 :</strong> <c:out value="${dta.dtaPsitn}"/></li>
					<li><i class="xi-user-o" aria-hidden="true"></i><strong>담당자 :</strong> <c:out value="${dta.dtaNm}"/></li>
					<li><i class="xi-call" aria-hidden="true"></i><strong>전화번호 :</strong> <c:out value="${dta.dtaTelno}"/></li>
					<%-- <c:if test="${menuAuthAt eq 'Y'}"> 
 					<c:if test="${!empty appleAt}">
						<li class="info_btn">
							<a href="javascript:" id="updateDta" title="자료관리수정" class="btn_gr mini" data-id="${dta.dtaSn}" data-menuId="${dta.menuId}"><i class="xi-cog" aria-hidden="true"></i>자료관리 수정</a>
						</li>
					</c:if>--%>
				</ul>
			</c:forEach>
			<!-- <p>게재된 내용 및 운영에 대한 개선사항이 있으면 자료관리 담당자에게 연락하시기 바랍니다.</p> -->
		</div>
		
		
		<%--<script>
			/* 자료관리자 수정 (사용자페이지 팝업) */
			$(document).on('click', '#updateDta', function(){
				var dtaSn = $(this).attr('data-id');
				var menuId = $(this).attr('data-menuId');
				//alert("dtaSn : "+dtaSn+", menuId : "+menuId);
				$.ajax({
					type : "POST",
					url : "/${ctx}/dt/dta/updateViewDtaPage.do",
					data : {
						dtaSn : dtaSn,
						menuId : menuId
					},
					success : function(data){
						$.confirm({
							title : '<h3 class="tit1">자료관리자 관리</h3>',
							boxWidth : '40%',
							useBootstrap : false,
							content : data,
							buttons : {
								formSubmit : {
									text : '수정',
									btnClass : 'btn btn-blue',
									action : function(){
										if($("#dtaPsitn").val() == ""){
											alert("소속을 입력하여 주십시오.");
											return false;
										}
										if($("#dtaNm").val() == ""){
											alert("담당자를 입력하여 주십시오.");
											return false;
										}
										if($("#dtaTelno").val() == ""){
											alert("전화번호를 입력하여 주십시오.");
											return false;
										}
										
										// ajax 요청
										$.ajax({
											type : "post",
											url : "/${ctx}/dt/dta/updateViewDtaInfo.do",
											data : $("form[name=dtaUpdateForm]").serialize(),
											success : function(data){
												alert("수정되었습니다.");
												location.reload();
											},
											error : function(data){
												alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
											}
										});
									}
								},
								close : {
									text : '닫기',
									btnClass : 'btn btn-dark popClose'
								}
							}
						})
					},
					error : function(data){
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
			});
		</script>--%>

	</c:if>