<%@page import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.clasSysIdDrop{width: 165px !important;}
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clasTbody{text-align:center;}
.clasNm{text-align:center;}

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
                <form method="post" name="clasHmpgListForm" id ="clasHmpgListForm" method="post">            
                    <input type="hidden" id="sysId" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>     
                    <input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>     
                    <input type="hidden" id="sysSize" name="sysSize" value="<c:out value="${caMap.sysSize }"/>"/>     
                    <input type="hidden" id="clasHmpgId" name="clasHmpgId" value=""/>     
                    <!-- 콘텐츠 -->               
                    
                       <h4 class="tit1">
							<c:forEach var="sys" items="${manageList }" varStatus="status">
                                <c:if test="${sys.sysId eq caMap.sysId }"><strong><c:out value="${sys.sysNm }"/></strong></c:if>
                        	</c:forEach>         
                    		&nbsp;
							학급누리집 목록
						</h4>

                       <div class="top_box">
                            <section class="boardTop">
                                <p class="board-total">
									<span>전체<strong>&nbsp;<c:out value="${clasHmpgListPaging.totalCo }"/></strong>건 </span>
									&nbsp;
									<span><strong><c:out value="${clasHmpgListPaging.currPage}"/>/<c:out value="${clasHmpgListPaging.totalPage}"/></strong>페이지</span>
									&nbsp;&nbsp;
									<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수">
									   <option value=10 title="10건" <c:if test="${caMap.pageIndex eq '10'}">selected</c:if> >10건</option>
									   <option value=20 title="20건" <c:if test="${caMap.pageIndex eq '20'}">selected</c:if> >20건</option>
									   <option value=30 title="30건" <c:if test="${caMap.pageIndex eq '30'}">selected</c:if> >30건</option>
									   <option value=40 title="40건" <c:if test="${caMap.pageIndex eq '40'}">selected</c:if> >40건</option>
									   <option value=50 title="50건" <c:if test="${empty caMap.pageIndex || caMap.pageIndex eq '50'}">selected</c:if> >50건</option>
									</select>
									&nbsp;운영상태&nbsp;&nbsp;
                                    <select name="srchOperAt" id="srchOperAt" class="srchOperAt common_width_px_80" title="운영여부" >
                                       <option value=""  <c:if test="${empty caMap.srchOperAt }">selected</c:if>  title="전체">전체</option>
                                       <option value="W" <c:if test="${caMap.srchOperAt eq 'W' }">selected</c:if> title="승인대기" >승인대기</option>
                                       <option value="O" <c:if test="${caMap.srchOperAt eq 'O' }">selected</c:if> title="운영" >운영</option>
                                       <option value="S" <c:if test="${caMap.srchOperAt eq 'S' }">selected</c:if> title="정지" >정지</option>
                                    </select>
                                    &nbsp;연도&nbsp;
                                    <select name="srchClasYear" id="srchClasYear" class="srchClasYear common_width_px_70" title="운영년도" >
                                        <c:forEach var="yearList" items="${yearList }" varStatus="status">
                                        <option value="<c:out value="${yearList.year }"/>" title="<c:out value="${yearList.year }"/>" 
                                        	<c:if test="${yearList.year eq caMap.srchClasYear }">selected</c:if> ><c:out value="${yearList.year }"/></option>
                                        </c:forEach>
                                    </select>
									&nbsp;학년&nbsp;
                                    <select name="srchClasCode" id="srchClasCode" class="srchClasCode common_width_px_100" title="학년을선택해주세요" >
                                       <option value="" title="전체">전체</option>
                                        <c:forEach var="grade" items="${gradeList }" varStatus="status">
                                        <option value="<c:out value="${grade.cmmnDetailCode }"/>" title="<c:out value="${grade.cmmnDetailCodeNm }"/>" 
                                        	<c:if test="${grade.cmmnDetailCode eq caMap.srchClasCode }">selected</c:if> ><c:out value="${grade.cmmnDetailCodeNm }"/></option>
                                        </c:forEach>
                                    </select>
                                    &nbsp;&nbsp;
                                    <input name="srchClas" id="srchClas" title="반 명 입력" class="common_width_px_170" type="text" value="" placeholder="학급누리집 명 입력">
 									<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
                                </p>
                                <fieldset class="board-srch">
										<!-- 셀렉트박스 -->
										<div class="sele">
											<a href="javascript:" class="btn btn_yellow" id="clasHmpgBackBtn">백업</a>
																                        <a href="javascript:" class="btn btn_green" id="insertAllBtn">일괄개설</a>
					                        <a href="javascript:" class="btn btn_blue" onClick ="viewClasHmpgPage('insert','')" id="insertPageBtn">개별개설</a>
											<a href="javascript:" class="btn btn_green" id="updateAllOperAt">일괄운영정지</a>
										  	<a href="javascript:" class="btn btn_red" id="deleteAllClasHmpg">일괄삭제</a>
					                        <!-- <a href="javascript:" class="btn btn_yellow" id="updtClasYearBtn">학급누리집 갱신</a> -->

					                        
					                        <c:if test="${!empty appleAt }">
												<span><button id="btnSysList" class="btn btn_dark" type="button">누리집 목록</button></span>
											</c:if>
										</div>
								</fieldset>
                            </section>
                        </div>
                        
                        <table class="select_tb" id = "clasTb">
                        	<colgroup>
                        			<col style="width:5%;">
	                            <col style="width:5%;">
	                            <col style="width:12%;">
	                            <col style="width:10%;">
	                            <col style="width:10%;">
	                            <col style="width:20%;">
	                            <col style="width:5%;">
	                            <col style="width:20%;">
                            </colgroup>
                            <thead>
                                <tr>
                                  <th class="ac"><input type="checkbox" id="allChk" name="allChk"></th>
                                  <th class="ac">연도</th>
                                  <th class="ac">학년</th>
                                  <th class="ac">반</th>
                                  <th class="ac">바로가기</th>
                                  <th class="ac">학급관리자(담임교사)</th>
                                  <th class="ac" >운영상태</th>
                                  <th class="ac">학급누리집</th>
                               </tr>
                             </thead>
                            <tbody class ="clasTbody" id="clasTbody" >
                            <c:set var="currIdx" value="${clasHmpgListPaging.maxIdx }" />
                            <c:forEach var="clas" items="${clasHmpgListPaging.list }" varStatus="status">
                            	<tr>
                            	  <td class="ac">
                            	  	<input type="checkbox" name="chkClasHmpg" id="chkClasHmpg"
                            	  			 value="<c:out value="${clas.clasHmpgId}"/>" data-id="<c:out value="${clas.clasOperAt }"/>">
                           	  	  </td>
                            	  <td class="ac"><c:out value="${clas.clasYear }"/></td>
                            	  <td class="ac">
									<c:choose>
										<c:when test="${fn:contains(clas.clasGradeCode, 'c')}">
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
<%-- 													<c:out value="${grade}"/>&nbsp;학년<br> --%>
													<c:set var ="grade" value="${fn:replace(grade,'c',',')}"/>
													<c:out value="${fn:replace(grade,'0','')}"/>&nbsp;학년<br>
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
					 							<c:out value="${fn:replace(clas.clasGradeCode,'0','')}"/>&nbsp;학년
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>
									
                            	  </td>
								  <td class="ac">
								  <c:choose>
                           				<c:when test="${fn:substring(clas.clasHmpgNm,fn:length(clas.clasHmpgNm)-1,fn:length(clas.clasHmpgNm)) ne '반'}">
                           					<c:out value="${clas.clasHmpgNm }"/>&nbsp;반
                           				</c:when>
                           				<c:otherwise>
                           					<c:out value="${clas.clasHmpgNm }"/>
                           				</c:otherwise>
                        		  </c:choose>
<%-- 								  <c:out value="${clas.clasHmpgNm }"/>&nbsp;반 --%>
								  </td>
								  <%-- <td class="ac"><a href="javascript:" class="btn btn_green" id="goClasHmpgBtn" onClick="goCalsHmpg('<c:out value="${clas.clasHmpgId}"/>','<c:out value="${clas.clasYear}"/>')">바로가기</a></td> --%>
								  <td class="ac"><a href="/<c:out value="${clas.sysId }"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clas.clasHmpgId}"/>&srchClasYear=<c:out value="${clas.clasYear}"/>" class="btn btn_green" id="goClasHmpgBtn" target="_blank">바로가기</a></td>
								  <td class="ac">
								  	 <input type="text" id="clasMberId<c:out value="${clas.clasHmpgId }"/>" class="input_100 clasMngr" <c:if test="${clas.clasMberId ne null }">value="${clas.mberNm }(<c:out value="${clas.clasMberId }"/>)"</c:if> data-id="${clas.mberNm }(<c:out value="${clas.clasMberId }"/>)" readOnly/>
								  	 &nbsp;
								  	 <a href="javascript:" id="srchChMngrBtn" class="btn btn_blue srchChMngrBtn" data-id="<c:out value="${clas.clasHmpgId }"/>" data="${clas.clasGradeCode}" data-nm="${clas.clasHmpgNm }" >등록</a>
<%-- 								  	 <a href="javascript:" id="updtChMngrBtn" class="btn btn_blue updtChMngrBtn" data-id="<c:out value="${clas.clasHmpgId }"/>" >저장</a> --%>
								  	 <input type="hidden" id="oriClasMngr<c:out value="${clas.clasHmpgId }"/>" <c:if test="${clas.clasMberId ne null && clas.clasMberId  ne '' }">value="<c:out value="${clas.mberNm }(${clas.clasMberId })"/>" </c:if>/>
								  </td>
								  <td class="ac">
								  	<strong>
									  	<c:if test="${clas.clasOperAt eq 'W' }">승인대기</c:if>		
									  	<c:if test="${clas.clasOperAt eq 'O' }">운영 중</c:if>		
									  	<c:if test="${clas.clasOperAt eq 'S' }">운영정지</c:if>		
								  	</strong>	
								  </td>
								  <td class="ac">
								  	<a href = 'javascript:' class='btn btn_green' onClick ="viewClasHmpgPage('info','<c:out value="${clas.clasHmpgId }"/>')" id='updateclasBtn'>조회</a>
								  	<a href = 'javascript:' class='btn btn_blue' onClick ="viewClasHmpgPage('update','<c:out value="${clas.clasHmpgId }"/>')" id='deleteclasBtn'>수정</a>
									<c:if test="${clas.clasOperAt ne 'W' }">
									  	<c:if test="${clas.clasOperAt eq 'O' }">
									  	 <a href="javascript:" onClick="updateOperAt('S','<c:out value="${clas.clasHmpgId}"/>')" class="btn btn_yellow">운영정지</a>&nbsp;
									  	</c:if>
									  	<c:if test="${clas.clasOperAt eq 'S' }">
									  	 <a href="javascript:" onClick="updateOperAt('O','<c:out value="${clas.clasHmpgId}"/>')" class="btn btn_red">운영하기</a>&nbsp;
									  	</c:if>
									  	<c:choose>
									  	<c:when test="${clas.clasOperAt ne 'C' }">
										  	<a href="javascript:" onClick="updateOperAt('C','<c:out value="${clas.clasHmpgId}"/>')" class="btn btn_red">삭제</a>
									  	</c:when>
									  	</c:choose>
								  	 </c:if>
								  	 <c:if test="${clas.clasOperAt eq 'W' }">
								  	 	<a href="javascript:" onClick="updateOperAt('O','<c:out value="${clas.clasHmpgId}"/>')" class="btn btn_orange">승인수락</a>&nbsp;
								  	 	<a href="javascript:" onClick="updateOperAt('R','<c:out value="${clas.clasHmpgId}"/>')" class="btn btn_red">승인거절</a>&nbsp;
								  	 </c:if>
								  </td>
						    	</tr>
                              <c:set var="currIdx" value="${currIdx-1 }" />
                       		</c:forEach>
                           	</tbody>
                        </table>
                        
	               </form>
	               
	               	<!-- 페이징 -->
					<c:out value="${clasHmpgListPaging.pageTag }" escapeXml="false"/>
				   <!-- //페이징 -->
				   
<!-- 담임교사 선택  -->
<div id="selectInfoDiv" class="cmPstyle">
	<div id="selectInfoDivCnt"></div>
</div>
				   	
<script>

//검색
function goSearch(){
	$("#clasHmpgListForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();	
};

//페이지 이동(insert : 등록, update : 수정, info : 조회)
function viewClasHmpgPage( type, hmpgId ){
		
		var forms = document.clasHmpgListForm;
		
		if (type == "insert"){ //등록 페이지
			forms.action = "/apple/cl/clas/insertClasHmpgPage.do";
			
		} else if (type == "update"){ //수정 페이지
			$("#clasHmpgId").val(hmpgId);
			forms.action = "/apple/cl/clas/updateClasHmpgPage.do";
			
		} else { //뷰 페이지
			$("#clasHmpgId").val(hmpgId);
			forms.action = "/apple/cl/clas/selectClasHmpgInfo.do";
		}
		forms.submit();
};

<%--
//학급누리집 바로가기
function goCalsHmpg( hmpgId, clasYear ){
	alert("준비중입니다.");
};
--%>

$("#deleteAllClasHmpg").click(function(){
	//학급누리집 년도
	var clasYear = $("#srchClasYear").val();	
	//학급코드 선택 체크
	var chkLength = $("input:checkbox[name=chkClasHmpg]:checked").length

	if ( chkLength == 0 ) {
		
		alert("일괄 삭제할 학급누리집을 선택해주세요.");
	    
	} else {
		
		// 선택 학급코드 모음
		var chkClasHmpg = new Array();
			//운영중인 학급누리집 아이디만 추출
		$("input[name=chkClasHmpg]:checked").each( function() {
			chkClasHmpg += $(this).val()+ ",";
				});
		
		if (!confirm("해당 학급누리집을 삭제하면 게시물도 삭제가 되고\n복구가 불가능합니다\n정말 학급누리집을 삭제하시겠습니까?")) return;

		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		     clasHmpgId : chkClasHmpg
		    ,clasOperAt : "R"
		    ,sysId : $("#sysId").val()
		    },
		     url : "/apple/cl/clas/deleteClasHmpgInfo.do",
		 success : function(result){
			 		var result = JSON.parse(result);
			 		if (result.resultAt == "Y") {
			 			alert("완료되었습니다.");
				 		$("#clasHmpgListForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
				 		
			 		} else {
			 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			 		}
			 		
		  },
		   error : function(data) {   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	  });
		
	};
	});



$("#updateAllOperAt").click(function(){
//학급누리집 년도
var clasYear = $("#srchClasYear").val();	
//학급코드 선택 체크
var chkLength = $("input:checkbox[name=chkClasHmpg]:checked").length

if ( chkLength == 0 ) {
	
	alert("일괄 정지할 학급누리집을 선택해주세요.");
    
} else {
	
	// 선택 학급코드 모음
	var chkClasHmpg = new Array();
		//운영중인 학급누리집 아이디만 추출
	$("input[name=chkClasHmpg]:checked").each( function() {
		chkClasHmpg += $(this).val()+ ",";
			});
	
	if (!confirm('학급누리집을 일괄 정지하시겠습니까?')) return;

	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	     clasHmpgId : chkClasHmpg
	    ,clasOperAt : "S"
	         ,sysId : $("#sysId").val()
	    },
	     url : "/apple/cl/clas/updateClasHmpgOperAt.do",
	 success : function(result){
		 		var result = JSON.parse(result);
		 		if (result.resultAt == "Y") {
		 			alert("완료되었습니다.");
			 		$("#clasHmpgListForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
			 		
		 		} else {
		 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
		 		}
		 		
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
	
};
});

	
	
	
//운영여부 수정 ( Wait: 승인대기, Reject:승인거부, Oper: 운영, Stop: 운영정지, Close:폐쇄, )
function updateOperAt( type, hmpgId ){
	
	var url = "";
	
	//승인거부
	if ( type == "R" ){
		 if(!confirm("승인거부 시, 해당 학급누리집는 삭제 됩니다.\n승인거부 하시겠습니가?")) return;
		 url = "/apple/cl/clas/deleteClasHmpgInfo.do";
		 
	} else if ( type == "C") {
		 if(!confirm("해당 학급누리집을 삭제하면 게시물도 삭제가 되고\n복구가 불가능합니다\n정말 학급누리집을 삭제하시겠습니까?")) return;
		 url = "/apple/cl/clas/deleteClasHmpgInfo.do";
		
	} else { //Oper: 운영, Stop: 운영정지
		if(!confirm("운영여부를 반영하시겠습니까?"))return;
		url = "/apple/cl/clas/updateClasHmpgOperAt.do";
		
	} 
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	     clasHmpgId : hmpgId
	    ,clasOperAt : type
	         ,sysId : $("#sysId").val()
	    },
	     url : url,
	 success : function(result){
		 		var result = JSON.parse(result);
		 		if (result.resultAt == "Y") {
		 			alert("완료되었습니다.");
			 		$("#clasHmpgListForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
			 		
		 		} else {
		 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
		 		}
		 		
	  },
	   error : function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
	
};


$(function(){
	
	//검색 ( 엔터 )
	$('#srchClas').keypress(function(event){
	    if ( event.which == 13 ) {
			 goSearch();
	         return false;
	    }
	});
	
	//누리집 목록 이동
	$("#btnSysList").click(function(){
		location.href = "/apple/cl/clas/selectClasHmpgSysList.do";
	});
	
	//학급누리집 일괄개설
	$("#insertAllBtn").click(function(){
		$("#clasHmpgListForm").attr('action', '/apple/cl/clas/insertAllClasHmpgPage.do').submit();
	});
	
	//담임교사 선택
	$(".srchChMngrBtn").click(function(){
		$.ajax({
			
			   type : "post",
				url : "/apple/cl/clas/selectClMberList.do",
		       data : { 
					sysId : $("#sysId").val(),
					clasHmpgId : $(this).attr("data-id"),
					clasGradeCode : $(this).attr("data"),
					clasNm : $(this).attr("data-nm"),
					choiceAction : "selectClasHmpgList"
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
		var clasMberId = $("#clasMberId"+clasHmpgId).attr("data-id");
		var oriClasMngr = $("#oriClasMngr"+clasHmpgId).val();
		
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
					url : "/apple/cl/clas/updtClasMngrInfo.do",
			       data : { 
						sysId : $("#sysId").val(),
						clasHmpgId : clasHmpgId,
						clasMberId : clasMberId,
						oriClasMngr : oriClasMngr
					},
				success : function(data) {
					
						var result = JSON.parse(data);
						if ( result.resultAt == 'Y') {
							 alert("완료되었습니다.");
							 $("#clasHmpgListForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
							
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
	
	// 학급누리집 백업
	$("#clasHmpgBackBtn").click(function(){
		
		var chkLength = $("input:checkbox[name=chkClasHmpg]:checked").length
		
		if ( chkLength == 0 ) {
			 alert("백업할 학급누리집을 선택해주세요.");
			 return;
			 
		} else {
			
			if(!confirm("선택한 학급누리집을 백업하시겠습니까?"))return;
			$("#clasHmpgListForm").attr("action", "/apple/cl/clas/downClasHmpgInfo.do").submit();
		}
  });

// 전체 체크박스 체크 / 해제
$("#allChk").click(function() {
	var chkSttus = $("#allChk").is(":checked");

	if (chkSttus == true) {
		$("input[name=chkClasHmpg]:checkbox").each(function() {
			this.checked = true;
		});
		
	} else {
		$("input[name=chkClasHmpg]:checkbox").each(function() {
			this.checked = false;
		});
	}
});

//학급누리집 갱신 ( 사용 안함 )
$("#updtClasYearBtn").click(function(){
	
	var chkLength = $("input:checkbox[name=chkClasHmpg]:checked").length
	
	if ( chkLength == 0 ) {
		 alert("갱신할 학급누리집을 선택해주세요.");
		 return;
		 
	} else {
		
		//학급누리집 아이디 모음
		var clasHmpgArr = new Array();
		
		//운영중인 학급누리집 아이디만 추출
		$("input[name=chkClasHmpg]:checked").each( function() {
			
			if ( $(this).attr("data-id") == 'O') {
					clasHmpgArr += $(this).val()+ ",";
			}
			
		});
		
		if ( clasHmpgArr.length < 1) {
			 alert("갱신 가능한 학급누리집이 없습니다.\n학급누리집 운영 상태를 확인해주세요.");
			 return;
			 
		} else {
			
			if (!confirm('현재 운영중인 학급누리집만 갱신됩니다.\n학급누리집을 갱신하시겠습니까?')) return;
			alert("이미 갱신한 학급누리집을 제외한 학급누리집이 갱신됩니다.");
			
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			    	 clasHmpgArr : clasHmpgArr
			    	   ,clasYear : $("#srchClasYear").val()
			    	   ,sysId : $("#sysId").val()
			    },
			     url : "/apple/cl/clas/updateClasHmpgYear.do",
			 success : function(result) {
				 		var result = JSON.parse(result);
				 		if ( result.resultAt == "Y" ) {
				 			 alert("완료되었습니다.");
					 		 $("#clasHmpgListForm").attr("action","/apple/cl/clas/selectClasHmpgList.do").submit();
					 		
				 		} else {
				 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				 		}
				 		
			  },
			   error : function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		  });
			
		}
		
	}
	
  });

}); 

</script>