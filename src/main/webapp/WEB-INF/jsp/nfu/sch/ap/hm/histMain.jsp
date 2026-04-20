<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<link href="/css/sch/calendar/jquery-ui.css" rel="stylesheet">
<script src="/js/sch/jquery-ui.min.js"></script>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
<style type="text/css">
.select_tb th, .select_tb td {text-align:center !important;}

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

<h4 class="tit1">연혁 목록</h4>               
<!-- 콘텐츠 -->               
	<div class="top_box">
	<form id="histForm" data-parsley-validate="" class="" novalidate action="">
		<input type="hidden" name="sysId" value="${retMap.sysId }" />
        <section class="boardTop fr">
            <p class="board-total">
            <button type="button" onclick="javascript:histsortMthd();" title="타입 설정" class="btn btn_pink">정렬기준</button>
           		<button type="button" onclick="javascript:histuseMthd();" title="타입 설정" class="btn btn_sky">사용방식 설정</button>
           		<button type="button" onclick="javascript:insertHistAll();" title="일괄등록" class="btn btn_green">일괄등록</button>
                <button class="btn btn_blue" type="button" onclick="javascript:insertHistInfo();">등록</button>
		        <button class="btn btn_red" type="button" onclick="javascript:updateAction('delete');">삭제</button>
		        <c:if test="${retMap.author ne null }">
	        		<button type="button" class="btn btn_dark" id="histSmList">홈페이지 목록</button>
	       		</c:if>
            </p>
        </section>
	</form>        
    </div>
        
    <input type="hidden" id="status" name="status" value="" readonly />
	<form id="updateForm" data-parsley-validate="" class="" novalidate action="">
	<input type="hidden" name="sysId" id="sysId" value="${retMap.sysId }" />
    <div class="post_view">  <!-- 테이블 가로값이 넓을때 post_view 로 감싸주세요! -->
    
    <div id="histsortMthd" class="mgb30 common_display_none">
	<h6 class="tit2 mgt20">연혁정렬기준</h6>
		<table class="basic_tb">
		    <colgroup>
				<col style="width:30%;">
				<col style="width:*">
			</colgroup>
			<tbody>
			<tr>
				<th scope="col">연혁타입 정렬</th>
				<td scope="col">
					<select name="histCodeSort" id="histCodeSort" class="" title="연혁타입정렬" style="width:200px;">
						<option value="NORMAL,CPR" title="학교연혁정렬" <c:if test="${sysHistInfo.histTySort eq '' || sysHistInfo.histTySort eq ''}">selected</c:if>>학교연혁정렬(학교연혁 선출력)</option>
						<option value="CPR,NORMAL" title="법인연혁정렬" <c:if test="${sysHistInfo.histTySort eq ''}">selected</c:if>>법인연혁정렬(학교연혁 후출력)</option>
					</select>
		   		</td>
		   	</tr>
			<tr>
				<th scope="col">연혁일 정렬</th>
				<td scope="col">
					<select name="histDtSort" id="histDtSort" class="" title="연혁일정렬" style="width:200px;">
						<option value="DESC" title="오름차순" <c:if test="${sysHistInfo.histDtSort eq '' || sysHistInfo.histDtSort eq ''}">selected</c:if>>오름차순(최근연혁 선출력)</option>
						<option value="ASC" title="내림차순" <c:if test="${sysHistInfo.histDtSort eq ''}">selected</c:if>>내림차순(최근연혁 후출력)</option>
					</select>
		   		</td>
		   	</tr>
		   	
			</tbody>
			
		</table>
		<div class="mgt10 ar">
	        <button class="btn btn_blue" type="button" onclick="javascript:updateHistSortMthd();">수정</button>
			<button type="button" class="btn btn_dark" onclick="javascript:histuseMthdBack();" >취소</button>
		</div> 
     </div>	
    
    <div id="histuseMthd" class="mgb30 common_display_none">
	<h6 class="tit2 mgt20">연혁 사용방식</h6>
		<table class="basic_tb">
		    <colgroup>
				<col style="width:30%;">
				<col style="width:*">
			</colgroup>
			<tbody>
			<tr>
				<th scope="col">사용방식</th>
				<td scope="col">
					<select name="histCntntsTy" id="histCntntsTy" class="" title="콘텐츠사용방식을 선택해주세요" style="width:200px;" onchange="javascript:cntntsTypeTrans(this.value)">
						<option value="N" title="기본타입" <c:if test="${sysHistInfo.histCntntsTy eq '' || sysHistInfo.histCntntsTy eq 'N'}">selected</c:if>>기본타입</option>
						<option value="O" title="콘텐츠단일사용" <c:if test="${sysHistInfo.histCntntsTy eq 'O'}">selected</c:if>>기본사용+콘텐츠</option>
						<option value="D" title="콘텐츠+기본사용" <c:if test="${sysHistInfo.histCntntsTy eq 'D'}">selected</c:if>>콘텐츠+기본사용</option>
					</select>
		   		</td>
		   	</tr>
			<tr id="histArea4" <c:if test="${sysHistInfo.histCntntsTy eq '' || sysHistInfo.histCntntsTy eq 'N'}">class="common_display_none"</c:if>>
				<th scope="col">콘텐츠(연혁)</th>
				<td scope="col">
					<select id="histCntntsId" name="histCntntsId" class="" title="콘텐츠를 선택해주세요" style="width:200px;">
					<option value="0" title="콘텐츠선택">콘텐츠선택</option>
					<c:forEach var="cntnts" items="${cntntsList }" varStatus="status">
					<option value="${cntnts.cntntsId }" title="${cntnts.cntntsNm }" <c:if test="${cntnts.cntntsId eq sysHistInfo.histCntntsId }">selected</c:if>>${cntnts.cntntsNm }(${cntnts.cntntsId })</option>
					</c:forEach>
					</select>
		   		</td>
		   	</tr>
		   	
			</tbody>
			
		</table>
		<div class="mgt10 ar">
	        <button class="btn btn_blue" type="button" onclick="javascript:updateHistuseMthd();">수정</button>
			<button type="button" class="btn btn_dark" onclick="javascript:histuseMthdBack();" >취소</button>
		</div> 
     </div>	
    
    
                   
        <!-- 셀렉트table -->                        
        <table class="select_tb" id="histList">
            <thead>
                <tr>
                    <th class="ac"><input class="" type="checkbox" onchange="javascript:histAllCheck(this);"></th>
                    <th class="ac">연혁타입</th>
                    <th class="ac"><span class="ess_itm">*</span>연혁 내용 </th>
                    <th class="ac"><span class="ess_itm">*</span>연혁일 </th>
                    <%-- <th class="ac">작성자 명 </th>
                    <th class="ac">작성일 </th>--%>
                    <th> </th>
                </tr>
            </thead>
            <tbody>
            	<c:choose>
            	<c:when test="${!empty histList && fn:length(histList) > 0 }">
				<c:set var="histTypeCheck" value=""/>
            	<c:forEach var="histList" items="${histList}"> 
            	<c:if test="${!empty histTypeCheck || histTypeCheck ne ''}">
            		<c:if test="${histTypeCheck ne histList.histCode}">
            			<tr><td colspan="6"><td></tr>
            			<c:set var="histTypeCheck" value="${histList.histCode}"/>
            		</c:if>
            	</c:if>
                <tr>
                    <td class="ac"><input name="hist_sn" type="checkbox" value="${histList.histSn}"></td>
                     <c:choose>
                    	<c:when test="${histList.histCode eq 'CPR'}">
                    		<td class="ac">법인연혁</td>
                    	</c:when>
                    	<c:when test="${histList.histCode eq 'NORMAL'}">
                    		<td class="ac">학교연혁</td>
                    	</c:when>
                    	<c:otherwise>
                    		<td class="ac">학교연혁</td>
                    	</c:otherwise>
                    </c:choose>
                    <td class="ac">${fn:replace(fn:replace(histList.histCn , lf, "<br/>"), sp, "&nbsp;")}</td>
                    <td class="ac">${histList.histDt} </td>
                    <%-- <td class="ac">${histList.wrterId} </td>
                    <td class="ac">${histList.wrterDt} </td>--%>
                    <td style="text-align: center;">
                    	<button class="btn_M btn_yellow" type="button" onclick="javascript:updateHistInfo(this);">수정</button>
                    </td>
<%--                     <td class="ac common_display_none">${histList.histCn}</td> --%>
                </tr>
                <c:if test="${empty histTypeCheck || histTypeCheck eq ''}">
	                <c:set var="histTypeCheck" value="${histList.histCode}"/>
                </c:if>
                </c:forEach>
                </c:when>
                <c:otherwise>
                <tr>
                	<td colspan="6" style="text-align: center;"> 조회할 목록이 없습니다.</td>
                </tr>
                </c:otherwise>
            	</c:choose>
            </tbody>
        </table>                        
        <!-- //셀렉트table -->  
    </div>
    </form>
<!-- //콘텐츠 --> 

<div id="insertHistAllDiv" class="Pstyle" style="display: none; width: 60%; height: 60%;">
	<div id="insertHistAllDivCnt"></div>
</div>



<script type="text/javascript">
var histMain = {};

(function() {
	'use strict';
	histMain.histTypeSelBox = function(default0) {
		var $histTy = $("<select>").attr({
			id : "hist_code"
			, name : "hist_code"
		}).addClass("input_w90 ac");
		var cmmnDetailCode = "";
		var cmmnDetailCodeNm = "";
		var $opt0 = null;
		<c:forEach var="histCodeList" items="${histCodeList}">
		cmmnDetailCode = '${histCodeList.cmmnDetailCode}';
		cmmnDetailCodeNm = '${histCodeList.cmmnDetailCodeNm}';
		$opt0 = $("<option>").attr("value", cmmnDetailCode);
		$opt0.text(cmmnDetailCodeNm);
		$histTy.append($opt0 );
		</c:forEach>
		$histTy.find("option").each(function() {
			if (default0 == $(this).text() || default0 == $(this).val() ) {
				$(this).attr("selected", "selected");
				return;
			}
		});
		var histType = $("<div>").append($histTy.clone() ).html();
		return histType;
	};
} () );

$(document).ready(function(){
	
	$("#histSmList").on("click",function(){
		$("#histForm").attr("action","/apple/hm/hist/selectHistSmList.do").submit();	
	});
});


function updateAction(Act) {
	var forms = document.getElementById("updateForm");
	
	if (Act == "list") {
		callHistList();
	} else {
		if (Act == "delete") {
			var deleteCheck = "";
			 $('input:checkbox[name="hist_sn"]').each(function() {
			      if($(this).is(":checked")){
			    	  deleteCheck = "Y";
			    	  return;
			      }
			 });

			if(deleteCheck == "Y"){
				if (!confirm("삭제하시겠습니까?")){ 
					return;
				}
			}else{
				alert("체크된 항목이 없습니다.");
				return;
			}
			
		}else if (Act == "insert") {
			if($("#hist_cn").val() == ""){
				alert("연혁 내용을 입력해주세요.");
				$("#hist_cn").focus();
				return;
			}
			if($("#hist_dt").val() == ""){
				alert("연혁일을 입력해주세요.");
				$("#hist_dt").focus();
				return;
			}
			if (!confirm("추가하시겠습니까?")){ 
				return;
			}
		}else if (Act == "update") {
			if($("#hist_cn").val() == ""){
				alert("연혁 내용을 입력해주세요.");
				$("#hist_cn").focus();
				return;
			}
			if($("#hist_dt").val() == ""){
				alert("연혁일을 입력해주세요.");
				$("#hist_dt").focus();
				return;
			}
			if (!confirm("수정하시겠습니까?")){ 
				return;
			}
		}
		
		forms.action = "/apple/hm/hist/" + Act + "HistInfo.do";	
		$.ajax({
			  type		: "POST"
			, url		: forms.action
			, data		: $(forms).serialize()
			, dataType	: "json"
			, error		: function(xhr, status, error) {
				
			},success	: function(obj) {
				switch (Act) {
				case "insert":
					selectAction();
					alert("추가 되었습니다.");
					break;

				case "update":
					selectAction();
					alert("수정 되었습니다.");
					break;

				case "delete":
					selectAction();
					alert("삭제 되었습니다.");
					break;

				default:
					break;
				}
				
			}
		});
	}
}

function insertHistInfo() {
	
	if (!!$("#status").val()) {
		alert("다른 작업도중 수정을 할 수 없습니다.");
		return;
	}
	
	var $tbody = $(".select_tb tbody tr:first");
	var tr = $("<tr/>");
	
	var td = $("<td/>");
	tr.append(td);
	
	var typeNm = "";
	var $histTd = $("<td>").append(histMain.histTypeSelBox("학교연혁") );
	var histType = $("<div>").append($histTd.clone() ).html();
	tr.append(histType);
	
	var histCnCol = $("<td/>");
	{
		var txtInp = $("<textarea/>", {
			id : "hist_cn",
			name : "hist_cn",
			required : true,
			//text : $(this).text()
		}).addClass("input_w90 ac");
		histCnCol.append(txtInp);
	}
	tr.append(histCnCol);
	
	var histDtCol = $("<td/>");
	{
		var calInp = $("<input/>", {
			type : "text",
			id : "hist_dt",
			name : "hist_dt",
			title : "연혁일",
			//value : $(this).text()
		}).addClass("input_w90 ac");
		
 		var calImg = $("<img>", {
			src : "../../../../../images/sch/btn_calendar.png",
			alt : "",
			style : "margin-left: 2px;"
		}); 
		
		histDtCol.append(calInp);
 		histDtCol.append(calImg); 
	}
	tr.append(histDtCol);
	
// 	var writerCol = $("<td/>");
// 	tr.append(writerCol);
	
// 	var writerDt = $("<td/>");
// 	tr.append(writerDt);
	
	var btnCol = $("<td/>", {
		style : "text-align: center"
	});
	{
		var saveBtn = $("<a/>", {
			text : "저장",
			href : "javascript:",
			onclick : "javascript:updateAction('insert'); return;",
			style : "margin-right: 5px;"
		}).addClass("btn_M btn_blue");
		
		var cancelBtn = $("<a/>", {
			text : "취소",
			href : "javascript:",
			onclick : "javascript:cancelAction(this, 'insert'); return;",
		}).addClass("btn_M btn_red");
		
		btnCol.append(saveBtn);
		btnCol.append(cancelBtn);
	}
	tr.append(btnCol);
	
	$tbody.before(tr);
	$("#status").val("N");
	createDatepicker();
	$("#hist_cn").focus();
}

function updateHistInfo(obj) {
	if (!!$("#status").val()) {
		alert("다른 작업도중 수정을 할 수 없습니다.");
		return;
	}
	
	$(obj).closest("tr").find("td").each(function () {
		if ($(this).is(":has(input:checkbox)")) {
			if (!$(this).is(":has(input:checkbox:checked)")) {
				$(this).children().attr("checked", true);
			}
		} else if ($(this).is(":has(button)") || $(this).is(":has(a)")) {
			$(this).children().remove();
			
			var saveBtn = $("<a/>", {
				text : "저장",
				href : "javascript:",
				onclick : "javascript:updateAction('update'); return;",
				style : "margin-right: 5px;"
			}).addClass("btn_M btn_red");
			
			var cancelBtn = $("<a/>", {
				text : "취소",
				href : "javascript:",
				onclick : "javascript:cancelAction(this, 'update'); return;",
			}).addClass("btn_M btn_dark");
			
			$(this).append(saveBtn);
			$(this).append(cancelBtn);
		} else {
			
			if($(this).is(":nth-child(2)")){
				var typeValue = $(this).text();
				$(this).html("");
				var histType = histMain.histTypeSelBox(typeValue);
				$(this).append(histType);
				
			}else if ($(this).is(":nth-child(3)")) {
				var txtInp = $("<textarea/>", {
					id : "hist_cn",
					name : "hist_cn",
					required : true
				}).addClass("input_w90 ac");
				
				var oldTxt = $("<textarea/>", {
					id : "hist_cn_old",
					html  : $(this).html()
				}).addClass("common_display_none");
				
				$(this).text("");
				$(this).append(txtInp);
				$(this).append(oldTxt);
			} else if ($(this).is(":nth-child(4)")) {
				var calInp = $("<input/>", {
					type : "text",
					id : "hist_dt",
					name : "hist_dt",
					title : "연혁일",
					value : $(this).text()
				}).addClass("ac input_w60");
				
				var oldCal = $("<input/>", {
					type : "hidden",
					id : "hist_dt_old",
					value : $(this).text()
				})
				
				var calImg = $("<img>", {
					src : "../../../../../images/sch/btn_calendar.png",
					alt : "",
					style : "margin-left: 2px;"
				});
				
				$(this).text("");
				$(this).append(calInp);
				$(this).append(calImg);
				$(this).append(oldCal);
			} else if ($(this).is(":nth-child(8)")) {
				$("#hist_cn").text($(this).text());
			}
		}
	});
	createDatepicker();
	$("#status").val("U");
}

function cancelAction(obj, act) {
	if (act == "update") {
		$(obj).closest("tr").find("td").each(function () {
			if ($(this).is(":has(input:checkbox)")) {
				if ($(this).is(":has(input:checkbox:checked)")) {
					$(this).children().removeAttr("checked");
				}
			} else if ($(this).is(":has(a)")) {
				$(this).children().remove();
				
				var updBtn = $("<a/>", {
					text : "수정",
					href : "javascript:",
					onclick : "javascript:updateHistInfo(this); return;"
				}).addClass("btn_M btn_yellow");
				
				$(this).append(updBtn);
			} else if ($(this).is(":has(select)") ) {	// 선택박스 처리 추가 
				var selected = $(this).find("option:selected").text();
				$(this).children().remove();
				$(this).text(selected);
			} else {
				if ($(this).is(":nth-child(3)")) {
					var txt  = $(this).find("#hist_cn_old").val();
					$(this).children().remove();
					$(this).html(txt);
				} else if ($(this).is(":nth-child(4)")) {
					var cal = $(this).find("#hist_dt_old").val();
					$(this).children().remove();
					
					$(this).text(cal);
				}
			}
		});
	} else if (act == "insert") {
		var $tr = $(obj).closest("tr");
		$tr.remove();
	}
	
	$("#status").val("");
	
}

function histAllCheck(obj) {
	var checkboxes = $(obj).closest("form").find(":checkbox").not($(obj));
	
	if ($(obj).is(":checked")) {
		$(obj).closest("form").find(":checkbox").not($(obj)).each(function() {
			if (!$(this).is(":checked")) {
				$(this).prop("checked", true);
			}
		});
	} else {
		$(obj).closest("form").find(":checkbox").not($(obj)).each(function() {
			if ($(this).is(":checked")) {
				$(this).prop("checked", false);
			} 
		});
	}
}

function createDatepicker() {
	var date = $.datepicker.formatDate("yy.mm.dd", new Date());
	if (!!$("#hist_dt").val()) {
		date = $("#hist_dt").val().trim();
	}
	
 	$("body").on("focus", "#hist_dt", function() {
		$(this).datepicker({
			dateFormat: 'yy.mm.dd',
			defaultDate: date,
			closeText: '닫기',
		    prevText: '이전 달',
		    nextText: '다음 달',
		    currentText: '오늘',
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
		    changeYear: true
		});
	}); 
}

function callHistList() {
	$.ajax({
		  type		: "POST"
		, url		: "/apple/hm/hist/selectHistList.do"
		, error		: function(xhr, status, error) {
			
		},success	: function(obj) {
			$("#status").val("");
			$("#updateForm").empty();
			$("#updateForm").html(obj);
		}
	});
}

function selectAction() {
	$('#histForm').attr('action','/apple/hm/hist/histMain.do').attr('method','POST').submit();
}

//조회
$('#sysId').change(function(){
	$('#histForm').attr('action','/apple/hm/hist/histMain.do').attr('method','POST').submit();
});


//일괄등록 페이지 호출
function insertHistAll(){
	$.ajax({
		type : "post",
		url : "/apple/hm/hist/insertAllHistPage.do",
	 	data : { 
				sysId : $("#sysId").val()
    	},
		dataType : "html", 
		success : function(data) {
			
			$('#insertHistAllDivCnt').html(data);
			
			$('#insertHistAllDiv').bPopup({
				modalClose : false,
				opacity : 0.7
			});
			
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});	
	
}
//정렬UI출력
function histsortMthd(){
	if (!!$("#status").val()) {
		alert("다른 작업도중 수정을 할 수 없습니다.");
		return;
	}
	
	$("#histsortMthd").removeClass("common_display_none");
	
	$("#status").val("M");
}
//정렬 확인

function updateHistSortMthd(){
	
	if(!confirm('정렬기준을 수정하시겠습니까?')) return;
	
	$.ajax({
		type : "post",
		url : "/apple/hm/hist/histSortMthd.do",
	 	data : $("#updateForm").serialize(),
		success : function(data) {
			if (data = "success"){
				selectAction();
				alert("정렬 되었습니다.");
			}else{
				alert("수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 등록해주시기 바랍니다.");
			}
			
		},
		error : function(data) {
 			alert("수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
		    		+"\n다시 한번 등록해주시기 바랍니다.");
		}		
	});	
	
	
}

function histuseMthd(){
	if (!!$("#status").val()) {
		alert("다른 작업도중 수정을 할 수 없습니다.");
		return;
	}
	
	$("#histuseMthd").removeClass("common_display_none");
	
	$("#status").val("M");
}

function histuseMthdBack(){
	$("#histuseMthd").addClass("common_display_none");
	$("#histsortMthd").addClass("common_display_none");
	$("#status").val("");
}

function updateHistuseMthd(){
	
	if(!confirm('연혁사용방식 정보를 수정하시겠습니까?')) return;
	
	$.ajax({
		type : "post",
		url : "/apple/hm/hist/histUseMthd.do",
	 	data : $("#updateForm").serialize(),
		success : function(data) {
			if (data = "success"){
				alert("수정 되었습니다.");
			}else{
				alert("수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 등록해주시기 바랍니다.");
			}
			
		},
		error : function(data) {
 			alert("수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
		    		+"\n다시 한번 등록해주시기 바랍니다.");
		}		
	});	
	
	
}



function cntntsTypeTrans(type){
	
	if(type == 'N'){
		$("#histArea4").addClass("common_display_none");
	}else{
		$("#histArea4").removeClass("common_display_none");
		
	}
}

</script>
