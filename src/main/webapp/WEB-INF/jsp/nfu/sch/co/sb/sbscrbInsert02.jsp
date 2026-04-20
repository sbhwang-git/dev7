<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%-- 로그인체크 --%>
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<%-- //로그인체크 --%>

<c:set var="sysInfoKey" value="${ssId }_SSsysInfo_${ctx }" />	
<c:set var="SSsysInfo" value="${sessionScope[sysInfoKey]}" />


<style>

.joinCont .box_agree .agrScroll {height:auto}
.chldrnTxt {width: 425px;  margin-top: 20px;}

@media (max-width: 560px) {
.chldrnTxt {position:inherit; margin-top: 20px;margin-bottom:10px;}
}

</style>

<c:choose>
<c:when test="${empty sessionScope[loginInfo]}">
	<script>
		$(document).ready(function(){
			alert("학교회원가입은 통합로그인 후 이용가능합니다.");
			location.href = "${loginLinkUrl}";
		});
	</script>
</c:when>
<c:otherwise>

<script>
	$(document).ready(function(){
		if("<c:out value='${SSsysInfo.webUseAt}'/>" === 'Y'){
			$('#page_title_wb').text("회원가입");
			$('#side_content_wb h1').text("회원가입");
		}else{
			$('#pageTitle').text("회원가입");
			$('#sideContent h1').text("회원가입");
		}
		
		addClsfList('clasGradeCode');
	});
</script>

	
<!-- 서브콘텐츠 -->
<!-- 02 회원가입 : 회원정보입력 -->
<div class="joinCont">

	<!-- 회원가입단계 -->
<!-- 	<div class="memjoin_steps">
		<ul>
			<li class="step1"><span><em>STEP 01</em>약관동의</span></li>
			<li class="step2 on"><span><em>STEP 02</em>회원정보입력</span></li>
			<li class="step3"><span><em>STEP 03</em>가입완료</span></li>
		</ul>
	</div> -->
	
	<div class="box_agree">
		<div class="agrScroll">
			<ul>
			<li><span ><c:out value="${sysInfo.insttNm }"/>는 학교 누리집 회원가입을 위하여 아래와 같이 개인정보를 수집‧이용하고 있습니다. 내용을 자세히 읽으신 후 동의 여부를 결정하여 주십시오.</span></li>
			
				<li><span>1. 수집 목적 : 학교 누리집 회원제 서비스 및 학급 누리집 운영</span></li>
				<li><span>2. 수집 항목</span>
					<ol>
						<li>&nbsp;&nbsp;&nbsp;▪&nbsp;공통 : 아이디, 성명, 소속학교</li>
						<li>&nbsp;&nbsp;&nbsp;▪&nbsp;학생: (필수)학년,반 (선택)번호</li>     
						<li>&nbsp;&nbsp;&nbsp;▪&nbsp;학부모: (선택)자녀 성명, 학년, 반</li>
					</ol>
				</li>
				<li><span><b style="font-size:17px;">3.&nbsp;</b><b style="font-size: 20px;text-decoration: underline;">보유 및 이용기간: 2년, 회원탈퇴 시 까지</b></span></li>
				<li><span>4. 동의를 거부할 권리가 있습니다. 필수항목 거부 시 회원가입이 제한되어 학교 누리집 회원제 서비스 및 학급 누리집 서비스를 이용할 수 없으며, 선택항목 거부 시에는 학급 누리집 서비스의 일부가 원활하지 않을 수 있습니다.
</span></li>
			</ul>
		</div>
		<p class="ta_r"><input type="checkbox" name="agr1" id="agr1" class="agr_chk"> <label for="agr1">학교 누리집 이용을 위한 개인정보 수집 및 이용에 동의합니다.</label></p>
	</div>
	<!--//회원가입단계 --> 
	<form id="sbscrbInsertForm" name="sbscrbInsertForm">
		<input type="hidden" id="telno" name="telno" value=""> 
		<input type="hidden" id="mbtlnum" name="mbtlnum" value="">
		<input type="hidden" id="email" name="email" value="">
		<input type="hidden" id="mberPassword" name="mberPassword" value="">
		<input type="hidden" id="chkIdAt" name="chkIdAt" value=""> 
		<input type="hidden" id="chldrnCnt" name="chldrnCnt" value=""> 
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx}"/>">
		<input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${sysInfo.sysNm}"/>">
		<input type="hidden" id="sklstfTy" name="sklstfTy" value="<c:out value="${sbscrbInfo.sklstfTy}"/>">			
		<input type="hidden" id="insttGrad" value="<c:out value="${sysInfo.insttGrad}"/>">			
		<input type="hidden" name="ChldrnaddCnt" id="ChldrnaddCnt" value="0">
		<input type="hidden" id="dplctCheck" value="N">
		<input type="hidden" id="clasGroupClass" name="clasGroupClass" value="">
			
		<!--안증값 설정 -->
		<input type="hidden" id="certi_key" name="certi_key" value="<c:out value="${sbscrbInfo.certiKey}"/>">
		<input type="hidden" id="ci_key" name="ci_key" value="<c:out value="${sbscrbInfo.ciKey}"/>" >

		<fieldset>
			<legend>정보입력</legend>
			<div class="tbl_frm">
				<div class="join_table">
					<table>
						<caption>개인정보 입력</caption>
						<colgroup>
							<col style="width: 20%">
							<col style="width: 80%">
						</colgroup>
						<tbody>
							<tr>
								<th scope="row"><label for="mberId">* 아이디</label></th>
								<td>
									<input type="text" name="mberId" id="mberId" value="<c:out value="${sessionScope[loginInfo].mberId}"/>" class="frm_input reChk" readOnly="readOnly"> 
									<%-- <a href="#" title="새창" class="btn_frm chkIdBtn">ID중복확인</a> --%>
								</td>
							</tr>
							<%--
							<tr>
								<th scope="row"><label for="user_pw">* 비밀번호</label></th>
								<td>
									<input type="password" name="mberPw1" id="mberPw1" value="" class="frm_input reChk">
									<p class="pc_red">반드시 영문과 숫자, 특수문자를 혼합하여 9~16자 입력해주시기 바랍니다.</p>
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="user_pw2">* 비밀번호 확인</label></th>
								<td><input type="password" name="mberPw2" id="mberPw2" value="" class="frm_input reChk"></td>
							</tr>
							--%>
							<tr>
								<th scope="row"><label for="mberNm">* 성명</label></th>
								<td><input type="text" name="mberNm" id="mberNm" value="<c:out value="${sessionScope[loginInfo].mberNm}"/>" class="frm_input1 reChk" readOnly="readOnly"></td>
							</tr>
<!-- 							<tr>
								<th scope="row"><label for="tel1">전화번호</label></th>
								<td>
									<select name="tel1" id="tel1" title="지역번호" class="reChk">
										<option value="">선택</option>
										<option value="02">02</option>
										<option value="031">031</option>
										<option value="032">032</option>
										<option value="033">033</option>
										<option value="041">041</option>
										<option value="042">042</option>
										<option value="043">043</option>
										<option value="051">051</option>
										<option value="052">052</option>
										<option value="053">053</option>
										<option value="054">054</option>
										<option value="055">055</option>
										<option value="061">061</option>
										<option value="062">062</option>
										<option value="063">063</option>
										<option value="064">064</option>
										<option value="070">070</option>
									</select>
									- 
									<input type="text" name="tel2" id="tel2" value="" class="frm_input w20 onylNum reChk" title="전화번호 앞자리">
									-
									<input type="text" name="tel3" id="tel3" value="" class="frm_input w20 onylNum reChk" title="전화번호 뒷자리">
								</td>
							</tr> -->
<!-- 							<tr>
								<th scope="row"><label for="phone1">* 휴대폰전화</label></th>
								<td>
									<select name="phone1" id="phone1" title="휴대폰전화 앞자리" class="reChk">
										<option value="">선택</option>
										<option value="010">010</option>
										<option value="011">011</option>
										<option value="016">016</option>
										<option value="017">017</option>
										<option value="018">018</option>
										<option value="019">019</option>
									</select>
									 - 
									<input type="text" name="phone2" id="phone2" value="" class="frm_input w20 onylNum reChk" title="휴대폰전화 중간자리">
									 -
									<input type="text" name="phone3" id="phone3" value="" class="frm_input w20 onylNum reChk" title="휴대폰전화 뒷자리">
								</td>
							</tr> -->
<!-- 							<tr>
								<th scope="row"><label for="subEmail">이메일</label></th>
								<td>
									<input type="text" name="email1" id="email1" value="" class="frm_input w20 reChk" title="이메일 아이디">@
									<input type="text" name="email2" id="email2" value="" class="frm_input w20 reChk" title="이메일 나머지 주소">
									<select name="subEmail3" id="subEmail3" title="이메일 주소 선택" class="reChk">
										<option value="">선택</option>
										<option value="naver.com">naver.com</option>
										<option value="nate.com">nate.com</option>
										<option value="gmail.com">gmail.com</option>
										<option value="dreamwiz.com">dreamwiz.com</option>
										<option value="empal.com">empal.com</option>
										<option value="daum.net">daum.net</option>
										<option value="korea.com">korea.com</option>
										<option value="hotmail.com">hotmail.com</option>
										<option value="chol.com">chol.com</option>
										<option value="paran.com">paran.com</option>
										<option value="1">직접입력</option>
									</select>
								</td>
							</tr> -->
							<tr>
								<th scope="row"><label for="insttNm">* 소속학교</label></th>
								<td>
									<input type="text" name="insttNm" id="insttNm" value="<c:out value="${sysInfo.insttNm }"/>" class="frm_input" readonly>
<!-- 									<a href="javascript:" title="새창" class="btn_frm insttBtn">소속기관선택</a> -->
									<input type="hidden" id="insttCode" name="insttCode" value="<c:out value="${sysInfo.insttCode }"/>">
									<input type="hidden" id="insttTy" name="insttTy" value="<c:out value="${sysInfo.insttTy }"/>">
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="mberTy">* 회원구분</label></th>
								<td>
									<select name="mberTy" id="mberTy" class="reChk">
									  <!-- <option value="" title = "선택" >선택</option> -->
									  <c:forEach var="mberTy" items="${mberTyList }">
										 <option value="<c:out value="${mberTy.cmmnDetailCode }"/>" title="<c:out value="${mberTy.cmmnDetailCodeNm }"/>">
										 	<c:out value="${cmmnDetailCode}"/><c:out value="${mberTy.cmmnDetailCodeNm }"/>
										 </option>
									  </c:forEach>
									</select>
								</td>
							</tr> 
							<tr id="clsfTr">
								<th scope="row"><label for="clsf">* 학년 </label></th>
								<td>
									<select name="clsf" id="clsf" class="clsf reChk" title="학년" style="width:100px;">
                            			<option value='' title='선택'>선택</option>
                                    </select>
<!--                                     <input type="text" class="frm_input" title="직접입력란" id= "etcClsf" name="etcClsf" value="" style="display:none"> -->
                                    <p class="pc_red">회원구분을 먼저 선택해주세요.</p>
								</td>
							</tr>
							<tr id="deptTr">
								<th scope="row"><label for="dept">* 반 </label></th>
								<td>
									<select name="dept" id="dept" class="dept reChk" title="반" style="width:100px;">
										<option value='' title='선택'>선택</option>
                                    </select>
<!--                                     <input type="text" class="frm_input" title="직접입력란" id= "etcDept" name="etcDept" value="" style="display:none"> -->
                                    <p class="pc_red">학년을 먼저 선택해주세요.</p>
								</td>
							</tr>
							<!-- 학부모 선택시-->
							<tr id="addChldrn1" class="common_display_none addChldrn">
								<th scope="row"><label for="name">* 자녀인적사항</label></th>
								<td>
									<textarea name="childInfo" id="childInfo"></textarea>
									<p class="common_color_red common_display_none addChldrn">자녀의 학년, 반, 성명 작성. 미작성 시 가입이 불가할 수 있습니다.</p>
								</td>
							</tr>
							<tr id="addChldrn2" class="common_display_none addChldrn">
								<th scope="row"><label for="name">자녀정보</label></th>
								<td class="chldrnTd">
									<a href="javascript:" id="srchChldrnBtn" class="btn_frm" >자녀추가</a>
									<p class="common_color_red chldrnTxt" style="display: none;">자녀(학생)가 학교 누리집에 가입되어 있어야 하고 학년/반 정보가 일치하여야 '자녀정보확인'이 가능합니다.</p>
								</td>
							</tr>
<!-- 							<tr id="prtctor" class="common_display_none">
								<th scope="row"><label for="name">* 보호자(법정대리인)명</label></th>
								<td>
									<input type="text" name="prtctorNm" id="prtctorNm" value="" class="frm_input reChk"  >
								</td>
							</tr> -->
							<tr id="stdntNoTr">
								<th scope="row"><label for="stdntNo">번호</label></th>
								<td>
									<input type="number" name="stdntNo" id="stdntNo" value="" class="frm_input reChk"  >
									<!-- <a href="javascript:" class="btn btn_green dplctCheckbtn">중복 확인</a> -->
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
			<!-- 자녀정보 중복 리스트 표시  -->
			<div class="tbl_frm common_display_none">
				<div class="join_table">
					<table id="chldDplctInfo">
					</table>
				</div>
			</div>
			
			
			<p class="btn_st3 ac mgt20">
				<a href="javascript:" class="btn btn_blue insertBtn">가입</a> 
				<a href="javascript:" class="btn btn_dark backBtn">취소</a>
			</p>
		</fieldset>
	</form>
	
	

</div>

<!-- //02 회원가입 : 회원정보입력 -->
	<script type="text/javascript">
		<%--
		//중복검사
		$(document).on("click", ".chkIdBtn", function() {
			var sysId = $("#sysId").val();
			var mberId = $("#mberId").val();
			if (mberId == "") {
				alert("아이디를 입력해주세요");
				return;
			}
			
			$.ajax({
				type : "POST",
				datatype : "json",
				data : {
					mberId : mberId
				},
				url : "/<c:out value="${ctx}"/>/sb/sbscrb/selectMberIdInfo.do",
				success : function(data) {
					var resultMap = JSON.parse(data);
					if ( resultMap.mberCnt == 0 ) {
						 $("#chkIdAt").val(mberId);
						 alert('사용할 수 있는 아이디 입니다.');
						
					} else {
						alert('사용할 수 없는 아이디 입니다.');
						$("#mberId").val("");
					}
				}
			});

		}); 
		--%>

		//소속기관 선택
// 		$(document).on("click", ".insttBtn", function() {
// 			var url = "/<c:out value="${ctx }"/>/sb/sbscrb/selectSbscrbInstt.do";
// 			window.open(url, "소속기관선택", "width=800, height=600, toolbar=no, menubar=no, scrollbars=yes, resizable=no");
			
// 		});

		//이메일 변경 시 검색
		$('#subEmail3').on('change', function() {
			var email2_val = $('#subEmail3').val();
			$("#email2").val(email2_val);
			
		});
		
		//자녀 추가 
		var addCnt = 0;
		$(document).on("click", "#srchChldrnBtn", function() {
			$(".chldrnTxt").show();
			addCnt++;
			$("#ChldrnaddCnt").val(addCnt);
			var addTd = $(".chldrnTd span").length
			if (addTd > 10) {
				alert("최대 10명까지 추가 가능합니다.");
				return;
				
			} else {
	 			$.ajax({
					
					type : "POST",
					datatype : "json",
					data : $("#sbscrbInsertForm").serialize(),
					url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertAddChldrn.do",
					success : function(result) {
						if(result != ""){
							$(".chldrnTd").append(result);
						}else{
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					},
					error : function (result) {
						$("#dplctCheck").val("N");
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
						
				});
				
				
			}
			
		});
		
		
		//자녀 정보 확인	
		$(document).on("click", ".addChldInfoCheckBtn", function() {
			
			var stdnprntSn = $(this).attr("data-id");
			var sysId = $("#sysId").val();
			var chldrnGrade = $("#chldrnGrade" + stdnprntSn).val();
			var chldrnClas = $("#chldrnClas" + stdnprntSn).val();
			var chldrnNm = $("#chldrnNm" + stdnprntSn).val();
			if(chldrnGrade == ""){
				alert("학년정보를 입력해주세요.");
				$("#chldrnGrade" + stdnprntSn).focus();
				return;
			}else if(chldrnClas == ""){
				alert("반정보를 입력해주세요.");
				$("#chldrnClas" + stdnprntSn).focus();
				return;
			}else if(chldrnNm == ""){
				alert("자녀 이름을 입력해주세요.");
				$("#chldrnNm" + stdnprntSn).focus();
				return;
			}
			
			$.ajax({
				type : "post",
				url : "/"+sysId+"/sb/sbscrb/selectAddChldInfoCheck.do",
				data : {
					sysId : sysId,
					srchGradeCode : chldrnGrade,
					clasHmpgNm : chldrnClas,
					chldrnNm : chldrnNm
				},
				dataType : "json",
				success  : function(result){
					
					if (result.resultAt == 'Y') {
        				alert("자녀정보 확인이 되었습니다.");
        				$("#chldInfoCheck" + stdnprntSn).val("Y");
        				$.each(result.chMberList, function(index, chMberInfo) {
        					$("#stdnprntChldrnId"+stdnprntSn).val(chMberInfo.mberId);
        					$("#chldInfoCheck"+stdnprntSn).val("Y");
	        			});
	        		} else if(result.chMberList !=null){
	        			
	        			//동명이인으로 되어 있는 학생에 대한 정보
	        			var chldrnCount = $(".chldrnTd").children("span").length;
	        			var chldrnDplctCheck = true;
	        			var count = 0;
	        			$("#chldDplctInfo").html("");
	        			$("#chldDplctInfo").append("<tr><th>자녀 회원정보</th></tr>");
	        			$.each(result.chMberList, function(index, chMberInfo) {
	        				for(var i=0; i<chldrnCount; i++){
		        				var stdnprntChldrnId = $("#stdnprntChldrnId"+(i+1)).val();
		        				var clsf = $("#chldrnGrade"+(i+1)).val();
	        					var dept = 	$("#chldrnClas"+(i+1)).val();
		        				if(stdnprntChldrnId == chMberInfo.mberId && (clsf == chMberInfo.clsf && dept == chMberInfo.dept)){
		        					chldrnDplctCheck = false;
		        				}
		        			}
	        				if(chldrnDplctCheck){
		        				$("#chldDplctInfo").append("<tr><td class='ac'>" + chMberInfo.mberNm + "("+chMberInfo.mberId+")&nbsp;&nbsp; <a href='javascript:chMberInfo("+stdnprntSn+",\""+chMberInfo.mberId+"\");' class='btn_S btn_blue'>확인</a></td></tr>");
		        				count = count+1;
	        				}
	        				chldrnDplctCheck = true;
	        			});
	        			if(count>0){
        					alert("중복된 자녀정보가 있습니다.");
        					$("#chldDplctInfo").parent("div").parent("div").removeClass("common_display_none");
    	        			$("#chldInfoCheck" + stdnprntSn).val("N");
        				}else{
        					alert("중복된 자녀정보를 모두 등록 하였습니다.");
        				}
	        		}else{
	        			alert("해당 학생정보가 없습니다.");
	        			$("#chldInfoCheck" + stdnprntSn).val("N");
	        			$("#chldrnGrade" + stdnprntSn).focus();
	    				return;
	        		}
		        },
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}		
			});	
			
		});
		
		
		//자녀 추가 취소 
		$(document).on('click', '.addChldDelBtn', function() {
			$(this).closest("span").remove();
// 			$(this).parents("span").remove();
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
				 
			//교사, 학생 선택	 
			} else if ( mberTy == 5 || mberTy == 8 ) {
			
				//직급리스트 호출 
				addClsfList('clasGradeCode');
				 
			//직원 선택
			} else if ( mberTy == 3 || mberTy == 4) {
				
				//직급리스트 호출
				addClsfList('memberClsf');
				
				//부서리스트 호출
// 				addDeptList('mberDept');
				
				
			//학부모, 졸업생
			} else {
				
				//직급리스트 호출
				addClsfList('memberClsf');
				
				//부서리스트 호출
// 				addDeptList('mberDept');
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
					   var clasGradeCode = "";
					   var clasGroupClass = "";
					   if ( resultMap.resultAt == 'Y') {
						    var codeList = resultMap.clsfList;
						    var addOption = "";
						    if ( codeList.length > 0 ) {
						    	addOption += "<option value='' title='선택'>선택</option>";
						    	 for ( var cd = 0 ; cd < codeList.length ; cd++) {
						    		 	clasGradeCode = codeList[cd].clasGradeCode;
						    		 	clasGroupClass = codeList[cd].clasGroupClass;
						    		 	
						    		 	if(clasGroupClass == null){
						    		 		clasGroupClass="";
						    		 	}
						    		 	if(clasGradeCode.indexOf("c")>-1){
						    		 		if(clasGradeCode.indexOf("00")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("00","유치원");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		if(clasGradeCode.indexOf("07")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("c07","특수학급");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		if(clasGradeCode.indexOf("08")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("c08","");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 			clasGradeCode = clasGroupClass +" - " + clasGradeCode;
						    		 		}
						    		 		if(clasGradeCode.indexOf("202")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("202c","초등학교 ");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		if(clasGradeCode.indexOf("203")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("203c","중학교 ");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 			
						    		 		}
						    		 		if(clasGradeCode.indexOf("204")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("204c","고등학교 ");
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 			
						    		 		}
						    		 		if(clasGradeCode.indexOf("205")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("205c","전공과 -"+clasGroupClass);
						    		 			clasGradeCode = clasGradeCode.replace("c",",");
						    		 		}
						    		 		
						    		 		clasGradeCode  = clasGradeCode.replace(/c/g,",");
						    		 		clasGradeCode  = clasGradeCode.replace(/0/g,"")+"학년"; 
						    		 		
						    		 	}else{
						    		 		if(clasGradeCode.indexOf("00")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("00","유치원");
						    		 		}else if(clasGradeCode.indexOf("07")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("07","특수학급");
						    		 		}else if(clasGradeCode.indexOf("201")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("201","유치원");
						    		 		}else if(clasGradeCode.indexOf("202")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("202","초등학교");
						    		 		}else if(clasGradeCode.indexOf("203")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("203","중학교");
						    		 		}else if(clasGradeCode.indexOf("204")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("204","고등학교");
						    		 		}else if(clasGradeCode.indexOf("205")>-1){
						    		 			clasGradeCode = clasGradeCode.replace("205","전공과");
						    		 		}else{
							    		 		clasGradeCode  = clasGradeCode.replace("0","")+"학년"; 
						    		 		}
						    		 		
						    		 	}
					    		 		addOption += "<option value = '"+codeList[cd].clasGradeCode+"' data='"+clasGroupClass+"' title='"+clasGradeCode+"'>"+clasGradeCode+"</option>";	
							  	} 
						    } else {
						    	addOption = "<option value='' title='선택'>선택</option>";
						    }
						    
						   	$("#clsf").html(addOption);
						   	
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
			
		//학년 선택 시 - 반 설정
		$("#clsf").change(function(){
			var mberTy = $("#mberTy").val();
			// 학년 변경시 해당 반 조회
			var clsf = $("#clsf").val();
			var clasGroupClass = $("#clsf option:selected").attr("data");
			$("#clasGroupClass").val(clasGroupClass);
			
			// 학년 변경시 해당 반 조회
			var clsf = $("#clsf").val();
			
			//담임교사, 학생 선택
			if ( mberTy == 5 || mberTy == 8 ) {
				
				 //학글리스트 호출
				 if(clsf != ""){
					 addClasList();
				 }else{
					 alert("학년을 선택해주세요.");
					 return;
				 }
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
		
		//반 선택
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
			var addOption = "";
				addOption += "<option value='' title='선택'>선택</option>";
			var optionPtrn = "<option value='%V'>%T</option>";
			
	 		$.ajax({
				type : "POST",
				url : "/<c:out value="${ctx}"/>/sb/sbscrb/selectClasCodeList.do",
				data : $("#sbscrbInsertForm").serialize(),
				success : function(result){
					if(result.length>0){
						for(var i=0;i<result.length;i++){
							var clasDivNm = "";
							var clasNm = result[i].clasNm;
							if(clasNm.length>0){
								if(clasNm.substring(clasNm.length-1,clasNm.length) != "반"){
									clasDivNm = "반";
								}
							}
							addOption += optionPtrn.replace('%V',clasNm ).replace('%T',clasNm+clasDivNm);
						}
					}
					/* if(result.length < 1){
						addOption += "<option value='etc' title='직접입력'>직접입력</option>";
					} */
					$("#dept").html(addOption);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		};
		//자녀 학급목록
		function addChldrnClasList(stdnprntSn) {
			var chldrnCnt = $("#chldrnGrade"+stdnprntSn).val();
			if(chldrnCnt !=""){
			var addOption = "";
				addOption += "<option value='' title='선택'>선택</option>";
			var optionPtrn = "<option value='%V'>%T</option>";
			
	 		$.ajax({
				type : "POST",
				url : "/<c:out value="${ctx}"/>/sb/sbscrb/selectClasCodeList.do",
//	 			data : $("#sbscrbInfoForm").serialize(),
				data : {
					chldrnCnt : chldrnCnt
				}, 
				success : function(result){
					if(result.length>0){
						for(var i=0;i<result.length;i++){
							var clasDivNm = "";
							var clasNm = result[i].clasNm;
							if(clasNm.length>0){
								if(clasNm.substring(clasNm.length-1,clasNm.length) != "반"){
									clasDivNm = "반";
								}
							}
							addOption += optionPtrn.replace('%V',clasNm ).replace('%T',clasNm+clasDivNm);
						}
					}
					/* if(result.length < 1){
						addOption += "<option value='etc' title='직접입력'>직접입력</option>";
					} */
					$("#chldrnClas"+stdnprntSn).html(addOption);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
			}else{
				var addOption = "";
				addOption += "<option value='' title='선택'>선택</option>";
				$("#chldrnClas"+stdnprntSn).html(addOption);
			}
	 		
		};
		
		//회원가입
		$(document).on( "click", ".insertBtn", function() {
			
			
			var sysId = $("#sysId").val();
							
			//아이디 확인
			var mberId = $("#mberId").val();
			<%--var chkIdAt = $("#chkIdAt").val();--%>
			
			if ( mberId == "") {
				 alert("아이디를 입력해주세요")
				 return;
			}
			
			<%--
			//중복검사 체크
			if ( chkIdAt == "") {
				 alert("아이디 중복검사를 해주세요");
				 return;
			}
			
			if ( chkIdAt != mberId) {
				 alert("아이디 중복검사를 해주세요");
				 return;
			}
			
			/**비밀번호 유효성 체크*/
			var mberPw1 = $("#mberPw1").val();
			var chkPw = /^(?=.*[a-zA-Z])(?=.*[!@#$%^*+=-])(?=.*[0-9]).{9,16}/;

			if ( mberPw1.search(mberId) > -1) {
				 alert("비밀번호에 아이디가 포함되었습니다.");
				 return;
			}
							
		    if ( !chkPw.test(mberPw1) ) {
				  alert("비밀번호는 숫자와 영문자 특수문자 조합으로 9~16 자리를 사용해야 합니다.");
				  $("#mberPw1").val("");
				  $("#mberPw2").val("");
				  $("#mberPw1").focus();
				  return;
		    }

			var mberPw2 = $("#mberPw2").val();
			if ( mberPw1 != mberPw2) {
				 alert("비밀번호가 일치하지 않습니다.\n 확인해주세요.");
				 $("#mberPw2").focus();
				 return;
			}
			$("#mberPassword").val(mberPw1);
			/**비밀번호 유효성 체크 종료*/
			--%>			
			
			//성명
			var mberNm = $("#mberNm").val();
			if ( mberNm == "") {
				 alert("성명을 입력해주세요");
				 $("#mberNm").focus();
				 return;
			}
			
			
<%-- 			20181206 담당자 요청에 의한 미사용 처리
			//전화번호 설정
			if ( $("#tel1").val() != "" || $("#tel2").val() != "" || $("#tel3").val() != "") {
				
				var telChk = /^\d{2,3}-\d{3,4}-\d{4}$/;
				var telno = $("#tel1").val() + "-" + $("#tel2").val() + "-" + $("#tel3").val();
				
				if ( !telChk.test( telno ) ) {
					 alert("잘못된 전화번호입니다.");
					 $("#tel1").val("");
					 $("#tel2").val("");
					 $("#tel3").val("");
					 $("#tel1").focus();
					 return;
					 
				} else {
					$("#telno").val(telno);	
				}
				 
			}
			
			//핸드폰 번호 설정
			if ( $("#phone1").val() != "" || $("#phone2").val() != "" || $("#phone3").val() != "") {
				
				var mbtlChk = /^\d{3}-\d{3,4}-\d{4}$/;
				var mbtlnum = $("#phone1").val() + "-" + $("#phone2").val() + "-" + $("#phone3").val();			
				
				if ( !mbtlChk.test( mbtlnum ) ) {
					 alert("잘못된 전화번호입니다.");
					 $("#phone1").val("");
					 $("#phone2").val("");
					 $("#phone3").val("");
					 $("#phone1").focus();
					 return;
					 
				} else {
					$("#mbtlnum").val(mbtlnum);
				}
				 
			}

			//이메일 설정
			if ( $("#email1").val() != "" || $("#email2").val() != "" ) {
				 
				 var emailChk = /^[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z])*@[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z])*\.[a-zA-Z]{2,3}$/i; 
				 var email = $("#email1").val() + "@" + $("#email2").val();
				 
				 if ( !emailChk.test( email ) ) {
					  alert("잘못된 이메일 형식입니다.");
					  $("#email1").val("");
					  $("#email2").val("");
					  $("#email1").focus();
					  return;
					 
				 } else {
					  $("#email").val(email);	
				 }
				
			}
			 --%>
			//사용자 구분 
			var mberTy = $("#mberTy").val();
			if ( mberTy == "") {
				 alert("회원 구분을 선택해주세요.");
				 $("#mberTy").focus();
				 return;
			}
			
			if(mberTy == "6"){
				var childInfoVal = $('#childInfo').val();
				if(childInfoVal == ""){
					 alert("자녀인적사항을 작성해주세요");
					 $("#childInfo").focus();
					 return;
				}
			}
			//직급 기타여부 체크
			var clsf = $("#clsf").val();
			if ( clsf == 'etc' ) {
					var etcClsf = $("#etcClsf").val()
					if ( etcClsf == "" ) {
						 alert("직급을 입력해주세요.");
						 $("#etcClsf").focus();
						 return;
					} 
			}

			/** 자녀 유효성 체크 */
			var addCntData = "";
			$('.chldrnTd span a .addChldDelBtn').each(function(idx) {
				if (idx == 0) {
					addCntData = $(this).attr('data-id');
				} else {
					addCntData += ":" + $(this).attr('data-id');
				}
			});
			if ( addCntData != "" ) {
				
				var cntDataChk = "";
				if(addCntData.match(":")){
					cntDataChk = addCntData.split(':');
				}else{
					cntDataChk = addCntData;
				}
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
					if ($("#chldInfoCheck" + cntDataChk[ad]).val()!= "Y") {
						alert("자녀정보 확인해주세요.");
						return;
					}
				}
				
				$("#chldrnCnt").val(addCntData);
				
			} else {
				$("#chldrnCnt").val("N");
			}
			
			

			//학생일때 학년/반 체크
			var mberTy = $("#mberTy").val();
			// 학생
			if(mberTy == 5){
				var clsf = $("#clsf option:selected").val();
				var dept = $("#dept option:selected").val();
				var prtctorNm = $("#prtctorNm").val();
				if(clsf == ""){
					  alert("학년을 선택해 주세요.");
					  $("#clsf").focus();
					  return;
				}
				if(dept == ""){
					  alert("해당 반을 선택해 주세요.");
					  $("#dept").focus();
					  return;
				}
/* 				if(prtctorNm ==""){
					alert("보호자(법정대리인)명 을 입력해 주세요.");
					$("#prtctorNm").focus();
					return;
				}
				var dplctCheck = $("#dplctCheck").val();
				if(dplctCheck == 'N'){
					alert("번호 중복검사를 해주세요.");
					$("#stdntNo").focus();
					return; 
				} */
				
			}
			
			//다음단계
			if(!$("#agr1").prop("checked")){
				alert("개인정보 동의해주셔야 가입이 가능합니다.");
				$("#agr1").focus();
				return;
			}
			
			/** 자녀 유효성 체크 종료*/
			if (!confirm('회원가입을 하시겠습니까?')) return;
			
			$.ajax({
				type : "POST",
			datatype : "json",
			    data : $("#sbscrbInsertForm").serialize(),
			     url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertSbscrbInfo.do",
		     success : function(data) {
					var resultMap = JSON.parse(data);
					if(resultMap.histUsid != null){
						 alert("회원가입이 완료되었습니다.");
						 location.href = "/<c:out value="${ctx}"/>/sb/sbscrb/insertSbscrbInfo03.do";
					}else{
						if ( resultMap.resultAt == 'Y') {
							 alert("회원가입이 완료되었습니다.");
							 location.href = "/<c:out value="${ctx}"/>/sb/sbscrb/insertSbscrbInfo03.do";
						}else if(resultMap.resultAt == "C" ){
							alert("이미 가입된 회원입니다.");
							location.href = "/<c:out value="${ctx}"/>/main.do";
						}else if(resultMap.resultAt == "B"){
							if(!resultMap.rsn){
								alert("회원가입이 차단 된 아이디입니다. \n해당 학교 누리집 관리자에게 문의해주세요.");
							}else{
								alert("회원가입이 차단 된 아이디입니다. \n해당 학교 누리집 관리자에게 문의해주세요.\n차단 사유 : <"+resultMap.rsn+">");
							}
						}
						else {
							alert("오류가 발생했습니다.\n 관리자에게 문의해주세요.");		
						}
					}
				},
			error: function (data) {
				alert("오류가 발생했습니다.\n 관리자에게 문의해주세요.");
			}
			     
			});

		});
		
		
		/* 20181125 추가 */
		//회원구분선택
		$("#mberTy").change(function() {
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
			} else if ( mberTy == 8 || mberTy == 5 || mberTy == 6 ) {
			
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
			// 학생
			if(mberTy == 5){
				$(".addChldrn").addClass("common_display_none");
// 				$(".addChldrnInfo").addClass("common_display_none");
// 				$("#addChldrn2").addClass("common_display_none");
// 				$("#addChldrn3").addClass("common_display_none");
				$("#prtctor").removeClass("common_display_none");
				
				$("#deptTr").removeClass("common_display_none");
				$("#clsfTr").removeClass("common_display_none");
				$("#stdntNoTr").removeClass("common_display_none");
				
				$("#clsfTr").children("th").text("* 학년");
				$("#deptTr").children("th").text("* 반");
				
			// 학부모
			}else if(mberTy == 6 ){
				//학급,반 숨김처리
				$("#deptTr").addClass("common_display_none");
				$("#clsfTr").addClass("common_display_none");
				
				$("#prtctor").addClass("common_display_none");
				$(".addChldrn").removeClass("common_display_none");
// 				$("#addChldrn2").removeClass("common_display_none");
// 				$("#addChldrn3").removeClass("common_display_none");
				$("#stdntNoTr").addClass("common_display_none");
				
				$("#clsfTr").children("th").text("학년");
				$("#deptTr").children("th").text("반");
				
			}else{
				$("#deptTr").addClass("common_display_none");
				$("#clsfTr").addClass("common_display_none");
				
				$("#stdntNoTr").addClass("common_display_none");
				$("#prtctor").addClass("common_display_none");
				$(".addChldrn").addClass("common_display_none");
// 				$(".addChldrnInfo").addClass("common_display_none");
// 				$("#addChldrn2").addClass("common_display_none");
// 				$("#addChldrn3").addClass("common_display_none");
			}
		});
		
		//번호 중복검사
		$(".dplctCheckbtn").on("click", function() {
			
			//학년 정보
			var clsf = $("#clsf").val();
			
			//반 정보
			var dept = $("#dept").val();
			
			//번호 정보
			var stdntNo = $("#stdntNo").val();
			
			var dplctCheck = $("#dplctCheck").val();
			
			if ( clsf == "") {
				 alert("학년을 입력해주세요.");
				 $("#clsf").focus();
				 return;
			}
			if ( dept == "") {
				 alert("반을 입력해주세요.");
				 $("#dept").focus();
				 return;
			}
			if ( stdntNo == "") {
				 alert("번호를 입력해주세요.");
				 $("#stdntNo").focus();
				 return;
			}
			
			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : $("#sbscrbInfoForm").serialize(),
				url : "/<c:out value="${ctx }"/>/sb/sbscrb/selectDplctCheckInfo.do",
				success : function(result) {
					if ( result == 'Y' ) {
						$("#dplctCheck").val("Y");
						alert("사용이 가능합니다.");
					}else if(result == 'N'){
						alert("중복된 번호 입니다.");
						$("#dplctCheck").val("N");
					}else {
						$("#dplctCheck").val("N");
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				},
				error : function (result) {
					$("#dplctCheck").val("N");
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
					
			});
			
		});
		
		//취소
		$(document).on("click", ".backBtn", function() {
			location.href = "/<c:out value="${ctx }"/>/main.do";
		});
		
		//동명이인에 해당하는 자녀 선택
		function chMberInfo (index,chMberid){
			if(chMberid !=""){
				$("#stdnprntChldrnId"+index).val(chMberid);
				$("#chldInfoCheck"+index).val("Y");
				$("#chldDplctInfo").parent("div").parent("div").addClass("common_display_none");
				alert("자녀정보 확인하였습니다.");
				
			}
		}
$(function () {
	var sysNm = $("#sysNm").val();
	if(sysNm =="경남은광학교" || sysNm =="창녕옥야중학교" || sysNm =="경남고성음악고등학교" || sysNm =="감천초등학교"){
	$('title').text(sysNm+"-회원가입");
	}
		});
		
		
		
	</script>
</c:otherwise>
</c:choose>