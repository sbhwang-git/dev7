<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- <script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script> -->
<script type="text/javascript" src="/js/sch/ap/ss/combine.js"></script>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<style>
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	margin-top:30px;
	background-color:#fff;
}
</style>
<!-- 컨테이너 -->
<div class="sub_content">
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>
	<!-- 서브콘텐츠 -->
		<h4 class="tit1 mgt30">학교상징 등록</h4>
		<form name="symbolInsertForm" id="symbolInsertForm" enctype="multipart/form-data" method="post">
		<input type="hidden" name="sysId" value="<c:out value="${schulSymbolMap.sysId}"/>" >
		<input type="hidden" name="sysNm" value="<c:out value="${schulSymbolMap.sysNm}"/>" >
		<input type="hidden" id="imgAllowExt" value="<c:out value="${schulSymbolMap.imgAllowExt}"/>" >
		<input type= "hidden" id = "symbolTbCnt" name="symbolTbCnt" value=""/>

			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row" class="ac">템플릿</th>
						<td class="font_b">
						<ul class="symbol_tem_sel">
							<li class="tem_01">
								<input type="radio" name="symbolTmplat" value="A" checked /><label for="symbol_sel_01">A</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('A')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_02">
								<input type="radio" name="symbolTmplat" value="B"  /><label for="symbol_sel_02">B</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('B')" class='btn_M btn_green'>미리보기</a>
							</li>
						</ul>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>교육 철학</th>
						<td class="font_b">
						<input type='text' name="symbolLes" id="symbolLes" maxlength='128' class='input_w90' />
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">상징 추가</th>
						<td class="font_b"><a href="javascript:" class="btn btn_sky" id = "add" onclick="javascipt:addSymbol()">상징추가하기</a></td>
					</tr>
				</tbody>
			</table>
			
			<div class='optionDiv'>
			</div>
		</form>
		
		
		<div class="ar mgt20">
			<a href="javascript:" title="등록" class="btn btn_blue insertBtn">등록</a>
			<jsp:include page="../inc/incListBtn.jsp" >
				<jsp:param name="is_cancel_avail" value="<c:out value="${schulSymbolMap.isCombine}"/>" />
				<jsp:param name="form_name" value="symbolInsertForm" />
				<jsp:param name="form_action" value="/apple/ss/schulSymbol/selectSchulSymbolSmList.do" />
				<jsp:param name="btn_name" value="목록" />
			</jsp:include>
		</div>
		<!-- 하단 포커스 -->
		<jsp:include page="./inc/schulSymbolBottom.jsp" />
		<!--템플릿 미리보기 -->  
        <div class ="viewTmplatDiv Pstyle" style="display:none; width:75%; height:75%;">
        	<div class ="viewTmplatDivCnt" ></div>
        </div>
</div>

<script type="text/javascript">
	var schulSymbolInsert = {};
	
	(function() {
		'use strict';
		
		$(function() {
			combine.hideBackBtn($(".backBtn"), '${schulSymbolMap.isCombine}');
			// 항목 이름 가져오기 
			schulSymbolInsert.getThNm = function($input) {
				var $tr = $input.closest("tr");
				var $th = $tr.find("th");
				var trTxt = $tr.text().trim().replace(/^\*/, '');
				return trTxt;
			};
			// 필수항목 처리 
			schulSymbolInsert.chckEssential = function(selector) {
				var $obj = $("#" + selector);
				if ($obj.length <= 0) {
					return true;
				}
				var val = $obj.val() || "";
				if (val == "") {
					var nm = schulSymbolInsert.getThNm($obj);
					alert(nm + "을(를) 입력해주세요.");
					$obj.focus();
					return;
				}
				return true;
			} 
		});
	} () );
	//취소
	$(document).on("click", ".backBtn", function() {
		if (!confirm("취소하시겠습니까?")) return;
		$("#symbolInsertForm").attr('action', '/apple/ss/schulSymbol/selectSchulSymbolList.do').submit();
	});
	
	//문항 카운트
	var addSymbolCount = 0;
	//상징 추가
	function addSymbol(){
		addSymbolCount++;
		var itemCnt = $(".symbolTb").length;
		
		if(itemCnt > 4){
			alert("상징은 5개까지 추가 가능합니다.");
			return;
		}
		var $ess = $("<span>").addClass("ess_iem").text("*"); 
		var essHtml = $("<div>").append($ess.clone() ).html();
		var viewList = "";
			viewList += "<h6 class='tit2 mgt20' id ='symbolTit"+addSymbolCount+"'>상징&nbsp;&nbsp;<a href='javascript:' class='btn_S btn_red' id='cancelQesitmBtn' onClick='javascript:cancelSymbolEvent("+addSymbolCount+")'>상징삭제</a></h4>";
			viewList += "<table class='detail_tb symbolTb' id = 'symbolTb"+addSymbolCount+"' data-sn="+addSymbolCount+">";
			viewList += "  <colgroup>";
			viewList += "    <col style='width: 15%'>";
			viewList += "    <col style='width: 85%'>";
			viewList += "  </colgroup>";
			viewList += "  <tbody>";
			viewList += "    <tr>";
			viewList += "     <th>" + essHtml + "상징 제목</th>";
			viewList += "     <td><input type='text' name='symbolTitle"+addSymbolCount+"'  id ='symbolTitle"+addSymbolCount+"' value='' maxlength='128' class=\"input_w90 symbolTitle\" /></td>";
			viewList += "    </tr>";
			viewList += "    <tr>";
			viewList += "     <th>" + essHtml + "상징 내용</th>";
			viewList += "     <td><textarea name='symbolCn"+addSymbolCount+"' id ='symbolCn"+addSymbolCount+"' class=\"symbolCn\" cols='45' rows='6' maxlength='1300' style='width: 100%'></textarea></td>";
			viewList += "	<script type='text/javascript'>var symbolCn"+addSymbolCount+" = new cheditor(); symbolCn"+addSymbolCount+".config.editorHeight = '150px';";    
			viewList += "	symbolCn"+addSymbolCount+".config.editorWidth = '100%'; symbolCn"+addSymbolCount+".inputForm = 'symbolCn"+addSymbolCount+"';";            
			viewList += "   symbolCn"+addSymbolCount+".run();<\/script>";    
			viewList += "     </td>";
			viewList += "    </tr>";
			viewList += "    <tr>";
			viewList += "     <th>" + essHtml + "상징 이미지</th>";
			viewList += "     <td><input type='file' id='imgFile"+addSymbolCount+"' class=\"input_w90 file\" name='file' onChange='javascript:getFilesExt(this,"+addSymbolCount+")'/></td>";
			viewList += "    </tr>";
			viewList += "  </tbody>";
			viewList += "</table>";
			$(".optionDiv").append(viewList);
		schulSymbolBottom.focusBottom(); 
		alert("상징을 추가했습니다.");
	};
	
	//문항 추가 취소하기
	function cancelSymbolEvent(addSymbolCount){
		$("#symbolTit"+addSymbolCount).remove();	
		$("#symbolTb"+addSymbolCount).remove();	
	};
	
	//파일 확장자 체크
	function getFilesExt(obj,id) 
    { 
			var file = obj.files[0];
			var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#imgFile"+id).val("");
		    	 $("#imgFile"+id).focus();
		    } 
    } 

	
	//미리보기
	function viewTmplat( tmplatSn ) {
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    		  tmplatId : tmplatSn
		    },
		     url : "/apple/ss/schulSymbol/selectSchulSymbolTmplatView.do",
		 success : function(result){
			 		
			 	   setPopup(result);
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	 });	
		
	}
	
	//템플릿 미리보기
	function setPopup(paraData) {
		
		var windowWidth = $( window ).width();
		
		//모바일
		if( windowWidth < 500) {
		
		//윈도우
		} else {
			
			$('.viewTmplatDivCnt').html(paraData);
			
			$('.viewTmplatDiv').bPopup({
				modalClose : false,
				opacity : 0.5,
				positionStyle :'fixed'
				
			});
			
	   }
		
	};
		
	//입력
	$(document).on(	"click", ".insertBtn", function() {
					
		var imgFile = $("#imgFile").val();
		//교육 철학 체크
		var $symbolLes = $("#symbolLes");
		var symbolLesVal = $symbolLes.val() || "";
		switch (symbolLesVal) {
		case "":
			var symbolLesNm = schulSymbolInsert.getThNm($symbolLes);
			alert(symbolLesNm + "을 입력해주세요.");
			$("#symbolLes").focus();
			return;
		}
		
// 		//상징체크
// 		var symbolData = "";
// 		$('.symbolTb').each(function(idx) {

// 			if (idx == 0) {
// 				symbolData = $(this).attr('data-sn');
// 			} else {
// 				symbolData += ":" + $(this).attr('data-sn');
// 			}
// 		});

// 		//상징 값 체크
// 		var symChk = symbolData.split(":");
// 		var symChk0 = ""; 
// 		var essArr = "symbolTitle,symbolCn,imgFile".split(",");
// 		for (var idx = 0; idx < symChk.length; idx++) {
// 			for (var idx0 in essArr) {
// 				var ess0 = essArr[idx0];
// 				switch (schulSymbolInsert.chckEssential(ess0 + symChk[idx]) ) {
// 				case false:
// 					return;
// 				default:
// 				}
// 			}
// 		}
		
		var symbolCk = false;
		$(".symbolCn").each(function () {
			var symBolId= $(this).attr("id");
			symbolCn = window[symBolId];
			var symboldata = symbolCn.outputBodyHTML();
			if(symboldata == ""){
				symbolCk = false;
				   return false;
			}else{
				symbolCk = true;
			}
			$(this).val(symbolCn.outputBodyHTML());
			
		});
		if(!symbolCk){
			alert("상징 내용을 입력해주세요");
			return;
		}
		var fileCk = $(".file").length;
		for(var j=1; j<=fileCk; j++){
			var imgFile = $("#imgFile"+j).val();
		
			if(imgFile == ""){
				alert(j+"번째 이미지를 등록해주세요.");
				return;
			}
		}

		//문항 name태그의 이름을 다시 설정해줌(테이블 길이만큼 반복하여)
		itemCnt = $(".symbolTb").length;	
		$("#symbolTbCnt").val(itemCnt);
		
		var leng = 0;
		for (var i = 0; i < itemCnt; i++) {
			var symbolTitle = document.getElementsByClassName('symbolTitle')[i].getAttribute('name');
			symbolTitle = document.getElementsByClassName('symbolTitle')[i].name = 'symbolTitle/'+i;
			
			var symbolCn = document.getElementsByClassName('symbolCn')[i].getAttribute('name');
			symbolCn = document.getElementsByClassName('symbolCn')[i].name = 'symbolCn/'+i;
			
		}
		
		if (!confirm("등록하시겠습니까?")) return;
			
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			$("#symbolInsertForm").ajaxSubmit({
					data : $("#symbolInsertForm").serialize(),
					 url : "/apple/ss/schulSymbol/insertSchulSymbol.do",
				dataType : "json",
				   async : true,
				 success : function(result) {
					 		
			 		if ( result.resultAt == 'Y') {
			 			
						alert("완료되었습니다.");
						$("#symbolInsertForm").attr('action', '/apple/ss/schulSymbol/selectSchulSymbolList.do').submit();
			 			
			 		} else {
			 			alert("오류발생 관리자에게 문의해주세요");	
			 		}
			 				
					
				},
			   error : function(result) {
					alert("오류발생 관리자에게 문의해주세요");
				}
		});

 });
</script>
