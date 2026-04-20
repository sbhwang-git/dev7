<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
#viewTmplatBtn{margin-top:2px}
.clasHmpgLink{text-align:center;}
.clasHmpgNm{text-align:center;}
</style>
<script>
$(document).ready(function(){
	
	//학급누리집 타입 선택
	var clasHmpgTy = "<c:out value="${hmpgInfo.clasHmpgTy}"/>";
	if ( clasHmpgTy == 'L' ){
		$("#clasHmpgTy2").prop("checked",true);
		$("#hmpgLinkSpan").css("display","");
		
	} else {
		$("#clasHmpgTy1").prop("checked",true);
		$("#hmpgLinkSpan").css("display","none");
		
		//템플릿 선택
		$("#clasTmplatId").val("<c:out value="${hmpgInfo.clasTmplatId}"/>").attr("selected","selected");
		
	}
	
    //비회원 접속여부 선택
	var clasAccesAt = "<c:out value="${hmpgInfo.clasAccesAt}"/>";
	if ( clasAccesAt == 'Y' ){
		$("#clasAccesAt1").prop("checked",true);
		
	} else {
		$("#clasAccesAt2").prop("checked",true);
	}
	
	//반 선택
	setClasList();
	
});
	
</script>
                <!-- 오른쪽 -->
                    <h4 class="tit1">학급누리집 수정</h4>
                    <form name="clasHmpgUpdateForm" id="clasHmpgUpdateForm" method="post">
                    	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${caMap.sysId }"/>" />
                    	<input type="hidden" name="clasYear" id ="clasYear"  value="<c:out value="${caMap.srchClasYear }"/>" />
                    	<input type="hidden" name="clasHmpgTy" id ="clasHmpgTy"  value="<c:out value="${hmpgInfo.clasHmpgTy}"/>"/>
                    	<input type="hidden" name="clasHmpgNm" id ="clasHmpgNm"  value="<c:out value="${hmpgInfo.clasHmpgNm}"/>"/>
                    	<input type="hidden" name="clasAccesAt" id ="clasAccesAt"  value="<c:out value="${hmpgInfo.clasAccesAt}"/>"/>
                    	<input type="hidden" name="clasHmpgId" id ="clasHmpgId"  value="<c:out value="${hmpgInfo.clasHmpgId}"/>"/>
                    	<input type="hidden" name="clasOperAt" id ="clasOperAt"  value="<c:out value="${hmpgInfo.clasOperAt}"/>"/>
                    	<input type="hidden" name="clasHmpgNmYn" id ="clasHmpgNmYn"  value="N"/>
                    	<input type="hidden" name="clasGradeCode" id ="clasGradeCode" value="<c:out value="${hmpgInfo.clasGradeCode}"/>"/>
                    	<input type="hidden" name="clasCode" id ="clasCode" value="<c:out value="${hmpgInfo.clasCode}"/>"/>
                    	
                    	
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width: 13%;">
								<col style="width: 43%;">
								<col style="width: 11%;">
								<col style="width: 33%;">
                            </colgroup>
                             <tbody class = "hmpgInfoTb" >
                            	<tr>
                            		<th scope="col">시스템</th>
                            		<td scope="col" >
			                            <c:out value="${hmpgInfo.sysNm }"/>
                            		</td>
		                            <th scope="col">학급누리집 타입</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clasHmpgTy1" class= "clasHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clasHmpgTy2" class= "clasHmpgTy" value="L"/>링크
                            			<span id = "hmpgLinkSpan" style="display:none">&nbsp;&nbsp;주소:&nbsp;
                            			<input type="text" name = "clasHmpgLink" id = "clasHmpgLink" value="<c:out value="${hmpgInfo.clasHmpgLink }"/>" class="clasHmpgLink" title="링크주소" placeholder="ex)www.example.co.kr" /></span>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">학년 선택</th>
                            		<td scope="col">
                           			<c:choose>
										<c:when test="${fn:contains(hmpgInfo.clasGradeCode, 'c')}">
											<c:choose>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '08')}">
													<c:set var="gradeCode" value="${hmpgInfo.clasGroupClass} - ${fn:replace(fn:replace(hmpgInfo.clasGradeCode,'c08',''),'c',',')}"/>
												</c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '202')}">
													<c:set var="gradeCode" value="초등학교 - ${fn:replace(hmpgInfo.clasGradeCode,'202c','')}"/>
												</c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '203')}">
													<c:set var="gradeCode" value="중학교 - ${fn:replace(hmpgInfo.clasGradeCode,'203c','')}"/>
												</c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '204')}">
												<c:set var="gradeCode" value="고등학교 - ${fn:replace(hmpgInfo.clasGradeCode,'204c','')}"/>
												</c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '205')}">
													<c:set var="gradeCode" value="전공과 -${hmpgInfo.clasGroupClass} ${fn:replace(hmpgInfo.clasGradeCode,'205c','')}"/>
												</c:when>
												<c:otherwise>
													<c:set var="gradeCode" value="${fn:replace(hmpgInfo.clasGradeCode,'c',',')}"/>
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
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '00')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "00", "유치원")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '101')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "101", "유치원 - 1세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '102')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "102", "유치원 - 2세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '103')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "103", "유치원 - 3세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '104')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "104", "유치원 - 4세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '105')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "105", "유치원 - 5세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '106')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "106", "유치원 - 6세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '107')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "107", "유치원 - 7세")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '07')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "07", "특수학급")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '201')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "201", "유치원")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '202')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "202", "초등학교")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '203')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "203", "중학교")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '204')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "204", "고등학교")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '205')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "205", "전공과")}' /></c:when>
												<c:otherwise>
					 							<c:out value="${hmpgInfo.clasGradeCode}" />&nbsp;학년
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>
	                            		
                            		</td>
                            		<th scope="col">템플릿 선택</th>
                            		<td scope="col">
                            			<select name="clasTmplatId" id="clasTmplatId" class="clasTmplatId" title="템플릿을 선택해주세요" style="width:200px;">
	                                       	<c:forEach var="tmplat" items="${tmplatList }">
	                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" <c:if test="${tmplat.cmmnDetailCode eq hmpInfo.clasTmplatId }">selected</c:if> >
	                                        	<c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
	                                        </c:forEach>
                                        </select>
                            			&nbsp;&nbsp;<a href="javascript:" id="viewTmplatBtn" class="btn_M btn_green">미리보기</a> 
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">반 선택</th>
                            		<td scope="col">
	                            		<c:choose>
                           				<c:when test="${fn:substring(hmpgInfo.clasHmpgNm,fn:length(hmpgInfo.clasHmpgNm)-1,fn:length(hmpgInfo.clasHmpgNm)) ne '반'}">
                           					<c:out value="${hmpgInfo.clasHmpgNm }"/>&nbsp;반
                           				</c:when>
                           				<c:otherwise>
                           					<c:out value="${hmpgInfo.clasHmpgNm }"/>
                           				</c:otherwise>
                        		  </c:choose>
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<input type= "radio" id = "clasAccesAt1" class= "clasAccesAt" value="Y" title="비회원 접속 가능"/>YES&nbsp;&nbsp;
                            			<input type= "radio" id = "clasAccesAt2" class= "clasAccesAt" value="N" title="회원만 접속"/>NO
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
					</form>
					
					<div class="ar mgt10">
					  <button class="btn btn_yellow" id="updateClasHmpginfo" type="button">수정</button>
                      <button class="btn btn_dark" id="backClasHmpginfo" type="button">취소</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
                    
                    <!--회원 리스트 보기 -->
                    <div class ="viewMberListDiv"></div>
                    
<!-- 검색 FORM -->
<form name="srchHmpgInfoForm" id="srchHmpgInfoForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>
<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
<input type="hidden" name="srchClas" value="<c:out value="${caMap.srchClas }"/>"/>
<input type="hidden" name="srchClasYear" value="<c:out value="${caMap.srchClasYear }"/>"/>
<input type="hidden" name="srchClasCode" value="<c:out value="${caMap.srchClasCode }"/>"/>
<input type="hidden" name="srchOperAt" value="<c:out value="${caMap.srchOperAt }"/>"/>
</form>                    

  <script>
  
	//취소
	$(document).on('click','#backClasHmpginfo',function(){
		 $("#srchHmpgInfoForm").attr('action','/apple/cl/clas/selectClasHmpgList.do').submit();
	});
	
	//수정
	$(document).on('click','#updateClasHmpginfo',function(){
		var clasGradeCode = $("#clasGradeCode").val();
		var clasCode      = $(".clasCode").val();
		var clasTmplatId  = $("#clasTmplatId").val();
		var clasHmpgNm    = $("#clasHmpgNm").val();
		var clasHmpgTy    = $("#clasHmpgTy").val();
		var clasHmpgLink  = $("#clasHmpgLink").val();
		
		//템플릿 선택 여부
		if ( clasHmpgTy == "H" && clasTmplatId == "" ){
			 alert("템플릿을 선택해주세요.");
			 $("#clasTmplatId").focus();
			 return;
		}
		
		
		//학급누리집 이름 직접 입력 시, 체크
		if ( clasCode == 'etc' || clasGradeCode == '99') {
			
			if ( clasHmpgNm == "" ){
				alert("학급누리집 반 이름을 입력해주세요.");
				$("#clasHmpgNm").focus();
				return;
			}
			
			var clasHmpgNmYn = $("#clasHmpgNmYn").val();
			var oriHmpgNm =$("#oriHmpgNm").val();
			if ( clasHmpgNm != oriHmpgNm ) {
				
					if ( clasHmpgNmYn == "N" ){ 
					 	 alert("중복검사를 해주세요.");
					 	 $("#clasHmpgNm").focus();
					     return;				
					}
				
			}
			
		}
		
		//학급누리집 이름 입력
		if(clasCode != 'etc' && clasGradeCode != '99'){
			var clas_nm = $("#clasCode option:selected").attr('title');
			$("#clasHmpgNm").val(clas_nm);
		}
		
		//학급누리집 주소 체크
		if(clasHmpgTy == 'L' && clasHmpgLink == ""){
			alert("학급누리집 주소를 입력해주세요.");
			$("#clasHmpgLink").focus();
			return;
		}
		
		if(!confirm("학급누리집 정보를 수정 하시겠습니까?")) return;
		
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  $("#clasHmpgUpdateForm").serialize(),
			     url : "/apple/cl/clas/updateClasBaseHmpgInfo.do",
			 success : function(result){
				 	   if ( result != 0 ) {
				 		  alert("완료되었습니다.");
						  $("#srchHmpgInfoForm").attr('action','/apple/cl/clas/selectClasHmpgList.do').submit();
						   
				 	   } else {
				 		  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
				 	   }
					   
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
		
	});
	
	//회원 검색
	$(document).on('click','#srchMberBtn',function(){
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    			 sysId : $("#sysId").val(),
		    		clasHmpgId : $("#clasHmpgId").val()
		    },
		     url : "/apple/cl/clas/selectClMberList.do",
		 success : function(result){
			 		$(".viewMberListDiv").html(result);
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		  }
		});
		
	});
	
	//템플릿 미리보기
	$(document).on('click','#viewTmplatBtn',function(){
		 
		if ($("#clasTmplatId").val() == ""){
			 alert("템플릿을 선택해주세요.");
			 $("#clasTmplatId").focus();
			 return;
			
		} else {
			
			 $.ajax({
				    type : "POST",
				datatype : "json",
				    data :  {
				    		  tmplatId : $("#clasTmplatId").val()
				    },
				     url : "/apple/cl/clas/selectTmplatView.do",
				 success : function(result){
					 	   $(".viewTmplatDiv").html(result);
						   alert("조회되었습니다.");
				  },
				  error  : function(data) {   
						   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});	
		}
		
	});
	
	//학급누리집 타입 선택
	$(".clasHmpgTy").change(function(){
		var hmpgTy = $(this).val();
		$("#clasHmpgTy").val(hmpgTy);
		
		if ( hmpgTy == 'L' ){
			$("#clasHmpgTy1").prop("checked",false);
			$("#clasHmpgTy2").prop("checked",true);
			$("#hmpgLinkSpan").css("display","");
			$("#clasTmplatId").val("").attr("selected","selected");
			
		} else {
			$("#clasHmpgTy1").prop("checked",true);
			$("#clasHmpgTy2").prop("checked",false);
			$("#hmpgLinkSpan").css("display","none");
			$("#clasHmpgLink").val("");
			
		}
	});
	
	//비회원 접속 여부 선택
	$(".clasAccesAt").change(function(){
		var clasAccesAt = $(this).val();
		$("#clasAccesAt").val(clasAccesAt);
		
		if ( clasAccesAt == 'Y' ){
			$("#clasAccesAt1").prop("checked",true);
			$("#clasAccesAt2").prop("checked",false);
			
		} else {
			$("#clasAccesAt1").prop("checked",false);
			$("#clasAccesAt2").prop("checked",true);
		}
		$("#clasAccesAt").val(clasAccesAt);
		
	});
	
	//학년선택
/* 	$(".clasGradeCodeChk").change(function(){
		
		// 학년코드 조합
		var clasGradeArr = "";
		$(".clasGradeCodeChk:checked" ).each(function() {
			clasGradeArr += $(this).val() + "c";
			
			// 기타 ( 소모임 ) : 통합 학년 선택 불가 처린
			if ( $(".clasGradeCodeChk:checked" ).length > 1 && clasGradeArr.indexOf("99") != -1 ) {
					alert("기타(소모임)은 다른 학년과 중복 체크가 불가능합니다.");
					$(this).prop('checked', false);
					clasGradeArr = clasGradeArr.replace($(this).val()+"c", ' ');
			}
		   
		});
		clasGradeArr = clasGradeArr.substring(0, clasGradeArr.lastIndexOf("c"));
		$("#clasGradeCode").val(clasGradeArr);
		
		if ( $(".clasGradeCodeChk:checked" ).length > 0 ) {
			
			//기타(소모임) 선택
			if ( clasGradeArr.indexOf('99') != -1 ) {
				$("#clasHmpgSpan").css('display','');
				$("#clasCode").css('display','none');
				
			} else { //학년 선택
				$("#clasHmpgSpan").css('display','none');
				$("#clasCode").css('display','');
		   }
			
		   //반(학급) 리스트 불러오기
	       setClasList();	
			
		} else {
			//학년을 선택 안했을 경우
			alert("학년을 선택해주세요");
			$("#clasHmpgSpan").css('display','none'); 
			var addOption = "<option value='' title='선택'>선택</option>";			
			$(".clasCode").html(addOption);
			return;
		}
				
  }); */
	
  
	//학년선택
	$(".clasGradeCodeChk").change(function(){
		
			// 학년코드 조합
			var clasGradeArr = "";
			$(".clasGradeCodeChk:checked" ).each(function() {
				clasGradeArr += $(this).val() + "c";
				
				// 기타 ( 소모임 ) : 통합 학년 선택 불가 처린
				if ( $(".clasGradeCodeChk:checked" ).length > 1 && clasGradeArr.indexOf("99") != -1 ) {
						alert("기타(소모임)은 다른 학년과 중복 체크가 불가능합니다.");
						$(this).prop('checked', false);
						clasGradeArr = clasGradeArr.replace($(this).val()+"c", ' ');
				}
			   
			});
			clasGradeArr = clasGradeArr.substring(0, clasGradeArr.lastIndexOf("c"));
			$("#clasGradeCode").val(clasGradeArr);
			
			if( $(".clasGradeCodeChk:checked" ).length > 0 ){
				
				//기타(소모임) 선택
				if( clasGradeArr.indexOf('99') != -1 ){
					$("#clasHmpgSpan").css('display','');
					$("#clasCode").css('display','none');
				
				//학년 선택
				} else { 
					$("#clasHmpgSpan").css('display','none');
					$("#clasCode").css('display','');
					
					//학급 리스트 호출.
					$.ajax({
					    type : "POST",
					datatype : "json",
					    data :  {
					    		  	 sysId : $("#sysId").val()
					     	,srchGradeCode : $("#clasGradeCode").val()
					    },
					     url : "/apple/cl/clas/selectClasAjaxList.do",
					 success : function(result){
//						 	   var result = JSON.parse(result)
						 	   if ( result != null) {
//						 		   var clasList  = result.clasList;
						 		   var clasList  = result;
								   var addOption = "";
								   //학급 리스트 조회
			 					   if(clasList.length > 0){
			 						   
			 						  for ( var cl = 0 ; cl < clasList.length ; cl++) {
			 								addOption += "<option value = '"+clasList[cl].clasCode+"' title='"+clasList[cl].clasNm+"'>"+clasList[cl].clasNm+"반</option>";
			 						  }
			 						  
			 					   } else {
			 						  // 학급이 없는 경우 직접 입력
			 						  $("#clasHmpgSpan").css('display','');
			 						  $('#clasHmpgNmYn').val('N');
			 					   }
								   
//								   	addOption += "<option value='etc' title='직접입력'>직접입력</option>";
								   	$(".clasCode").html(addOption);
						 		   
						 	   } else {
						 		  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
						 	   }
							   
					  },
					  error  : function(data) {   
						 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});	
					
			   }
				
			} else {
				
				//학년을 선택 안했을 경우
				alert("학년을 선택해주세요");
				$("#clasHmpgSpan").css('display','none');
				var addOption = "<option value='' title='선택'>선택</option>";			
				$(".clasCode").html(addOption);
				$(".clasCode").css('display','');
				return;
			}

});
  
	//반(학급) 리스트 불러오기
	function setClasList(){
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    		  	 sysId : $("#sysId").val()
		     	,srchGradeCode : $("#clasGradeCode").val()
		    },
		     url : "/apple/cl/clas/selectClasAjaxList.do",
		 success : function(result){
			 var result = JSON.parse(result);
			 if ( result.resultAt == 'Y' ) {
					 var clasList  = result.clasList;
					 var addOption = "";
					 
					 //학급 리스트 조회
					  if(clasList.length > 0){
						  var clasCode = "<c:out value="${hmpgInfo.clasCode}"/>";
						  var selectedObj  = "";
						  
						  for ( var cl = 0 ; cl < clasList.length ; cl++ ){
							 if ( clasCode == clasList[cl].clasCode ){
								selectedObj = "selected";
								
							 } else {
								selectedObj = "";
							 }
								addOption += "<option value = '"+clasList[cl].clasCode+"' title='"+clasList[cl].clasNm+"' "+selectedObj+" >"+clasList[cl].clasNm+"반</option>";
						 }   
						  
					  } else { // 학급이 없는 경우 직접 입력
						  $("#clasHmpgSpan").css('display','');
						  $("#clasHmpgNm").val('');
					  
					  }
					 
					addOption += "<option value='etc' title='직접입력'>직접입력</option>";
					$(".clasCode").html(addOption);
				 
			 } else {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	 
			 }
			
		  },
		  error  : function(data) {   
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
		
  };
	
	//반 직접입력
	$(".clasCode").change(function(){
		if ( $(this).val() == 'etc' ) {
			$("#clasHmpgSpan").css('display','');
			$("#clasHmpgNm").val("");
			
		} else {
			$("#clasHmpgSpan").css('display','none');
		}
	});
	
	//학급 중복검사 
	$(document).on('click', '#chNmChkBtn', function() {
		var clasCode = $(".clasCode").val();
		var clasGradeCode = $(".clasGradeCode").val();
		var clasHmpgNm = $("#clasHmpgNm").val();
		
		//학급누리집 이름 직접 입력 시, 체크
		if ( clasHmpgNm == "" ){
			 alert("학급누리집 반 이름을 입력해주세요.");
			 $("#clasHmpgNm").focus();
			 return;
		}
		
		//url 설정
		var url = "";
		var data = "";
		if ( clasGradeCode == '99' ) {
			  url = "/apple/cl/clas/selectClasHmpgNmChk.do";
			 data = { 
					  clasHmpgNm : $("#clasHmpgNm").val(), 
					  	clasYear : $("#clasYear").val(), 
					  	clasCode : 'etc', 
					       sysId : $("#sysId").val() 
			};
		}
		
		if ( clasGradeCode != '99' && clasCode == 'etc' ) {
			 url = "/apple/cl/clas/selectClasNmChk.do";
		 	data = { 
		 				sysId : $("#sysId").val(),
		 				clasNm : clasHmpgNm,
						clasYear : $("#clasYear").val(),
						clasGradeCode : clasGradeCode
		    };
		}
		
		$.ajax({
			type : "post",
			url : url,
			data : data,
			success : function(data) {
				var result = JSON.parse(data);
				if ( result.resultAt == 'Y' ) {
						if ( result.clasNmCnt  == 0 ) {
								alert("사용가능한 학급명입니다.");
								$("#clasHmpgNmYn").val("Y");
								
						} else {
								alert("이미 존재하는 학급명 입니다.");
								$("#clasHmpgNm").focus();
								$("#clasHmpgNm").val("");
								$("#clasHmpgNmYn").val("N");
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
	
</script>