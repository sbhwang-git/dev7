<%@page import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clasTbody{text-align:center;}
.clasNm{text-align:center;}
.insertClasDiv{margin-top:30px;}
.clasGroupClassStyle{margin: 10px 0px 0px 43px;float: left;}
/* 콘텐츠 레이어 */
.cmPstyle {
	opacity:0;
	display:none;
	position:relative;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
	width: 80%; 
	height: 80%; 
	overflow-y: scroll
}


/* 콘텐츠 레이어 */
.tcherPstyle {
	opacity:0;
	display:none;
	position:relative;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
	width: 80%; 
	height: 80%; 
	overflow-y: scroll
}
</style>
<%
	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");

	//시스템 총관리자 권한	
	if(CommonAuth.hasSuperAuth(userInfo)){
		request.setAttribute("superAuth","Y");
	}else{
		request.setAttribute("superAuth","N");
	}

%>
<!-- 오른쪽 -->
	<form method="post" name="srchForm" id="srchForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>" />
	<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>" />
	<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
	
	<!-- 콘텐츠 -->
	<h4 class="tit1">
		<strong><c:out value="${caMap.sysNm }" /></strong>
		&nbsp; 학급 목록
	</h4>
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong>&nbsp;<c:out value="${clasListPaging.totalCo }"/></strong>건 </span>
				<span><strong><c:out value="${clasListPaging.currPage}"/>/<c:out value="${clasListPaging.totalPage}"/></strong>페이지</span>
				&nbsp;
				 <select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수">
					<option value=10 title="10건" <c:if test="${caMap.pageIndex eq '10'}">selected</c:if> >10건</option>
					<option value=20 title="20건" <c:if test="${caMap.pageIndex eq '20'}">selected</c:if> >20건</option>
					<option value=30 title="30건" <c:if test="${caMap.pageIndex eq '30'}">selected</c:if> >30건</option>
					<option value=40 title="40건" <c:if test="${caMap.pageIndex eq '40'}">selected</c:if> >40건</option>
					<option value=50 title="50건" <c:if test="${caMap.pageIndex eq '50'}">selected</c:if> >50건</option>
				</select>
				&nbsp;학년&nbsp;
				 <select id="srchGradeCode" name="srchGradeCode" class="srchGradeCode" title="학년을선택해주세요" style="width: 100px;">					
					<option value="" title="전체">전체</option>
					<c:forEach var="grade" items="${gradeList }" varStatus="status">
					 <c:if test="${grade.cmmnDetailCode ne '99' }">
					  <option value="<c:out value="${grade.cmmnDetailCode }"/>" title="<c:out value="${grade.cmmnDetailCodeNm }"/>" <c:if test="${grade.cmmnDetailCode eq caMap.srchGradeCode }">selected</c:if>><c:out value="${grade.cmmnDetailCodeNm }" /></option>
					</c:if>
					</c:forEach>
				</select>
				&nbsp;연도&nbsp;
                                    <select name="srchClasYear" id="srchClasYear" class="srchClasYear common_width_px_70" title="운영년도" >
                                        <c:forEach var="yearList" items="${yearList }" varStatus="status">
                                        <option value="<c:out value="${yearList.year }"/>" title="<c:out value="${yearList.year }"/>" 
                                        	<c:if test="${yearList.year eq caMap.srchClasYear }">selected</c:if> ><c:out value="${yearList.year }"/></option>
                                        </c:forEach>
                                    </select>
			</p>
			<fieldset class="board-srch" style="float:left">
				<div class="sele">
					<div class="search_input">
						<input name="srchClas" id="srchClas" title="학급 입력" class="input_200 txt" type="text" value="<c:out value="${caMap.srchClas }"/>" placeholder="학급 입력">
 						<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
					</div>
				</div>
			</fieldset>
			 <fieldset class="board-srch">
			 	<div class="sele">
			 		<c:if test="${!empty appleAt }">
					   <span><button id="btnSysList" class="btn btn_dark" type="button">누리집 목록</button></span>
				 	</c:if>
			 	</div>
			 </fieldset>
		</section>
	</div>
	</form>
	
	<form method="post" name="clasListForm" id="clasListForm" method="post">
	<input type="hidden" id="clasSn" name="clasSn" value="" />
	<input type="hidden" id="srchClasYear" name="srchClasYear" value="${caMap.srchClasYear }" />
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${caMap.sysId }"/>" />
	
	<b>※ 당해년도 유효 학급에만 담임정보 등록하면 됨<br>
	※ 담임으로 등록된 사용자는 통합로그인 "담임교사 인증"으로 회원 가입한 학생 승인 가능 (승인메뉴: 담임교사의 마이페이지)</b>
	<table class="select_tb clasTb" id="clasTb">
		<colgroup>
				<col style="width: 30%;">
				<col style="width: 30%;">
				<%-- <col style="width: 20%;"> --%>
				<%-- <col style="width: 20%;"> --%>
				<col style="width: *;">
		</colgroup>
		<thead>
			<tr>
				<th class="ac">학급</th>
				<%-- <th class="ac" colspan="2">담임교사&nbsp;(&nbsp;이름&nbsp;/&nbsp;아이디&nbsp;)</th> --%>
				<%--<th class="ac"> --%>
				<th class="ac"></th>
			</tr>
		</thead>
		<tbody class="clasTbody" id="clasTbody">
			<c:set var="currIdx" value="${clasListPaging.maxIdx }" />
			<c:forEach var="clas" items="${clasListPaging.list }" varStatus="status">				
			 	<input type="hidden" id ="oriClasNm_<c:out value="${clas.clasCode }"/>" value="<c:out value="${clas.clasNm }"/>" />
			 	<input type="hidden" id ="clasGradeCode<c:out value="${clas.clasCode }"/>" value="<c:out value="${clas.clasGradeCode }"/>" />
			 	
				<tr>
					<td class="ac">
					<c:choose>
						<c:when test="${fn:contains(clas.clasGradeCode, 'c')}">
							<c:set var="gradeCode1" value="${clas.clasGradeCode}"/>
							<c:if test="${fn:contains(clas.clasGradeCode, '08')}">
								<c:set var="gradeCode1" value="${fn:replace(clas.clasGradeCode, 'c08','')}"/>
							</c:if>
							
							<c:if test="${fn:contains(clas.clasGradeCode, '202')}">
								<c:set var="gradeCode1" value="초등학교 - ${fn:replace(clas.clasGradeCode,'202c','')}"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '203')}">
								<c:set var="gradeCode1" value="중학교 - ${fn:replace(clas.clasGradeCode,'203c','')}"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '204')}">
								<c:set var="gradeCode1" value="고등학교 - ${fn:replace(clas.clasGradeCode,'204c','')}"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '205')}">
									<c:set var="gradeCode1" value="전공과 -${clas.clasGroupClass} ${fn:replace(clas.clasGradeCode,'205c','')}"/>
							</c:if>
							
<%-- 							<c:set var="gradeCode" value="${fn:split(gradeCode1, 'c')}"/> --%>
							<c:forEach items="${gradeCode1 }" var="grade" varStatus="status">
							<c:set var ="grade" value="${fn:replace(grade,'c',',')}"/>
								<c:choose>
									<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /></c:when>
									<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '08')}">${clas.clasGroupClass } - <c:out value='${fn:replace(fn:replace(grade,"08",""),"0","")}' />&nbsp;학년</c:when>
									<c:otherwise>
									<c:out value="${fn:replace(grade,'0','') }"/>&nbsp;학년
									</c:otherwise>
								</c:choose>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<c:choose>
								<c:when test="${fn:contains(clas.clasGradeCode, '00')}"><c:out value='${fn:replace(clas.clasGradeCode, "00", "유치원")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '101')}"><c:out value='${fn:replace(clas.clasGradeCode, "101", "유치원 - 1세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '102')}"><c:out value='${fn:replace(clas.clasGradeCode, "102", "유치원 - 2세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '103')}"><c:out value='${fn:replace(clas.clasGradeCode, "103", "유치원 - 3세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '104')}"><c:out value='${fn:replace(clas.clasGradeCode, "104", "유치원 - 4세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '105')}"><c:out value='${fn:replace(clas.clasGradeCode, "105", "유치원 - 5세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '106')}"><c:out value='${fn:replace(clas.clasGradeCode, "106", "유치원 - 6세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '107')}"><c:out value='${fn:replace(clas.clasGradeCode, "107", "유치원 - 7세")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '07')}"><c:out value='${fn:replace(clas.clasGradeCode, "07", "특수학급")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '201')}"><c:out value='${fn:replace(clas.clasGradeCode, "201", "유치원")}' /></c:when>
<%-- 								<c:when test="${fn:contains(clas.clasGradeCode, '202')}"><c:out value='${fn:replace(clas.clasGradeCode, "202", "초등학교")}' /></c:when> --%>
<%-- 								<c:when test="${fn:contains(clas.clasGradeCode, '203')}"><c:out value='${fn:replace(clas.clasGradeCode, "203", "중학교")}' /></c:when> --%>
<%-- 								<c:when test="${fn:contains(clas.clasGradeCode, '204')}"><c:out value='${fn:replace(clas.clasGradeCode, "204", "고등학교")}' /></c:when> --%>
<%-- 								<c:when test="${fn:contains(clas.clasGradeCode, '205')}"><c:out value='${fn:replace(clas.clasGradeCode, "205", "전공과")}' /></c:when> --%>
								<c:otherwise>
	 							<c:out value="${fn:replace(clas.clasGradeCode,'0','') }"/>&nbsp;학년
								</c:otherwise>
							</c:choose>
						</c:otherwise>
					</c:choose>
					<c:choose>
									 	<c:when test="${fn:indexOf(clas.clasNm,'반') == -1}">
									 		 <c:out  value="${clas.clasNm }반" />
									 	</c:when>
									 	<c:otherwise>
											 <c:out  value="${clas.clasNm }" />
									 	</c:otherwise>
									 </c:choose>
					</td>
					<td class="ac">
						 <input type="text" id="clasMberId<c:out value="${clas.clasCode }"/>" class="input_100 clasMngr" data-id="" <c:if test="${clas.clasTcher ne null }">value="<c:out value="${clas.mberNm }"/>(<c:out value="${clas.clasTcher }"/>)"</c:if> readOnly/>
								  	 &nbsp;
								  	 <a href="javascript:" id="srchChMngrBtn" class="btn btn_blue srchChMngrBtn" data-id="<c:out value="${clas.clasCode }"/>" data="${clas.clasGradeCode }" data-nm="${clas.clasNm }">등록</a>
<%-- 								  	 <a href="javascript:" id="updtChMngrBtn" class="btn btn_blue updtChMngrBtn" data-nm="${clas.clasNm }" data-id="<c:out value="${clas.clasCode }"/>" >저장</a> --%>
								  	 <input type="hidden" id="oriClasMngr<c:out value="${clas.clasCode }"/>" value="<c:out value="${clas.clasTcher }"/>"/>
					</td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
</form>

<!-- 페이징 -->
<c:out value="${clasListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<br/><br/>

<!-- //학급 추가 하기 -->
<br/><br/><br/><br/><br/>
<div id="selectInfoDiv" class="cmPstyle">
	<div id="selectInfoDivCnt"></div>
</div>
<script>


//담임교사 선택
$(".srchChMngrBtn").click(function(){
	
	$.ajax({
		
		   type : "post",
			url : "/apple/cl/clas/selectClMberList.do",
	       data : { 
				sysId : $("#sysId").val(),
				clasHmpgId : $(this).attr("data-id"),
				choiceAction : "selectClasTcherList",
				clasGradeCode : $(this).attr("data"),
				clasNm : $(this).attr("data-nm")
			},
		success : function(data) {

				$('#selectInfoDivCnt').html(data);
				
				$('#selectInfoDiv').bPopup({
					modalClose : false,
					opacity : 0.6,
					position:[230, 60]
				});
				
			},
		 error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
			
		});	
	
});

//담임교사 저장
$(".updtChMngrBtn").click(function(){
	
	var clasHmpgId = $(this).attr("data-id");
	var clasNm = $(this).attr("data-nm");
	var clasMberId = $("#clasMberId"+clasHmpgId).attr("data-id");
	var oriClasMngr = $("#oriClasMngr"+clasHmpgId).val();
	var clasYear = $("#srchClasYear").val();
	
	if ( oriClasMngr == clasMberId ) {
		 alert("새로운 담임교사를 선택해주세요.");
		 $("#clasMberId"+clasHmpgId).focus();
		 return;
		
	} else if ( clasMberId == "" ) {
		alert("새로운 담임교사를 선택해주세요.");
		$("#clasMberId"+clasHmpgId).focus();
		 return;
		 
	} else { 
		
		if(!confirm("새로운 담임교사를 지정하시겠습니까?"))return;
	
		$.ajax({
			
			   type : "post",
				url : "/apple/cl/clas/insertAutoClasHmpgInfo.do",
		       data : { 
					sysId : $("#sysId").val(),
					clasCode : clasHmpgId,
					clasMberId : clasMberId,
					oriClasMngr : oriClasMngr,
					clasNm :clasNm,
					clasYear : clasYear
				},
			success : function(data) {
				
					var result = JSON.parse(data);
					if ( result == 'Y') {
						 alert("완료되었습니다.");
						 $("#clasListForm").attr("action","/apple/cl/clas/selectClasTcherList.do").submit();
						
					} else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
					}

				},
			 error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}		
				
			});	
		
	}
	
});

	//누리집 목록 이동
	$("#btnSysList").click(function(){
		location.href = "/apple/cl/clas/selectClasSysList.do";
	});
	
	//검색 ( 엔터 )
	$('#srchClas').keypress(function(event){
	    if ( event.which == 13 ) {
			 goSearch();
	         return false;
	    }
	});
	
	//검색
	function goSearch(){
		$("#srchForm").attr("action","/apple/cl/clas/selectClasTcherList.do").submit();	
	};

	
	
	
</script>

