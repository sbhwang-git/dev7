<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
#viewTmplatBtn{margin-top:2px}

</style>
<script>
$(document).ready(function(){
	//학급홈페이지 타입 선택
	$("#clasHmpgTy1").prop("checked",true);
	$("#clasHmpgTy").val($("#clasHmpgTy1").val());
});
	
</script>
                <!-- 오른쪽 -->
                    <h6 class="tit2 mgt20">학급홈페이지 개설 신청</h6>
                    <form name="cvHmpgInsertForm" id="cvHmpgInsertForm" method="post">
                    	<input type="hidden" id ="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
                    	<input type="hidden" name="clasYear" id ="clasYear"  value="<c:out value="${cvMap.clasYear }"/>"/>
                    	<input type="hidden" name="clasHmpgTy" id ="clasHmpgTy"  value=""/>
                    	<input type="hidden" name="clasHmpgNmYn" id ="clasHmpgNmYn"  value="N"/>
                    	<input type="hidden" name="clasGradeCode" id ="clasGradeCode"   value=""/>
                    	
                    	<div class="clasHmpg_List">
                        <table>
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:30%;">
	                            <col style="width:20%;">
	                            <col style="width:30%;">
                            </colgroup>
                             <tbody class = "addViewDiv" >
                            	<tr>
		                            <th scope="col">학급홈페이지 타입</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clasHmpgTy1" class= "clasHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clasHmpgTy2" class= "clasHmpgTy" value="L"/>링크
                            			<br><br>
                            			<span id = "hmpgLinkSpan" style="display:none">
                            			주소:<input type="text" name = "clasHmpgLink" id = "clasHmpgLink" value="" class="input_txt" title="링크주소" placeholder="ex)www.example.co.kr" />
                            			</span>
                            		</td>
                            		<th scope="col">템플릿 선택</th>
                            		<td scope="col">
                            			<select name="clasTmplatId" id="clasTmplatId" class="clasTmplatId" title="템플릿을 선택해주세요" style="width:100px;">
                                        <c:forEach var="tmplat" items="${tmplatList }">
                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>"><c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
                                        </c:forEach>
                                        </select>
                            			&nbsp;<button onClick="javascript:" type="button" id="viewTmplatBtn" class="btn_S btn_sky">미리보기</button> 
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">학년 선택</th>
                            		<td scope="col">
                                        <c:forEach var="grade" items="${gradeList }" varStatus="status">
	                            			<input type='checkbox' id='clasGradeCodeChk' class='clasGradeCodeChk'  value="<c:out value="${grade.cmmnDetailCode }"/>"  >
	                            			<c:out value="${grade.cmmnDetailCodeNm }"/><br>
	                            		</c:forEach>
                            		</td>
                            		<th scope="col">반 선택</th>
                            		<td scope="col">
	                            		<select name="clasCode" id="clasCode" class="clasCode" title="학급을 선택해주세요" style="width:100px;">
	                            		 <option value='' title='선택'>선택</option>
	                            		</select>
	                            		<br>
                            			<span id = 'clasHmpgSpan' style='display:none'>
                            				<br><input type="text" id="clasHmpgNm" name="clasHmpgNm" title="학급홈페이지명" placeholder='ex)다람쥐,1,2,'>&nbsp;반&nbsp;
                            				<a href="javascript:" id="chNmChkBtn" class="btn_S btn_green">중복검사</a>
                            			</span>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        </div>
					</form>
					
					<div class="ar mgt10">
					  <button class="btn btn_yellow" id="insertclasHmpginfo" type="button">신청하기</button>
                      <button class="btn btn_dark" id="backclasHmpginfo" type="button">돌아가기</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
  <script>
  
	//취소
	$(document).on('click','#backclasHmpginfo',function(){
		 $("#cvHmpgInsertForm").attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChViewList.do').submit();
	});
	
	//등록
	$(document).on('click','#insertclasHmpginfo',function(){
		
		var clasGradeCode = $("#clasGradeCode").val();
		var clasCode  = $(".clasCode").val();
		var clasTmplatId  = $("#clasTmplatId").val();
		var clasHmpgNm    = $("#clasHmpgNm").val();
		var clasHmpgTy    = $("#clasHmpgTy").val();
		
		//템플릿 선택 여부
		if(clasHmpgTy == "H" && clasTmplatId == ""){
			alert("템플릿을 선택해주세요.");
			$("#clasTmplatId").focus();
			return;
		}
		
		//학년 선택여부
		if(clasGradeCode == ""){
			alert("학년을 선택해주세요.");
			$("#clasGradeCode").focus();
			return;
		}
		
		//반 선택여부
		if(clasCode == "" && clasGradeCode != "99"){
			alert("반을 선택해주세요.");
			$("#clasCode").focus();
			return;
		}
		
		//학급홈페이지 이름 직접 입력 시, 체크
		if(clasCode == 'etc' || clasGradeCode == '99'){
			
			if(clasHmpgNm == ""){
				alert("학급홈페이지 반 이름을 입력해주세요.");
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
		
		//학급홈페이지 이름 입력
		if(clasCode != 'etc' && clasGradeCode != '99'){
			var clas_nm = $("#clasCode option:selected").attr('title');
			$("#clasHmpgNm").val(clas_nm);
		}
		
		//학급홈페이지 주소 체크
		if(clasHmpgTy == 'L' && clasHmpgLink == ""){
			alert("학급홈페이지 주소를 입력해주세요.");
			$("#clasHmpgLink").focus();
			return;
		}
		
		if(!confirm("학급홈페이지를 개설 하시겠습니까?")) return;
			
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  $("#cvHmpgInsertForm").serialize(),
			     url : "/<c:out value='${ctx }'/>/cv/clashmpg/insertCvClasHmpgInfo.do",
			 success : function(result){
				 	   var result = JSON.parse(result);
				 	   if ( result.resultAt == 'Y') {
				 		    alert("완료되었습니다.");
						    $("#cvHmpgInsertForm").attr('action','/<c:out value="${ctx}" />/cv/clashmpg/selectChViewList.do').submit();
				 		   
				 	   } else {
				 		  	alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
				 	   }
					   
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
});
	
	//템플릿 미리보기
	$(document).on('click','#viewTmplatBtn',function(){
		 
		if($("#clasTmplatId").val() == ""){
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
				     url : "/<c:out value='${ctx }'/>/cv/clashmpg/selectCvTmplatView.do",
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
	
	//학급홈페이지 타입 선택
	$(".clasHmpgTy").change(function(){
		var hmpgTy = $(this).val();
		$("#clasHmpgTy").val(hmpgTy);
		
		//링크
		if(hmpgTy == 'L'){
			$("#clasHmpgTy1").prop("checked",false);
			$("#clasHmpgTy2").prop("checked",true);
			$("#hmpgLinkSpan").css("display","");
			$("#clasHmpgLink").val("");
			
		//일반	
		}else{
			$("#clasHmpgTy1").prop("checked",true);
			$("#clasHmpgTy2").prop("checked",false);
			$("#hmpgLinkSpan").css("display","none");
			
		}
	});
	
	//학년선택
	$(".clasGradeCodeChk").change(function(){
		var clasGradeCode = $(this).val();
		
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
				
					$.ajax({
					    type : "POST",
					datatype : "json",
					    data :  {
					    		  	 sysId : $("#sysId").val()
					     	,srchGradeCode : $("#clasGradeCode").val()
					    },
					     url : "/<c:out value='${ctx }'/>/cv/clashmpg/selectCvClasAjaxList.do",
					 success : function(result){
						 	   var result = JSON.parse(result);
						 	   if ( result.resultAt == 'Y') {
						 		   var clasList  = result.clasList
								   var addOption = "";
								   //학급 리스트 조회
			 					   if (clasList.length > 0){
			 						   
			 						  for( var cl = 0 ; cl < clasList.length ; cl++){
			 								addOption += "<option value = '"+clasList[cl].clasCode+"' title='"+clasList[cl].clasNm+"'>"+clasList[cl].clasNm+"반</option>";
			 							   }
			 						  
			 					   } else {
			 						   // 학급이 없는 경우 직접 입력
			 						  $("#clasHmpgSpan").css('display','');
			 						  $('#clasHmpgNmYn').val('N');
			 						  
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
	
	//반 선택
	$(".clasCode").change(function(){
		if($(this).val() == 'etc'){
			$("#clasHmpgSpan").css('display','');
			$("#clasHmpgNm").val("");
			$('#clasHmpgNmYn').val('N');
			
		}else{
			$("#clasHmpgSpan").css('display','none');
		}
	});
	
	//학급 중복검사 
	$(document).on('click', '#chNmChkBtn', function() {
		var clasCode = $(".clasCode").val();
		var clasGradeCode = $("#clasGradeCode").val();
		var clasHmpgNm = $("#clasHmpgNm").val();
		
		//학급홈페이지 이름 직접 입력 시, 체크
		if ( clasHmpgNm == "" ){
			 alert("학급홈페이지 반 이름을 입력해주세요.");
			 $("#clasHmpgNm").focus();
			 return;
		}
		
		//url 설정
		var url = "";
		var data = "";
		if ( clasGradeCode == '99' ) {
			  url = "/<c:out value='${ctx }'/>/cl/clas/selectClasHmpgNmChk.do";
			 data = { 
					  clasHmpgNm : $("#clasHmpgNm").val(), 
					  	clasYear : $("#clasYear").val(), 
					  	clasCode : 'etc', 
					       sysId : $("#sysId").val() 
			};
		}
		
		if ( clasGradeCode != '99' && clasCode == 'etc' ) {
			 url = "/<c:out value='${ctx }'/>/cl/clas/selectClasNmChk.do";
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