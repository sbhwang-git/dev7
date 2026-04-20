<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="/css/sch/web/common/usrUdtPage.css"/>
<!-- 컨테이너 -->
<div>
	<!-- 서브콘텐츠 -->
		<h4 class="tit1 mgt30 mgb10">업무분장 타입 설정</h4>
		<form name="updateForm" id="updateForm" method="post">
		<input type="hidden" name="sysId" value="<c:out value="${joMap.sysId}"/>" >
		<input type="hidden" name="sysNm" value="<c:out value="${joMap.sysNm}"/>" >
		<input type="hidden" name="mi" id="mi" value="<c:out value="${mi}"/>">

			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>템플릿</th>
						<td class="font_b">
						<ul class="type_tem_sel">
							<li class="tem_08">
								<input type="radio" name="type" value="A" <c:if test="${jobTypeInfo.type eq 'A' }">checked</c:if> />
								<label for="type_sel_08">A</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('A')" class='btn_M btn_green'>미리보기</a>
							</li>
<!-- 							<li class="tem_09"> -->
<%-- 								<input type="radio" name="type" value="B" <c:if test="${jobTypeInfo.type eq 'B' }">checked</c:if> /> --%>
<!-- 								<label for="type_sel_09">B</label> -->
<!-- 								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('B')" class='btn_M btn_green'>미리보기</a> -->
<!-- 							</li> -->
							<li class="tem_01">
								<input type="radio" name="type" value="C" <c:if test="${jobTypeInfo.type eq 'C' }">checked</c:if> />
								<label for="type_sel_01">C</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('C')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_02">
								<input type="radio" name="type" value="D" <c:if test="${jobTypeInfo.type eq 'D' }">checked</c:if> />
								<label for="type_sel_02">D</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('D')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_03">
								<input type="radio" name="type" value="E" <c:if test="${jobTypeInfo.type eq 'E' }">checked</c:if> />
								<label for="type_sel_03">E</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('E')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_04">
								<input type="radio" name="type" value="F" <c:if test="${jobTypeInfo.type eq 'F' }">checked</c:if> />
								<label for="type_sel_04">F</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('F')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_05">
								<input type="radio" name="type" value="G" <c:if test="${jobTypeInfo.type eq 'G' }">checked</c:if> />
								<label for="type_sel_05">G</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('G')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_06">
								<input type="radio" name="type" value="H" <c:if test="${jobTypeInfo.type eq 'H' }">checked</c:if> />
								<label for="type_sel_06">H</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('H')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_07">
								<input type="radio" name="type" value="I" <c:if test="${jobTypeInfo.type eq 'I' }">checked</c:if> />
								<label for="type_sel_07">G</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('I')" class='btn_M btn_green'>미리보기</a>
							</li>
						</ul>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>유형</th>
						<td>
							<input type="radio" name="flag"  value="A" <c:if test="${jobTypeInfo.flag eq 'A' }">checked</c:if>> 전체 보기 <br>
							<input type="radio" name="flag"  value="B" <c:if test="${jobTypeInfo.flag eq 'B' }">checked</c:if>> 부서별 보기
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"></span>이름공개설정 </th>
						<td>
							<input type="radio" name="nmExpsr"  value="Y" <c:if test="${jobTypeInfo.nmExpsr eq 'Y' || jobTypeInfo.nmExpsr eq null }">checked</c:if>>전체공개<br>
							<input type="radio" name="nmExpsr"  value="N" <c:if test="${jobTypeInfo.nmExpsr eq 'N' }">checked</c:if>>회원공개
						</td>
					</tr>
				</tbody>
			</table>
			
			<div class="ar mgt20">
				<a href="javascript:" title="등록" class="btn btn_yellow updateBtn">수정</a>
				<a href="javascript:" title="취소" class="btn btn_dark backBtn">취소</a>
			</div>
			
			<!--템플릿 미리보기 -->  
	        <div class ="viewTmplatDiv Pstyle" style="display:none; width:65%; height:80%;">
	        	<div class ="viewTmplatDivCnt" ></div>
	        </div>
		</form>
</div>

<script type="text/javascript">
//미리보기
function viewTmplat( type ) {
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	    		  type : type
	    },
	     url : "/<c:out value="${ctx }"/>/jo/jobshare/selectUserJobTypeTmplatView.do",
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

//수정
$(document).on(	"click", ".updateBtn", function() {
	if (!confirm("수정하시겠습니까?")) return;
	
	$.ajax({
		type: "POST",
		datatype:"json",
		data: $("#updateForm").serialize(),
		url: "/<c:out value="${ctx }"/>/jo/jobshare/updateUserJobType.do",
		success:function(data){ 
			if (data > 0) {
				alert("수정되었습니다.");
				$("#updateForm").attr('action', '/<c:out value="${ctx }"/>/jo/jobshare/selectUserJobShareList.do').submit();
			} else {
				alert("수정에 실패하셨습니다.")
			}
   		},
	 	error:function(date){
	 		alert("오류발생 관리자에게 문의해주세요.");
	 	}
	});
});

//취소
$(document).on("click", ".backBtn", function() {
	if (!confirm("취소하시겠습니까?")) return;
	$("#updateForm").attr('action', '/<c:out value="${ctx }"/>/jo/jobshare/selectUserJobShareList.do').submit();
});
	
</script>
