
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
	pageContext.setAttribute("sp", " ");
</jsp:scriptlet>

<style>
.BD_table{border: 2px solid #0b4d93;}
#dietAddView{margin-top:20px}
</style>

<script type="text/javascript">
$(document).ready(function(){
 	var streFileNm = $("#streFileNm").val();
 	if (streFileNm != null ) {
 		var sysId = $("#sysId").val();
 	    $("#dietImage").attr("src", "/upload/"+sysId+"/di/"+streFileNm);
 	}
 		
});
</script>
<form method="post"  name="cancelForm" id = "cancelForm" >
<input type="hidden" id = "sysId2" name = "sysId" value = "<c:out value="${ctx }"/>" >
<input type="hidden" id = "mi2" name = "mi" value = "<c:out value="${mi }"/>" >
</form>
                        <!-- 디테일Table -->
                       <div id='dietAddView'>
                       <form method="post"  name="dietUpdateForm" id = "dietUpdateForm" enctype="multipart/form-data">
    
                       	<input type="hidden" name ="monthFirst" id ="monthFirst" value="">
                       	<input type="hidden" name ="monthEnmt" id ="monthEnmt" value="">
                        <input type="hidden" name ="mi"  value="<c:out value="${mi }"/>">
                        <input type ="hidden" id ="streFileNm" name = "streFileNm" value="<c:out value="${dietInfo.streFileNm}"/>" >	
						<input type="hidden" id = "sysId" name = "sysId" value = "<c:out value="${ctx }"/>" >
						<input type = "hidden" name = "dietSeq"  id ="dietSeq" value ="<c:out value="${dietInfo.dietSeq}"/>" >
						<input type = "hidden" name = "dietTy"  id ="dietTy" value ="<c:out value="${dietInfo.dietTy}"/>" >
						<input type = "hidden" name = "dietTySeq"  id ="dietTySeq" value ="<c:out value="${dietInfo.dietTySeq}"/>" >
						<h2 class="tit2 cut"><c:out value="${dietInfo.dietDate}"/>식단</h2>
						<div class="BD_table">
						<table class="detail_tb" >
						<caption><c:out value="${dietInfo.dietDate}"/>식단</caption>
                            <colgroup>
                            <col style="width:20%">
                            <col style="width:80%">
                            </colgroup>
                            <tbody>
                             	<tr class = "dietTy_tr">
                                    <th scope="row">식단구분</th>
                                    <td class="font_b">
                                    <c:out value="${dietInfo.dietTy}"/>
                                    </td>
                                </tr>
                                <tr>
                                    <th scope="row">식단메뉴 </th>
                                    <td class="font_b">
                                    ${fn:replace(fn:replace(dietInfo.dietCn , lf, "<br/>"), sp, "&nbsp")}
                                    </td>
                                </tr>                        
                                <tr>
                                    <th scope="row">원산지</th>
                                    <td class="font_b">
								       ${fn:replace(fn:replace(dietInfo.orgplce , lf, "<br/>"), sp, "&nbsp")}
                                    </td>
                                </tr>                 
                                <tr>
                                    <th scope="row">칼로리 </th>
                                    <td class="font_b">
										<c:out value="${dietInfo.dietCal}"/> Kcal
                                    </td>
                                </tr>              
                                <tr>
                                    <th scope="row">날짜</th>
                                     <td class="font_b">
										<c:out value="${dietInfo.dietDate}"/>
									 </td>
                                </tr> 
                                <tr>
                                    <th scope="row">식단이미지</th>
                                    <td>
                                    <c:if test="${!empty dietInfo.streFileNm}">
                                    	<img src="" id = "dietImage" width="250px" height="250px" alt="대표이미지">
                                    </c:if>
                                    <c:if test="${empty dietInfo.streFileNm}">
                                    	<span>등록된 이미지가 없습니다.</span>
                                    </c:if>
	                                </td>
                                </tr> 
                            </tbody>
                        </table>
                        </div>
                        </form>
	  					<div class="ar mgt20">
	  						<c:if test="${isAuth}">
		  						<a href="javascript:" onClick="javascript:dietUpdate()" class="btn btn_yellow" title="수정">수정</a> 
								<a href="javascript:" onClick="javascript:dietDelete()" class="btn btn_red" title="삭제">삭제</a>
	  						</c:if>
							
                            <a href="#" onClick="javascript:dietInCancle()" class="btn btn_dark" title="돌아가기">돌아가기</a>
                        </div>
				</div>
	
<script type="text/javascript">

// 돌아가기 
function dietInCancle(){
	$("#cancelForm").attr('action',"/<c:out value="${ctx}"/>/dv/cldr/webSelectDvCalendarView.do").submit();
}
// 	


//식단 수정
function dietUpdate() {
	if (!confirm("식단을 수정하시겠습니까?"))
		return;
	$("#dietUpdateForm").attr('action',"/<c:out value="${ctx}"/>/dv/cldr/webDietUpdatePage.do?mi=${mi}").submit();
}

//식단삭제
function dietDelete() {
	
	if (!confirm("해당 식단을 삭제하시겠습니까?"))return;

	$.ajax({
		type : "POST",
		datatype : "json",
		data : {
			dietSeq : $('#dietSeq').val(),
			sysId : $('#sysId').val()
		},
		url : "/<c:out value="${ctx}"/>/dv/cldr/webDeleteDietInfo.do",
		success : function(result) {
			var result = JSON.parse(result);
			if (result.resultAt == 'Y') {
				alert("완료되었습니다.");
				$("#dietUpdateForm").attr('action', "/<c:out value="${ctx}"/>/dv/cldr/webSelectDvCalendarView.do").submit();
				
			} else {
				alert("오류 발생\n 관리자에게 문의해주세요");
			}
		},
		error : function(result) {
			alert("오류 발생\n 관리자에게 문의해주세요");
		}
	});
}
</script>
