<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<script>
	var choiceAction = "<c:out value='${choiceAction}'/>";
	
	if(choiceAction != ""){
		$(".chMberBtn").addClass(choiceAction);
		$("."+choiceAction).removeClass("chMberBtn");
	}
			
<%-- 담임지정 - selectClasTcherList / 학급누리집 - selectClasHmpgList--%>
</script>
                <!-- 오른쪽 -->
                    <form method="post" name="chMberForm" id ="chMberForm" method="post">            
                    <input type="hidden" name="sysId" value="<c:out value="${clMap.sysId }"/>"/>   
                    <input type="hidden" name="clasHmpgId" value="<c:out value="${clMap.clasHmpgId }"/>"/>
                     <input type="hidden" name="insertTy" id ="insertTy" value="<c:out value="${clMap.insertTy}"/>"/>  
                      <input type="hidden" name="clasGradeCode" id ="clasGradeCode" value="<c:out value="${clMap.clasGradeCode}"/>"/>  
                       <input type="hidden" name="clasNm" id ="clasNm" value="<c:out value="${clMap.clasNm}"/>"/>  
                       <input type="hidden" name="choiceAction" id ="choiceAction" value="<c:out value="${choiceAction}"/>"/>
                       
                  
                    <!-- 콘텐츠 -->               
                       <h6 class="tit2 mgt20">
                       <c:if test="${clMap.insertTy eq 'insert'}">
                       회원목록
                       </c:if>
                       <c:if test="${clMap.insertTy ne 'insert'}">
                       <c:choose>
										<c:when test="${fn:contains(clMap.clasGradeCode, 'c')}">
											<c:choose>
												<c:when test="${fn:contains(clMap.clasGradeCode, '08')}">
													<c:set var="gradeCode" value="${clMap.clasGroupClass} - ${fn:replace(fn:replace(clMap.clasGradeCode,'c08',''),'c',',')}"/>
												</c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '202')}">
													<c:set var="gradeCode" value="초등학교 - ${fn:replace(clMap.clasGradeCode,'202c','')}"/>
												</c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '203')}">
													<c:set var="gradeCode" value="중학교 - ${fn:replace(clMap.clasGradeCode,'203c','')}"/>
												</c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '204')}">
												<c:set var="gradeCode" value="고등학교 - ${fn:replace(clMap.clasGradeCode,'204c','')}"/>
												</c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '205')}">
													<c:set var="gradeCode" value="전공과 -${clMap.clasGroupClass} ${fn:replace(clMap.clasGradeCode,'205c','')}"/>
												</c:when>
												<c:otherwise>
													<c:set var="gradeCode" value="${fn:replace(clMap.clasGradeCode,'c',',')}"/>
												</c:otherwise>
											</c:choose>
											<c:forEach items="${gradeCode }" var="grade" varStatus="status">
												<c:choose>
													<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
													<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
													<c:otherwise>
<%-- 													<c:out value="${grade}"/>&nbsp;학년<br> --%>
													<c:set var ="grade" value="${fn:replace(grade,'c',',')}"/>
													<c:out value="${fn:replace(grade,'0','')}"/>&nbsp;학년 
													</c:otherwise>
												</c:choose>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<c:choose>
												<c:when test="${fn:contains(clMap.clasGradeCode, '00')}"><c:out value='${fn:replace(clMap.clasGradeCode, "00", "유치원")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '101')}"><c:out value='${fn:replace(clMap.clasGradeCode, "101", "유치원 - 1세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '102')}"><c:out value='${fn:replace(clMap.clasGradeCode, "102", "유치원 - 2세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '103')}"><c:out value='${fn:replace(clMap.clasGradeCode, "103", "유치원 - 3세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '104')}"><c:out value='${fn:replace(clMap.clasGradeCode, "104", "유치원 - 4세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '105')}"><c:out value='${fn:replace(clMap.clasGradeCode, "105", "유치원 - 5세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '106')}"><c:out value='${fn:replace(clMap.clasGradeCode, "106", "유치원 - 6세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '107')}"><c:out value='${fn:replace(clMap.clasGradeCode, "107", "유치원 - 7세")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '07')}"><c:out value='${fn:replace(clMap.clasGradeCode, "07", "특수학급")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '201')}"><c:out value='${fn:replace(clMap.clasGradeCode, "201", "유치원")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '202')}"><c:out value='${fn:replace(clMap.clasGradeCode, "202", "초등학교")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '203')}"><c:out value='${fn:replace(clMap.clasGradeCode, "203", "중학교")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '204')}"><c:out value='${fn:replace(clMap.clasGradeCode, "204", "고등학교")}' /></c:when>
												<c:when test="${fn:contains(clMap.clasGradeCode, '205')}"><c:out value='${fn:replace(clMap.clasGradeCode, "205", "전공과")}' /></c:when>
												<c:otherwise>
					 							<c:out value="${clMap.clasGradeCode}" />&nbsp;학년
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>   
                    <c:choose>
									 	<c:when test="${fn:indexOf(clMap.clasNm,'반') == -1}">
									 		<c:out value="${clMap.clasNm }" />반
									 	</c:when>
									 	<c:otherwise>
											 <c:out value="${clMap.clasNm }" />
									 	</c:otherwise>
									 </c:choose> 담임 등록
                       </c:if>
                       </h6>
                       <div class="top_box">
                            <section class="boardTop">
							  <p class="board-total">
							  <span>전체<strong>&nbsp;<c:out value="${totalCo }"/></strong>건 </span>
								&nbsp;
								회원구분
								&nbsp;
								<select name="mberTy" id="srchMberTy" class="srchMberTy" title="회원 구분 선택">
									<option value="" title="전체">전체</option>
									<c:forEach var="mberTy" items="${mberTyList }">
										<option value="<c:out value="${mberTy.cmmnDetailCode }"/>" title="<c:out value="${mberTy.cmmnDetailCodeNm }"/>"
											<c:if test="${mberTy.cmmnDetailCode eq clMap.mberTy }">selected</c:if> >
												<c:out value="${mberTy.cmmnDetailCodeNm }"/>
													</option>
									</c:forEach>
								</select>
							</p>
							 <fieldset class="board-srch" style="float:left">
								<div class="sele">
									<div class="search_input">
										<input name="srchTcherTxt" id="srchTcherTxt" title="아이디 또는 이름 입력" class="input_150 txt" value="<c:out value="${clMap.srchTcherTxt }"/>" placeholder="아이디 또는 이름 ">
 										<button type="button" onclick="javascript:goMberSearch()" title="검색" class="btnSearch">검색</button>										
									</div>
								</div>
							</fieldset>
							<fieldset class="board-srch">
								<div class="sele">
									<button class="btn btn_dark" id="closeBtn" type="button">닫기</button>
								</div>
							</fieldset>
							</section>
							
                        </div>
                        
                        <table class="select_tb chsTb" id = "chsTb">
                        	<colgroup>
	                            <col style="width:5%;">
	                            <col style="width:25%;">
	                            <col style="width:20%;">
	                            <col style="width:25%;">
	                            <col style="width:20%;">
	                            <col style="width:5%;">
                            </colgroup>
                            <thead>
                                <tr>
                                      <th class="ac">번호</th>
                                      <th class="ac">아이디</th>
                                      <th class="ac">이름</th>
                                      <th class="ac">회원구분</th>
                                      <th class="ac">전화번호</th>
                                      <th class="ac"></th>
                               </tr>
                             </thead>
                            <tbody class ="chsTbody" id="chsTbody" >
                            <c:forEach var="mber" items="${mberList}" varStatus="status">
                            	<tr>
	                            	<td><c:out value="${status.count }"/></td>
	                            	<td><c:out value="${mber.mberId }"/></td>
	                            	<td><c:out value="${mber.mberNm }"/></td>
	                            	<td>
	                            		<c:forEach var = "mberTy" items="${mberTyList }">
	                            			<c:if test="${mberTy.cmmnDetailCode eq mber.mberTy }"><c:out value="${mberTy.cmmnDetailCodeNm }"/></c:if>
	                            		</c:forEach>
	                            	</td>
	                            	<td><c:out value="${mber.mbtlNum }"/></td>
	                            	<c:if test="${clMap.insertTy eq 'insert'}">
	                            	<td><a href="javascript:" class="btn_M btn_blue selMberBtn" data-nm="<c:out value="${mber.mberNm }"/>"  data-id="<c:out value="${mber.mberId }"/>" data-sn="<c:out value="${clMap.clasHmpgId }"/>"  id="chMberBtn">선택</a></td>
			                       </c:if>
			                                           	<c:if test="${clMap.insertTy ne 'insert'}">
	                            	<td><a href="javascript:" class="btn_M btn_blue chMberBtn" data-nm="<c:out value="${mber.mberNm }"/>"  data-id="<c:out value="${mber.mberId }"/>" data-sn="<c:out value="${clMap.clasHmpgId }"/>" >선택</a></td>
	                            	
			                       </c:if>
						    	</tr>
                       		</c:forEach>
                           	</tbody>
                        </table>
                     </form>
                     
	               
<script>

$(function(){
	
	//검색 ( 엔터 )
	$('#srchTcherTxt').keypress(function(event){
	    if ( event.which == 13 ) {
	    	 goMberSearch();
	         return false;
	    }
	});
	
	
	//선택
	 <%-- 20200511 --%>
 	$(".selMberBtn").click(function(){
		var mberId = $(this).attr("data-id");
		var mberNm = $(this).attr("data-nm");
		var clasHmpgId = $(this).attr("data-sn");
		$("#clasMberId"+clasHmpgId).val(mberNm+"("+mberId+")");
		$("#clasMberId"+clasHmpgId).attr("data-id",mberId);
		$('#selectInfoDiv').bPopup().close();
	});

//학급누리집 - 담임교사 지정
$(".selectClasHmpgList").click(function(){
	
	var mberId = $(this).attr("data-id");
	var mberNm = $(this).attr("data-nm");
	var clasHmpgId = $(this).attr("data-sn");
	$("#clasMberId"+clasHmpgId).val(mberNm+"("+mberId+")");
	$("#clasMberId"+clasHmpgId).attr("data-id",mberId);

	var clasMberId = $("#clasMberId"+clasHmpgId).val();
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
					clasMberId : mberId,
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

//담임등록 - 담임교사지정
$(".selectClasTcherList").click(function(){
	
	var mberId = $(this).attr("data-id");
	var mberNm = $(this).attr("data-nm");
	var clasHmpgId = $(this).attr("data-sn");
	$("#clasMberId"+clasHmpgId).val(mberNm+"("+mberId+")");
	$("#clasMberId"+clasHmpgId).attr("data-id",mberId);
	var clasMberId = $("#clasMberId"+clasHmpgId).val();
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
		
		if(!confirm("새로운 담임교사를 지정하시겠습니까?")){
			$("#clasMberId"+clasHmpgId).val("");

			return;
		}
	
		$.ajax({
			
			   type : "post",
				url : "/apple/cl/clas/insertAutoClasHmpgInfo.do",
		       data : { 
					sysId : $("#sysId").val(),
					clasCode : clasHmpgId,
					clasMberId : mberId,
					oriClasMngr : oriClasMngr,
					clasNm : $("#clasNm").val(),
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
	
});

//검색 ajax
function goMberSearch(){
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  $("#chMberForm").serialize(),
	     url : "/apple/cl/clas/selectClMberList.do",
	 success : function(data){
		 
		 	$('#selectInfoDivCnt').html(data);
			
			$('#selectInfoDiv').bPopup({
				modalClose : false,
				opacity : 0.6,
				position:[230, 60]
			});
			
			
			   
	  },
	  error  : function(data) {   
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
	
};

//닫기
$(document).on('click','#closeBtn',function(){
	$('#selectInfoDiv').bPopup().close();
});

</script>