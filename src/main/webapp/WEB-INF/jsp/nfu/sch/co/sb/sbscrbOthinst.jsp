<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/sb/member.css">

<script type="text/javascript">
	 $(document).ready(function(){
		if ( $('#pageTitle').text() == null || $('#pageTitle').text() == ""){
			$('#pageTitle').text("가입신청");
		}
	 });
</script>
<!-- 서브콘텐츠 -->
<!-- 03 회원가입 : 회원정보입력 -->

<div class="join_wrap_main">

	<!-- 회원가입단계 -->
	<div class="step">
		<ul class="othinst">
			<li>01 약관동의<span class="bar"></span></li>
			<li class="on">02 회원정보 입력<span class="bar"></span></li>
		</ul>
	</div>

	<!--//회원가입단계 -->
	<form id="insertMberTyForm" name="insertMberTyForm" method="POST">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"> 
		<input type="hidden" id="insttCode" name="insttCode" value="<c:out value="${sysInfo.insttCode }"/>"> 
		<input type="hidden" id="insttTy" name="insttTy" value="<c:out value="${sysInfo.insttTy }"/>"> 
		<input type="hidden" id="insttGrad" value="<c:out value="${sysInfo.insttGrad}"/>">
		<input type="hidden" id="chldrnCnt" name="chldrnCnt" value=""> 
		 
		<fieldset>
			<legend>정보입력</legend>
			<div class="tbl_frm">
				<h2 class="tit ">회원정보 입력</h2>
				<p class="txt_con">회원가입을 하시면 다양한 서비스를 이용할 수 있습니다.</p>
				<div class="join_table">
					<table>
						<caption>개인정보 입력</caption>
						<colgroup>
							<col style="width: 20%">
							<col style="width: 80%">
						</colgroup>
						<tbody>
							<tr>
								<th scope="row"><label for="user_id">* 아이디</label></th>
								<td>
									<input type="text" name="mberId" id="mberId" value="<c:out value="${mberInfo.mberId }"/>" class="frm_input" readOnly >
								</td> 
							</tr>
							<tr>
								<th scope="row"><label for="name">* 성명</label></th>
								<td>
									<input type="text" name="mberNm" id="mberNm" value="<c:out value="${mberInfo.mberNm }"/>" class="frm_input" readOnly >
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="affili">* 기관</label></th>
								<td>
									<input type="text" name="insttNm" id="insttNm" value="<c:out value="${sysInfo.sysNm }"/>"  class="frm_input" readOnly >
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="class">* 회원 구분</label></th>
								<td>
									<select name="mberTy" id="mberTy">
									  <option value="">선택</option>
									  <c:forEach var="mberTy" items="${mberTyList }">
										 <option value="<c:out value="${mberTy.cmmnDetailCode }"/>" title="<c:out value="${mberTy.cmmnDetailCodeNm }"/>">
										 	<c:out value="${mberTy.cmmnDetailCodeNm }"/>
										 </option>
									  </c:forEach>
									</select>
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="name">* 학년 </label></th>
								<td>
									<select name="clsf" id="clsf" class="clsf" title="학년" style="width:100px;">
                            			<option value='' title='선택'>선택</option>
                                    </select>
                                    <input type="text" class="frm_input" title="직접입력란" id= "etcClsf" name="etcClsf" value="" style="display:none">
                                    <p class="pc_red">회원구분을 먼저 선택해주세요.</p>
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="name">* 부서/반 </label></th>
								<td>
									<select name="dept" id="dept" class="dept" title="부서/반" style="width:100px;">
                            			<option value='' title='선택'>선택</option>
                                    </select>
                                    <input type="text" class="frm_input" title="직접입력란" id= "etcDept" name="etcDept" value="" style="display:none">
                                    <p class="pc_red">회원구분을 먼저 선택해주세요.</p>
								</td>
							</tr>
							<tr >
								<th scope="row"> 보호자(법정대리인)명</th>
								<td>
									<input type="text" name="prtctorNm" id="prtctorNm" value="" class="frm_input"  >
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="name">자녀명</label></th>
								<td class="chldrnTd">
									<br><a href="javascript:" id="srchChldrnBtn" class="btn_frm" >자녀추가</a><br><br>
								</td>
							</tr>
							<tr>
								<th scope="row">번호</th>
								<td>
									<input type="text" name="stdntNo" id="stdntNo" value="" class="frm_input"  >
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
			
			<p class="btn_st3 ac mgt20">
				<a href="javascript:" id = "insertBtn" class="blue btn_blue">가입</a>
			    <a href="javascript:" id = "cancelBtn" class="blue_l btn_red">취소</a>
			</p>
		</fieldset>
	</form>
</div>

<!-- //03 회원가입 : 회원정보입력 -->
	<script type="text/javascript">
	
	//취소
	$(document).on("click", ".backBtn", function() {
		location.href = "/<c:out value="${ctx }"/>/main.do";
	});
	
	//자녀 추가 
	var addCnt = 0;
	$(document).on("click", "#srchChldrnBtn", function() {
		
		addCnt++;
		var addTd = $(".chldrnTd span").length
		if (addTd > 10) {
			alert("최대 10명까지 추가 가능합니다.");
			return;
			
		} else {
			
			var addTrList = "";
			addTrList += "<span data-sn='"+addCnt+"'>"
			addTrList += "  <input type='text' class='frm_input ac' id='chldrnGrade"+addCnt+"' name='chldrnGrade/"+addCnt+"' value='' title='학년' placeHolder='예시)1,2,사슴'/>&nbsp;학년&nbsp;&nbsp;";
			addTrList += "  <input type='text' class='frm_input ac' id='chldrnClas"+addCnt+"' name='chldrnClas/"+addCnt+"' value='' title='반' placeHolder='예시)1,2,다람쥐'/>&nbsp;반&nbsp;&nbsp;";
			addTrList += "  이름&nbsp;<input type='text' class='frm_input ac' id='chldrnNm"+addCnt+"' name='chldrnNm/"+addCnt+"' value='' title='이름' placeHolder='예시)김XX'/>";
			addTrList += "  <a href='javascript:' id='chldrnCancelBtn' class='btn_S btn_red'>취소</a>";
			addTrList += "</span>"
			
			$(".chldrnTd").append(addTrList);
			
		}
		
	});
	
	//자녀 추가 취소 
	$(document).on('click', '#chldrnCancelBtn', function() {
		$(this).closest("span").remove();
	});
	
	//회원구분선택
	$("#mberTy").change(function(){
		var mberTy = $("#mberTy").val();
		
		$("#clsf").attr('disabled', false);
		$("#clsf").val("");
		
		$("#dept").attr('disabled', false);
		$("#dept").val("");
		
		$("#etcDept").css('display', 'none');
		$("#etcDept").val('');
		
		if ( mberTy == "" ) {
			 alert("회원 구분을 선택해주세요.");
			 $("#mberTy").focus();
			 return;
			 
		//담임교사, 학생 선택	 
		} else if ( mberTy == 5 || mberTy == 8 ) {
		
			//직급리스트 호출 
			addClsfList('clasGradeCode');
			 
		//교직원 선택
		} else if ( mberTy == 3 || mberTy == 4) {
			
			//직급리스트 호출
			addClsfList('memberClsf');
			
			//부서리스트 호출
			addDeptList('mberDept');
			
			
		//학부모, 졸업생
		} else {
			
			//직급리스트 호출
			addClsfList('memberClsf');
			
			//부서리스트 호출
			addDeptList('mberDept');
		}
		
	});
	
	//직급, 학년 리스트 호출
	function addClsfList ( cmmnCode ){
		
		//공통상세코드 리스트 호출
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		     	cmmnCode : cmmnCode,
		     	insttGrad : $("#insttGrad").val()
		    },
		     url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectClsfList.do",
		 success : function(result){
			 		var resultMap  = JSON.parse(result);
				   if ( resultMap.resultAt == 'Y') {
					    var codeList = resultMap.clsfList;
					    var addOption = "";
					    
					    if ( codeList.length > 0 ) {
					    	 addOption += "<option value='' title='선택'>선택</option>";
					    	 
					    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
								  
							  	if ( codeList[cd].cmmnDetailCode != 99 ) {
							  		addOption += "<option value = '"+codeList[cd].cmmnDetailCode+"' title='"+codeList[cd].cmmnDetailCode+"'>"+codeList[cd].cmmnDetailCodeNm+"</option>";	
							  	}
							  	
						  	 } 
					    	 
					    	 if ( cmmnCode != 'clasGradeCode') {
						    		addOption += "<option value='etc' title='직접입력'>직접입력</option>";
						     }
					    	
					    } else {
					    	addOption = "<option value='' title='선택'>선택</option>";
					    }
					    
					   	$("#clsf").html(addOption);
					   	
				   } else {
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				   }
				   
				   	
		  },
		  error  : function(data) {   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
		
  };
  
	//부서리스트 호출
	function addDeptList ( cmmnCode ){
		
		//공통상세코드 리스트 호출
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		     	cmmnCode : cmmnCode
		    },
		     url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectClsfList.do",
		 success : function(result){
			 
				   var resultMap  = JSON.parse(result);
				   if ( resultMap.resultAt == 'Y') {
					    var codeList = resultMap.clsfList;
					    var addOption = "";
					    if ( codeList.length > 0 ) {
					    	 addOption += "<option value='' title='선택'>선택</option>";
					    	
					    	for ( var cd = 0 ; cd < codeList.length ; cd++) {
						  		addOption += "<option value = '"+codeList[cd].cmmnDetailCode+"' title='"+codeList[cd].cmmnDetailCode+"'>"+codeList[cd].cmmnDetailCodeNm+"</option>";	
					  		}
					    	
					    	addOption += "<option value='etc' title='직접입력'>직접입력</option>";
					    	
					    } else {
					    	addOption = "<option value='' title='선택'>선택</option>";
					    }
							  
					   	$("#dept").html(addOption);
					   	
				   } else {
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				   }
				   
				   	
		  },
		  error  : function(data) {   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
		
  };
		
  
	//학년 선택 시 - 부서/반 설정
	$("#clsf").change(function(){
		var mberTy = $("#mberTy").val();
		
		//담임교사, 학생 선택
		if ( mberTy == 5 || mberTy == 8 ) {
			
			 //학글리스트 호출
			 addClasList();
			 $("#etcDept").css('display', 'none');
			 $("#etcDept").val('');
			    
	    } else {
	    
	    	var clsf = $(this).val();
	    	
	    	//직접입력 선택
	    	if ( clsf == 'etc') {
	    		$("#etcClsf").css('display', '');
	    	} else {
	    		$("#etcClsf").css('display', 'none');
	    	}
	    	$("#etcClsf").val('');
	    	
	    }
		
	});
	
	//부서/반 선택
	$("#dept").change(function(){
		
		var dept = $(this).val();
		//직접입력 선택
    	if ( dept == 'etc') {
    		$("#etcDept").css('display', '');
    	} else {
    		$("#etcDept").css('display', 'none');
    	}
    	$("#etcDept").val('');
	    	
	});
	
	//학급 리스트 호출
	function addClasList() {
		
		//학년 값 체크
		var grade =  $("#clsf").val();
		
		var addOption = "";
			addOption += "<option value='' title='선택'>선택</option>";
		
		if ( grade != '00' ) {
			
				for ( var cl = 1 ; cl <= 15 ; cl++) {
						addOption += "<option value = '"+cl+"' title='"+cl+"반'>"+cl+"반</option>";
				}
					addOption += "<option value='etc' title='직접입력'>직접입력</option>";
			
			
		} else {
			addOption += "<option value='etc' title='직접입력'>직접입력</option>";
			
		}
 		$("#dept").html(addOption);
 					  
	} 
	
	//가입 신청
	$(document).on("click", "#insertBtn", function() {
		
	if (!confirm('회원가입을 하시겠습니까?')) return;
						
	 var mberTy = $("#mberTy").val();
			
	 if ( mberTy == "") {
		  alert("회원 구분을 선택해주세요.");
		  $("#mberTy").focus();
		  return;
	 }
	 
	 /** 자녀 유효성 체크 */
		var addCntData = "";
		$('.chldrnTd span').each(function(idx) {
			if (idx == 0) {
				addCntData = $(this).attr('data-sn');
			} else {
				addCntData += ":" + $(this).attr('data-sn');
			}
		});
		
		if ( addCntData != "" ) {
				
			var cntDataChk = addCntData.split(':');
			for (var ad = 0; ad < cntDataChk.length; ad++) {
				
				if ($("#chldrnGrade" + cntDataChk[ad]).val() == "") {
					alert("학년을 입력해주세요");
					$("#chldrnGrade" + cntDataChk[ad]).focus();
					return;
				}
				
				if ($("#chldrnClas" + cntDataChk[ad]).val() == "") {
					alert("반을 입력해주세요.");
					$("#chldrnClas" + cntDataChk[ad]).focus();
					return;
				}
				
				if ($("#chldrnNm" + cntDataChk[ad]).val() == "") {
					alert("자녀명을 입력해주세요.");
					$("#chldrnNm" + cntDataChk[ad]).focus();
					return;
				}
			}
			
			$("#chldrnCnt").val(addCntData);
			
		} else {
			$("#chldrnCnt").val("N");
		}
		
		/** 자녀 유효성 체크 종료*/

	 $.ajax({
		type : "POST",
		 url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertMberTy.do",
	datatype : "json",
	    data : $("#insertMberTyForm").serialize(),
	 success : function(data) {
		var resultMap = JSON.parse(data);
			   
	    if ( resultMap.resultAt == 'Y' ) {
			 alert("가입이 완료되었습니다.\n다시 로그인해주세요.");
			 location.href = "/<c:out value="${ctx }"/>/lo/login/loginPage.do";
					
		} else {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
					
	},
	 error  : function(data) {   
		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
 });
										
});				

		
	</script>
