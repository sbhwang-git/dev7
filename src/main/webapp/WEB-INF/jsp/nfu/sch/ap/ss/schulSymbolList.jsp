<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="/css/sch/com/fm/fileUpload.css" rel="stylesheet" type="text/css">
<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/jquery.form.js"></script>
<script src="/js/sch/fileUpload.js"></script>
<style>
.list tr th{text-align:center}
.list tbody tr td{text-align:center}
.greeting{background-size:30% 100%;background-repeat:no-repeat;}
</style>

					<!-- 컨테이너 -->
<div class="sub_content">
<form name="listForm" id="listForm" method="post">
<input type="hidden" name="sysId" id = "sysId" value="<c:out value="${schulSymbolMap.sysId}"/>"/>  
<input type="hidden" name="sysNm" id = "sysNm" value="<c:out value="${schulSymbolMap.sysNm}"/>"/>  
<input type="hidden" id="schulSymbolSn" name="schulSymbolSn" value="<c:out value="${schulSymbolList.schulSymbolSn}"/>">

		<h4 class="tit1">학교상징 목록</h4>
		<div class="top_box">
		<section class="boardTop">
		<div class="search_input fr">
			<c:if test="${schulSymbolMap.sysId != 'N' &&  empty schulSymbolList}">
				<button type="button" onclick=" javascript:goView('insert') "  title="등록" class="btn btn_blue">등록</button>
			</c:if>
			<c:if test="${!empty schulSymbolList}" >
				<button type="button" onclick=" javascript:goView('view') " title="조회" class="btn btn_green ">조회</button>
				<button type="button" onclick=" javascript:goView('update') " title="수정" class="btn btn_yellow ">수정</button>
				<button type="button" onclick=" javascript:goDelete() " title="삭제" class="btn btn_red ">삭제</button>
			</c:if>
       		<c:if test="${schulSymbolMap.author ne null }">
        		<button type="button" onclick=" javascript:goView('hmpg') " class="btn btn_dark">홈페이지 목록
       		</c:if>
		</div>
		</section>
</div>

		<div class="list">
			<c:if test="${!empty schulSymbolList}" >
				<table class="select_tb">
				<colgroup>
					<col style="width: 25%;" >
					<col style="width: 25%;" >
					<col style="width: 25%;" >
					<col style="width: 25%;" >
				</colgroup>
					<thead>
						<tr>
							<th>홈페이지</th>
							<th>템플릿 아이디</th>
							<th>등록일</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td ><c:out value="${schulSymbolMap.sysNm}"/></td>
							<td>
								<strong><c:out value="${schulSymbolList.tmplatId }"/></strong>
								<c:choose>
									<c:when test="${schulSymbolInfo.tmplatId eq 'A' }">(이미지 + 내용)</c:when>
									<c:otherwise>(이미지 + 내용)</c:otherwise>
								</c:choose>
							</td>
							<td><c:out value="${schulSymbolList.creatDt }"/></td>
						</tr>
					</tbody>
				</table>

			</c:if>
		</div>
	</form>
</div>
<script type="text/javascript">

	//페이지 이동
	function goView(act){
			
		    //수정
			if ( act == 'update') {
				$("#listForm").attr('action', '/apple/ss/schulSymbol/updateSchulSymbolPage.do').submit();
			
			//등록
			} else if ( act == 'insert' ) {
				$("#listForm").attr('action', '/apple/ss/schulSymbol/insertSchulSymbolPage.do').submit();
			
			//홈페이지 목록
			} else if ( act == 'hmpg' ) {
				$("#listForm").attr("action","/apple/ss/schulSymbol/selectSchulSymbolSmList.do").submit();
			
			//조회
			} else {
				$("#listForm").attr('action', '/apple/ss/schulSymbol/selectSchulSymbolInfo.do').submit();
			} 
			
	};
	
	//삭제
	function goDelete(){
		
		if(!confirm("삭제하시겠습니까?"))return;
		
		$.ajax({
			type : "POST",
			url : "/apple/ss/schulSymbol/deleteSchulSymbol.do",
			data : $("form[name='listForm']").serialize(),
			dataType : "json",
			success : function(data){
				if ( data > 0) {
					alert("완료되었습니다.");
					$("#listForm").attr("action","/apple/ss/schulSymbol/selectSchulSymbolList.do").submit();	
					
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");			
				}
						
			},
			error : function(data){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}				
		}); 
		
	};
	
</script>
