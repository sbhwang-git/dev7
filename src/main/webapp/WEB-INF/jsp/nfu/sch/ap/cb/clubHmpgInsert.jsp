<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
	//동아리 타입 선택
	$("#clubHmpgTy1").prop("checked",true);
	$("#clubHmpgTy").val($("#clubHmpgTy1").val());
	$("#clubAccesAt2").prop("checked",true);
	$("#clubAccesAt").val($("#clubAccesAt2").val());
	
});
	
</script>
                <!-- 오른쪽 -->
                    <h4 class="tit1">동아리 개설</h4>
                     <h6 class="tit2 mgt20">동아리 정보입력</h6>
                    <form name="clubHmpgInsertForm" id="clubHmpgInsertForm" method="post">
                    	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${caMap.sysId }"/>" />
                    	<input type="hidden" name="clubHmpgTy" id ="clubHmpgTy"  value=""/>
                    	<input type="hidden" name="clubAccesAt" id ="clubAccesAt"  value=""/>
                    	<input type="hidden" name="clubGradeCode" id ="clubGradeCode"   value="moim"/>
                    	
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
		                            <th scope="col">동아리 타입</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clubHmpgTy1" class= "clubHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clubHmpgTy2" class= "clubHmpgTy" value="L"/>링크
                            			<span id = "hmpgLinkSpan" style="display:none">&nbsp;&nbsp;주소:&nbsp;
                            			<input type="text" name = "clubHmpgLink" id = "clubHmpgLink" value="" class="clubHmpgLink" title="링크주소" placeholder="ex)www.example.co.kr" /></span>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">동아리명</th>
                            		<td scope="col">
                            			<input type="text" id="clubHmpgNm" name="clubHmpgNm" class="clubHmpgNm" title="동아리명">
                            		</td>
                            		<th scope="col">템플릿</th>
                            		<td scope="col">
                            			<select name="clubTmplatId" id="clubTmplatId" class="clubTmplatId" title="템플릿을 선택해주세요" style="width:200px;">
                                        <c:forEach var="tmplat" items="${tmplatList }">
                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>"><c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
                                        </c:forEach>
                                        </select>
                            			&nbsp;<a href="javascript:" id="viewTmplatBtn" class="btn_M btn_sky">미리보기</a> 
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">동아리장</th>
                            		<td scope="col">
	                            		<input type="text" class="clubMberId" id="clubMberId" name="clubMberId" value="" placeHolder="회원검색을 해주세요." readOnly/>&nbsp;
	                            		<a href="javascript:" class="btn_M btn_green srchChMngrBtn" id="srchChMngrBtn">회원검색</a>
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clubAccesAt1" class= "clubAccesAt" value="Y" title="비회원 접속 가능"/>YES&nbsp;&nbsp;
                            			<input type= "radio"  id = "clubAccesAt2" class= "clubAccesAt" value="N" title="회원만 접속"/>NO
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">동아리 구분</th>
                            		<td scope="col">
                            			<select id="clubSe" name="clubSe">
                            				<c:if test="${empty clubMenuList }">
	                            				<option value="">전체</option>
                            				</c:if>
                            				<c:forEach var="clubMenuList" items="${clubMenuList }">
                            					<option value="<c:out value="${clubMenuList.menuId}"/>"><c:out value="${clubMenuList.menuNm}"/> (<c:out value="${clubMenuList.menuId}"/>)</option>
                            				</c:forEach>
                            			</select>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        
					</form>
					
					<div class="ar mgt10">
					  <button class="btn btn_blue" id="insertclubHmpginfo" type="button">등록</button>
                      <button class="btn btn_dark" id="backclubHmpginfo" type="button">취소</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
                    
					<!-- 동아리장 선택  -->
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
	$(document).on('click','#backclubHmpginfo',function(){
		 $("#srchHmpgInfoForm").attr('action','/apple/cb/club/selectClubHmpgList.do').submit();
	});
	
	//등록
	$(document).on('click','#insertclubHmpginfo',function(){
		
		var clasTmplatId  = $("#clubTmplatId").val();
		var clubHmpgNm    = $("#clubHmpgNm").val();
		var clubHmpgTy    = $("#clubHmpgTy").val();
		var clasMberId    = $("#clubMberId").val();
		
		//템플릿 선택 여부
		if( clubHmpgTy == "H" && clasTmplatId == "" ){
			alert("템플릿을 선택해주세요.");
			$("#clubTmplatId").focus();
			return;
		}
		var clubHmpgNm = $("#clubHmpgNm").val();
		if ( clubHmpgNm == "" ){ 
			 alert("동아리명을 해주세요.");
			 $("#clubHmpgNm").focus();
			 return;				
		}
		
		//동아리 주소 체크
		if( clubHmpgTy == 'L' && clubHmpgLink == "" ){
			alert("동아리 주소를 입력해주세요.");
			$("#clubHmpgLink").focus();
			return;
		}
		
		//동아리장 체크
		if( clasMberId == ""){
			alert("동아리장를 선택해주세요.");
			$("#clubMberId").focus();
			return;
		}
		
		if(!confirm("동아리를 개설 하시겠습니까?")) return;
			
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  $("#clubHmpgInsertForm").serialize(),
			     url : "/apple/cb/club/insertClubHmpgInfo.do",
			 success : function(result){
				 
				 	    var result = JSON.parse(result);
				 	    if(result.resultAt == 'Y'){
				 	    	alert("완료되었습니다.");
							$("#srchHmpgInfoForm").attr('action','/apple/cb/club/selectClubHmpgList.do').submit(); 	
							
				 	    }else{
				 	    	alert("오류가 발생하였습니다.\n관리자에게 문의하세요."); 	
				 	    }
					   
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
	});
		
	//동아리장 선택
	$(".srchChMngrBtn").click(function(){
			
		$.ajax({
			
		   type : "post",
			url : "/apple/cb/club/selectCbMberList.do",
	       data : { 
			sysId : $("#sysId").val(),
	   clubHmpgId : $(this).attr("data-id"),
	   insertTy : "Y"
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
		if ( $("#clubTmplatId").val() == "" ){
			alert("템플릿을 선택해주세요.");
			$("#clubTmplatId").focus();
			return;
			
		} else {
			
			 $.ajax({
				    type : "POST",
				datatype : "json",
				    data :  {
				    		  tmplatId : $("#clubTmplatId").val()
				    },
				     url : "/apple/cb/club/selectTmplatView.do",
				 success : function(result){
					 	   $(".viewTmplatDiv").html(result);
				  },
				  error  : function(data) {   
						   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});	
		}
		
	});
	
	//동아리 타입 선택
	$(".clubHmpgTy").change(function(){
		var hmpgTy = $(this).val();
		$("#clubHmpgTy").val(hmpgTy);
		
		if ( hmpgTy == 'L' ){
			$("#clubHmpgTy1").prop("checked",false);
			$("#clubHmpgTy2").prop("checked",true);
			$("#hmpgLinkSpan").css("display","");
			$("#clubHmpgLink").val("");
			$("#clubTmplatId").val("");
			$("#clubTmplatId").attr("disabled","true");
			
		} else {
			$("#clubHmpgTy1").prop("checked",true);
			$("#clubHmpgTy2").prop("checked",false);
			$("#hmpgLinkSpan").css("display","none");
			$("#clubTmplatId").removeAttr("disabled");
			$("#clubTmplatId").val("00081").attr("selected","selected");
		}
	});
	
	//비회원 접속 여부 선택
	$(".clubAccesAt").change(function(){
		var clubAccesAt = $(this).val();
		$("#clubAccesAt").val(clubAccesAt);
		
		if (clubAccesAt == 'Y'){
			$("#clubAccesAt1").prop("checked",true);
			$("#clubAccesAt2").prop("checked",false);
			
		} else {
			$("#clubAccesAt1").prop("checked",false);
			$("#clubAccesAt2").prop("checked",true);
		}
		$("#clubAccesAt").val(clubAccesAt);
		
	});
	
	
	
</script>