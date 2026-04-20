<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.clasSysIdDrop{width: 165px !important;}
.addClasBtnDiv{float:right;}
.addClasTbody{text-align:center;}
.clasTbody{text-align:center;}
</style>
<script>
$(document).ready(function(){
	
	//학급홈페이지 타입 선택
	var clasHmpgTy = "<c:out value="${chInfo.clasHmpgTy}"/>";
	if(clasHmpgTy == 'L'){
		$("#clasHmpgTy2").prop("checked",true);
		$("#hmpgLinkSpan").css("display","");
		
	}else{
		$("#clasHmpgTy1").prop("checked",true);
		$("#hmpgLinkSpan").css("display","none");
		//템플릿 선택
		$("#clasTmplatId").val("<c:out value="${chInfo.clasTmplatId}"/>").attr("selected","selected");
	}
	
    //비회원 접속여부 선택
	var clasAccesAt = "<c:out value="${chInfo.clasAccesAt}"/>";
	if(clasAccesAt == 'Y'){
		$("#clasAccesAt1").prop("checked",true);
	}else{
		$("#clasAccesAt2").prop("checked",true);
	}
	//반 선택
	setClasList();
	
	$('#pageTitle').text("기본정보");
	$('#subContent h1').text("기본정보");
	$('#subContent p strong ').text("학급홈페이지 관리");
	
});

</script>
                	<!-- 오른쪽 -->
                    <form method="post" name="cvClasHmpgInfoForm" id ="cvClasHmpgInfoForm" method="post">            
                   		<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                    	<input type="hidden" name="clasHmpgTy" id ="clasHmpgTy"  value="<c:out value="${chInfo.clasHmpgTy}"/>"/>
                    	<input type="hidden" name="clasAccesAt" id ="clasAccesAt"  value="<c:out value="${chInfo.clasAccesAt}"/>"/>
                    	<input type="hidden" name="clasHmpgId" value="<c:out value="${chInfo.clasHmpgId}"/>"/>
                    	<input type="hidden" name="clasYear" id="clasYear" value="<c:out value="${chInfo.clasYear}"/>" />
                    	<input type="hidden" name="srchClasYear" value="<c:out value="${chInfo.clasYear}"/>" />
                    	<input type="hidden" name="clasOperAt" id ="clasOperAt"  value="<c:out value="${chInfo.clasOperAt}"/>"/>
                    	<input type="hidden" name="clasHmpgNmYn" id ="clasHmpgNmYn"  value="N"/>
                    	<input type="hidden" name="clasGradeCode" id ="clasGradeCode"   value="<c:out value="${chInfo.clasGradeCode}"/>"/>
                    	
                    	<div class="clasHmpg_List">
                        <table>
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:40%;">
	                            <col style="width:15%;">
	                            <col style="width:30%;">
                            </colgroup>
                             <tbody class = "chInfoTb" >
                            	<tr>
                            		<th scope="col">학교명</th>
                            		<td scope="col" >
                            	    	<c:out value="${chInfo.sysNm }"/>
		                            </td>
		                            <th scope="col">타입 선택</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clasHmpgTy1" class= "clasHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clasHmpgTy2" class= "clasHmpgTy" value="L"/>링크
                            			<span id = "hmpgLinkSpan" style="display:none">
                            			<br><br>
                            			링크주소:<input type="text" name = "clasHmpgLink" id = "clasHmpgLink" value="<c:out value="${chInfo.clasHmpgLink }"/>" class="clasHmpgLink" title="링크주소" placeholder="ex)http://www.example.co.kr" /></span>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">학년 선택</th>
                            		<td scope="col">
                            		<c:choose>
										<c:when test="${fn:contains(chInfo.clasGradeCode, 'c')}">
											<c:choose>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '08')}">
													<c:set var="gradeCode" value="${chInfo.clasGroupClass} - ${fn:replace(fn:replace(chInfo.clasGradeCode,'c08',''),'c',',')}"/>
												</c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '202')}">
													<c:set var="gradeCode" value="초등학교 - ${fn:replace(chInfo.clasGradeCode,'202c','')}"/>
												</c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '203')}">
													<c:set var="gradeCode" value="중학교 - ${fn:replace(chInfo.clasGradeCode,'203c','')}"/>
												</c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '204')}">
												<c:set var="gradeCode" value="고등학교 - ${fn:replace(chInfo.clasGradeCode,'204c','')}"/>
												</c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '205')}">
													<c:set var="gradeCode" value="전공과 -${chInfo.clasGroupClass} ${fn:replace(chInfo.clasGradeCode,'205c','')}"/>
												</c:when>
												<c:otherwise>
													<c:set var="gradeCode" value="${fn:replace(chInfo.clasGradeCode,'c',',')}"/>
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
												<c:when test="${fn:contains(chInfo.clasGradeCode, '00')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "00", "유치원")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '101')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "101", "유치원 - 1세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '102')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "102", "유치원 - 2세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '103')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "103", "유치원 - 3세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '104')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "104", "유치원 - 4세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '105')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "105", "유치원 - 5세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '106')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "106", "유치원 - 6세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '107')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "107", "유치원 - 7세")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '07')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "07", "특수학급")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '201')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "201", "유치원")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '202')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "202", "초등학교")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '203')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "203", "중학교")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '204')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "204", "고등학교")}' /></c:when>
												<c:when test="${fn:contains(chInfo.clasGradeCode, '205')}"><c:out value='${fn:replace(chInfo.clasGradeCode, "205", "전공과")}' /></c:when>
												<c:otherwise>
					 							<c:out value="${chInfo.clasGradeCode}" />&nbsp;학년
												</c:otherwise>
											</c:choose>
										</c:otherwise>
									</c:choose>
                            		</td>
                            		<th scope="col">템플릿 선택</th>
                            		<td scope="col">
                            			<select name="clasTmplatId" id="clasTmplatId" class="clasTmplatId" title="템플릿을 선택해주세요" style="width:100px;">
                                        <c:forEach var="tmplat" items="${tmplatList }">
                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" <c:if test="${tmplat.cmmnDetailCode eq chInfo.clasTmplatId }">selected</c:if> >
                                        	<c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
                                        </c:forEach>
                                        </select>
                            			&nbsp;&nbsp;<button type="button" id="viewTmplatBtn" class="btn_S btn_green" >미리보기</button> 
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">반 선택</th>
                            		<td scope="col">
                            			<c:set var="classNm" value="반" />
                            			<c:forEach var="dept" items="${deptList }">
                            				<c:if test="${dept.clasCode eq chInfo.clasCode }">
                            					<c:if test="${fn:contains(dept.clasNm,'반')}"><c:set var="classNm" value="" /></c:if>
                            					<c:set var="mydept" value="${dept.clasNm }" />
                            				</c:if>
                            			</c:forEach>
 										<input type="hidden" name="clasCode" id="clasCode" value="${chInfo.clasCode }">
 										<!-- 기본정보 화면 조회 시 반 정보 노출되도록 수정  -->
                            			<span title="학급을 선택해주세요" style="width:100px;">
                            				<c:if test="${not empty mydept }">${mydept }${classNm }</c:if>
                            				<c:if test="${empty mydept }">${chInfo.clasHmpgNm }${classNm }</c:if>
                            			</span>
<!-- 	                            		<select name="clasCode" id="clasCode" class="clasCode" title="학급을 선택해주세요" style="width:100px;"> -->
<!-- 	                            		 <option value='' title='선택'>선택</option> -->
<!-- 	                            		</select> -->
                            			<span id = 'clasHmpgSpan' style='display:none'><input type="text" id="clasHmpgNm" name="clasHmpgNm" class="input_w30" value="<c:out value="${chInfo.clasHmpgNm }"/>" title="학급홈페이지명">&nbsp;반
                            			<input type="hidden" id="oriHmpgNm"  class="clasHmpgNm" value="<c:out value="${chInfo.clasHmpgNm }"/>" title="학급홈페이지명">
                            			<a href="javascript:" id="chNmChkBtn" class="btn_S btn_green">중복검사</a>
                            			</span>
                            			
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<input type= "radio" id = "clasAccesAt1" class= "clasAccesAt" value="Y" title="비회원 접속 가능"/>YES&nbsp;&nbsp;
                            			<input type= "radio" id = "clasAccesAt2" class= "clasAccesAt" value="N" title="회원만 접속"/>NO
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">운영여부</th>
                            		<td scope="col">
                            			<c:choose>
                            			 <c:when test="${chInfo.clasOperAt eq 'W' }">승인대기</c:when>
                            			 <c:when test="${chInfo.clasOperAt eq 'O' }">운영중</c:when>
                            			 <c:when test="${chInfo.clasOperAt eq 'S' }">운영정지</c:when>
                            			 <c:when test="${chInfo.clasOperAt eq 'C' }">폐쇄</c:when>
                            			</c:choose>
                            		</td>
                            		<th scope="col">관리자 아이디</th>
                            		<td scope="col">
                            			<c:out value="${chInfo.clasMberId }"/>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                      </div>
	               </form>
	               
	               <div class="ar mgt10">
					  <button class="btn btn_yellow" id="insertclasHmpginfo" type="button">저장</button>
					  <button class="btn btn_dark" id="backclasHmpginfo" type="button">취소</button>
                   </div>  
                    
                    <!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
                    
<script>
//취소
$(document).on('click','#backclasHmpginfo',function(){
	$("#cvClasHmpgInfoForm").attr('action',"/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgManage.do").submit();
});

//수정
$(document).on('click','#insertclasHmpginfo',function(){
	
	var clasGradeCode = $("#clasGradeCode").val();
	var clasCode      = $(".clasCode").val();
	var clasTmplatId  = $("#clasTmplatId").val();
	var clasHmpgNm    = $("#clasHmpgNm").val();
	var clasHmpgTy    = $("#clasHmpgTy").val();
	var clasHmpgLink  = $("#clasHmpgLink").val();
	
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
		var oriHmpgNm =$("#oriHmpgNm").val();
		if ( clasHmpgNm != oriHmpgNm ) {
			
				if ( clasHmpgNmYn == "N" ){ 
				 	 alert("중복검사를 해주세요.");
				 	 $("#clasHmpgNm").focus();
				     return;				
				}
			
		}
		
	}
	//학급홈페이지 이름 입력
/* 	if(clasCode != 'etc' && clasGradeCode != '99'){
		var clas_nm = $("#clasCode option:selected").attr('title');
		$("#clasHmpgNm").val(clas_nm);
	} */
	//학급홈페이지 주소 체크
	if(clasHmpgTy == 'L' && clasHmpgLink == ""){
		alert("학급홈페이지 주소를 입력해주세요.");
		$("#clasHmpgLink").focus();
		return;
	}
	
	if(!confirm("학급홈페이지 정보를 저장 하시겠습니까?")) return;
	
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#cvClasHmpgInfoForm").serialize(),
		     url : "/${ctx}/cv/clashmpg/updateChBaseInfo.do",
		 success : function(result){
			 	if ( result == 0 ) {
			 		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			 	} else {
			 		
			 		if ( clasHmpgTy != 'L' ){
			 			alert("완료되었습니다.");
				 	    $("#cvClasHmpgInfoForm").attr('action', '/<c:out value='${ctx}'/>/cv/clashmpg/selectCvHmpgInfo.do').submit();	
			 		} else {
			 			window.close();
			 		}
			 	    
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
	}else{
		 $.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			    		  tmplatId : $("#clasTmplatId :checked").val()
			    },
			    url : "/${ctx}/cv/clashmpg/selectCvTmplatView.do",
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
	if(hmpgTy == 'L'){
		$("#clasHmpgTy1").prop("checked",false);
		$("#clasHmpgTy2").prop("checked",true);
		$("#hmpgLinkSpan").css("display","");
		
	}else{
		$("#clasHmpgTy1").prop("checked",true);
		$("#clasHmpgTy2").prop("checked",false);
		$("#hmpgLinkSpan").css("display","none");
		$("#clasHmpgLink").val("");
	}
	
});

function clasTmpChk( hmpgTy ){
	
}

//비회원 접속 여부 선택
$(".clasAccesAt").change(function(){
	var clasAccesAt = $(this).val();
	$("#clasAccesAt").val(clasAccesAt);
	if(clasAccesAt == 'Y'){
		$("#clasAccesAt1").prop("checked",true);
		$("#clasAccesAt2").prop("checked",false);
	}else{
		$("#clasAccesAt1").prop("checked",false);
		$("#clasAccesAt2").prop("checked",true);
	}
});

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
		if(clasGradeCode == '99'){
			$("#clasHmpgSpan").css('display','');
			$("#clasCode").css('display','none');
		}else{ //학년 선택
			$("#clasHmpgSpan").css('display','none');
			$("#clasCode").css('display','');
	   }
	   //반(학급) 리스트 불러오기`
       setClasList();	
		
	}else{
		//학년을 선택 안했을 경우
		alert("학년을 선택해주세요");
		$("#clasHmpgSpan").css('display','none');
		var addOption = "<option value='' title='선택'>선택</option>";			
		$(".clasCode").html(addOption);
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
	     url : "/${ctx}/cv/clashmpg/selectCvClasAjaxList.do",
	 success : function(result){
		 var result = JSON.parse(result);
		 if ( result.resultAt == 'Y' ) {
			   var clasList  = result.clasList;
			   var addOption = "";
			   //학급 리스트 조회
				   if(clasList.length > 0){
					  var clasCode = "<c:out value="${chInfo.clasCode}"/>";
					  var selectedObj  = "";
					  
					  for( var cl = 0 ; cl < clasList.length ; cl++){
						 if(clasCode == clasList[cl].clasCode){
							"<span>"+clasList[cl].clasNm+"반</span>"
						 }
					 }   
					  
				   } else {// 학급이 없는 경우 직접 입력
					  $("#clasHmpgSpan").css('display','');		
					  $("#clasHmpgNm").val('')
					  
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
	
};

//반 직접입력
$(".clasCode").change(function(){
	if($(this).val() == 'etc'){
		$("#clasHmpgSpan").css('display','');
		$("#clasHmpgNm").val("");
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
	alert($("#clasHmpgNm").val());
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