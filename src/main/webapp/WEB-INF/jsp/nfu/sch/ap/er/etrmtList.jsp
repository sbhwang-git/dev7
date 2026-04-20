<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<style type="text/css">
/* 셀렉트 박스 화살표 여백 때문에 추가 -*/
.searchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>
<script type="text/javascript">
$(function () {
	
	$("#searchBtn").click(function () {
		$("#searchForm").attr("action","/apple/er/etrmt/selectEtrmtList.do").submit();
	});
	
	$(".selectEtrmt").click(function () {
		$("#nmprSn").val($(this).attr("data-id"));
		$("#searchForm").attr("action","/apple/er/etrmt/selectEtrmtInfo.do").submit();
	})
	
	$(".updateConfm").click(function () {
		$("#nmprSn").val($(this).attr("data-id"));
		$("#confmAt").val($(this).attr("data-ty"));
		
		var msg = "승인하시겠습니까?";
		if($(this).attr("data-ty") =="N"){
			msg = "승인취소하시겠습니까?";
		}
		
		if(!confirm(msg)) return;
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#searchForm").serialize(),
		     url : "/apple/er/etrmt/etrmtConfmAtUpdate.do",
		 success : function(result){
			 	   if ( result > 0) {
			 		    alert("완료되었습니다.");
					    $("#searchForm").attr('action','/apple/er/etrmt/selectEtrmtList.do').submit();
			 	   } else {
			 		  	alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
			 	   }
		  },
		 error : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		 }
		});	
		
 	})
	
	$("#insertReport").click(function () {
		$.ajax({
    		type : "post",
    		url : "/apple/er/etrmt/insertReportPage.do",
    		dataType : "html", 
    		data     : $("#searchForm").serialize(),
    		success : function(data) {
    			
    			$('#insertDivCnt').html(data);
    			
    			$('#insertDiv').bPopup({
    				modalClose : false,
    				opacity : 0.7
    			});
    			
    		},
    		error : function(data) {
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}		
    	});	
	})
	
	$(".delete").click(function () {
		$("#nmprSn").val($(this).attr("data-id"));
		if(!confirm("삭제하시겠습니까?")) return;
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#searchForm").serialize(),
		     url : "/apple/er/etrmt/deleteEtrmtInfo.do",
		 success : function(result){
			 	   if ( result > 0) {
			 		    alert("완료되었습니다.");
					    $("#searchForm").attr('action','/apple/er/etrmt/selectEtrmtList.do').submit();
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

<h4 class="tit1 mgt30">체험학습 신청목록
</h4>
<br>
<form id="searchForm" name="searchForm" method="post">
	<div class="top_box">
			<input type="hidden" name="sysId" id="sysId" value="${getMap.sysId}" />
			<input type="hidden" name="nmprSn" id="nmprSn" value="" />
			<input type="hidden" name="confmAt" id="confmAt" value="" />
			<section class="boardTop">
				<p class="board-total">
						<span>전체<strong><c:out value="${etrmtListPaging.totalCoComma}"/></strong>건</span> 
						<span class="mgl10"><strong class="pc_blue"><c:out value="${etrmtListPaging.currPage}"/></strong>/<c:out value="${etrmtListPaging.totalPage}"/> 페이지</span>
					
					&nbsp;&nbsp;
					<select name="pageIndex" id="pageIndex" class="" title="페이지 목록 수를 선택해주세요.">
						<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
						<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
						<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
						<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
						<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
					</select>
					&nbsp;&nbsp;승인여부
					<select name="srchconfmAt" id="srchconfmAt" class="" title="페이지 목록 수를 선택해주세요.">
						<option value=""  <c:if test="${getMap.srchconfmAt eq null }">selected</c:if>>선택</option>
						<option value="Y"  <c:if test="${getMap.srchconfmAt eq 'Y' }">selected</c:if>>승인</option>
						<option value="N"  <c:if test="${getMap.srchconfmAt eq 'N' }">selected</c:if>>미승인</option>
					</select>
					<input name="srchTxt" id="srchTxt" title="검색단어" class="txt" type="text" value="${getMap.srchTxt}" placeholder="학생명 입력" style=" margin-right: 35px;">
					<button type="button" title="검색" class="btn_M btn_green searchBtn" id="searchBtn">검색</button>	
				</p>
					<fieldset class="board-srch">
						<div class="sele">
							<div class="search_input">
								<button class="btn btn_blue" id="insertReport" type="button" title="등록">보고서 양식 등록</button>
								<c:if test="${getMap.author ne null }">
				         			<button type="button" class="btn btn_dark" id="smList">홈페이지 목록</button>
			         			</c:if> 
							</div>
						</div>
					</fieldset>
			</section>
	</div>

	<table class="select_tb">
		<colgroup>
			<col style="width: 5%;">
			<col style="width: 8%;">
			<col style="width: 15%;">
			<col style="width: 8%;">
			<col style="width: 15%;">
			<col style="width: 8%;">
			<col style="width: 8%;">
			<col style="width: 8%;">
			<col style="width: *%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="col" class="ac">번호</th>
				<th scope="col" class="ac">학생명</th>
				<th scope="col" class="ac">현장체험학습기간</th>
				<th scope="col" class="ac">학년/반</th>
				<th scope="col" class="ac">체험장소</th>
				<th scope="col" class="ac">작성일</th>
				<th scope="col" class="ac">승인여부</th>
				<th scope="col" class="ac">보고서제출여부</th>
				<th scope="col" class="ac"></th>
			</tr>
			<c:set var="currIdx" value="${etrmtListPaging.maxIdx}" />
			<c:forEach items="${etrmtListPaging.list}" var="list" varStatus="status">
				<tr class="ac">
					<td class="ac" scope="col"><c:out value="${currIdx}"/></td>
					<td scope="col" class="ac" >
						<c:out value="${list.stdntNm}"/>
					</td>
					<td class="ac"  scope="col">
						<c:out value="${list.etrmtBgnde}"/> ~ <c:out value="${list.etrmtEndde}"/>
					</td>		
					<td class="ac">
	                  	<c:choose>
							<c:when test="${fn:contains(list.clsf, 'c')}">
								<c:choose>
									<c:when test="${fn:contains(list.clsf, '08')}">
										<c:set var="clsf"
											value="분교 ${fn:replace(fn:replace(fn:replace(list.clsf,'c08',''),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '00')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'00','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '08')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'07','특수학급') }" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '201')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'201c','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '202')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(list.clsf,'202c','초등학교'),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '203')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(list.clsf,'203c','중학교'),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '204')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(list.clsf,'204c','고등학교'),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '205')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(list.clsf,'205c','전공과'),'c',','),'0','') }학년" />
									</c:when>
									<c:otherwise>
										<c:set var="clsf"
											value="${fn:replace(fn:replace(list.clsf,'c',','),'0','') }학년" />
									</c:otherwise>
								</c:choose>
							</c:when>
							<c:otherwise>
								<c:choose>
									<c:when test="${fn:contains(list.clsf, '00')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'00','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '08')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'08','특수학급') }" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '201')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'201','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '202')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'202','초등학교') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '203')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'203','중등부') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '204')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'204','고등학교') }학년" />
									</c:when>
									<c:when test="${fn:contains(list.clsf, '205')}">
										<c:set var="clsf"
											value="${fn:replace(list.clsf,'205','전공과') }학년" />
									</c:when>
									<c:otherwise>
										<c:set var="clsf"
											value="${fn:replace(fn:replace(list.clsf,'c',','),'0','') }학년" />
									</c:otherwise>
								</c:choose>
							</c:otherwise>
						</c:choose>
						<c:if test="${list.clsf ne null && list.clsf ne ''}">
							${clsf }
							</c:if>
						<c:if test="${list.dept ne null && list.dept ne ''}">
							<c:choose>
								<c:when test="${fn:indexOf(list.dept ,'반') == -1}">
									<c:out value="${list.dept  }" />반
							 	</c:when>
								<c:otherwise>
									<c:out value="${list.dept  }" />
								</c:otherwise>
							</c:choose>
						</c:if>
	                 </td>
					<td class="ac"  scope="col">
						<c:out value="${list.etrmtPlace}"/>
					</td>
					<td class="ac"><fmt:formatDate value="${list.regDate }" pattern="yyyy.MM.dd"/></td>
					<td class="ac"  scope="col">
						<c:if test="${list.confmAt eq 'Y' }">승인 </c:if>
						<c:if test="${list.confmAt eq 'N' }">미승인 </c:if>
					</td>
					<td class="ac" scope="col">
						<c:if test="${list.reportFileId eq null}">미제출</c:if>
						<c:if test="${list.reportFileId ne null}">제출</c:if>
					</td>
					<td class="ac" scope="col">
						<button type="button" data-id="${list.nmprSn }" class="btn btn_green selectEtrmt">조회</button>
						<c:if test="${list.reportFileId ne null }">
							<a class="btn  btn_sky" style="color:white;"href="/apple/er/etrmt/downloadReportFile.do?fileKey=${list.reportFileId }">보고서 다운로드</a>
						</c:if>
						<c:if test="${list.confmAt eq 'N'}">
		       				<button class="btn btn_blue updateConfm"  data-id="${list.nmprSn }"  data-ty="Y" type="button">승인</button>
	       				</c:if>
	       				<c:if test="${list.confmAt eq 'Y'}">
		       				<button class="btn btn_yellow updateConfm " data-id="${list.nmprSn }" data-ty="N" type="button">승인취소</button>
	       				</c:if>
		       				<button class="btn  btn_red delete"  data-id="${list.nmprSn }" type="button" >삭제</button>
					</td>
					<c:set var="currIdx" value="${currIdx-1}" />
				</tr>		
			</c:forEach>
		</tbody>
	</table>
</form>
<c:out value="${etrmtListPaging.pageTag}" escapeXml="false"/>

<div id="insertDiv" class="Pstyle" style="display: none; width: 60%; height: 60%;">
	<div id="insertDivCnt"></div>
</div>
