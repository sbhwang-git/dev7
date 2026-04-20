<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<style type="text/css">
.select_tb td, th { text-align: center !important; }
.backBtn { text-align: center !important; }
.mber{ width:48%; float:right; height:100%; }
.give{ width:48%; height:100%; float:left; }
.authorList{ width:100%;} 
.ajaxTb{ height:1000px;overflow:auto; }
.srchBtn{ padding-top: 2px; }     
</style>

<script type="text/javascript">
	$(document).ready(function() {
		$('.authorList').hide();
		
		if($("#mberTy").val() == 5){
			addClsfList("clasCode");
			$(".clas").show();
		}else{
			$(".clas").hide();
		}
		
		if("${mbMap.clsf}" != ""){
			addClasList("${mbMap.clsf}");
		}
		
		$("#clsf").change(function () {
			if($(this).val() != ""){
				addClasList($(this).val());
			}
		})
		
		$("#mberTy").change(function () {
			if($(this).val()==5){
				addClsfList("clasCode");
				$(".clas").show();
			}else{
				$("#clsf").val("");
				$("#dept").val("");
				$(".clas").hide();
			}
		})
		
	});
	
	
	
</script>
<div id="mssageDiv" class="Pstyle" style=" width: 40%; height: 50%; background-color: #f7f8fc">
	<div id="mssageDivCnt"></div>
</div>

<div class="mber_box">
	<h4 class="tit1">
		<strong><c:out value="${mbMap.sysNm }" /></strong> &nbsp;&nbsp;회원 목록
	</h4>
	<div class="top_box">
		<form id="mberListForm" name="mberListForm" method="post" target="_self">
			<input type="hidden" name="sysId" id="sysId" value="<c:out value="${mbMap.sysId }"/>" />
			<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${mbMap.sysNm }"/>" />
			<input type="hidden" name="mberId" id="mberId" value="" />
			<input type="hidden" name="insttCode" id="insttCode" value="" />
			<input type="hidden" name="mberNm" id="mberNm" value="" />
			<section class="boardTop">
				<p class="board-total">
					<span>전체<strong><c:out value="${sbscrbMberListPaging.totalCo }" /></strong>명</span> &nbsp;&nbsp;
					<select name="pageIndex" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
						<option value="10" title="10건"
							<c:if test="${mbMap.pageIndex eq '10'}">selected</c:if>>10건</option>
						<option value="20" title="20건"
							<c:if test="${mbMap.pageIndex eq '20'}">selected</c:if>>20건</option>
						<option value="30" title="30건"
							<c:if test="${mbMap.pageIndex eq '30'}">selected</c:if>>30건</option>
						<option value="40" title="40건"
							<c:if test="${mbMap.pageIndex eq '40'}">selected</c:if>>40건</option>
						<option value="50" title="50건"
							<c:if test="${mbMap.pageIndex eq '50'}">selected</c:if>>50건</option>
					</select> &nbsp;
					<span>
						<strong>
							<c:out value="${sbscrbMberListPaging.currPage}" />/<c:out	value="${sbscrbMberListPaging.totalPage}" />
						</strong>
						페이지
					</span>
<%-- 					<input name="inpSrchwrd" id="inpSrchwrd" title="검색단어" class="input_200" type="text" value="<c:out value="${mbMap.inpSrchwrd }"/>" placeholder="기관명, 이름, 아이디 입력"> --%>
<%--  					<button type="button" id="btnSrch" title="검색" class="btnSearch">검색</button> --%>
				</p>
				<fieldset class="board-srch">
					<div class="sele">
						<span><button id="btnMberList" class="btn_M btn_dark" type="button">회원 목록</button></span>

					</div>
				</fieldset>
				<!-- //게시판 검색 -->
			</section>
		</form>
	</div>
	<form id="mberListViewForm" name="mberListViewForm" method="post" target="_self">
		<input type="hidden" name="msgMber" id="msgMber" value="" />
		<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>" /> <input type="hidden" name="sysNm" value="<c:out value="${mbMap.sysNm }"/>" />
		<!-- 셀렉트table -->
		<table class="select_tb mberList">
			<thead>
				<tr>
					<th>번호</th>
					<th>학교명</th>
					<th>학년/반</th>
					<th>아이디</th>
					<th>이름</th>
					<th>생년월일(음력/양력)</th>
					<th>이메일</th>
					<th>핸드폰</th>
					<th>신청일</th>
				</tr>
			</thead>
			<tbody id="mberListBody">
				<c:set var="currIdx" value="${sbscrbMberListPaging.maxIdx }" />
				<c:forEach varStatus="status" var="sbscrbMberList" items="${sbscrbMberListPaging.list}">
					<tr>
						<td><c:out value="${status.count}" /></td>
						<td>(<c:out value="${sbscrbMberList.schulAreaNm}" />)<c:out value="${sbscrbMberList.schulNm}"/></td>
						<td>
							<c:choose>
								<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, 'c')}">
									<c:choose>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '08')}">
											<c:set var="gradeCode" value="${sbscrbMberList.clasGroupClass} - ${fn:replace(fn:replace(sbscrbMberList.clasGradeCode,'c08',''),'c',',')}"/>
										</c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '202')}">
											<c:set var="gradeCode" value="초등학교 - ${fn:replace(sbscrbMberList.clasGradeCode,'202c','')}"/>
										</c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '203')}">
											<c:set var="gradeCode" value="중학교 - ${fn:replace(sbscrbMberList.clasGradeCode,'203c','')}"/>
										</c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '204')}">
										<c:set var="gradeCode" value="고등학교 - ${fn:replace(sbscrbMberList.clasGradeCode,'204c','')}"/>
										</c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '205')}">
											<c:set var="gradeCode" value="전공과 -${sbscrbMberList.clasGroupClass} ${fn:replace(sbscrbMberList.clasGradeCode,'205c','')}"/>
										</c:when>
										<c:otherwise>
											<c:set var="gradeCode" value="${fn:replace(sbscrbMberList.clasGradeCode,'c',',')}"/>
										</c:otherwise>
									</c:choose>
									<c:forEach items="${gradeCode }" var="grade" varStatus="status">
										<c:choose>
											<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
											<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
											<c:otherwise>
<%-- 													<c:out value="${grade}"/>&nbsp;학년<br> --%>
											<c:set var ="grade" value="${fn:replace(grade,'c',',')}"/>
											<c:out value="${fn:replace(grade,'0','')}"/>&nbsp;학년1<br>
											</c:otherwise>
										</c:choose>
									</c:forEach>
								</c:when>
								<c:otherwise>
									<c:choose>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '00')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "00", "유치원")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '101')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "101", "유치원 - 1세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '102')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "102", "유치원 - 2세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '103')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "103", "유치원 - 3세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '104')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "104", "유치원 - 4세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '105')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "105", "유치원 - 5세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '106')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "106", "유치원 - 6세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '107')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "107", "유치원 - 7세")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '07')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "07", "특수학급")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '201')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "201", "유치원")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '202')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "202", "초등학교")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '203')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "203", "중학교")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '204')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "204", "고등학교")}' /></c:when>
										<c:when test="${fn:contains(sbscrbMberList.clasGradeCode, '205')}"><c:out value='${fn:replace(sbscrbMberList.clasGradeCode, "205", "전공과")}' /></c:when>
										<c:otherwise>
										<c:out value="${fn:replace(sbscrbMberList.clasGradeCode,'0','')}"/>&nbsp;학년
										</c:otherwise>
									</c:choose>
								</c:otherwise>
							</c:choose>
							/
							<c:choose>
								<c:when test="${fn:substring(sbscrbMberList.clasNm,fn:length(sbscrbMberList.clasNm)-1,fn:length(sbscrbMberList.clasNm)) ne '반'}">
									<c:out value="${sbscrbMberList.clasNm }"/>&nbsp;반
								</c:when>
								<c:otherwise>
									<c:out value="${sbscrbMberList.clasNm }"/>
								</c:otherwise>
							</c:choose>
						</td>
						<td><c:out value="${sbscrbMberList.mberId}" /></td>
						<td><c:out value="${sbscrbMberList.mberNm}" /></td>
						<td><c:out value="${sbscrbMberList.birthday}"/>
						(
							<c:choose>
								<c:when test="${sbscrbMberList.birthdayCalendar eq 'S'}">
									양력
								</c:when>
								<c:when test="${sbscrbMberList.birthdayCalendar eq 'L'}">
									음력
								</c:when>
							</c:choose>
						)
						</td>
						<td>
							<c:if test="${not empty sbscrbMberList.email}">
								<c:out value="${sbscrbMberList.email}" />
							</c:if>
						</td>
						<td>
							<c:if test="${not empty sbscrbMberList.mbtlnum}">
								<c:out value="${sbscrbMberList.mbtlnum}" />
							</c:if>
						</td>
						<td><c:out value="${sbscrbMberList.writngDe}"/></td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</tbody>
		</table>
	</form>
	<!-- 페이징 -->
	<c:out value="${sbscrbMberListPaging.pageTag }" escapeXml="false" />
	<!-- //페이징 -->

</div>



<!-- //셀렉트table -->
<script type="text/javascript">


	// 검색 (엔터)
	$(document).on('keydown', '#inpSrchwrd', function(key) {
		if (key.keyCode == 13) {
			event.preventDefault();
			searchMberList();
		}
	});

	// 검색
	$(document).on('click', '#btnSrch', function() {

		//목록수 설정
		var index_val = $("#srchPaging option:selected").val();
		$("#pageIndex").val(index_val);
		searchMberList();

	});

	// 검색 function
	function searchMberList() {
		$('#mberListForm').attr('action', '/apple/mm/mber/selectSbscrbMberList.do').submit();
	}


	//회원 목록 이동
	$(document).on('click', '#btnMberList', function() {
		$('#mberListForm').attr('action', '/apple/mm/mber/selectMberList.do').submit();
	});
</script>