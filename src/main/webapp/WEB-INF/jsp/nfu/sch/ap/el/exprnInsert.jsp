<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script>
<script type="text/javascript">
// 운영기간 달력
$(function(){
	$("#selectexprnMain").click(function () {
		$("#insertExprnForm").attr("action","/apple/el/exprn/selectExprnList.do").submit();
	})	
	
	$("#exprnAuthorAll").click(function () {
		if($('#exprnAuthorAll').is(":checked") == true){
			$(".exprnAuthor").prop("checked", false);
			$(".exprnAuthor").attr('disabled', true);
		}else{
			$(".exprnAuthor").attr('disabled', false);
		}
	})
	
	
	$("#operBeginDt, #operEndDt, #reqstBgnde, #reqstEndde").datepicker({
		dateFormat: 'yy/mm/dd',
		closeText: '닫기',
		prevText: '이전 달',
		nextText: '다음 달',
		currentText: '오늘',
		yearRange: 'c-100:c+10',
		monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		dayNames: ['일','월','화','수','목','금','토'],
		dayNamesShort: ['일','월','화','수','목','금','토'],
		dayNamesMin: ['일','월','화','수','목','금','토'],
		weekHeader: 'Wk',
		firstDay: 0,
		isRTL: false,
		buttonImageOnly: true, //이미지표시
		showMonthAfterYear: true,
		showButtonPanel: true, 
		changeMonth: true, 
		changeYear: true,
	});		
	
	
	
	$("#btnInsertexprn").click(function () {
		if($("#exprnSj").val()==""){
			alert("체험종류/명을 입력해주세요.");
			return;
		}
		
		if ($("input[name='exprnTrget']").val() == "") {
			alert("신청대상설명 입력해주세요.");
			$("#exprnTrget").focus();
			return;
		}	
		
		if ($("input:checkbox[name='exprnAuthor']:checked").length == 0) {
			alert("신청권한을 선택해주세요.");
			$("#exprnAuthorAll").focus();
			return;
		}	
		
		if ($("input:checkbox[name='operDay']:checked").length == 0) {
			alert("운영요일을 선택해주세요.");
			$("#exprnAuthorAll").focus();
			return;
		}	
		
		$('#exprnCn').val(exprnCnEdit.outputBodyHTML());
		
		if($("#exprnCn").val()==""){
			alert("체험학습설명을 입력해주세요.");
			return;
		}
		var reqstBgnde = $("#reqstBgnde").val();
		var reqstEndde = $("#reqstEndde").val();
		//팝업게시시간 설정
		var beginTime = $("#reqstBgndeTime1").val() +":" +$("#reqstBgndeTime2").val();
		var endTime	 = $("#reqstEnddeTime1").val() +":" +$("#reqstEnddeTime2").val();

		var compareVal1 = reqstBgnde + beginTime;
		var compareVal2 = reqstEndde + endTime;
		
		if ( compareVal1 >= compareVal2){
			 alert("신청기간을 잘못설정하셨습니다.");
			 return;
		}
		
		$("#reqstBgndeTime").val(beginTime);
		$("#reqstEnddeTime").val(endTime);
		
		var operBeginDt = $("#operBeginDt").val();
		var operEndDt = $("#operEndDt").val();
		if(operBeginDt > operEndDt){
			 alert("운영기간을 잘못설정하셨습니다.");
			 return;
		}
		
		var operBgndeTime = $("#operBgndeTime1").val()+":"+$("#operBgndeTime2").val();
		var operEnddeTime = $("#operEnddeTime1").val()+":"+$("#operEnddeTime2").val();
		if(operBgndeTime >= operEnddeTime ){
			 alert("운영시간을 잘못설정하셨습니다.");
			 return;
		}
		
		$("#operBgndeTime").val(operBgndeTime);
		$("#operEnddeTime").val(operEnddeTime);
		
		if($("#reqstYnDate").val()==null ||$("#reqstYnDate").val()==""){
			$("#reqstYnDate").val("0");
		}
		if($("#reqstCancelDate").val()==null ||$("#reqstCancelDate").val()==""){
			$("#reqstCancelDate").val("0");
		}
		
		if (!confirm("등록하시겠습니까?"))
			return;
	
	//html5 지원 여부 파악
	var formData = "";
	if (fn_html5Support() && fn_FormDataSupport("insertExprnForm")) {
		
		// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#insertExprnForm")[0]);
		for (key in coformDataObj){
			formData.append("file", coformDataObj[key]);
		}
		
	} else {
		formData = $("#insertExprnForm").serialize();
	}
					
	if (fn_html5Support() && fn_FormDataSupport("insertExprnForm")) {
		
		$("#insertExprnForm").ajaxSubmit({
			formData : formData,
			     url : "/apple/el/exprn/exprnInsert.do",
            dataType : "json",
               async : true,
               success : function(data) {
       			if (data == 1){
       				alert("등록되었습니다.");
       				goList();
       			} else {
       				alert("등록에 실패하였습니다.");
       			}
       			
       		},
        	  error : function(result){   
        				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			}		
        });
		
	} else {
		
        $("#insertExprnForm").ajaxForm({
        	formData : formData,
        	     url : "/apple/el/exprn/exprnInsert.do",
            dataType : "json",
            success : function(data) {
    			if (data == 1){
    				alert("등록되었습니다.");
    				goList();
    			} else {
    				alert("등록에 실패하였습니다.");
    			}
    			
    		},
               error : function(result){   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			}
            
        }).submit();
        
	}				
	
	})
	
	
});
function goList() {
	$("#insertExprnForm").attr("action","/apple/el/exprn/selectExprnList.do").submit();
}

</script>
 
<form name="insertExprnForm" id="insertExprnForm" enctype="multipart/form-data" method="post">
<h4 class="tit1 mgt30">체험 학습 등록</h4>
<input type="hidden" name="sysId" value="<c:out value="${getMap.sysId}"/>">
<input type="hidden" name="reqstBgndeTime" id="reqstBgndeTime" value="">
<input type="hidden" name="reqstEnddeTime" id="reqstEnddeTime" value="">
<input type="hidden" name="operBgndeTime" id="operBgndeTime" value="">
<input type="hidden" name="operEnddeTime" id="operEnddeTime" value="">
<table class="detail_tb">
	<colgroup>
		<col style="width: 10%">
		<col style="width: 90%">
	</colgroup>
	<tbody>
		<tr>
			<th scope="row">체험종류/명</th>
			<td class="font_b"><input type="text" name="exprnSj" id="exprnSj" value="" title="체험종류/명" style="width:50%;"></td>
		</tr>
		<tr class="imgFile">
				<th scope="row">체험활동 이미지 </th>
				<td><c:import url="/common/coFileUpload.do">
						<c:param name="fileSavePath" value="${getMap.sysId}" />
						<c:param name="fileAllowExt" value="image" />
					</c:import></td>
			</tr>
		<tr>
			<th scope="row">체험이용안내 및 설명</th>
			<td>
				<textarea rows="30" cols="100" id="exprnCn" name="exprnCn" title="체험이용안내"></textarea>
				<script type="text/javascript">
					var exprnCnEdit = new cheditor();              
					exprnCnEdit.config.editorHeight = '300px';     
					exprnCnEdit.config.editorWidth = '100%';       
					exprnCnEdit.inputForm = 'exprnCn';            
					exprnCnEdit.run();
				</script>				
			</td>
		</tr>		
		<tr>
			<th scope="row">신청가능인원</th>
			<td class="font_b"><input type="number" name="exprnNmpr" value="0" min="0" title="신청가능인원"></td>
		</tr>
		<tr>
			<th scope="row">신청권한</th>
			<td class="font_b">
				<input type="checkbox" name="exprnAuthor" id="exprnAuthorAll" value="common=0" title="전체" />&nbsp;전체&nbsp;&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="exprnAuthor"  class="exprnAuthor" value="common=5" title="학생" checked="checked" />&nbsp;학생&nbsp;&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="exprnAuthor" class="exprnAuthor"   value="common=6" title="학부모" />&nbsp;학부모&nbsp;&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="exprnAuthor" class="exprnAuthor" value="common=8" title="교사" />&nbsp;교사&nbsp;&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="exprnAuthor" class="exprnAuthor" value="common=3" title="직원" />&nbsp;직원&nbsp;&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="exprnAuthor" class="exprnAuthor" value="common=2" title="일반" />&nbsp;일반&nbsp;&nbsp;&nbsp;&nbsp;
			</td>
		</tr>
		<tr>
			<th scope="row">신청대상설명</th>
			<td class="font_b"><input type="text" name="exprnTrget" id="exprnTrget" value="" title="대상 추가 설명" style="width: 50%;"></td>
		</tr>
		<tr >
			<th scope="row">신청기간</th>
			<td class="font_b">
				<input type="text" name="reqstBgnde" id="reqstBgnde"  value="" readonly /> 
				
				<select id="reqstBgndeTime1">
						<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select>
				     &nbsp;시&nbsp;&nbsp;
				     <select id="reqstBgndeTime2">
						<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select>&nbsp;&nbsp;&nbsp; 
				~
				&nbsp;&nbsp;&nbsp; 
				<input type="text" name="reqstEndde" id="reqstEndde" value="" readonly />	
				
				<select id="reqstEnddeTime1">
					<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
						<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"> <c:out value="${etimeVal }" /></option>
					</c:forEach>
				</select> &nbsp;시&nbsp;&nbsp;
				<select id="reqstEnddeTime2">
					<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
						<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"> <c:out value="${etimeVal }" /></option>
					</c:forEach>
				</select> &nbsp;분
			</td>
		</tr>
		
		<tr >
			<th scope="row">운영기간</th>
			<td class="font_b">
				<input type="text" name="operBgnde" id="operBeginDt"  value="" readonly /> ~
				<input type="text" name="operEndde" id="operEndDt" value="" readonly />	
			</td>
		</tr>
		<tr >
			<th scope="row">운영시간</th>
			<td class="font_b">
				<select id="operBgndeTime1">
						<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select>
				     &nbsp;시&nbsp;&nbsp;
				     <select id="operBgndeTime2">
						<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select>&nbsp;&nbsp;&nbsp; 
					  ~
					&nbsp;&nbsp;&nbsp; 
				<select id="operEnddeTime1">
					<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
						<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"> <c:out value="${etimeVal }" /></option>
					</c:forEach>
				</select> &nbsp;시&nbsp;&nbsp;
				<select id="operEnddeTime2">
					<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
						<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"> <c:out value="${etimeVal }" /></option>
					</c:forEach>
				</select> &nbsp;분
							
			</td>
		</tr>
		<tr>
			<th>운영요일</th>
			<td>
				<input type="checkbox" name = "operDay"  value="2" class="day" checked />월
               	<input type="checkbox" name = "operDay"  value="3" class="day" checked/>화
               	<input type="checkbox" name = "operDay"   value="4"class="day"  checked/>수
               	<input type="checkbox" name = "operDay"   value="5"class="day"  checked/>목
               	<input type="checkbox" name = "operDay"  value="6" class="day" checked/>금
               	<input type="checkbox"  name = "operDay"  value="7" class="day" />토
               	<input type="checkbox" name = "operDay"  value="1" class="day" />일
			</td>
		</tr>
<!-- 		<tr> -->
<!-- 			<th> 예약일전 신청 가능일 </th> -->
<!-- 			<td>예약일<input type="number" id="reqstYnDate" name="reqstYnDate" min="0" value="30"> 일 이전부터 예약가능 -->
<!-- 			<span style="font-weight: bold; color:red" ><br>※ 0일 경우 예약일 하루전까지 접수 가능 -->
<!-- 			</span> -->
<!-- 			</td> -->
			
<!-- 		</tr> -->
<input type="hidden" id="reqstYnDate" name="reqstYnDate" min="0" value="0">
		<tr>
			<th> 예약일전 취소 가능일 </th>
			<td>예약일<input type="number" id="reqstCancelDate" name="reqstCancelDate" min="0" value="7"> 일 전까지 취소가능
			<br><span style="font-weight: bold; color:red">※ 0일 경우 운영일 당일 취소 가능</span>
			</td>
		</tr>
		<tr >
			<th scope="row">사용여부</th>
			<td class="font_b">
				<input type="radio" name="useAt" id="useAt1"  value="Y" checked />사용
				<input type="radio" name="useAt" id="useAt2" value="N" />	미사용
			</td>
		</tr>
				
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_blue" id="btnInsertexprn" type="button" title="등록">등록</button>
	<button class="btn btn_dark " id="selectexprnMain" type="button" title="취소">취소</button>
</div>