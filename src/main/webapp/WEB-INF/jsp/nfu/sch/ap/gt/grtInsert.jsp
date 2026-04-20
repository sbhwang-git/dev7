<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
		<h4 class="tit1 mgt15">인사말 등록</h4>
		<form name="grtInsertForm" id="grtInsertForm" enctype="multipart/form-data" method="post">
		<input type="hidden" id="nttUpdateAt" value="N" />
		<input type="hidden" name="sysId" value="<c:out value="${gtMap.sysId}"/>" >
		<input type="hidden" id="imgAllowExt" value="<c:out value="${gtMap.imgAllowExt}"/>" >

			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>제목</th>
						<td class="font_b"><input type="text" name="grtTitle" id="grtTitle" class='input_350' value='' maxlength="60"/></td>
					</tr>
					<tr>
						<th scope="row" class="ac">부제목</th>
						<td class="font_b"><input type="text" name="grtSubtitl" id="grtSubtitl" class='input_350' value='' maxlength="120"/> </td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>템플릿</th>
						<td class="font_b">
						<ul class="grt_tem_sel">
							<li class="tem_01">
								<input type="radio" name="grtTmplat" value="A" checked /><label for="grt_sel_01">A</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('A')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_02">
								<input type="radio" name="grtTmplat" value="B"  /><label for="grt_sel_02">B</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('B')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_03">
								<input type="radio" name="grtTmplat" value="C"  /><label for="grt_sel_03">C</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('C')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_04">
								<input type="radio" name="grtTmplat" value="D"  /><label for="grt_sel_04">D</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('D')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_06">
								<input type="radio" name="grtTmplat" value="F"  /><label for="grt_sel_06">F</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('F')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_05">
								<input type="radio" name="grtTmplat" value="E"  /><label for="grt_sel_05">E</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('E')" class='btn_M btn_green'>미리보기</a>
							</li>
						</ul>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>내용</th>
						<td class="font_b">
						<textarea name="grtCn" id="grtCn" cols="45" rows="6" maxlength="500" style="width: 100%"></textarea>
							<script type="text/javascript">
							var grtCnEdit = new cheditor();              
								grtCnEdit.config.editorHeight = '300px';     
							    grtCnEdit.config.editorWidth = '100%';       
							    grtCnEdit.inputForm = 'grtCn';            
							    grtCnEdit.run();                             
							</script>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>직위</th>
						<td class="font_b">
						<input type="text" name="grtOfcps" id="grtOfcps" value=""  maxlength="120"  class="input_150"/>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>서명</th>
						<td class="font_b">
						<input type="text" name="grtSign" id="grtSign" value=""  maxlength="120"  class="input_150"/>
						</td>
					</tr>
					<tr class="temF">
						<th scope="row" class="ac"><span class="ess_itm">*</span>대표 이미지</th>
						<td>
							<input type="file" id="grtFile" name="file"/>
						</td>
					</tr>
				</tbody>
			</table>
			
			<div class="ar mgt20">
				<a href="javascript:" title="등록" class="btn btn_blue insertBtn">등록</a>
				<jsp:include page="./inc/grtIncListBtn.jsp">
					<jsp:param name="is_cancel_avail" value="<c:out value="${isCancelAvail}"/>"/>
					<jsp:param name="form_name" value="grtInsertForm"/>
					<jsp:param name="btn_name" value="목록"/>
				</jsp:include>
			</div>
		</form>
		
		<!--템플릿 미리보기 -->
        <div class ="viewTmplatDiv Pstyle" style="display:none; width:75%; height:75%;">
        	<div class ="viewTmplatDivCnt" ></div>
        </div>
</div>

<script type="text/javascript">
	var grtInsert = {};
	grtInsert.isCancelAvail = ('true' == '${isCancelAvail}');
	//취소
	$(document).on("click", ".backBtn", function() {
		if (!confirm("취소하시겠습니까?")) return;
		$("#grtInsertForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
	});
	
	$(function() {
		
		
		$("[name='grtTmplat']").click(function () {
			var grtTmplat = $(this).val();
			if(grtTmplat == "F"){
				$(".temF").hide();
			}else{
				$(".temF").show();
			}
			
		})
		//파일 확장자 체크
		$("#grtFile").on("change", function () {

		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#grtFile").val("");
		    } 

		});
		// 취소 버튼 표시 처리 
		if (!grtInsert.isCancelAvail) {
			$(".backBtn").hide();
		}
	});
	
	
	//미리보기
	function viewTmplat( tmplatSn ) {
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    		  tmplatId : tmplatSn
		    },
		     url : "/apple/ap/grt/selectGrtTmplatView.do",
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
					
		
		var grtTitle = $("#grtTitle").val();
		var grtOfcps = $("#grtOfcps").val();
		var grtSign = $("#grtSign").val();
		var grtFile = $("#grtFile").val();
		
		//제목 체크
		if (grtTitle == "") {
			alert("제목을 입력해주세요");
			$("#grtTitle").focus();
			return;
			
		}
		
		//내용 체크
		if (grtCnEdit.outputBodyHTML() == "") {
			alert("내용을 입력해주세요");
			return;
			
		} else {
			$("#grtCn").val(grtCnEdit.outputBodyHTML());			
		}
		
		//직위 체크
		if (grtOfcps == "") {
			alert("직위을 입력해주세요");
			$("#grtOfcps").focus();
			return;
		}
		
		//서명 체크
		if (grtSign == "") {
			alert("서명을 입력해주세요");
			$("#grtSign").focus();
			return;
		}
		var grtTmplat = $("[name='grtTmplat']:checked").val();
		//파일체크
		if ( grtFile == "" && grtTmplat !="F") {
			alert("파일을 첨부해주세요.");
			$("#grtFile").focus();
			return;
		}
		
		if($("#nttUpdateAt").val() == "Y"){
			alert("등록중입니다.");
			return;
		}
		
		if (!confirm("등록하시겠습니까?")) return;
			
		// 등록체크
	    $("#nttUpdateAt").val("Y");
	    
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			$("#grtInsertForm").ajaxSubmit({
					data : $("#grtInsertForm").serialize(),
					 url : "/apple/gt/grt/insertGrtInfo.do",
				dataType : "json",
				   async : true,
				 success : function(result) {
					 		
					 		if ( result.resultAt == 'Y') {
					 			
								alert("완료되었습니다.");
								$("#grtInsertForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
					 			
					 		} else {
					 			alert("게시물 등록이 일시적으로 원활하지 않아 처리되지 않았습니다."
							    		+"\n다시 한번 등록해주시기 바랍니다.");
							    $("#nttUpdateAt").val("N");
					 		}
					 				
							
						},
				   error : function(result) {
			 			alert("게시물 등록이 일시적으로 원활하지 않아 처리되지 않았습니다."
					    		+"\n다시 한번 등록해주시기 바랍니다.");
					    $("#nttUpdateAt").val("N");
					}
						    
			});

 });
</script>
