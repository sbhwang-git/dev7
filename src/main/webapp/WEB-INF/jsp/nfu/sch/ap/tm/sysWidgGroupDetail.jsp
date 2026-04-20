<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
.hidden_tr {display: none;}
.hidden_tr.active {display: table-row;}
</style>

<script>
$(function(){
	// 시스템 조회
	$('.btnBack').click(function(){
		$('#actionForm').attr('action','/apple/tm/sysWidg/selectSysWidgGroupList.do').attr('target','_self').submit();
	});
	$('.resetList').click(function(){
		$('#actionForm').attr('action','/apple/tm/sysWidg/selectSysWidgGroupList.do').attr('target','_self').submit();
	});
	// 이전화면보기
	$('.selectManage').click(function(){
		$('#sysWidgGroupSn').val($(this).attr('data-id'));
		$('#actionForm').attr('action','/apple/tm/sysWidg/selectWidgManageDisp.do').attr('target','_blank').submit();
	});
	// 관리생성하기
	$('.insertManage').click(function(){
		var sysWidgGroupSn =  $(this).attr('data-id');
		$('#sysWidgGroupSn').val(sysWidgGroupSn);
		alert("화면관리를 위한 임시저장된 데이터가 생성되었습니다.\n임시저장된 관리화면으로 수정 후 홈페이지에 적용하시기 바랍니다.");
// 		$('#actionForm').attr('action','/apple/tm/sysWidg/selectWidgManageDisp.do').attr('target','_blank').submit();
 		$.ajax({
			type: "POST",
			url: "/apple/tm/sysWidg/insertWidgManageDisp.do",
			dataType: "json",
			data:{
				sysWidgGroupSn : sysWidgGroupSn,
				sysId : $("#selSysId").val()
			},
			success:function(result){
				if(result.resultAt == "S"){
					alert("화면관리를 위한 임시저장된 데이터가 생성되었습니다.\n임시저장된 관리화면으로 수정 후 홈페이지에 적용하시기 바랍니다.");
					$("#sysWidgGroupSn").val(result.newSysWidgGroupSn);
// 					$('#actionForm').attr('action','/apple/tm/sysWidg/selectSysWidgGroupDetail.do').attr('target','_self').submit();
					$('#actionForm').attr('action','/apple/tm/sysWidg/selectWidgManageDisp.do').attr('target','_blank').submit();				
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
					
		}); 
		
	});
	// 화면미리보기
	$('.selectView').click(function(){
		selSysId = $("#selSysId").val();
		$('#actionForm').attr('action',"/"+selSysId+"/main.do").attr('target','_blank').submit();
	});
});


$(function(){
	$(".fold_btn").hide(); 
// 	load('#histList', '0');
	
	$(".add_btn").on("click", function () {
		var divId = "#"+$(this).parent().parent().attr("id");
		$(divId+" .fold_btn").show();
	    load(divId, '5');
	})

	$(".all_btn").on("click", function () {
		var divId = "#"+$(this).parent().parent().attr("id");
		$(divId+' .hidden_tr:not(.active)').addClass("active");
		$(divId+" .add_btn").hide();
		$(divId+" .all_btn").hide();
		$(divId+" .fold_btn").show();
	})
	$(".fold_btn").on("click", function () {
		var divId = "#"+$(this).parent().parent().attr("id");
		$(divId+' .hidden_tr.active').removeClass("active");
		$(divId+" .add_btn").show();
		$(divId+" .all_btn").show();
		$(divId+" .fold_btn").hide();
	})
})

function load(divId, showCnt) {
    var list = divId + " .hidden_tr:not(.active)";
    var length = $(list).length;
    var total_cnt;
    if (showCnt < length) {
        total_cnt = showCnt;
    } else {
        total_cnt = length;
		$(divId+" .add_btn").hide();
		$(divId+" .all_btn").hide();
		$(divId+" .fold_btn").show();
    }
    $(list + ":lt(" + total_cnt + ")").addClass("active");
}
</script>		
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div> 

						<form id="actionForm" name="actionForm" method="post" >
						<input type="hidden" name="sysWidgGroupSn" id="sysWidgGroupSn" />
						<input type="hidden" name="sysId" id="selSysId" value="${retMap.sysId }" />
                        <h4 class="tit1">메인 디자인</h4>
                        <c:if test ="${!empty appleAt && appleAt eq 'Y'}">
	                        <div class="top_box">
	                                <button class="btn_M btn_dark btnBack" style="float: right;" type="button" >홈페이지 목록</button>
	                        </div>
                        </c:if>
                        </form>
                        
                        <c:if test="${!empty retMap.sysId }">
                        <h6 class="tit2 mgt20">적용된 현재 콘텐츠 정보</h6>
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:10%;">
	                            <col style="width:40%;">
	                            <col style="width:15%;">
	                            <col style="width:15%;">
	                            <col style="width:20%;">
                            </colgroup>
                            <thead>
                            	<th scope="col" class="ac">콘텐츠그룹번호</th>
                            	<th scope="col" class="ac">콘텐츠그룹설명</th>
                            	<th scope="col" class="ac">등록자</th>
                            	<th scope="col" class="ac">등록일</th>
                            	<th scope="col" class="ac">관리메뉴</th>
                            </thead>
                            <tbody>
                            	<tr>
                            		<td scope="col" class="ac"><c:out value="${RSsysWidgGroupInfo.sysWidgGroupSn }"/></td>
                            		<td scope="col" class="ac"><c:out value="${RSsysWidgGroupInfo.sysWidgGroupDc }"/></td>
                            		<td scope="col" class="ac"><c:out value="${RSsysWidgGroupInfo.regUsnm }"/> ( <c:out value="${RSsysWidgGroupInfo.regUsid }"/> )</td>
                            		<td scope="col" class="ac"><fmt:formatDate value="${RSsysWidgGroupInfo.regDt }" pattern="yyyy.MM.dd HH:mm:ss"/></td>
                            		<td scope="col" class="ac">
                            		<c:if test="${empty RStmpSysWidgGroupList }">
                            			<button class="btn btn_green insertManage" type="button" data-id="<c:out value="${RSsysWidgGroupInfo.sysWidgGroupSn }"/>">수정</button>
                            		</c:if>
                            		<c:if test="${!empty RStmpSysWidgGroupList }">
                            			<button class="btn btn_blue insertManage" type="button" data-id="<c:out value="${RSsysWidgGroupInfo.sysWidgGroupSn }"/>">수정</button>
                            			<button class="btn btn_green selectView" type="button" data-id="<c:out value="${RSsysWidgGroupInfo.sysWidgGroupSn }"/>">화면미리보기</button>
                            		</c:if>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>  
                        
                        <h6 class="tit2 mgt20">임시 저장된 콘텐츠 목록</h6>
                        <div id="tmprCnt_div">
                        <table class="basic_tb">
                            <colgroup>
                            	<col style="width:10%;">
	                            <col style="width:10%;">
	                            <col style="width:40%;">
	                            <col style="width:15%;">
	                            <col style="width:15%;">
	                            <col style="width:10%;">
                            </colgroup>
                            <thead>
                            	<th scope="col" class="ac">번호</th>
                            	<th scope="col" class="ac">콘텐츠그룹번호</th>
                            	<th scope="col" class="ac">콘텐츠그룹설명</th>
                            	<th scope="col" class="ac">등록자</th>
                            	<th scope="col" class="ac">등록일</th>
                            	<th scope="col" class="ac">관리메뉴</th>
                            </thead>
                            <tbody>
                            	<c:set var="forSn" value="${fn:length(RStmpSysWidgGroupList) }" />
                            	
                            	<c:set var="count" value="1"/>
                            	<c:forEach var="widg" items="${RStmpSysWidgGroupList}" varStatus="status">
                            	<tr <c:if test="${count ge 5}">class="hidden_tr"</c:if>>
                            		<td scope="col" class="ac"><c:out value="${forSn }"/></td>
                            		<td scope="col" class="ac"><c:out value="${widg.sysWidgGroupSn }"/></td>
                            		<td scope="col" class="ac"><c:out value="${widg.sysWidgGroupDc }"/></td>
                            		<td scope="col" class="ac"><c:out value="${widg.regUsnm }"/>(<c:out value="${widg.regUsid }"/>)</td>
                            		<td scope="col" class="ac"><fmt:formatDate value="${widg.regDt }" pattern="yyyy.MM.dd HH:mm:ss"/></td>
                            		<td scope="col" class="ac">
                            			<button class="btn btn_green selectManage" type="button" data-id="<c:out value="${widg.sysWidgGroupSn }"/>">이전화면보기</button>
                            		</td>
                            	</tr>
                            	<c:set var="forSn" value="${forSn-1}" />
                            	<c:set var="count" value="${count+1}"/>
                            	</c:forEach>
                            </tbody>
                        </table>  
                			<c:if test="${count ge 5}">  
							   <div id="js-btn-wrap1" class="btn_st ar pdt20 btn-wrap">
							      <a title="더보기" class="blue add_btn btn" href='javascript:;'>더보기</a>
							      <a title="접기" class="dark fold_btn btn" href='javascript:;'>접기</a>
							      <a title="전체보기" class="dark all_btn btn" href='javascript:;'>전체보기</a>
							   </div>
						   </c:if>
						   </div>	
                        </c:if>

