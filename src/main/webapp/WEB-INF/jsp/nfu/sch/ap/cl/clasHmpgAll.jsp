<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clasTbody{text-align:center;}
.clasNm{text-align:center;}
.insertClasDiv{margin-top:30px;}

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

<!-- 오른쪽 -->
	<form method="post" name="srchFcrm" id="srchForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>" />
	<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>" />
	<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
	<input type="hidden" name="srchClas" value="<c:out value="${caMap.srchClas }"/>"/>
	<input type="hidden" name="srchOperAt" value="<c:out value="${caMap.srchOperAt }"/>"/>
	
	<!-- 콘텐츠 -->
	<h4 class="tit1">
		<strong><c:out value="${caMap.sysNm }" /></strong>
		&nbsp;학급누리집 일괄개설
	</h4>
	 <div class="top_box">
		<section class="boardTop">
        	<p class="board-total">
				<span>전체<strong>&nbsp;<c:out value="${clasListPaging.totalCo }"/></strong>건 </span>
				&nbsp;
				<span><strong><c:out value="${clasListPaging.currPage}"/>/<c:out value="${clasListPaging.totalPage}"/></strong>페이지</span>
				&nbsp;&nbsp;
				<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수">
				  <option value=10 title="10건" <c:if test="${sysMap.pageIndex eq '10'}">selected</c:if> >10건</option>
				  <option value=20 title="20건" <c:if test="${sysMap.pageIndex eq '20'}">selected</c:if> >20건</option>
				  <option value=30 title="30건" <c:if test="${sysMap.pageIndex eq '30'}">selected</c:if> >30건</option>
				  <option value=40 title="40건" <c:if test="${sysMap.pageIndex eq '40'}">selected</c:if> >40건</option>
				  <option value=50 title="50건" <c:if test="${empty sysMap.pageIndex || sysMap.pageIndex eq '50'}">selected</c:if> >50건</option>
				</select>
                 &nbsp;년도&nbsp;
                 <select name="srchClasYear" id="srchClasYear" class="srchClasYear" title="운영년도" style="width:70px;">
                   <c:forEach var="yearList" items="${yearList }" varStatus="status">
                       <option value="<c:out value="${yearList.year }"/>" title="<c:out value="${yearList.year }"/>" 
                           	<c:if test="${yearList.year eq caMap.srchClasYear }">selected</c:if> ><c:out value="${yearList.year }"/></option>
                   </c:forEach>
                 </select>
				&nbsp;학년&nbsp;
                <select name="srchClasCode" id="srchClasCode" class="srchClasCode" title="학년을선택해주세요" style="width:100px;">
                  <option value="" title="전체">전체</option>
                  <c:forEach var="grade" items="${gradeList }" varStatus="status">
                     <option value="<c:out value="${grade.cmmnDetailCode }"/>" title="<c:out value="${grade.cmmnDetailCodeNm }"/>" 
                    	<c:if test="${grade.cmmnDetailCode eq caMap.srchClasCode }">selected</c:if> ><c:out value="${grade.cmmnDetailCodeNm }"/></option>
                  </c:forEach>
                </select>&nbsp;&nbsp;
                <input name="srchClas" id="srchClas" title="학급누리집 명 입력" class="input_200" type="text" value="" placeholder="학급누리집 명 입력">
 				<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
 			</p>
				<fieldset class="board-srch">
				<!-- 셀렉트박스 -->
					<div class="sele">
						<a href="javascript:" class="btn btn_blue" id="insertAllBtn">학급누리집 일괄개설</a>
						<span><button id="btnClasHmpgList" class="btn btn_dark" type="button">돌아가기</button></span>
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
				<col style="width: 10%;">
				<col style="width: 20%;">
				<col style="width: 25%;">
				<col style="width: 20%;">
				<col style="width: 25%;">
		</colgroup>
		<thead>
			<tr>
				<th class="ac"><input type="checkbox" id="allChk" name="allChk"></th>
				<th class="ac">학년</th>
				<th class="ac">학급</th>
				<th class="ac">담임교사&nbsp;(&nbsp;이름&nbsp;)</th>
				<th class="ac">담임교사&nbsp;(&nbsp;아이디&nbsp;)</th>
			</tr>
		</thead>
		<tbody class="clasTbody" id="clasTbody">
			<c:set var="currIdx" value="${clasListPaging.maxIdx }" />
			<c:forEach var="clas" items="${clasListPaging.list }" varStatus="status">				
			 	<input type="hidden" id ="oriClasNm<c:out value="${clas.clasCode }"/>" value="<c:out value="${clas.clasNm }"/>" />
			 	<input type="hidden" id ="clasGradeCode<c:out value="${clas.clasCode }"/>" value="<c:out value="${clas.clasGradeCode }"/>" />
				<tr>
					<td class="ac">
                      <input type="checkbox" name="chkClasCode" id="chkClasCode" value="<c:out value="${clas.clasCode}"/>" data-id="<c:out value="${clas.clasNm }"/>" >
                    </td>
					<td class="ac">
						<c:choose>
							<c:when test="${fn:contains(clas.clasGradeCode, 'c')}">
<%-- 								<c:set var="gradeCode" value="${fn:split(clas.clasGradeCode, 'c')}"/> --%>
								
								<c:choose>
									<c:when test="${fn:contains(clas.clasGradeCode, '08')}">
										<c:set var="gradeCode" value="${clas.clasGroupClass} - ${fn:replace(fn:replace(clas.clasGradeCode,'c08',''),'c',',')}"/>
									</c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '202')}">
										<c:set var="gradeCode" value="초등학교 - ${fn:replace(clas.clasGradeCode,'202c','')}"/>
									</c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '203')}">
										<c:set var="gradeCode" value="중학교 - ${fn:replace(clas.clasGradeCode,'203c','')}"/>
									</c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '204')}">
									<c:set var="gradeCode" value="고등학교 - ${fn:replace(clas.clasGradeCode,'204c','')}"/>
									</c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '205')}">
										<c:set var="gradeCode" value="전공과 -${clas.clasGroupClass} ${fn:replace(clas.clasGradeCode,'205c','')}"/>
									</c:when>
									
									<c:otherwise>
										<c:set var="gradeCode" value="${fn:replace(clas.clasGradeCode,'c',',')}"/>
									</c:otherwise>
								</c:choose>
											
								
								<c:forEach items="${gradeCode }" var="grade" varStatus="status">
								
									<c:choose>
										<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
										<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
										
										<c:otherwise>
										<c:set var ="grade" value="${fn:replace(grade,'c',',')}"/>
										<c:out value="${fn:replace(grade,'0','')}"/>&nbsp;학년
										<c:if test="${!fn:contains(clas.clasGradeCode, '08') }">
										<br>
										</c:if>
										
										</c:otherwise>
									</c:choose>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<c:choose>
									<c:when test="${fn:contains(clas.clasGradeCode, '00')}"><c:out value='${fn:replace(clas.clasGradeCode, "00", "유치원")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '07')}"><c:out value='${fn:replace(clas.clasGradeCode, "07", "특수학급")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '201')}"><c:out value='${fn:replace(clas.clasGradeCode, "201", "유치원")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '202')}"><c:out value='${fn:replace(clas.clasGradeCode, "202", "초등학교")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '203')}"><c:out value='${fn:replace(clas.clasGradeCode, "203", "중학교")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '204')}"><c:out value='${fn:replace(clas.clasGradeCode, "204", "고등학교")}' /></c:when>
									<c:when test="${fn:contains(clas.clasGradeCode, '205')}"><c:out value='${fn:replace(clas.clasGradeCode, "205", "전공과")}' /></c:when>
									<c:otherwise>
										<c:out value="${fn:replace(clas.clasGradeCode,'0','')}"/>&nbsp;학년
									</c:otherwise>
								</c:choose>
							</c:otherwise>
						</c:choose>
					</td>
					<td class="ac">
 						<span><c:out value="${clas.clasNm }"/></span>&nbsp;반
					</td>
					<td class="ac">
						<span><c:out value="${clas.mberNm }"/></span>
					</td>
					<td class="ac">
						<span id="clasTcher<c:out value="${clas.clasCode}"/>" ><c:out value="${clas.clasTcher }"/></span>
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

<script>

	//누리집 목록 이동
	$("#btnClasHmpgList").click(function(){
		$("#srchForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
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
		$("#srchForm").attr("action","/apple/cl/clas/insertAllClasHmpgPage.do").submit();	
	};
	
	$(function(){
		
		// 전체 체크박스 체크 / 해제
		$("#allChk").click(function() {
			var chkSttus = $("#allChk").is(":checked");

			if (chkSttus == true) {
				$("input[name=chkClasCode]:checkbox").each(function() {
					this.checked = true;
				});
				
			} else {
				$("input[name=chkClasCode]:checkbox").each(function() {
					this.checked = false;
				});
			}
		});
		
		//학급누리집 일괄개설
		$("#insertAllBtn").click(function(){
			
			//학급누리집 년도
			var clasYear = $("#srchClasYear").val();	
			//학급코드 선택 체크
			var chkLength = $("input:checkbox[name=chkClasCode]:checked").length
			if ( chkLength == 0 ) {
				 alert("일괄 개설할 학급누리집을 선택해주세요.");
				 return;
				 
			} else {
				
				// 선택 학급코드 모음
				var clasCodeArr = new Array();
				var clasNmArr = new Array();
				var clasGradeCodeArr = new Array();
				//운영중인 학급누리집 아이디만 추출
				$("input[name=chkClasCode]:checked").each( function() {
					clasCodeArr += $(this).val()+ ",";
					clasNmArr += $(this).attr('data-id')+ ",";
					clasGradeCodeArr += $("#clasGradeCode"+$(this).val()).val()+",";
				});
				
				if (!confirm('학급누리집을 일괄 개설하시겠습니까?')) return;
					
					$.ajax({
					    type : "POST",
					datatype : "json",
					    data :  {
					    clasCodeArr : clasCodeArr
					     ,clasNmArr : clasNmArr
					     ,clasGradeCodeArr : clasGradeCodeArr
					      ,clasYear : $("#srchClasYear").val()
					         ,sysId : $("#sysId").val()
					    },
					     url : "/apple/cl/clas/insertAllClasHmpgInfo.do",
					 success : function(result) {
						var resultAt = JSON.parse(result);
						if ( resultAt == "success" ) {
							 alert("완료되었습니다.");
						  	 $("#srchForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
							 		
						} else {
						 	alert("일괄 개설 중 오류가 발생하였습니다.\n관리자에게 문의하세요.");	
						}
						 		
					  },
					   error : function(data) {   
						  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				  });
					
				
			}
		});
		
	});


</script>
