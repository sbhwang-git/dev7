<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
<script type="text/javascript">
$(document).ready(function(){
	qiemSnAddEvent();
	var qrspnsAuth = $("#qrspnsAuth").val();
	if (qrspnsAuth == 'common=20'){
		indivAddEvnet();	
	}
	
	var dl = document.querySelectorAll('dl');
	for (let i = 0; i < dl.length; i++) {
		//console.log(1);
		var dd = dl[i];
		var ul = dd.querySelector('ul');
		var liCnt = ul.querySelectorAll('li').length;
		
		if(liCnt > 7) {
			var li = ul.querySelectorAll('li');
	        for (let j = 0; j < li.length; j++) {
	        	li[j].style.display = 'inline-block';  
	        }
		}
	}
});

function qiemSnAddEvent(){
	var  	qScoreAt_val  = "";
	var qesitmQScore_val  = "";
	var   qiemQScore_val  = "";
	var    qSingleAt_val  = "";
	var qesitmQSingle_val = "";
	var   qiemQSingle_val = "";
	var     qEssntlAt_val = "";
	var   qEssntlAt_score = "";
	var qSubjectiveAt_val = "";
	var qesitmQSubjective_val = "";
	var qiemQSubjective_val = "";
	
	<c:forEach var='qiList' items='${qesList}'>
	    
	    if ( '${qiList.qrspnsTy}' == 'qSingle'){
	    		qSingleAt_val  = 'qSingle';
	    	qesitmQSingle_val += '${qiList.qesitmSn}' +"/";
	    	  qiemQSingle_val += '${qiList.qiemSn}' +"/";
	    }
	    if ( '${qiList.qrspnsTy}' == 'qScore'){
	    	 qesitmQScore_val += '${qiList.qesitmSn}' +"/";
	    	   qiemQScore_val += '${qiList.qiemSn}' +"/"; 
	    	   	 qScoreAt_val  = 'qScore';
	     if ( '${qiList.qessntlAt}' == 'Y'){
	    	 qEssntlAt_score += '${qiList.qiemSn}'+"/";
	   	    }
	    }
	    if ( '${qiList.qrspnsTy}' == 'qSubjective'){
	    	qesitmQSubjective_val += '${qiList.qesitmSn}' +"/";
	    	  qiemQSubjective_val += '${qiList.qiemSn}' +"/";
    		qSubjectiveAt_val  = 'qSubjective';
    	}
	    
	    if ( '${qiList.qessntlAt}' == 'Y'){
	    	  qEssntlAt_val += '${qiList.qesitmSn}'+"/";
	    }
	</c:forEach>
	 
	// 마지막 / 에러 제거
	if (qesitmQSingle_val.endsWith("/")) {
		qesitmQSingle_val = qesitmQSingle_val.slice(0, -1);
	}
	if (qiemQSingle_val.endsWith("/")) {
		qiemQSingle_val = qiemQSingle_val.slice(0, -1);
	}
	if (qesitmQScore_val.endsWith("/")) {
		qesitmQScore_val = qesitmQScore_val.slice(0, -1);
	}
	if (qiemQScore_val.endsWith("/")) {
		qiemQScore_val = qiemQScore_val.slice(0, -1);
	}
	if (qEssntlAt_score.endsWith("/")) {
		qEssntlAt_score = qEssntlAt_score.slice(0, -1);
	}
	if (qesitmQSubjective_val.endsWith("/")) {
	    qesitmQSubjective_val = qesitmQSubjective_val.slice(0, -1);
	}
	if (qiemQSubjective_val.endsWith("/")) {
		qiemQSubjective_val = qiemQSubjective_val.slice(0, -1);
	}
	if (qEssntlAt_val.endsWith("/")) {
		qEssntlAt_val = qEssntlAt_val.slice(0, -1);
	}
	 
	if (qScoreAt_val == 'qScore'){
    	$("#qScoreAt").val(qScoreAt_val);
        $("#qesitmQScore_val").val(qesitmQScore_val);
        $("#qiemQScore_val").val(qiemQScore_val);	
	}
       
	if(qSingleAt_val == 'qSingle'){
    	$("#qSingleAt").val(qSingleAt_val);
        $("#qesitmQSingle_val").val(qesitmQSingle_val);
        $("#qiemQSingle_val").val(qiemQSingle_val);	
	}
       
	if(qSubjectiveAt_val == 'qSubjective'){
       	$("#qSubjectiveAt").val(qSubjectiveAt_val);
       	$("#qesitmQSubjective_val").val(qesitmQSubjective_val);
        $("#qiemQSubjective_val").val(qiemQSubjective_val);
	}        
       
	$("#qEssntlAt_val").val(qEssntlAt_val);
	$("#qEssntlAt_score").val(qEssntlAt_score);
}

 function indivAddEvnet(){
 	var indivList = "";
	 	indivList += "<h4>개인정보입력란</h4>";
	 	indivList += "<table class='idDivTable'>";
	 	indivList += "  <colgroup>";
	 	indivList += "    <col style='width: 20%'>";
	 	indivList += "    <col style='width: 80%'>";
	 	indivList += "  </colgroup>";
 		indivList += "  <tbody>";
		indivList += "    <tr>";
		indivList += "    	<th>이름</th>";
		indivList += "    	<td><input type='text' name ='qmrUsNm'  id ='qmrUsNm' class='qmrUsNm' value=''/></td>";
		indivList += "    </tr>";
		indivList += "    <tr>";
		indivList += "    	<th>전화번호</th>";
		indivList += "    	<td><input type='text' name ='qmrUsPnum'  id ='qmrUsPnum' class='qmrUsPnum onylNum' placeholder=' - 를 빼고 입력해주세요.' value=''/></td>";
		indivList += "    </tr>";
		indivList += "  </tbody>";
		indivList += "</table>";
	$(".indivDiv").append(indivList);
 }
</script>
<div class="post_view">

	<!-- 셀렉트table -->
	<form method="post" id="viewQestnrForm" name="viewQestnrForm">
	<input type = "hidden" id ="sysId" name="sysId" value ="<c:out value="${qerMap.sysId}"/>"> 
	<input type = "hidden" id ="qustnrSn" name="qustnrSn" value ="<c:out value="${qerMap.qustnrSn}"/>"> 
	<input type = "hidden" id ="qestnrSn" name="qestnrSn" value ="<c:out value="${qerMap.qestnrSn}"/>"> 
	<input type = "hidden" id ="qesitmQSingle_val" name="qesitmQSingle_val" value =""> 
	<input type = "hidden" id ="qiemQSingle_val" name="qiemQSingle_val" value =""> 
	<input type = "hidden" id ="qMultiArr" name="qMultiArr" value ="N"> 
	<input type = "hidden" id ="qesitmQScore_val" name="qesitmQScore_val" value =""> 
	<input type = "hidden" id ="qiemQScore_val" name="qiemQScore_val" value =""> 
	<input type = "hidden" id ="qSingleAt" name="qSingleAt" value =""> 
	<input type = "hidden" id ="qScoreAt" name="qScoreAt" value =""> 
	<input type = "hidden" id ="qSubjectiveAt" name="qSubjectiveAt" value ="">
	<input type = "hidden" id ="qesitmQSubjective_val" name="qesitmQSubjective_val" value =""> 
	<input type = "hidden" id ="qiemQSubjective_val" name="qiemQSubjective_val" value ="">		
	<input type = "hidden" id ="qEssntlAt_val" name="qEssntlAt_val" value =""> 
	<input type = "hidden" id ="qEssntlAt_score" name="qEssntlAt_score" value =""> 
	<input type = "hidden" id ="qrspnsAuth" name="qrspnsAuth" value ="<c:out value="${qerMap.qrspnsAuth}"/>"> 
	<input type = "hidden" id ="qustnrFlag" name="qustnrFlag" value ="<c:out value="${qerMap.qustnrFlag}"/>"> 
		<div class="BD_table">
			<table>
				<caption>설문 제목, 내용을 확인할 수 있습니다.</caption>
				<colgroup>
					<col style="width: 15%;">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th scope="row"><label for="nttSj">설문제목</label></th>
						<td><c:out value="${qustnrMap.qestnrTitle}"/></td>
					</tr>
					<tr>
						<th scope="row"><label for="nttSj">설문내용</label></th>
						<td><c:out value="${fn:replace(qestnrMap.qestnrCn , lf, '<br/>')}" escapeXml="false" /></td>
					</tr>
				</tbody>
			</table>
		</div>
		
		<p class="mgt20"></p>
		<c:set var="qesitmSnTemp" value="" />
		<c:set var="qesitmSnTemp2" value="" />
		<c:forEach var="qList2" items="${qesList}" varStatus="status2">
			<c:if test="${not empty qList2.qiemSn}">
			<c:choose>
				<c:when test="${empty qesitmSnTemp }">
					<c:set var="qesitmSnTemp" value="${qList2.qesitmSn}" />
				</c:when>
				<c:otherwise>
					<c:choose>
						<c:when test="${!fn:contains(qesitmSnTemp,qList2.qesitmSn) }">
							<c:set var="qesitmSnTemp" value="${qesitmSnTemp},${qList2.qesitmSn}" />
						</c:when>
						<c:otherwise>
							<c:choose>
								<c:when test="${empty qesitmSnTemp2}">
									<c:set var="qesitmSnTemp2" value="${qList2.qesitmSn}" />
								</c:when>
								<c:otherwise>
									<c:set var="qesitmSnTemp2" value="${qesitmSnTemp2},${qList2.qesitmSn}" />
								</c:otherwise>
							</c:choose>
						</c:otherwise>
					</c:choose>
				</c:otherwise>
			</c:choose>
			</c:if>
		</c:forEach>
		<c:set var="qesitmSnTemp" value="${fn:replace(qesitmSnTemp,',,',',')}" />
		</br>
		<c:set var="QESITM_SN" value="" />
		<c:forEach var="qList" items="${qesList}" varStatus="status">
			<c:if test="${!empty qList.qesitmTitle}">
				<c:if test="${!empty QESITM_SN}">
					</tbody>
			</table>
		</div>
		<p class="mgt20"></p>
				</c:if>
				<c:set var="QESITM_SN" value="${qList.qesitmSn }" />
		<div class ="BD_table">
			<table>
				<caption>설문 문항에 응답할 수 있습니다.</caption>
				<colgroup>  
				  	<col width="90%">
				  	<col width="10%">
				</colgroup>
				<tbody>	
					<tr>
						<th colspan="2" class="tb_bg al">
							<c:out value="${qList.qesitmTitle}"/>
						</th>
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qSingle'}">
			<c:choose>
				<c:when test="${!fn:contains(qesitmSnTemp2,qList.qesitmSn) && qList.qetcAt == 'Y'}">
					<tr>
						<td colspan="2">
						  	<input type="text" name = "qEtc<c:out value="${qList.qiemSn}"/>" id = "qEtc<c:out value="${qList.qiemSn}"/>" class="qEtcClass" placeholder ="내용을입력해주세요." value="" style="width:100px"/>
						  	<input type="radio" name="qSingle<c:out value="${qList.qesitmSn}"/>" id = "qSingle<c:out value="${qList.qiemSn}"/>" class="qSingle<c:out value="${qList.qesitmSn}"/>" value="<c:out value="${qList.qiemSn}"/>" checked="checked"  style="display: none;"/>
						</td>
					</tr>
					
				</c:when>
				<c:otherwise>
					<tr>
						<td class="font_blue"><c:out value="${qList.qiemTitle}"/></td>
						<td nowrap="">
							<input type="radio" name="qSingle<c:out value="${qList.qesitmSn}"/>" id = "qSingle<c:out value="${qList.qiemSn}"/>" class="qSingle<c:out value="${qList.qesitmSn}"/>" value="N" onClick = "qSingleAtEvent(<c:out value="${qList.qesitmSn}"/>,<c:out value="${qList.qiemSn}"/>)"/>
						</td>
					</tr>
					<c:if test="${qList.qetcAt == 'Y'}">
					<tr>
						<td colspan="2">
						  	<input type="text" name = "qEtc<c:out value="${qList.qiemSn}"/>" id = "qEtc<c:out value="${qList.qiemSn}"/>" class="qEtcClass" placeholder ="기타내용을입력해주세요." value="" style="width:100px"/>
						</td>
					</tr>
					</c:if>
				
				</c:otherwise>
			</c:choose>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qMulti'}">
					<tr>
						<td class="font_blue"><c:out value="${qList.qiemTitle}"/></td>
						<td nowrap=""> 
						   	<input type="checkbox" name="qMulti[]" class="qMulti" id ="qMulti<c:out value="${qList.qesitmSn}"/>" value="<c:out value="${qList.qesitmSn}"/>/<c:out value="${qList.qiemSn}"/>" >
						   	<input type="hidden" name="qMulti<c:out value="${qList.qesitmSn}"/>/<c:out value="${qList.qiemSn}"/>" class="qMulti<c:out value="${qList.qiemSn}"/>" value="<c:out value="${qList.qesitmSn}"/>/<c:out value="${qList.qiemSn}"/>" >
						</td>
					</tr>
				<c:if test="${qList.qetcAt == 'Y'}">
					<tr>
						<td colspan="2">
						  	<input type="text" name = "qEtc<c:out value="${qList.qiemSn}"/>" id = "qEtc<c:out value="${qList.qiemSn}"/>" class="qEtcClass" placeholder ="기타내용을입력해주세요." value="" style="width:100px" />
						</td>
					</tr>
				</c:if>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qScore'}">
					<tr id ="qScoreTr">
						<td class="font_blue"><c:out value="${qList.qiemTitle}"/></td>
						<td nowrap="">
						   	<select name="qScore<c:out value="${qList.qiemSn}"/>" id="qScore<c:out value="${qList.qiemSn}"/>" class="qScore" title="점수를 선택해주세요" style="width:150px">
						    	<option value="N">점수선택</option>
								<c:forEach var="score"  varStatus="i" begin="1" end="${qList.qesitmScore}" step="1">
								<option value="<c:out value="${score}"/>"><c:out value="${score}"/></option>
								</c:forEach> 
							</select>
						</td>
					</tr>
				<c:if test="${qList.qetcAt == 'Y'}">
					<tr>
						<td colspan="2">
						  	<input type="text" name = "qEtc<c:out value="${qList.qiemSn}"/>" id = "qEtc<c:out value="${qList.qiemSn}"/>" class="qEtcClass" placeholder ="기타내용을입력해주세요." value="" style="width:100px"/>
						</td>
					</tr>
				</c:if>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qSubjective'}">
				<tr>
					<td colspan="2">
						<textarea name = "qSubjective<c:out value="${qList.qesitmSn}"/>" id = "qSubjective<c:out value="${qList.qesitmSn}"/>" class="qSubjectiveClass" title="<c:out value="${qList.qesitmTitle}"/>의 주관식 답변" placeholder ="내용을입력해주세요. (1000byte 이내)" style="width:100%; height:100px;"></textarea>
					  	<div style="width: 100%; text-align: right;">
					  		<span id="counter<c:out value="${qList.qesitmSn}"/>">(0 / 최대 1000byte)</span>
					  	</div>
				  	</td>
				</tr>
			</c:if>
			<c:if test="${status.count eq qesListSize}">
					</tbody>
			</table>
		</div>
			</c:if>
				</c:forEach>
	</form>
	
	<!-- //셀렉트table -->
	<div class="ac mgt10">
		<a href="javascript:" id="insertQesBtn" class="btn btn_blue" onClick = "javascript:insertQrspnsEvent()">결과제출</a>
		<a href="javascript:" id="cancelQesBtn" class="btn btn_dark">돌아가기</a>
	</div>
</div>

<script type="text/javascript">
	
	//목록
	$(document).on('click', '#cancelQesBtn', function(){
		var forms = document.viewQestnrForm;
		forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsList.do?mi=${mi}";
		forms.submit();
	});
		
	//선택여부 체크
	function qSingleAtEvent(paraQesitmSn,paraQiemSn,el){
		if($("#qSingle"+paraQiemSn).is(":checked")){
			$("#qSingle"+paraQiemSn).val(paraQiemSn);
		}else{
			$("#qSingle"+paraQiemSn).val("N");
		}
	}
		
	//결과제출
	function insertQrspnsEvent(){
		var qrspnsAuth = $("#qrspnsAuth").val();
		if (qrspnsAuth == 'common=20'){
			if ($("#qmrUsNm").val() == ""){
				alert("이름을 입력해주세요.");return;
			}
			if ($("#qmrUsPnum").val() == ""){
				alert("전화번호를 입력해주세요.");return;
			}
		}
		
	  //필수여부 체크
	  var qEssntlAt_val   = $("#qEssntlAt_val").val();
	  var qEssntlAtObj    = qEssntlAt_val.split('/');
	  var qScoreEssntlCnt = 0;
	  if (qEssntlAt_val.length > 0){
	   for( var k = 0 ; k < qEssntlAtObj.length; k ++){
		if($("input:radio[name=qSingle"+qEssntlAtObj[k]+"]").val() != null){
	     if($("input:radio[name=qSingle"+qEssntlAtObj[k]+"]:checked").length == 0){
	    	 alert("응답하지 않은 항목이 있습니다.");
			return;
		  }		
		}
		if($("input:checkbox[id=qMulti"+qEssntlAtObj[k]+"]").val() != null){
	     if($("input:checkbox[id=qMulti"+qEssntlAtObj[k]+"]:checked").length == 0){
	    	alert("응답하지 않은 항목이 있습니다.");
	    	return;
	      }
		 }
	    }
	   }
	  var   qEssntlAt_score = $("#qEssntlAt_score").val();
	  var qEssntlAtScoreObj = qEssntlAt_score.split('/');
	  if (qEssntlAt_score.length > 0){
	   for( var s = 0 ; s < qEssntlAtScoreObj.length; s ++){
		if($("#qScore"+qEssntlAtScoreObj[s]).val() != null){
		 if(($("#qScore"+qEssntlAtScoreObj[s]).val() == "N")){
		    alert("응답하지 않은 항목이 있습니다.");
		    return;
		 }
		}
	   }
	  }
	  
	  

	// 기타 선택 시 기타 내용 입력 여부 체크
	  var missingEtcInputs = [];

	  // qSingle(라디오 버튼) 항목 검사
	  $("input[type='radio'][name^='qSingle']").each(function() {
	      var radioName = $(this).attr('name');
	      var selectedRadio = $("input[name='" + radioName + "']:checked"); // 선택된 라디오 버튼 확인
	      
	      if (selectedRadio.length > 0) { // 체크된 라디오 버튼이 있을 때만 검사
	          var radioLabel = selectedRadio.next("label").text(); // 선택된 항목의 레이블 텍스트 가져오기

	          if (radioLabel.includes('기타')) { // 레이블에 '기타' 텍스트가 포함되는지 확인
	              var etcInput = selectedRadio.closest("dd").find("input[type='text']"); // 같은 <dd> 안의 '기타' 입력 필드 찾기

	              if (etcInput.length > 0 && etcInput.val().trim() === "") { // 입력 필드가 비어 있으면
	                  missingEtcInputs.push(etcInput); // 비어 있는 입력 필드를 배열에 추가
	              }
	          }
	      }
	  });

	  // qMulti(체크박스) 항목 검사
	  $("input[type='checkbox'][name='qMulti[]']").each(function() {
		    if ($(this).is(":checked")) { // 체크된 체크박스가 있을 때만 검사
		        var checkboxLabel = $(this).next().next("label").text(); // 체크된 항목의 레이블 텍스트 가져오기
		
		        if (checkboxLabel.includes('기타')) { // 레이블에 '기타' 텍스트가 포함되는지 확인
		            // 해당 '기타' 체크박스와 같은 <dd> 안의 텍스트 입력 필드를 찾기
		            var etcInput = $(this).closest("dd").find("input[type='text']"); 
		
		            if (etcInput.length > 0 && etcInput.val().trim() === "") { // 입력 필드가 비어 있으면
		                missingEtcInputs.push(etcInput); // 비어 있는 입력 필드를 배열에 추가
		            }
		        }
		    }
		});

	  // 비어 있는 '기타' 입력 필드가 있으면 경고 표시
	  if (missingEtcInputs.length > 0) {
	      alert("기타 항목을 선택한 경우 내용을 입력해주세요.");
	      missingEtcInputs[0].focus(); // 첫 번째 비어 있는 입력 필드로 포커스 이동
	      return;
	  }


      //다건 선택 여부
      var chkbox = $(".qMulti");
	  if( chkbox.length > 0){
	  var chk_array = Array();
	  var chk_cnt   = 0;
	  for(i= 0 ; i < chkbox.length ; i++) {
	  if (chkbox[i].checked == true){
		  chk_array[chk_cnt] = chkbox[i].value;
 	      chk_cnt++;
	      }
	     }	
	    $("#qMultiArr").val(chk_array);
	  }
          if(!confirm("결과를 제출 하시겠습니까?"))return;
	   var data = $("#viewQestnrForm").serialize();			
	   
	    $.ajax({
				 type : "POST",
				  url : "/<c:out value="${ctx}"/>/qr/qrspns/insertQrspnsInfo.do?mi=${mi}",
		     dataType : "json",
				 data : data,
			  success : function(result){
						alert("완료되었습니다.");
						var forms = document.viewQestnrForm;
						    forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsList.do?mi=${mi}";
						    forms.submit();
				},
			    error : function(result){   
					    alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}					
			 });
	};	
	
	$("[id^='qSubjective']").keyup(function (e){
	    var qesitmSn = $(this).attr('id').split('qSubjective')[1];    
	    //var content = $(this).val();		    
	
	    $('#counter' + qesitmSn).html("("+calByte.getByteLength($(this).val())+" / 최대 1000byte)");
	    
	    if (calByte.getByteLength($(this).val()) > 1000){
	    	alert("최대 1000byte까지 입력 가능합니다.");
	        $(this).val(calByte.cutByteLength($(this).val(), 1000));
	        $('#counter' + qesitmSn).html("("+calByte.getByteLength($(this).val())+" / 최대 1000byte)");
	    }
	    
	});
	
	var calByte = {
			getByteLength : function(s) {

				if (s == null || s.length == 0) {
					return 0;
				}
				var size = 0;

				for ( var i = 0; i < s.length; i++) {
					size += this.charByteSize(s.charAt(i));
				}

				return size;
			},
				
			cutByteLength : function(s, len) {

				if (s == null || s.length == 0) {
					return 0;
				}
				var size = 0;
				var rIndex = s.length;

				for ( var i = 0; i < s.length; i++) {
					size += this.charByteSize(s.charAt(i));
					if( size == len ) {
						rIndex = i + 1;
						break;
					} else if( size > len ) {
						rIndex = i;
						break;
					}
				}

				return s.substring(0, rIndex);
			},

			charByteSize : function(ch) {

				if (ch == null || ch.length == 0) {
					return 0;
				}

				var charCode = ch.charCodeAt(0);

				if (charCode <= 0x00007F) {
					return 1;
				} else if (charCode <= 0x0007FF) {
					return 2;
				} else if (charCode <= 0x00FFFF) {
					return 3;
				} else {
					return 4;
				}
			}
		};
</script>