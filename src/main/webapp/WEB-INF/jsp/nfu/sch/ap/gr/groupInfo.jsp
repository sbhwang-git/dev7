<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%
	request.setCharacterEncoding("utf-8");
%>
<%
	response.setContentType("text/html; charset=utf-8");
%>
<style>
.ajaxTb {height: 350px; overflow: auto;}
.top_tb {margin-top: 10px; text-align: center;}
</style>

<script type="text/javascript">
window.onload = function() {
	//$('.MberList').hide();
	$('.AuthorList').hide();
}
</script>

<h4 class="tit1 mgt30">그룹 상세 정보</h4>

<!-- 디테일Table -->
<form method="post" name="groupUpdateForm" id="groupUpdateForm">
	<input type="hidden" name="groupSeq" id="groupSeq" value="<c:out value="${groupInfo.groupSeq}"/>">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${groupInfo.sysId}"/>">
	<input type="hidden" name="insttCode" id="insttCode" value="<c:out value="${groupInfo.insttCode}"/>">
	<input type="hidden" name="groupNmChk" id="groupNmChk" value="N"> 
	<input type="hidden" name="groupNmVal" id="groupNmVal" value="<c:out value="${groupInfo.groupNm}"/>">
	<input type="hidden" name="groupCode" id="groupCode" value="<c:out value="${groupInfo.groupCode}"/>">
	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">홈페이지명</th>
				<td class="font_b"><c:out value="${groupInfo.sysNm}"/></td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>그룹명</th>
				<td class="font_b">
				<input type="text" name="groupNm" id="groupNm" value="<c:out value="${groupInfo.groupNm}"/>" size="20" />
				<a href="javascript:" onClick="groupNmChk()" title="중복체크" class="btn_S btn_green">중복체크</a>
				</td>
			</tr>
			<tr>
		</tbody>
	</table>
</form>

<div style="margin-top: 10px">
	<button type="button" onclick=" location.href='javascript:viewMberList();' " title="그룹회원목록" class="btn btn_green">그룹회원목록</button>
	<button type="button" onclick=" location.href='javascript:viewAuthorList();' " title="그룹권한목록" class="btn btn_green">그룹권한목록</button>
	<button type="button" onclick=" location.href='javascript:view();' " title="그룹권한목록" class="btn btn_green">그룹권한부여</button>
</div>
<div class="ar mgt20">
	<button type="button" onclick=" location.href='javascript:groupUpdate();' " title="수정" class="btn btn_yellow">수정</button>
	<button type="button" onclick=" location.href='javascript:groupDelete();' " title="삭제" class="btn btn_red">삭제</button>
	<button type="button" onclick=" location.href='javascript:groupCancle();' " title="취소" class="btn btn_dark">목록</button>
</div>
<div class="MberList ajaxTb" style="margin-top: 10px">
	<h6 class="tit2 mgt20" style="margin-top:10px"><strong>그룹 회원 리스트</strong></h6>
	<div class="top_box">
		<section class="boardTop">
			<fieldset class="board-srch">
        		<input name="srchNMbr" id="srchNMbr" title="검색단어" class="txt" type="text" value="" onkeyup="onSearchContent()" placeholder="회원아이디 및 이름 검색" size="45">
				<button class="btnSearch" type="button" onClick="viewMberList()" title="검색">검색</button>
			</fieldset>
		</section>
	</div>
	
	<table class="select_tb mber">
	</table>
</div>
<div class="AuthorList ajaxTb">
	<h6 class="tit2 mgt20" style="margin-top:10px"><strong>그룹 권한 리스트</strong></h6>
	<div class="top_box">
		<section class="boardTop">
			<fieldset class="board-srch">
        		<input name="srchAuthor" id="srchAuthor" title="검색단어" class="txt" type="text" value="" onkeyup="onSearchContent()" placeholder="권한아이디 및 이름 검색" size="45">
				<button class="btnSearch" type="button" onClick="viewAuthorList()" title="검색">검색</button>
			</fieldset>
		</section>
	</div>
	
	<table class="select_tb author">
	</table>
</div>

<script type="text/javascript">
	// 최초호출시
	$(document).ready(function(){
		// 그룹 회원 리스트 조회
		viewMberList();
	});
	//그룹 회원 리스트
	function viewMberList() {
		
		$(".MberList").show();
		$(".AuthorList").hide();

		$.ajax({
			type : "POST",
			url : "/apple/gr/group/selectMberGrplist.do",
			dataType : "json",
			data : {
				groupCode : $("#groupCode").val(),
				insttCode : $("#insttCode").val(),
				srchNMbr : $("#srchNMbr").val(),
				sysId : $("#sysId").val()
			},
			contentType : "application/x-www-form-urlencoded; charset=UTF-8",
			success : function(data) {
				if (data != null) {
					var mberList = data;
	
					var viewList = "";
						viewList += "<thead>";
						viewList += "<tr>";
						viewList += "<th class='ac'>아이디</th>";
						viewList += "<th class='ac'>회원명</th>";
						viewList += "</tr>";
						viewList += "</thread>";
						viewList += "<tbody>";
						
					for (i = 0; i < mberList.length; i++) {
						viewList += "<tr>";
						viewList += "<td class='ac'>" + mberList[i].mberId + "</td>";
						viewList += "<td class='ac'>" + mberList[i].mberNm + "</td>";
						viewList += "</tr>";
					}
					
					viewList += "</tbody>";
					$(".mber").html(viewList);
					
				} else {
					alert("조회에 실패하셨습니다.");
				}

			},
			error : function(mberList) {
				alert("관리자에게 문의해주세요");
			}
		});
	}
	
	//그룹 권한 리스트 
	function viewAuthorList() {
		
		$(".MberList").hide();
		$(".AuthorList").show();
		
		$.ajax({
			type : "POST",
			url : "/apple/gr/group/selectAuthorGrplist.do",
			dataType : "json",
			data : {
				groupCode : $("#groupCode").val(),
				sysId : $("#sysId").val(),
				srchAuthor : $("#srchAuthor").val()
			},
			contentType : "application/x-www-form-urlencoded; charset=UTF-8",
			success : function(data) {
				if (data != null) {

					var authorList = data;

					var viewList = "";
						viewList += "<thead>";
						viewList += "<tr>";
						viewList += "<th class='ac'>권한번호</th>";
						viewList += "<th class='ac'>권한명</th>";
						viewList += "</tr>";
						viewList += "</thread>";
						viewList += "<tbody>";
						
					for (i = 0; i < authorList.length; i++) {
						viewList += "<tr>";
						viewList += "<td class='ac'>" + authorList[i].authorCode + "</td>";
						viewList += "<td>" + authorList[i].authorNm + "</td>";
						viewList += "</tr>";
					}
					
					viewList += "</tbody>";
					$(".author").html(viewList);
					
				} else {
					alert("조회에 실패하셨습니다.");
				}

			},
			error : function(mberList) {
				alert("관리자에게 문의해주세요");
			}
		});
	}

	//그룹명 중복체크	
	function groupNmChk() {
		
		var groupNm = $("#groupNm").val();
		var groupNmVal = $("#groupNmVal").val();

		if (groupNm == "") {
			alert("그룹명을 입력해주십시오");
			return;
		}

		if (groupNm == groupNmVal) {
			alert("사용가능한 그룹명 입니다.");
			$("#groupNmChk").val("Y");
			
		} else {
			
			//중복체크
			$.ajax({
				type : "POST",
				datatype : "text",
				data : {
					groupNm : groupNm,
					sysId : $("#sysId").val()
				},
				url : "/apple/gr/group/selectGroupNmInfo.do",
				success : function(result) {
					var result = JSON.parse(result);
					
					if (result.groupCnt != 0) {
						alert("중복된 그룹명 입니다\n그룹명을 변경해주세요.");
						return;
						
					} else {
						alert("사용가능한 그룹명 입니다");
						$("#groupNmChk").val("Y");
						$("#groupNmVal").val(groupNm);
					}
				}
			});
		}
	}
	
	//수정
	function groupUpdate() {
		
		var groupNm = $("#groupNm").val();
		var groupNmVal = $("#groupNmVal").val();
		var groupNmChk = $("#groupNmChk").val();

		if (groupNm == "") {
			alert("그룹명을 입력해주십시오");
			$("#groupNm").focus();
			return;
			
		} else {
			$("#groupNm").val($.trim(groupNm));
		}

		if (groupNmChk == "N") {
			if (groupNm == groupNmVal) {
				$("groupNmChk").val("Y");
				
			} else {
				alert("그룹명 중복체크를 해주세요");
				return;
			}
		}

		if (groupNmChk == "Y" && groupNm != groupNmVal) {
			alert("그룹명 중복체크를 해주세요");
			return;
		}
		if (!confirm("수정 내용을 저장하시겠습니까?"))return;
		
		//수정
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#groupUpdateForm").serialize(),
			url : "/apple/gr/group/updateGroupInfo.do",
			success : function(result) {
				if (result > 0) {
					alert("수정되었습니다.");
					$("#groupUpdateForm").attr('action', '/apple/gr/group/selectGroupList.do').submit();
					
				} else {
					alert("수정을 실패하셨습니다.");

				}
				
			},
			error : function(result) {
				alert("오류발생\n관리자에게 문의해주세요.");
			}
		});
	}
	
	// 삭제
	function groupDelete() {
		
		if (!confirm("그룹을 삭제하시겠습니까?"))return;
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#groupUpdateForm").serialize(),
			url : "/apple/gr/group/deleteGroupInfo.do",
			success : function(result) {
				if (result > 0) {
					alert("삭제되었습니다");
					$("#groupUpdateForm").attr('action', '/apple/gr/group/selectGroupList.do').submit();
					
				} else {
					alert("삭제를 실패하셨습니다.");

				}
			}
		});
		
	}
	
	// 취소
	function groupCancle() {
		$("#groupUpdateForm").attr('action', '/apple/gr/group/selectGroupList.do').submit();
	}

	
</script>
