<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>.
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<style>
#viewTmplatBtn{margin-top:2px}


/* 콘텐츠 레이어 */
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
}


</style>
<script>
$(document).ready(function(){
	//학급누리집 타입 선택
	$("#clasHmpgTy1").prop("checked",true);
	$("#clasHmpgTy").val($("#clasHmpgTy1").val());
	$("#clasAccesAt2").prop("checked",true);
	$("#clasAccesAt").val($("#clasAccesAt2").val());
	
});
	
</script>
                <!-- 오른쪽 -->
                    <h4 class="tit1">학급누리집 개설</h4>
                     <h6 class="tit2 mgt20">학급누리집 정보입력</h6>
                    <form name="clasHmpgInsertForm" id="clasHmpgInsertForm" method="post">
                    	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${caMap.sysId }"/>" />
                    	<input type="hidden" name="clasYear" id ="clasYear"  value="<c:out value="${caMap.clasYear }"/>" />
                    	<input type="hidden" name="clasHmpgTy" id ="clasHmpgTy"  value=""/>
                    	<input type="hidden" name="clasAccesAt" id ="clasAccesAt"  value=""/>
                    	<input type="hidden" name="clasHmpgNmYn" id ="clasHmpgNmYn"  value="N"/>
                    	<input type="hidden" name="clasGradeCode" id ="clasGradeCode"   value=""/>
                    	
                        <table class="basic_tb">
                            <colgroup>
								<col style="width: 13%;">
								<col style="width: 43%;">
								<col style="width: 11%;">
								<col style="width: 33%;">
							</colgroup>
                             <tbody class = "addViewDiv" >
                            	<tr>
                            		<th scope="col">시스템</th>
                            		<td scope="col" >
			                           <strong><c:out value="${caMap.sysNm }"/></strong>
		                            </td>
		                            <th scope="col">학급누리집 타입</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clasHmpgTy1" class= "clasHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clasHmpgTy2" class= "clasHmpgTy" value="L"/>링크
                            			<span id = "hmpgLinkSpan" style="display:none">&nbsp;&nbsp;주소:&nbsp;
                            			<input type="text" name = "clasHmpgLink" id = "clasHmpgLink" value="" class="clasHmpgLink" title="링크주소" placeholder="ex)www.example.co.kr" /></span>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">학년</th>
                            		<td scope="col">
                            		<!-- 특수학교에 대한 예외처리 -->
                            		<c:choose>
                            			<c:when test="${insttGrad eq  'spclschl' }">
                            			<c:set var="spclschlGradeCodeNm" value=""/>
                            				<select id='clasGradeCodeChk' class='clasGradeCodeChk' style="width: 300px;">
                            				<c:forEach var="grade" items="${gradeList }" varStatus="status">
                            				<c:choose>
										<c:when test="${fn:contains(grade.clasGradeCode, 'c')}">
											<c:choose>
												<c:when test="${fn:contains(grade.clasGradeCode, '202')}">
													<c:set var="spclschlGradeCodeNm" value="초등학교 - ${fn:replace(grade.clasGradeCode,'202c','')}"/>
												</c:when>
												<c:when test="${fn:contains(grade.clasGradeCode, '203')}">
													<c:set var="spclschlGradeCodeNm" value="중학교 - ${fn:replace(grade.clasGradeCode,'203c','')}"/>
												</c:when>
												<c:when test="${fn:contains(grade.clasGradeCode, '204')}">
												<c:set var="spclschlGradeCodeNm" value="고등학교 - ${fn:replace(grade.clasGradeCode,'204c','')}"/>
												</c:when>
												<c:when test="${fn:contains(grade.clasGradeCode, '205')}">
													<c:set var="spclschlGradeCodeNm" value="전공과 -${grade.clasGroupClass} ${fn:replace(grade.clasGradeCode,'205c','')}"/>
												</c:when>
												<c:otherwise>
													<c:set var="spclschlGradeCodeNm" value="${fn:replace(grade.clasGradeCode,'c',',')}"/>
												</c:otherwise>
											</c:choose>
												<c:set var ="spclschlGradeCodeNm" value="${fn:replace(fn:replace(spclschlGradeCodeNm,'c',','),'0','')}학년"/>
										</c:when>
										<c:otherwise>
										<c:choose>
										<c:when test="${fn:contains(grade.clasGradeCode, '201')}">
													<c:set var="spclschlGradeCodeNm" value="유치원 ${fn:replace(grade.clasGradeCode,'201','')}"/>
										</c:when>
											</c:choose>
										</c:otherwise>
									</c:choose>
                            					<option value='<c:out value="${grade.clasGradeCode }"/>' title=""><c:out value="${spclschlGradeCodeNm }"/></option>
                            				</c:forEach>
                            				</select>
                            			</c:when>
                            			<c:otherwise>
                            				<c:forEach var="grade" items="${gradeList }" varStatus="status">
                            				<input type='checkbox' id='clasGradeCodeChk' class='clasGradeCodeChk'  value="<c:out value="${grade.clasGradeCode }"/>"  >
	                            			<c:choose>
													<c:when test="${fn:contains(grade.clasGradeCode, 'c')}">
													
														<c:choose>
															<c:when test="${fn:contains(grade.clasGradeCode, '08')}">
																<c:set var="clasGradeCode" value="${grade.clasGroupClass} - ${fn:replace(fn:replace(grade.clasGradeCode,'c08',''),'c',',')}"/>
															</c:when>
															<c:otherwise>
																<c:set var="clasGradeCode" value="${fn:replace(grade.clasGradeCode, 'c',',')}"/>
															</c:otherwise>
														</c:choose>
													
													
														<c:choose>
															<c:when test="${fn:contains(clasGradeCode, '00')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "00", "유치원")}' /><br></c:when>
															<c:when test="${fn:contains(clasGradeCode, '07')}"><c:set var="clasGradeCode" value='${fn:replace(clasGradeCode, "07", "특수학급")}' /><br></c:when>
															<c:otherwise>
															<c:out value="${fn:replace(clasGradeCode,'0','')}"/>학년
															</c:otherwise>
														</c:choose>
														
													</c:when>
													<c:otherwise>
														<c:choose>
															<c:when test="${fn:contains(grade.clasGradeCode, '00')}"><c:out value='${fn:replace(grade.clasGradeCode, "00", "유치원")}' /></c:when>
															<c:when test="${fn:contains(grade.clasGradeCode, '07')}"><c:out value='${fn:replace(grade.clasGradeCode, "07", "특수학급")}' /></c:when>
															<c:otherwise>
								 							<c:out value="${fn:replace(grade.clasGradeCode,'0','')}"/>학년
															</c:otherwise>
														</c:choose>
													</c:otherwise>
												</c:choose>
                            				</c:forEach>
                            			</c:otherwise>
                            		</c:choose>
									<div id="kndrgrDiv">
									
									</div>
									<div id="specialDiv">
									
									</div>
                            		</td>
                            		<th scope="col">템플릿</th>
                            		<td scope="col">
                            			<select name="clasTmplatId" id="clasTmplatId" class="clasTmplatId" title="템플릿을 선택해주세요" style="width:200px;">
                                        <c:forEach var="tmplat" items="${tmplatList }">
                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>"><c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
                                        </c:forEach>
                                        </select>
                            			&nbsp;<a href="javascript:" id="viewTmplatBtn" class="btn_M btn_sky">미리보기</a> 
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">학급</th>
                            		<td scope="col">
	                            		<select name="clasCode" id="clasCode" class="clasCode" title="학급을 선택해주세요" style="width:100px;">
	                            		 	<option value='' title='선택'>선택</option>
	                            		</select>
                            			<span id = 'clasHmpgSpan' style='display:none'>
                            				<input type="text" id="clasHmpgNm" name="clasHmpgNm" class="clasHmpgNm" title="학급누리집명">&nbsp;반&nbsp;&nbsp;
                            				<!-- <a href = "javascript:" id="chNmChkBtn" class="btn_M btn_green2">중복검사</a> -->
                            			</span>
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clasAccesAt1" class= "clasAccesAt" value="Y" title="비회원 접속 가능"/>YES&nbsp;&nbsp;
                            			<input type= "radio"  id = "clasAccesAt2" class= "clasAccesAt" value="N" title="회원만 접속"/>NO
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">담임교사</th>
                            		<td scope="col">
	                            		<input type="text" class="clasMberId" id="clasMberId" name="clasMberId" value="" placeHolder="회원검색을 해주세요." readOnly/>&nbsp;
	                            		<a href="javascript:" class="btn_M btn_green srchChMngrBtn" id="srchChMngrBtn">회원검색</a>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        
					</form>
					
					<div class="ar mgt10">
					  <button class="btn btn_blue" id="insertclasHmpginfo" type="button">등록</button>
                      <button class="btn btn_dark" id="backclasHmpginfo" type="button">취소</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
                    
					<!-- 담임교사 선택  -->
					<div id="selectInfoDiv" class="Pstyle" style="display: none; width: 80%; height: 80%; overflow-y: scroll">
						<div id="selectInfoDivCnt"></div>
					</div>
					
<!-- 검색 FORM -->
<form name="srchHmpgInfoForm" id="srchHmpgInfoForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>
<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
<input type="hidden" name="srchClas" value="<c:out value="${caMap.srchClas }"/>"/>
<input type="hidden" name="srchClasYear" value="<c:out value="${caMap.srchClasYear }"/>"/>
<input type="hidden" name="srchOperAt" value="<c:out value="${caMap.srchOperAt }"/>"/>
<input type="hidden" name="srchClasCode" value="<c:out value="${caMap.srchClasCode }"/>"/>
</form>  
                   
 <script>
 
	//취소
	$(document).on('click','#backclasHmpginfo',function(){
		 $("#srchHmpgInfoForm").attr('action','/apple/cl/clas/selectClasHmpgList.do').submit();
	});
	
	//등록
	$(document).on('click','#insertclasHmpginfo',function(){
		
		var clasGradeCode = $("#clasGradeCode").val();
		var clasCode      = $(".clasCode").val();
		var clasTmplatId  = $("#clasTmplatId").val();
		var clasHmpgNm    = $("#clasHmpgNm").val();
		var clasHmpgTy    = $("#clasHmpgTy").val();
		var clasMberId    = $("#clasMberId").val();
		
		//템플릿 선택 여부
		if( clasHmpgTy == "H" && clasTmplatId == "" ){
			alert("템플릿을 선택해주세요.");
			$("#clasTmplatId").focus();
			return;
		}
		
		//학년 선택여부
		if( clasGradeCode == "" ){
			alert("학년을 선택해주세요.");
			$("#clasGradeCode").focus();
			return;
		}
		
		//반 선택여부
		if( clasCode == "" && clasGradeCode != "99" ){
			alert("반을 선택해주세요.");
			$("#clasCode").focus();
			return;
		}
		
		//학급누리집 이름 직접 입력 시, 체크
		if( clasCode == 'etc' || clasGradeCode == '99' ){
			
			if (clasHmpgNm == "") {
				alert("학급누리집 반 이름을 입력해주세요.");
				$("#clasHmpgNm").focus();
				return;
			}
			
			var clasHmpgNmYn = $("#clasHmpgNmYn").val();
			if ( clasHmpgNmYn == "N" ){ 
				 alert("중복검사를 해주세요.");
				 $("#clasHmpgNm").focus();
				 return;				
			}
			
		}
		
		//학급누리집 이름 입력
		if( clasCode != 'etc' && clasGradeCode != '99' ){
			var clas_nm = $("#clasCode option:selected").attr('title');
			$("#clasHmpgNm").val(clas_nm);
		}
		
		//학급누리집 주소 체크
		if( clasHmpgTy == 'L' && clasHmpgLink == "" ){
			alert("학급누리집 주소를 입력해주세요.");
			$("#clasHmpgLink").focus();
			return;
		}
		
		//담임교사 체크
		if( clasMberId == ""){
			alert("누리집 관리자를 선택해주세요.");
			$("#clasMberId").focus();
			return;
		}
		
		if(!confirm("학급누리집을 개설 하시겠습니까?(학급누리집 개설 시 기존의 학급누리집 회원이 가입됩니다. 진급 후 개설해주시기 바랍니다.)")) return;
		$("#clasMberId").val($("#clasMberId").attr("data-id"));
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  $("#clasHmpgInsertForm").serialize(),
			     url : "/apple/cl/clas/insertClasHmpgInfo.do",
			 success : function(result){
				 
				 	    var result = JSON.parse(result);
				 	    if(result.resultAt == 'Y'){
				 	    	alert("완료되었습니다.");
							$("#srchHmpgInfoForm").attr('action','/apple/cl/clas/selectClasHmpgList.do').submit(); 	
							
				 	    }else if(result.resultAt == 'N'){
				 	    	alert("해당 학급누리집이 개설되어있습니다.");
				 	    	return;
				 	    }else{
				 	    	alert("오류가 발생하였습니다.\n관리자에게 문의하세요."); 	
				 	    }
					   
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
	});
		
	//담임교사 선택
	$(".srchChMngrBtn").click(function(){
			
		$.ajax({
			
		   type : "post",
			url : "/apple/cl/clas/selectClMberList.do",
	       data : { 
			sysId : $("#sysId").val(),
	   clasHmpgId : $(this).attr("data-id"),
	   insertTy : "insert"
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
		
	//템플릿 미리보기
	$(document).on('click','#viewTmplatBtn',function(){
		 
		if ( $("#clasTmplatId").val() == "" ){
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
			$("#clasHmpgLink").val("");
			$("#clasTmplatId").val("").attr("selected","selected");
			
		} else {
			$("#clasHmpgTy1").prop("checked",true);
			$("#clasHmpgTy2").prop("checked",false);
			$("#hmpgLinkSpan").css("display","none");
		}
	});
	
	//비회원 접속 여부 선택
	$(".clasAccesAt").change(function(){
		var clasAccesAt = $(this).val();
		$("#clasAccesAt").val(clasAccesAt);
		
		if (clasAccesAt == 'Y'){
			$("#clasAccesAt1").prop("checked",true);
			$("#clasAccesAt2").prop("checked",false);
			
		} else {
			$("#clasAccesAt1").prop("checked",false);
			$("#clasAccesAt2").prop("checked",true);
		}
		$("#clasAccesAt").val(clasAccesAt);
		
	});
	
	<c:choose>
		<c:when test="${insttGrad eq  'spclschl' }">
		
		//학년선택
		$(".clasGradeCodeChk").change(function(){
		$("#clasGradeCode").val($(this).val());
			// 학년코드 조합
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
					if ( result != null) {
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
						$(".clasCode").html(addOption);
						} else {
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
						}
					},
					error  : function(data) {   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		});
		
		
		$(document).ready(function(){
				$("#clasGradeCode").val($("#clasGradeCodeChk").val());
				
				// 학년코드 조합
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
						if ( result != null) {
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
							$(".clasCode").html(addOption);
							} else { 
								alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
							}
						},
						error  : function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
			});
		</c:when>
		<c:otherwise>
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
						}else { 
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
	//	 						 	   var result = JSON.parse(result)
								 	   if ( result != null) {
	//	 						 		   var clasList  = result.clasList;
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
										   
	//	 								   	addOption += "<option value='etc' title='직접입력'>직접입력</option>";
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
		</c:otherwise>
	</c:choose>

	
	//학급 선택
	$(".clasCode").change(function(){
		
		if( $(this).val() == 'etc' ){
			$("#clasHmpgSpan").css('display','');
			$("#clasHmpgNm").val("");
			$('#clasHmpgNmYn').val('N');
			
		} else {
			$("#clasHmpgSpan").css('display','none');
		}
		
	});

	//학급 중복검사 
	$(document).on('click', '#chNmChkBtn', function() {
		var clasCode = $(".clasCode").val();
		var clasGradeCode = $("#clasGradeCode").val();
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
		 				clasHmpgNm : clasHmpgNm,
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