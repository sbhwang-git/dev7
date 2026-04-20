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
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${caMap.sysId }"/>" />
	<table class="select_tb clasTb" id="clasTb">
		<colgroup>
			<c:if test="${insttGrad  eq 'spclschl' }">
				<col style="width: 20%;">
				</c:if>
				<col style="width: 20%;">
				<col style="width: 30%;">
				<%-- <col style="width: 20%;"> --%>
				<%-- <col style="width: 20%;"> --%>
				<col style="width: *;">
		</colgroup>
		
		<thead>
			<tr>
		
			<c:if test="${insttGrad  eq 'spclschl' }">
			<th class="ac">구분</th>
			</c:if>
				<th class="ac">학년</th>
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
				<c:if test="${insttGrad  eq 'spclschl' }">
				<td class="ac">
				<c:choose>
						<c:when test="${fn:contains(clas.clasGradeCode, 'c')}">
							<c:set var="gradeCode1" value="${clas.clasGradeCode}"/>
							<c:if test="${fn:contains(clas.clasGradeCode, '202')}">
								<c:set var="gradeCode1" value="초등학교 "/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '203')}">
								<c:set var="gradeCode1" value="중학교 "/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '204')}">
								<c:set var="gradeCode1" value="고등학교"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '205')}">
									<c:set var="gradeCode1" value="전공과"/>
							</c:if>
									<c:out value="${gradeCode1 }"/>
						</c:when>
						<c:otherwise>
							<c:out value='${fn:replace(clas.clasGradeCode, "201", "유치원")}' />
						</c:otherwise>
					</c:choose>
				</td>
				</c:if>
					<td class="ac">
					<c:choose>
						<c:when test="${fn:contains(clas.clasGradeCode, 'c')}">
							<c:set var="gradeCode1" value="${clas.clasGradeCode}"/>
							<c:if test="${fn:contains(clas.clasGradeCode, '08')}">
								<c:set var="gradeCode1" value="${fn:replace(clas.clasGradeCode, 'c08','')}"/>
							</c:if>
							
							<c:if test="${fn:contains(clas.clasGradeCode, '202')}">
								<c:set var="gradeCode1" value="${fn:replace(clas.clasGradeCode,'202c','')}"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '203')}">
								<c:set var="gradeCode1" value="${fn:replace(clas.clasGradeCode,'203c','')}"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '204')}">
								<c:set var="gradeCode1" value="${fn:replace(clas.clasGradeCode,'204c','')}"/>
							</c:if>
							<c:if test="${fn:contains(clas.clasGradeCode, '205')}">
									<c:set var="gradeCode1" value="${clas.clasGroupClass} ${fn:replace(clas.clasGradeCode,'205c','')}"/>
							</c:if>
							
<%-- 							<c:set var="gradeCode" value="${fn:split(gradeCode1, 'c')}"/> --%>
							<c:forEach items="${gradeCode1 }" var="grade" varStatus="status">
							<c:set var ="grade" value="${fn:replace(grade,'c',',')}"/>
								<c:choose>
									<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
									<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '08')}">${clas.clasGroupClass } - <c:out value='${fn:replace(fn:replace(grade,"08",""),"0","")}' />&nbsp;학년<br></c:when>
									<c:otherwise>
									
									<c:out value="${fn:replace(grade,'0','') }"/>&nbsp;학년<br>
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
								
								<c:when test="${fn:contains(clas.clasGradeCode, '202')}"><c:out value='${fn:replace(clas.clasGradeCode, "202", "초등학교")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '203')}"><c:out value='${fn:replace(clas.clasGradeCode, "203", "중학교")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '204')}"><c:out value='${fn:replace(clas.clasGradeCode, "204", "고등학교")}' /></c:when>
								<c:when test="${fn:contains(clas.clasGradeCode, '205')}"><c:out value='${fn:replace(clas.clasGradeCode, "205", "전공과")}' /></c:when>
								<c:otherwise>
	 							<c:out value="${fn:replace(clas.clasGradeCode,'0','') }"/>&nbsp;학년
								</c:otherwise>
							</c:choose>
						</c:otherwise>
					</c:choose>
					</td>
					<td class="ac">
						<input type='hidden' id='clasNmYn<c:out value="${clas.clasCode }"/>' value='Y' />
						<input type="text" id="clasNm_<c:out value="${clas.clasCode}"/>" name="clasNm" class="clasNm"  data-id='<c:out value="${clas.clasCode}"/>' value="<c:out value="${clas.clasNm }"/>">
						&nbsp;반&nbsp;
						<a href='javascript:' class='btn_M btn_green' id='clasNmChkBtn' data-nm="${clas.clasGradeCode }" data-id='<c:out value="${clas.clasCode}"/>' data-ty='update' >중복검사</a>
					</td>
					<%-- 
					<td class="ac">
						<span id = "clasTcherNm<c:out value="${clas.clasCode}"/>" ><c:out value="${clas.mberNm }"/></span>&nbsp;
					</td>
					
					<td class="ac">
						<input type="text" id="clasTcher<c:out value="${clas.clasCode}"/>" name="clasTcher" class="input_w30 ac" value="<c:out value="${clas.clasTcher }"/>" readOnly>
						&nbsp;
						<a href='javascript:' class='btn_M btn_green' id='srchTcherBtn' data-id='<c:out value="${clas.clasCode }"/>'>선택</a>
					</td>
					--%>
					<td class="ac">
						<a href='javascript:' class='btn btn_yellow' onClick="updateClasInfo('<c:out value="${clas.clasCode }"/>')" id='updateclasBtn'>수정</a>
						<c:if test="${superAuth eq 'Y' }">
							<a href='javascript:' class='btn btn_red' onClick="deleteClasInfo('<c:out value="${clas.clasCode }"/>',this)" id='deleteclasBtn'>삭제</a>
						</c:if>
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

<!-- 학급 추가 하기 -->
<div class="insertClasDiv">
	<form method="post" name="clasInsertForm" id="clasInsertForm" method="post">
		<input type="hidden" name="clasCnt" id="clasCnt" value="" /> 
		<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>" />
		<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>" />
		
		 <h6 class="tit2 mgt20">
			학급 추가
			<div class="addClasBtnDiv mgb5">
				<a href="javascript:" class="btn btn_blue" id="insertclasBtn" onClick="javascript:insertClasInfo()">학급저장</a>
				<a href="javascript:" class="btn btn_sky" id="addClasBtn">등록란 추가</a>
			</div>
		</h6>
		<table class="select_tb addClasTb">
			<colgroup>
				<col style="width: 25%;">
				<c:if test="${insttGrad eq  'spclschl'}">
				<col style="width: 25%;">
				</c:if>
				<col style="width: 25%;">
				<col style="width: *;">
				<%-- <col style="width: 25%;"> --%>
				<%-- <col style="width: 5%;"> --%>
			</colgroup>
			<thead>
				<tr>
				
					<th class="ac">타입</th>
					<c:if test="${ insttGrad eq  'spclschl'}">
					<th class="ac">구분</th>
				</c:if>
					<th  class="ac">학년</th>
					<th class="ac">학급</th>
					<%-- <th class="ac">담임교사 : 이름 ( 아이디 )</th> --%>
					<th class="ac"></th>
				</tr>
			</thead>
			<tbody class="addClasTbody">
			</tbody>
		</table>
	</form>
</div>
<!-- //학급 추가 하기 -->
<br/><br/><br/><br/><br/>
<%--
<!-- 담임교사 리스트 -->
<div id="srchTcherDiv" class="tcherPstyle">
	<div id="srchTcherDivCnt"></div>
</div>
--%>

<script>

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
		$("#srchForm").attr("action","/apple/cl/clas/selectClasList.do").submit();	
	};

	//학급추가
	var clasCnt = 0;
	$(document).on('click', '#addClasBtn', function() {			
		
		clasCnt++;
		var clasTr = $(".addClasTbody tr").length;
		if (clasTr > 13) {
			alert("최대 12개까지 추가 가능합니다.");
			return;
		}
		var insttGrad = "${insttGrad}";
		var addClasList = "";
			addClasList += "<tr data-sn='"+clasCnt+"'>";
			addClasList += " <td class='ac'>";
			addClasList += "  <select name='clasTy/"+clasCnt+"' id='clasTy"+clasCnt+"' data-seq = "+clasCnt+" class='srchClasTy' title='학년타입을 선택해주세요.' style='width:200px;'>";
			//특수학급에 대한 예외처리
			if(insttGrad == "kndrgr"){
				addClasList += "	<option value='kndrgr' title='유치원'>유치원</option>";
			}else if(insttGrad == "spclschl"){
				addClasList += "	<option value='special' title='특수학교'>특수학교</option>";
			}else{
				addClasList += "	<option value='school' title='학교'>학교</option>";
			}
			
			addClasList += "  </select>";
			addClasList += " </td>";
			addClasList += " <td id = 'gradTd"+clasCnt+"' class='ac'>";
			
			if(insttGrad == "kndrgr"){
				addClasList += "  <input type='hidden' class='clasGradeCode' id='clasGradeCode_"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' value='00' title='유치원'/> ";
				addClasList += "  <span>유치원</span>";
				addClasList +="<p class='clasGroupClassStyle common_display_none clasGroupClass"+clasCnt+"'>분교명 : ";	
				addClasList +="<input type='text' id='clasGroupClass"+clasCnt+"' class='clasGroupClass"+clasCnt+"' name='clasGroupClass/"+clasCnt+"' /></p>";
			}else if(insttGrad == "spclschl"){
				addClasList +="<select style='width:100px;' class='clasGradeGroup' id='clasGradeGroup_"+clasCnt+"' name='clasGradeGroup/"+clasCnt+"' title='특수학급'>";
				"<c:forEach var='specialInfo' items='${specialList }' varStatus='status'>";
			 	 var gradeCode = "<c:out value='${specialInfo.cmmnDetailCode }'/>";
				 var gradeCodeNm = "<c:out value='${specialInfo.cmmnDetailCodeNm }'/>";
				 addClasList += "<option value="+gradeCode+" class='clasGradeCode_"+clasCnt+"'>"+gradeCodeNm+"</option>";
				"</c:forEach>";
				addClasList += "</select></td><td class='ac'>"
				addClasList +="<div class='gradeCode"+clasCnt+"'><span class='groupGrad"+clasCnt+"'><input type='hidden' id='clasGradeCode"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' value='' /></span></div></td>";
				
			}else{
				addClasList += "<input type='hidden' id='clasGradeCode_"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' value='' />";
				"<c:forEach var='grade' items='${gradeList }' varStatus='status'>";
			 	 var gradeCode = "<c:out value='${grade.cmmnDetailCode }'/>";
				 var gradeCodeNm = "<c:out value='${grade.cmmnDetailCodeNm }'/>";
				 if ( gradeCode != '99' ) {
					 addClasList +=  "<input type='checkbox' id='clasGradeCode"+clasCnt+"' class='clasGradeCode"+clasCnt+"'data-id='"+clasCnt+"' value="+gradeCode+"  >"+gradeCodeNm+"&nbsp;&nbsp;";	 
				 }
				"</c:forEach>";
				addClasList +="<p class='clasGroupClassStyle common_display_none clasGroupClass"+clasCnt+"'>분교명 : ";	
				addClasList +="<input type='text' id='clasGroupClass"+clasCnt+"' class='clasGroupClass"+clasCnt+"' name='clasGroupClass/"+clasCnt+"' /></p>";
			}
				
			addClasList += " </td>";
			addClasList += " <td class='ac'>";
			addClasList += " <input type='hidden' id='clasNmYn"+clasCnt+"' value='N' />";
			addClasList += "  <input type='text' class='clasNm' id='clasNm_"+clasCnt+"' name='clasNm/"+clasCnt+"' value='' data-id='"+clasCnt+"' title='학급명' placeHolder='예시)1,2'/>&nbsp;반&nbsp;&nbsp;";
			addClasList += "   <a href='javascript:' class='btn_M btn_green' id='clasNmChkBtn' data-id='"+clasCnt+"' data-ty='insert' >중복검사</a>&nbsp;";
			addClasList += " </td>";
			<%--
			addClasList += " <td class='ac'>";
			addClasList += " <span id = 'clasTcherNm"+clasCnt+"'></span>&nbsp;<strong>(</strong>&nbsp;";
			addClasList += "  <input type='text' class='input_w30 ac' id='clasTcher"+clasCnt+"' name='clasTcher/"+clasCnt+"' value='' title='담임교사' readOnly/> ";
			addClasList += "  <strong>)</strong>&nbsp;";
			addClasList += "  <a href='javascript:' class='btn_M btn_green' id='srchTcherBtn' data-id='"+clasCnt+"'>선택</a>&nbsp;";
			addClasList += " </td>";
			--%>
			addClasList += " <td class='ac'>";
			addClasList += " <a href='javascript:' id = 'clasCancelBtn' class='btn_M btn_red'>취소</a>";
			addClasList += " </td>";
			addClasList += "</tr>";
			
			$(".addClasTbody").append(addClasList);

			//학년 타입 선택
			$("#clasTy" + clasCnt).change(function() {
			
			 var clasTy = $("#clasTy" + clasCnt).val();
			 var addGradeList = "";
											
			 if (clasTy == "school") {
				 
				 	addGradeList += "<input type='hidden' id='clasGradeCode_"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' value='' />";
				   "<c:forEach var='grade' items='${gradeList }' varStatus='status'>";
				 	 var gradeCode = "<c:out value='${grade.cmmnDetailCode }'/>";
					 var gradeCodeNm = "<c:out value='${grade.cmmnDetailCodeNm }'/>";
					 if ( gradeCode != '99' ) {
						 addGradeList +=  "<input type='checkbox' id='clasGradeCode"+clasCnt+"' class='clasGradeCode"+clasCnt+"'  value="+gradeCode+"  >"+gradeCodeNm+"&nbsp;&nbsp;";	 
					 }
					"</c:forEach>";
									
				} else if (clasTy == "kndrgr") {
				  
					addGradeList += "  <input type='hidden' class='clasGradeCode' id='clasGradeCode_"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' value='00' title='유치원'/> ";
				    addGradeList += "  <span>유치원</span>";
				    
				    /* addGradeList +="<select style='width:300px;' class='clasGradeCode' id='clasGradeCode_"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' title='유치원'>";
					"<c:forEach var='kndrgrInfo' items='${kndrgrList }' varStatus='status'>";
				 	 var gradeCode = "<c:out value='${kndrgrInfo.cmmnDetailCode }'/>";
					 var gradeCodeNm = "<c:out value='${kndrgrInfo.cmmnDetailCodeNm }'/>";
					 addGradeList += "<option value="+gradeCode+" class='clasGradeCode"+clasCnt+"'>"+gradeCodeNm+"</option>";
					"</c:forEach>";
					addGradeList +="</select>"; */
					
				} else {
					
					addGradeList +="<select style='width:300px;' class='clasGradeCode' id='clasGradeCode_"+clasCnt+"' name='clasGradeCode/"+clasCnt+"' title='특수학급'>";
					"<c:forEach var='specialInfo' items='${specialList }' varStatus='status'>";
				 	 var gradeCode = "<c:out value='${specialInfo.cmmnDetailCode }'/>";
					 var gradeCodeNm = "<c:out value='${specialInfo.cmmnDetailCodeNm }'/>";
					 addGradeList += "<option value="+gradeCode+" class='clasGradeCode"+clasCnt+"'>"+gradeCodeNm+"</option>";
					"</c:forEach>";
					addGradeList +="</select>";
				}
				
			 $("#gradTd" + clasCnt).html(addGradeList);
													
		});
	});

	//학급명 change 체크
	$('.clasNm').change(function() {
		
		var clasCnt = $(this).attr('data-id');
		
		//기존값 체크
		var oriClasNm = $("#oriClasNm_"+clasCnt).val();
		var newClasNm = $("#clasNm_"+clasCnt).val();
		
		if ( oriClasNm == newClasNm ) {
			$('#clasNmYn'+clasCnt).val('Y');
			
		} else {
			$('#clasNmYn'+clasCnt).val('N');	
		}
		
	});
	
	$(document).on('change', '.clasGradeGroup', function() {
		var insttGrad = "${insttGrad}";
		var clasGradeCodeId = $(this).attr("id");
		var dataSn =$(this).parents("tr").attr("data-sn");
		var clasGradeCodeVal = $(this).val();
		var viewList ="";
			$(".groupGrad"+dataSn).remove();
		if (insttGrad == "spclschl" && clasGradeCodeVal != '201'){
			viewList += "<span class='groupGrad"+dataSn+"'><input type='hidden' id='clasGradeCode/"+dataSn+"' name='clasGradeCode/"+dataSn+"' value='' />";
			viewList +=  "&nbsp;&nbsp;<input type='checkbox' id='clasGradeCode"+dataSn+"' class='clasGradeCode"+dataSn+"'data-id='"+dataSn+"' value='01'  >1학년&nbsp;&nbsp;";
			viewList +=  "<input type='checkbox' id='clasGradeCode"+dataSn+"' class='clasGradeCode"+dataSn+"'data-id='"+dataSn+"' value='02'  >2학년&nbsp;&nbsp;";
			viewList +=  "<input type='checkbox' id='clasGradeCode"+dataSn+"' class='clasGradeCode"+dataSn+"'data-id='"+dataSn+"' value='03'  >3학년&nbsp;&nbsp;";
			viewList +=  "<input type='checkbox' id='clasGradeCode"+dataSn+"' class='clasGradeCode"+dataSn+"'data-id='"+dataSn+"' value='04'  >4학년&nbsp;&nbsp;";
			viewList +=  "<input type='checkbox' id='clasGradeCode"+dataSn+"' class='clasGradeCode"+dataSn+"'data-id='"+dataSn+"' value='05'  >5학년&nbsp;&nbsp;";
			viewList +=  "<input type='checkbox' id='clasGradeCode"+dataSn+"' class='clasGradeCode"+dataSn+"'data-id='"+dataSn+"' value='06'  >6학년&nbsp;&nbsp;</span>";
			$(".gradeCode"+dataSn).append(viewList);
		}else {
			viewList += "<input type='hidden' id='clasGradeCode"+dataSn+"' name='clasGradeCode/"+dataSn+"' value='' />";
			$(".gradeCode"+dataSn).append(viewList);
		}

	});
	//반 이름 중복검사 
	$(document).on('click', '#clasNmChkBtn', function() {
		var nmChkTy = $(this).attr("data-ty");
		var clasCnt = $(this).attr("data-id");
		var data = $(this).attr("data-nm");
		var clasNm = $("#clasNm_"+clasCnt).val();
		var oriClasNm = $("#oriClasNm_"+clasCnt).val();
		var clasGradeArr = "";
		var clasGroupClass="";
		// 학급 추가 시
		if ( nmChkTy == 'insert') {
			
			   // 학급 타입
		   	   var clasTy = $("#clasTy"+clasCnt).val();
			   if ( clasTy == 'school' ) {
				   
				   // 학년코드 조합
				   $(".clasGradeCode"+clasCnt+":checked").each(function() {
					   clasGradeArr += $(this).val() + "c";
				   });
				   if ( clasGradeArr == "" ) {
						 alert("학년을 선택해 주세요.");
						 return;
						 
					} else {
						clasGradeArr = clasGradeArr.substring(0, clasGradeArr.lastIndexOf("c"));
						if(clasGradeArr == "08" ){
							alert("학년을 선택해주세요.");
							return;
						}
						if(clasGradeArr.indexOf("08") > -1  && $("#clasGroupClass"+clasCnt).val() == ""){
							alert("분교명을 입력해주세요.");
							$("#clasGroupClass"+clasCnt).focus();
							
							return;
						}
						if(clasGradeArr.indexOf("08") > -1){
							clasGroupClass= $("#clasGroupClass"+clasCnt).val();
						}
						
						$("#clasGradeCode_"+clasCnt).val(clasGradeArr);
					}
			   }else if ( clasTy == 'special' ){
				  var clasCodeCk = 0;
				  var clasCode =$("#clasGradeGroup_"+clasCnt+" option:selected").val();
				  var clasGradeCode="";
				  var clasGroupClass="";
				  clasGradeCode += $("#clasGradeGroup_"+clasCnt+" option:selected").val();
				   $(".clasGradeCode"+clasCnt+":checked").each(function() {
					   clasGradeCode += "c"+$(this).val() ;
					   clasCodeCk++;
					 });
				   
				   if ( clasCodeCk == 0 && clasCode !='201' ) {
						 alert("학년을 선택해 주세요.");
						 return;
						 
					} else {						
						$("[name='clasGradeCode/"+clasCnt+"']").val(clasGradeCode);
					}
				   clasGradeArr=clasGradeCode;
				   clasGroupClass = $(".clasGroupClass"+clasCnt).val();
				  
			   } else {
				   clasGradeArr = $("#clasGradeCode_"+clasCnt).val();
			   }
		} else {
			clasGradeArr = data;
		}
		
		if ( clasNm == "" ) {
			 alert("학급을 입력해 주세요.");
			 $("#clasNm"+clasCnt).focus();
			 return;
		}
		
		if ( oriClasNm == clasNm ) {
			 alert("새로운 학급 명을 입력해 주세요.");
			 $("#clasNm"+clasCnt).focus();
			 return;
		}
		
		
		$.ajax({
			type : "post",
			url : "/apple/cl/clas/selectClasNmChk.do",
			data : { 
				sysId : $("#sysId").val(),
				clasNm : clasNm,
				clasGradeCode : clasGradeArr,
				clasGroupClass:clasGroupClass,
			},
			success : function(data) {
				var result = JSON.parse(data);
				if ( result.resultAt == 'Y' ) {
						if ( result.clasNmCnt  == 0 ) {
								alert("사용가능한 학급명입니다.");
								$("#clasNmYn"+clasCnt).val("Y");
								
						} else {
								alert("이미 존재하는 학급명 입니다.");
								$("#clasNm"+clasCnt).focus();
								$("#clasNm"+clasCnt).val("");
								$("#clasNmYn"+clasCnt).val("N");
						}
				
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
		});
		
	});
	
	//학급 추가 취소 
	$(document).on('click', '#clasCancelBtn', function() {
		$(this).closest("tr").remove();
	});
	
	//분교 선택시
	$(document).on('click', "input[id^='clasGradeCode']", function() {
		var value = $(this).val();
		var clasCnt = $(this).attr("data-id");
		var clasTy = $("#clasTy"+clasCnt).val();
		var valueCheck = false;
		if( clasTy == 'special'){
			valueCheck = true;
		}
		
		$("input[id='clasGradeCode"+clasCnt+"']:checked").each(function(){
			if($(this).val() == "08" ){
				valueCheck = true;
			}
		})
		
		if(valueCheck){
			$(".clasGroupClass"+clasCnt).removeClass("common_display_none");
		}else{
			$(".clasGroupClass"+clasCnt).addClass("common_display_none");
		}
		
	});
	
	
	<%--
	//담임교사 선택 
	$(document).on('click', '#srchTcherBtn', function() {
			
			$.ajax({
				type : "post",
				url : "/apple/cl/clas/selectTcherList.do",
				data : { 
					sysId : $("#sysId").val(),
					clasCnt : $(this).attr("data-id")
				},
				success : function(data) {

					$('#srchTcherDivCnt').html(data);
					
					$('#srchTcherDiv').bPopup({
						modalClose : false,
						opacity : 0.6,
						position:[230, 60],
						positionStyle:'fixed'
					});
					
				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}		
			});	
			
	});
	--%>
	
	//등록
	function insertClasInfo() {

		if ($('.addClasTbody tr').length == 0) {
			alert("학급을 추가해주세요.");
			return;
		}

		//data에 정렬된 순서 별로 저장
		var clasCntData = "";
		$('.addClasTbody tr').each(function(idx) {
			if (idx == 0) {
				clasCntData = $(this).attr('data-sn');
			} else {
				clasCntData += ":" + $(this).attr('data-sn');
			}
		});

		//학급 추가 시, 반 체크
		var clasCntChk = clasCntData.split(':');
		for (var cl = 0; cl < clasCntChk.length; cl++) {
			
			if ($("#clasNm" + clasCntChk[cl]).val() == "") {
				alert("학급명을 입력해주세요");
				$("#clasNm" + clasCntChk[cl]).focus();
				return;
			}
			
			if ($("#clasNmYn" + clasCntChk[cl]).val() == "N") {
				alert("중복검사를 해주세요.");
				$("#clasNm" + clasCntChk[cl]).focus();
				return;
			}
			<%-- 
			if ($("#clasTcher" + clasCntChk[cl]).val() == "") {
				alert("담임교사를 지정해주세요.");
				$("#clasTcher" + clasCntChk[cl]).focus();
				return;
			}
		    --%>
		}
		$("#clasCnt").val(clasCntData);
		
		if (!confirm("저장하시겠습니까?"))return;

		//등록
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#clasInsertForm").serialize(),
			url : "/apple/cl/clas/insertClasInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if ( result.resultAt == 'Y') {
					
					 alert("완료되었습니다.");
					 $("#srchForm").attr("action", "/apple/cl/clas/selectClasList.do").submit();
					
				} else if (result.resultAt == 'CH_ERROR' ) {
					alert("학급누리집 설정 실패.\n관리자에게 문의해주세요");	
					
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의해주세요");	
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의해주세요.");
			}
		});

	}

	//수정
	function updateClasInfo(clasCode, clasYear) {
		
		var clasGradeCode = $("#clasGradeCode" + clasCode).val();
		var clasNm = $("#clasNm" + clasCode).val();

		if (clasNm == "") {
			alert("반 을 입력해주세요.");
			$("#clasNm" + clasCode).focus();
			return;
		}
		
		if ($("#clasNmYn" + clasCode).val() == "N") {
			alert("중복검사를 해주세요.");
			$("#clasNm" + clasCode).focus();
			return;
		}
		
		if (!confirm("수정하시겠습니까?"))return;
		
		$.ajax({
			
			type : "POST",
			datatype : "json",
			data : {
				clasCode : clasCode,
				clasYear : $("#clasYear" + clasCode).val(),
				clasGradeCode : $("#clasGradeCode" + clasCode).val(),
				<%-- clasTcher : $("#clasTcher" + clasCode).val(), --%>
				clasNm : $("#clasNm_" + clasCode).val(),
			    sysId : $("#sysId").val()
			},
			url : "/apple/cl/clas/updateClasInfo.do",
			success : function(result) {
				
				var result = JSON.parse(result);
				if ( result.resultAt == 'Y' ) {
					 alert("완료되었습니다.");
					 $("#srchForm").attr("action", "/apple/cl/clas/selectClasList.do").submit();
					
				}  else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
				
					
			},
			error : function (result) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
				
		});

	};

	//삭제
	function deleteClasInfo(clasCode, el) {
		if (!confirm("삭제하시겠습니까?")) return;
			
		$.ajax({
			type : "POST",
			datatype : "json",
			data : {
				clasCode : clasCode,
				sysId : $("#sysId").val()
			},
			url : "/apple/cl/clas/deleteClasInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if ( result.resultAt == 'Y' ) {
					 alert("완료되었습니다.");
					 $(el).closest('tr').remove();
					 
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});

	};
</script>

