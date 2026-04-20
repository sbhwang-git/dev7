<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link href="/css/sch/calendar/jquery-ui.css" rel="stylesheet">
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/fileUpload.js"></script>

<link type="text/css" rel="stylesheet" href="/js/jquery-ui-timepicker-addon.css"/>
<script type="text/javascript" src="/js/sch/jquery-ui-timepicker-addon.js"></script>

<script type="text/javascript" src="/js/sch/sc/jquery.uploadfile.js"></script>
<link type="text/css" rel="stylesheet" href="/js/sc/uploadfile.css"/>
<link type="text/css" rel="stylesheet" href="/js/sc/uploadfile.custom.css"/>


<script>

function setDateTextBox(param, startDateTextBoxId, endDateTextBoxId){
    var startDateTextBox = $(startDateTextBoxId);
    var endDateTextBox = $(endDateTextBoxId);

    var startDateParam = {
        onClose: function(dateText, inst) {
            if (endDateTextBox.val() != '' && startDateTextBox.val() != '') {
                var testStartDate = startDateTextBox.datetimepicker('getDate');
                var testEndDate = endDateTextBox.datetimepicker('getDate');
                if (testStartDate > testEndDate)
                    endDateTextBox.datetimepicker('setDate', testStartDate);
            }

            endDateTextBox.datetimepicker('option', 'minDate', startDateTextBox.datetimepicker('getDate'));
        } ,
        onSelect: function (selectedDateTime){
            endDateTextBox.datetimepicker('option', 'minDate', startDateTextBox.datetimepicker('getDate'));
        }
    };

    startDateTextBox.datetimepicker($.extend(true, param, startDateParam));

    var endDateParam = {
        onClose: function(dateText, inst) {
            if (startDateTextBox.val() != '' && endDateTextBox.val() != '') {
                var testStartDate = startDateTextBox.datetimepicker('getDate');
                var testEndDate = endDateTextBox.datetimepicker('getDate');
                if (testStartDate > testEndDate)
                    startDateTextBox.datetimepicker('setDate', testEndDate);
            }

            startDateTextBox.datetimepicker('option', 'maxDate', endDateTextBox.datetimepicker('getDate'));
        },
        onSelect: function (selectedDateTime){
            startDateTextBox.datetimepicker('option', 'maxDate', endDateTextBox.datetimepicker('getDate'));
        }
    };

    endDateTextBox.datetimepicker($.extend(true, param, endDateParam));
    endDateTextBox.datetimepicker('option', 'minDate', startDateTextBox.datetimepicker('getDate'));
    startDateTextBox.datetimepicker('option', 'maxDate', endDateTextBox.datetimepicker('getDate'));
}

$(function(){
	refreshDatetimepicker();
});

function refreshDatetimepicker() {
	 var param = {

		closeText: '닫기',
		prevText: '이전달',
		nextText: '다음달',
		currentText: '오늘',
		monthNamesShort: ['1월','2월','3월','4월','5월','6월', '7월','8월','9월','10월','11월','12월'],
		dayNamesMin: ['일','월','화','수','목','금','토'],
		weekHeader: 'Wk',
		dateFormat: 'yy/mm/dd', //형식(20120303)
		autoSize: false, //오토리사이즈(body등 상위태그의 설정에 따른다)
		changeMonth: true, //월변경가능
		changeYear: true, //년변경가능
		//showMonthAfterYear: true, //년 뒤에 월 표시
		buttonImageOnly: false, //이미지표시
		//buttonImage: 'image/calendar.png', //이미지주소
		buttonText: "",
		showOn: "both", //엘리먼트와 이미지 동시 사용
		yearRange: 'c-10:c+99', //1990년부터 2020년까지
		maxDate: '+6Y',  //오늘부터 6년후날짜까지만
		showTimepicker: false, //시간설정 안함
	};

	setDateTextBox(param, "#bgnde", "#endde");

}



$(function(){
	var dataId = $('#dataId').val();
	var dataSeq = $('#dataSeq').val();
	
	var fileUpload = $("#fileuploader").uploadFile({

		url:"/<c:out value="${ctx }"/>/sc/dataSchdul/fileIns.do",
		returnType: "json",
		autoSubmit:true,
		showDelete: true,
		multiple:false,
		dragDrop:true,
		//cache: false,
		async: true,
		sequentialCount:1,
		maxFileCount:10,
		formData: {"dataId":dataId, "dataSeq":dataSeq},
		deleteCallback: function (data, pd) {
			$.post("/<c:out value="${ctx }"/>/sc/dataSchdul/fileDelete.do", {op: "delete", dataFileSeq : data.dataFileSeq},
			function (resp,textStatus, jqXHR) {
				alert("파일이 삭제되었습니다.");
			});
			pd.statusbar.hide();

		},
		onSuccess:function(files,data,xhr,pd)
		{
			if(data.result == 'okFile'){
				alert(files + " 파일을 저장되었습니다.");
			}
		}

	}); 
})
	//등록버튼 액션
	function dataInsert(){
		var formDataObj = new Object();

		//html5 지원 여부 파악
		var formData = "";
		var formDataSize = 0;
		if (fn_html5Support() && fn_FormDataSupport("dataScForm")) {
			 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			formData = new FormData($("#dataScForm")[0]);
			 
			for (key in formDataObj) {
				formData.append("file", formDataObj[key]);
				formDataSize += 1;
			}
		} else {
			formData = $("#dataScForm").serialize();
		}
		
		if(formDataSize == 0){
			formData = null;
		}


		if ($("#dataSj").valueEmpty()) {
			alert("제목을 입력해주세요.");
			$("#dataSj").focus();
			return;
		}	
		$('#dataCn').val(bbsEdit.outputBodyHTML());
		
		if (!confirm("수정하시겠습니까?")){
			return;
		}

		if (fn_html5Support() && fn_FormDataSupport("dataScForm")) {
			$("#dataScForm").ajaxSubmit({
				type : "post",
				formData : formData,
				url: "/${ctx}/sc/dataSchdul/mod.do",
				dataType: "json",
				cache: false,
                contentType: false,
                processData: false,
                forceSync: false,
				success : function(data){
					alert("수정되었습니다");
					location.href="/${ctx}/sc/dataSchdul/view.do?dataId="+data.dataId+"&dataSeq="+data.dataSeq+"&mi="+data.dataId+"";
				},
				error : function(data){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
		}else{
			$("#dataScForm").ajaxForm({
				type : "post",
				formData : formData,
				url: "/${ctx}/sc/dataSchdul/mod.do",
				dataType: "json",
				cache: false,
                contentType: false,
                processData: false,
                forceSync: false,
				success : function(data){
					alert("수정되었습니다");
					location.href="/${ctx}/sc/dataSchdul/view.do?dataId="+data.dataId+"&dataSeq="+data.dataSeq+"&mi="+data.dataId+"";
				},
				error : function(data){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			}).submit();
		}
	}

	function delFile(dataFileSeq){
		var form_data = {
			dataFileSeq: dataFileSeq
		};
		if (!confirm("정말로 파일을 삭제하시겠습니까?")){
			return;
		}
		$.ajax ({
		  type: 'post', // POST 로 전송
		  dataType: 'json', // JSON 타입이 아닐경우 제거
		  url: '/<c:out value="${ctx}"/>/sc/dataSchdul/fileDelete.do', // 호출 URL
		  data: form_data, 
		  success:function(data){
		   window.location.reload();
		  },
		  error:function(e) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		  }
		});
	}
</script>

<form name="dataScForm" id="dataScForm" method="post" enctype="multipart/form-data">
<input type="hidden" id = "sysId" name = "sysId" value = "<c:out value="${ctx }"/>">
<input type="hidden" id = "dataId" name = "dataId" value = "<c:out value="${ViewInfo.dataId }"/>" />
<input type="hidden" id = "dataSeq" name = "dataSeq" value = "<c:out value="${ViewInfo.dataSeq }"/>"/>
<input type="hidden" id = "mi" name = "mi" value = "<c:out value="${mi }"/>">

<div class="BD_table">
<table>
	<caption>제목, 내용을 작성하실 수 있습니다.</caption>
	<colgroup>
		<col style="width: 15%;">
		<col>
	</colgroup>
	<tbody>
	<tr>
		<th scope="row"><label for="nttSj">제목</label></th>
		<td>
			<input name="dataSj" id="dataSj" type="text" class="input_txt" value="<c:out value="${ViewInfo.dataSj }"/>"/>
		</td>
	</tr>
	<tr class="confmUseDt">
		<th scope="row"><label for="nttSj">기간설정</label></th>
		<td>
			<input name="bgnde" id="bgnde" type="text" placeHolder=" 시작일 설정 클릭" readOnly value="<c:out value="${ViewInfo.bgnde }"/>"/>&nbsp;<strong>~</strong>&nbsp;
			<input name="endde" id="endde" type="text" placeHolder=" 종료일 설정 클릭" readOnly value="<c:out value="${ViewInfo.endde }"/>"/>
		</td>
	</tr>
	<tr>
		<td colspan="2">
			<textarea name="dataCn" class="write_txt setKorea" id="dataCn" title="내용 입력"><c:out value="${ViewInfo.dataCn }"/></textarea>
			<script type="text/javascript">
			var bbsEdit = new cheditor();              
			bbsEdit.config.editorHeight = '300px';     
			bbsEdit.config.editorWidth = '100%';       
			bbsEdit.inputForm = 'dataCn';            
			bbsEdit.run();                             
			</script>
		</td>
	</tr>
	<tr>
		<th scope="row"><label for="nttSj">첨부파일</label></th>
		<td>
			<c:forEach var="viewFile" items="${ViewFile }">
				<a href="/<c:out value="${ctx}"/>/sc/dataSchdul/fileDownload.do?fileKey=<c:out value="${viewFile.dataFileSeq}"/>&fileType=A"><c:out value="${viewFile.dataFileNm}"/></a>&nbsp;&nbsp;<a href="javascript:" onclick="delFile('<c:out value='${viewFile.dataFileSeq}'/>');"><span class="btn_S btn_red">파일삭제</span><a/>
			</c:forEach>
		</td>
	</tr>
	<tr>
		
	</tr>
	</tbody>
</table>
</div>
<div class="BD_table">
<table>
	<caption>첨부파일을 탑재할 수 있습니다.</caption>
	<tr class="fileUploadTr" id="fileUploadTr">
		<td colspan="2">
			<div id="fileuploader">Upload</div>
		</td>
	</tr>
</table>
</div>

</form>



<div class="btn_st ar mgt20">
	
</div>

<div class="board_btn ar mgt15 mgb15">
	<a href="javascript:" title="수정" class="blue " onclick="dataInsert();">수정</a>
	<a href="javascript:history.back(-1);">목록</a>
</div>

