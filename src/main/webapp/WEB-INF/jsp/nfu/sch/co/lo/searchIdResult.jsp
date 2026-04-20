<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
							<!-- 서브콘텐츠 -->	
							<div class="idpw_find">
									<h3 class="id_find">아이디 찾기</h3>
									<input type ="hidden" name ="sysId" id = "sysId" value="<c:out value="${sysId}"/>">
									<c:if test="${empty idList}"><p class="find_result">회원님의 아이디는 존재하지 않습니다.</p>
									<p class="btn_st3 ta_c mgt20">
										<a href="#" class="blue join">회원가입</a>
										<a href="#" class="blue login">로그인</a>
									</p>
									</c:if>
									<c:if test="${!empty idList}">
									 <p class="find_result">회원님의 아이디는 
									 <c:forEach var="idList" items="${idList}"><span class="pc_blue">&nbsp;&nbsp;<c:out value="${idList.mberId}"/>&nbsp;&nbsp;</span></c:forEach>입니다.</p> 
									<p class="btn_st3 ta_c mgt20">
										<a href="#" class="blue login">로그인</a>
										<a href="#" class="blue searchPw">비밀번호찾기</a>
									</p>
									</c:if>
							</div>
							<!-- //서브콘텐츠 -->

	<script type="text/javascript">
	//로그인
	$(document).on("click",".login",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/loginPage.do";
	});

	//회원가입
	$(document).on("click",".join",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/sb/sbscrb/insertSbscrbInfo01.do";
	});
	
	//비밀번호찾기
	$(document).on("click",".searchPw",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/searchPwPage.do";
	});
	
	
	</script>
