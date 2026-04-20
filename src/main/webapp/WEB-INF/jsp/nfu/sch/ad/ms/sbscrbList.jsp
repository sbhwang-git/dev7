<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta http-equiv="X-UA-Compatible" content="IE=edge, chrome=1" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--    <link href="/css/sch/web/${ctx }/common.css" rel="stylesheet">--%>
<%--         <link href="/css/sch/web/${ctx }/main.css" rel="stylesheet"> --%>
<%--         <link href="/css/sch/web/${ctx }/layout.css" rel="stylesheet"> --%>
<%--         <link href="/css/sch/web/${ctx }/main_widget.css" rel="stylesheet"> --%>
        <link href="/css/sch/web/common/main.css" rel="stylesheet">
          <link href="/css/sch/co/cv/ntt.css" rel="stylesheet">
          <script src="/js/sch/web/common/common.js"></script>
        <script src="/js/sch/jquery.min.js"></script>
        <script src="/js/sch/jquery-ui.min.js"></script>
        <script src="/js/sch/select2.js"></script> 
        <script src="/js/sch/jquery.form.min.js"></script> 
        <script src="/js/sch/jquery.bpopup.min.js"></script>
        <script src="/js/sch/jquery.easing.1.3.js"></script>
        <script src="/js/sch/admin.js"></script>
        <script src="/js/sch/common.js"></script> 
        <script src="/js/sch/calendar.js"></script>
<script>

$(document).ready(function(){
	$('#pageTitle').text("담임교사인증");
	
});
</script>
<style>
.list{padding:15px 15px 15px 15px;}
.info{padding-left: 30px;  font-size: 14px;  line-height: 1.6;  font-family: "NotoR";   color: #111;}
</style>
<div class="list">
<h4 class="tit1">가입신청 목록</h4>
<c:if test="${sessionScope[clas].clasYear eq null}">
<form id="listForm" name="listForm" method="post" target="_self"  action="/${ctx}/ms/sbscrb/selectSbscrbInfoList.do">
</c:if>
<c:if test="${sessionScope[clas].clasYear ne null}">
<form id="listForm" name="listForm" method="post" target="_self"  action="/${ctx}/ms/sbscrb/list.do">
</c:if>

<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />        
<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
<input type="hidden" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />

<c:if test="${cMap eq null }">
<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
</c:if>
<c:if test="${cMap ne null }">
<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="${cMap.clasHmpgId}" />
</c:if>
	<div class="board_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${pagingMap.totalCoComma}"/></strong>건</span>
				
				<span><strong><c:out value="${pagingMap.currPage}"/>/<c:out value="${pagingMap.totalPage}"/></strong>페이지</span>
			</p>
			<fieldset class="board-srch">
				
				<div class="sele">

					<div class="search_input">
						<select name="pageList" id="pageList" title="목록 수를 선택해주세요" style="width: 80px;">
							<option value="10" title="10건" <c:if test="${pageList eq '10'}">selected="selected"</c:if>>10건</option>
							<option value="20" title="20건" <c:if test="${pageList eq '20'}">selected="selected"</c:if>>20건</option>
							<option value="30" title="30건" <c:if test="${pageList eq '30'}">selected="selected"</c:if>>30건</option>
							<option value="40" title="40건" <c:if test="${pageList eq '40'}">selected="selected"</c:if>>40건</option>
							<option value="50" title="50건" <c:if test="${pageList eq '50'}">selected="selected"</c:if>>50건</option>
						</select>&nbsp;&nbsp;

	 					<%-- <select id="srchSeCode" name="srchSeCode" title="민원목록을 조회할 유형를 선택해주세요." style="width: 100px;">
							<option value="">유형</option>
							<option value="1" <c:if test="${srchSeCode eq '1'}">selected</c:if>>비밀번호</option>
							<option value="2" <c:if test="${srchSeCode eq '2'}">selected</c:if>>이름</option>
							<option value="3" <c:if test="${srchSeCode eq '3'}">selected</c:if>>생년월일</option>
							<option value="4" <c:if test="${srchSeCode eq '4'}">selected</c:if>>본인인증</option>
							<option value="5" <c:if test="${srchSeCode eq '5'}">selected</c:if>>기관계정</option>
							<option value="6" <c:if test="${srchSeCode eq '6'}">selected</c:if>>개선요청</option>
	 					</select>
	 					&nbsp; --%>
						<input name="srchText" id="srchText" title="이름을 입력하세요." class="txt" value="<c:out value="${srchText}"/>" placeholder="이름 입력" type="text">
						<button type="submit" title="검색" class="btnSearch">검색</button>
					</div>
				</div>
			</fieldset>
		</section>
	</div>
	


	<div class="board-text">
		<table>
			<colgroup>
				<col style="width: 5%;" class="BD_tm_none">
				<col style="width: 10%;">
				<col style="width: 10%;">
				<col style="width: 10%;">
				<col style="width: 10%;">
				<col style="width: 10%;">
				<col style="width: 10%;">
				<col style="width: 7%;">
				<%-- <col style="width: 7%;"> --%>
				<col style="width: 7%;">
				<col style="width: *;" class="BD_tm_none">
			</colgroup>
			<thead>
				<tr>
					<th scope="col" class="BD_tm_none">번호</th>
					<th scope="col">학교명</th>
					<th scope="col">학년/반</th>
					<th scope="col">아이디</th>
					<th scope="col">이름</th>
					<th scope="col">생년월일(음력/양력)</th>
					<th scope="col">핸드폰/이메일</th>
					<th scope="col">신청일</th>
					<!-- <th scope="col">완료일</th> -->
					<th scope="col">기능</th>
					<th scope="col" class="BD_tm_none">결과</th>
				</tr>
			</thead>
			<tbody>
				<c:set var="currIdx" value="${pagingMap.maxIdx}" />
				<c:forEach items="${pagingMap.list}" var="mber" varStatus="status">
					<tr  data-id="<c:out value="${mber.reqstSn}" />">
						<td scope="col" class="BD_tm_none"><c:out value="${currIdx}"/></td>
						<td scope="col" >(<c:out value="${mber.schulAreaNm}" />)<c:out value="${mber.schulNm}"/></td>
						<td scope="col" ><c:out value="${mber.clasNm}"/></td>
						<td scope="col" ><c:out value="${mber.mberId}"/></td>
						<td scope="col" ><c:out value="${mber.mberNm}"/></td>
						<td scope="col" ><c:out value="${mber.birthday}"/>(<c:out value="${mber.birthdayCalendar}" />)</td>
						<td scope="col" >
							<c:if test="${not empty mber.email}">
							<c:out value="${mber.email}" />
							</c:if>
							<c:if test="${not empty mber.mbtlnum}">
							<c:out value="${mber.mbtlnum}" />
							</c:if>
						</td>
						<td scope="col" ><c:out value="${mber.writngDe}"/></td>
						<%-- <td scope="col" ><c:out value="${mber.confmDe}"/></td> --%>
						<td scope="col" >
						  	<c:if test="${ '1 ' ne mber.confmAt }"> 
							<button type="button" id="btn_apply" name="btn_apply" class="btn_S btn_blue " onclick="javascript:fn_apply(this)">승인</button>
							<button type="button"  class="btn_S btn_red" onclick="javascript:fn_delete(this)">거절</button>
							</c:if>
						</td>
						<td scope="col" class="al BD_tm_none">
							<span><c:out value="${mber.confmMessage}" /></span>
						</td>
						<c:set var="currIdx" value="${currIdx - 1}" />
					</tr>
				</c:forEach>
			</tbody>
		</table>
		
	</div>
</form>
</div>
<div class="al" ><h3 class="info">* 신청일 이후 7일 이내 승인하지 않으면 자동거절 처리됩니다.
<br>* 우리 반 <span style="color:blue; font-size:18px;">학생</span>이 맞는지 확인 후 승인해주시기 바랍니다.</h2>
		</div>

<c:out value="${pagingMap.pageTag}" escapeXml="false"/>

<script type="text/javascript">
function fn_apply(object) {
	var $tr = $(object).closest("tr");
	var reqstSn = $tr.attr("data-id");

	var isApply = confirm("해당 학생의 가입신청을 승인하시겠습니까?");
	if (!isApply) return;
	
	$.ajax({
		type: "POST",
		dataType: "text",
		async: true,
		cache: false,
		url: "/${ctx}/ms/sbscrb/apply.do",
		data: 
		{
			"reqstSn" : reqstSn, 
			"clasHmpgId" : $("#clasHmpgId").val()
		},
		success: function(result) {
			
			if(result =="000000"){
				alert("승인 처리되었습니다.");
				$("#listForm").submit();
			}else{
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});
}

function fn_delete(object) {
	var $tr = $(object).closest("tr");
	var reqstSn = $tr.attr("data-id");

	var isApply = confirm("해당 학생의 가입신청을 거절하시겠습니까?");
	if (!isApply) return;
	$.ajax({
		type: "POST",
		dataType: "json",
		url: "/${ctx}/ms/sbscrb/deleteSbscrb.do",
		data: 
		{
			reqstSn : reqstSn,
			sysId : $("#sysId").val()
		},
		success: function(result) {
			if(result.resultAt == "Y"){
				alert("완료되었습니다.");
			$("#listForm").submit();
		}else{
			alert("오류가 발생하였습니다.\n관리자에게 문의해주세요.");
		}
			
		}
	});
}
</script>