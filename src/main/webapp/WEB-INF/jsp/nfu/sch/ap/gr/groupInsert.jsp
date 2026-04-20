<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!-- 디테일Table -->
<form method="post" name="groupInsertForm" id="groupInsertForm">
	<input type="hidden" name="groupNmChk" id="groupNmChk" value="N"> 
	<input type="hidden" name="groupNmVal" id="groupNmVal" value="">
	<input type="hidden" name="sysId" id=srchSysId value="<c:out value="${grMap.sysId}"/>">
	<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${grMap.sysNm}"/>" />
	
	<h4 class="tit1 mgt30">그룹 상세 정보</h4>
	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>기관명</th>
				<td class="font_b">
				<span><c:out value="${grMap.sysNm}"/></span>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>그룹명</th>
				<td class="font_b">
				<input type="text" id="groupNm" name="groupNm" value="" size="20" />
				<a href="javascript:" onClick="groupNmChk()" title="중복체크" class="btn_S btn_green">중복체크</a>
				</td>
			</tr>
		</tbody>
	</table>
</form>

<div class="ar mgt20">
	<button type="button" onclick=" location.href='javascript:groupInsert();' " title="등록" class="btn btn_blue">등록</button>
	<button type="button" onclick=" location.href='javascript:groupCancle();' " title="취소" class="btn btn_dark">취소</button>
</div>

<script type="text/javascript"> 
					
	//그룹명 중복체크
	function groupNmChk() {
		
		var sysId = $("#srchSysId").val();
		var groupNm = $("#groupNm").val();
		if ( groupNm == "") {
			alert("권한명을 입력해주십시오");
			$("#groupNm").focus();
			return;
			
		} else {
			$("#groupNm").val($.trim(groupNm));
		}

		//조회
		$.ajax({
			type : "POST",
			datatype : "text",
			data : {
				groupNm : groupNm,
				sysId : sysId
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
			},
			error : function(result) {
				alert("오류발생\n관리자에게 문의해주세요.");
			}
		});

	}

	//입력
	function groupInsert() {
		
		var groupNm = $("#groupNm").val();
		var groupNmVal = $("#groupNmVal").val();
		var groupNmChk = $("#groupNmChk").val();

		if (groupNm == "") {
			alert("그룹명을 입력해주십시오");
			$("#groupNm").focus();
			return;
		}

		if (groupNmChk == "N") {
			alert("그룹명 중복체크를 해주세요");
			return;
		}

		if (groupNmChk == "Y" && groupNm != groupNmVal) {
			alert("그룹명 중복체크를 해주세요");
			return;
		}
		
		if (!confirm("그룹을 등록하시겠습니까?")) return;
		
		//입력
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#groupInsertForm").serialize(),
			url : "/apple/gr/group/insertGroupInfo.do",
			success : function(result) {
				alert("등록되었습니다");
				$("#groupInsertForm").attr('action', '/apple/gr/group/selectGroupList.do').submit();
			},
			error : function(result) {
				alert("오류발생\n관리자에게 문의해주세요.");
			}
		});
	}

	// 취소
	function groupCancle() {
		$("#groupInsertForm").attr('action', '/apple/gr/group/selectGroupList.do').submit();
	}
</script>
