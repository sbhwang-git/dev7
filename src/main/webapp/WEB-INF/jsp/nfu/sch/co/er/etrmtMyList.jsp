<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link rel="stylesheet" href="/css/sch/co/er/page_view.css" media="all">
<link rel="stylesheet" type="text/css" href="/ad/sch/ce/css/con_common.css">
<script>
$(function () {
	$(".update").click(function () {
		$("#nmprSn").val($(this).attr("data-id"));
		$("#etrmtListForm").attr("action","/${ctx}/er/etrmt/etrmtUpdatePage.do").submit();
	});
	$(".select").click(function () {
		$("#nmprSn").val($(this).attr("data-id"));
		$("#etrmtListForm").attr("action","/${ctx}/er/etrmt/etrmtInfoPage.do").submit();
	})
	
	
	$(".insertReport").click(function () {
		$("#infoTy").val("Y");
		$("#nmprSn").val($(this).attr("data-id"));
		$("#etrmtListForm").attr("action","/${ctx}/er/etrmt/etrmtInfoPage.do").submit();
	})
	
	
	$(".delete").click(function () {
		$("#nmprSn").val($(this).attr("data-id"));
		if(!confirm("삭제하시겠습니까?")) return;
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#etrmtListForm").serialize(),
		     url : "/${ctx}/er/etrmt/deleteEtrmtInfo.do",
		 success : function(result){
			 	   if ( result > 0) {
			 		    alert("완료되었습니다.");
					    $("#etrmtListForm").attr('action','/${ctx}/er/etrmt/etrmtMyListPage.do').submit();
			 	   } else {
			 		  	alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
			 	   }
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
		
	})
})

</script>
      	<ul class="tab_st tab_li2">
		     	<li><a href="/<c:out value="${ctx}"/>/er/etrmt/selectErView.do">안내</a></li>
		     	<c:if test="${adminAt eq 'Y' }">
		     		<li><a href="/<c:out value="${ctx }"/>/er/etrmt/reportInsertPage.do">보고서 양식 등록</a></li> 
		     	</c:if>
		     	<c:if test="${adminAt eq 'Y' || adminAt eq 'C'}">
		     		<li><a href="/<c:out value="${ctx }"/>/er/etrmt/manageListPage.do">신청자 관리</a></li>
		     	</c:if> 
		     	<li class="on"><a href="/<c:out value="${ctx }"/>/er/etrmt/etrmtMyListPage.do">나의신청목록</a></li>
      	</ul>  
        <form id="etrmtListForm" name="etrmtListForm" method="post">
        	<input type="hidden" id="nmprSn" name="nmprSn" value="" />
        	<input type="hidden" id="confmAt" name="confmAt" value="" />
        	<input type="hidden" id="infoTy" name="infoTy" value="" />
	        	
	        <div class="board-text">
	        	<table class="select_tb">
	        	 	<thead>
		        		<tr>
		        			<th>학생성명</th>
		        			<th>학년/반 </th>
		        			<th>등록일</th>
		        			<th>승인여부</th>
		        			<th>보고서제출여부</th>
		        			<th></th>
		        		</tr>
	        		</thead>
	        		<tbody>
	        		<c:forEach items="${etrmtList}" var="er">
		        		<tr>
			        		<td><c:out value="${er.stdntNm }"/></td>
			        		<td>
                              	<c:choose>
									<c:when test="${fn:contains(er.clsf, 'c')}">
										<c:choose>
											<c:when test="${fn:contains(er.clsf, '08')}">
												<c:set var="clsf"
													value="분교 ${fn:replace(fn:replace(fn:replace(er.clsf,'c08',''),'c',','),'0','') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '00')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'00','유치원') }" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '08')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'07','특수학급') }" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '201')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'201c','유치원') }" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '202')}">
												<c:set var="clsf"
													value="${fn:replace(fn:replace(fn:replace(er.clsf,'202c','초등학교'),'c',','),'0','') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '203')}">
												<c:set var="clsf"
													value="${fn:replace(fn:replace(fn:replace(er.clsf,'203c','중학교'),'c',','),'0','') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '204')}">
												<c:set var="clsf"
													value="${fn:replace(fn:replace(fn:replace(er.clsf,'204c','고등학교'),'c',','),'0','') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '205')}">
												<c:set var="clsf"
													value="${fn:replace(fn:replace(fn:replace(er.clsf,'205c','전공과'),'c',','),'0','') }학년" />
											</c:when>
											<c:otherwise>
												<c:set var="clsf"
													value="${fn:replace(fn:replace(er.clsf,'c',','),'0','') }학년" />
											</c:otherwise>
										</c:choose>
									</c:when>
									<c:otherwise>
										<c:choose>
											<c:when test="${fn:contains(er.clsf, '00')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'00','유치원') }" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '08')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'08','특수학급') }" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '201')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'201','유치원') }" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '202')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'202','초등학교') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '203')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'203','중등부') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '204')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'204','고등학교') }학년" />
											</c:when>
											<c:when test="${fn:contains(er.clsf, '205')}">
												<c:set var="clsf"
													value="${fn:replace(er.clsf,'205','전공과') }학년" />
											</c:when>
											<c:otherwise>
												<c:set var="clsf"
													value="${fn:replace(fn:replace(er.clsf,'c',','),'0','') }학년" />
											</c:otherwise>
										</c:choose>
									</c:otherwise>
								</c:choose>
								<c:if test="${er.clsf ne null && er.clsf ne ''}">
									<c:out value="${clsf }"/>
									</c:if>
								<c:if test="${er.dept ne null && er.dept ne ''}">
									<c:choose>
										<c:when test="${fn:indexOf(er.dept ,'반') == -1}">
											<c:out value="${er.dept  }" />반
									 	</c:when>
										<c:otherwise>
											<c:out value="${er.dept  }" />
										</c:otherwise>
									</c:choose>
								</c:if>
                                    </td>
			        		<td><fmt:formatDate value="${er.regDate }" pattern="yyyy.MM.dd HH:mm"/></td>
			        		<td>
								<c:if test="${er.confmAt eq 'N'}"> 승인대기</c:if>
								<c:if test="${er.confmAt eq 'Y'}"> 승인</c:if>
							</td>
							<td>
								<c:if test="${er.reportFileId eq null }">
								미제출
								</c:if>
								<c:if test="${er.reportFileId ne null }">
								제출
								</c:if>
							</td>
			        		<td>
			        		<button class="btn_S btn_green select"  data-id="<c:out value="${er.nmprSn }"/>" type="button">조회</button>
			        		<button class="btn_S btn_sky insertReport"  data-id="<c:out value="${er.nmprSn }"/>" type="button">보고서제출</button>
			        				<c:if test="${er.confmAt eq 'N'}">
			        				<button class="btn_S btn_yellow update" data-id="<c:out value="${er.nmprSn }"/>" type="button">수정</button>
			        				<button class="btn_S btn_red delete" data-id="<c:out value="${er.nmprSn }"/>" type="button" >삭제</button>
			        				</c:if>
			        		</td>
		        		</tr>
	        			</c:forEach>
        			</tbody>
        	 	</table>
        	</div>
		</form>
        
