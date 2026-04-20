<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<h4 class="tit1 mgt30">권한 상세 정보</h4>
<!-- 디테일Table -->
<form method="post" name="authorUpdateForm" id="authorUpdateForm">
	<input type="hidden" name="authorCode" id="authorCode" value="<c:out value="${authorInfo.authorCode}"/>">
	<input type="hidden" name="authorSeq" id="authorSeq" value="<c:out value="${authorInfo.authorSeq}"/>">
	<input type="hidden" name="authorNmChk" id = "authorNmChk" value="N">
	<input type="hidden" name="authorNmVal" id = "authorNmVal" value="<c:out value="${authorInfo.authorNm}"/>">
	<input type="hidden" name="sysId" id = "sysId" value="<c:out value="${authorInfo.sysId}"/>">
	
	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">홈페이지명</th>
				<td class="font_b"><c:out value="${authorInfo.sysNm}"/></td>
			</tr>
			<tr>
				<th scope="row">권한번호</th>
				<td class="font_b"><c:out value="${authorInfo.authorCode}"/></td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>권한명 </th>
				<td class="font_b">
				<input type="hidden" name="authorNm" id="authorNm" value="<c:out value="${authorInfo.authorNm}"/>" size="20" />
				<c:out value="${authorInfo.authorNm}"/>
<!-- 				<a href="javascript:" onClick="authorNmChk();" title="중복체크" class="btn_S btn_green">중복체크</a> -->

				</td>
			</tr>
			<tr>
				<th>권한 부여된 그룹</th>
				<td class="font_b word_break_keep_all">
				<c:forEach var="authorGrpList" items="${authorGrpList}" varStatus="status">
						<c:if test="${status.count gt 1}">,&nbsp;&nbsp;</c:if>
						<c:out value="${authorGrpList.groupNm }"/>(<c:out value="${authorGrpList.groupCode }"/>)
				</c:forEach>
				<c:if test="${empty authorGrpList}">없음</c:if>
			   </td>
			</tr>
		</tbody>
	</table>
</form>

<div class="ar mgt20">
<!-- 	<a href="javascript:" onClick="authorUpdate();" title="수정" class="btn btn_yellow">수정</a> -->
<!-- 	<a href="javascript:" onClick="authorDelete();" title="삭제" class="btn btn_red">삭제</a> -->
	<a href="javascript:" onClick="authorCancle();" title="취소" class="btn btn_dark">취소</a>
</div>

<script type="text/javascript">
				
	//권한명 중복체크	
	function authorNmChk() {
		var authorNm = $("#authorNm").val();
		var authorNmVal = $("#authorNmVal").val();

		if ( authorNm == "") {
			 alert("권한명을 입력해주십시오");
			 $("#authorNm").focus();
			 return;
			
		} else {
			 $("#authorNm").val($.trim(authorNm));
		}

		if ( authorNm == authorNmVal) {
			 alert("사용가능한 권한명 입니다.");
			 $("#authorNmChk").val("Y");
			 
		} else {
			
			//권한명 조회
			$.ajax({
				
				type : "POST",
				datatype : "json",
				data : {
					authorNm : authorNm,
					sysId : $("#sysId").val()
				},
				url : "/apple/au/author/selectAuthorNmInfo.do",
				success : function(result) {
					
					var author = JSON.parse(result);
					if (author.authorCnt != 0) {
						alert("중복된 권한명 입니다\n권한명을 변경해주세요.");
						return;
						
					} else {
						alert("사용가능한 권한명 입니다");
						$("#authorNmChk").val("Y");
						$("#authorNmVal").val(authorNm);
					}
				},
				error : function(data) {
					alert("오류발생\n관리자에게 문의해주세요.");
				}
				
			});
		}
	}

	//수정
	function authorUpdate() {

		var authorNm = $("#authorNm").val();
		var authorNmChk = $("#authorNmChk").val();
		var authorNmVal = $("#authorNmVal").val();
		
		if ( authorNm == "") {
			 alert("권한명을 입력해주십시오");
			 return;
		} else {
			$("#authorNm").val($.trim(authorNm));
		}

		if (authorNmChk == "N") {
			if (authorNm == authorNmVal) {
				$("#authorNmChk").val("Y");
			} else {
				alert("권한명 중복체크를 해주세요");
				return;
			}
		}

		if (authorNmChk == "Y" && authorNm != authorNmVal) {
			alert("권한명 중복체크를 해주세요");
			return;
		}

		if (!confirm("수정하시겠습니까?")) return;
			
		$.ajax({
			
			type : "POST",
			datatype : "json",
			data : $("#authorUpdateForm").serialize(),
			url : "/apple/au/author/updateAuthorInfo.do",
			success : function(data) {
				if (data > 0) {
					alert("완료되었습니다.");
					$("#authorUpdateForm").attr('action', '/apple/au/author/selectAuthorList.do').submit();
				} else {
					alert("수정을 실패하셨습니다.");
				}
			},
			error : function(data) {
				alert("오류발생\n관리자에게 문의해주세요.");
			}
			
		});

	}
	
	// 삭제
	function authorDelete() {
		var seq = $('#authorSeq').val();
		var authorCode = $('#authorCode').val();
		
		if (!confirm("삭제하시겠습니까?")) return;

		$.ajax({
			
			type : "POST",
			datatype : "json",
			data : {
				authorSeq : seq,
				authorCode : authorCode,
				sysId : $("#sysId").val()
			},
			url : "/apple/au/author/deleteAuthorInfo.do",
			success : function(data) {
				if (data > 0) {
					alert("삭제되었습니다.");
					$("#authorUpdateForm").attr('action', '/apple/au/author/selectAuthorList.do').submit();
				} else {
					alert("삭제을 실패하셨습니다.");
				}
				
			},
			error : function(data) {
				alert("오류발생\n관리자에게 문의해주세요.");
			}
			
		});
	}
	
	// 취소
	function authorCancle() {
		$("#authorUpdateForm").attr('action', '/apple/gr/group/selectAuthorList.do').submit();
	}
</script>
