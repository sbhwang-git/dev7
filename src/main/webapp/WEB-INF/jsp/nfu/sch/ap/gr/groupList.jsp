<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
.ajaxTb{ height:350px;overflow:auto; }
.top_tb{ margin-top:10px;text-align:center;}
.groupList tr th{text-align:center}
.groupList tbody tr td{text-align:center}
 </style>
<script type="text/javascript">
window.onload = function(){
    
	$('.mbrTb').hide();
    $('.grpMbrTb').hide();
    
}
</script>

<h4 class="tit1">그룹 리스트</h4>
<form method="post" name="groupListForm" id="groupListForm">
	<input type="hidden" name="groupSeq" id = "groupSeq" value=""> 
    <input type="hidden" name="groupCode" id="groupCode" value=""> 
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${grMap.sysId}"/>"/>
	<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${grMap.sysNm}"/>"/>
	<input type="hidden" name="insttCode" id="insttCode" value="<c:out value="${grMap.insttCode}"/>"/>
	
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${groupListPaging.totalCoComma}"/></strong>건</span> 
				<span class="mgl10"><strong class="pc_blue"><c:out value="${groupListPaging.currPage}"/></strong>/<c:out value="${groupListPaging.totalPage}"/> 페이지</span>
				<input name="srchTxt" id="srchTxt" title="그룹명입력" class="input_w50" type="text" value="<c:out value="${srchTxt}"/>" placeholder="그룹명입력" >
				<button type="submit" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
			</p>
			<fieldset class="board-srch">
				<button type="button" id="groupInsertBtn" title="그룹등록" class="btn btn_blue">그룹등록</button>
				<button type="button" onclick="javascript:groupInsertAuth()" title="그룹등록" class="btn btn_green">권한부여</button>
				<c:if test="${grMap.author ne null }"> 
        			<button type="button" class="btn btn_dark" id="smList">홈페이지 목록</button>
       			</c:if> 
			</fieldset>
		</section>
	</div>
	<table class="select_tb groupList">
		<thead>
			<tr>
				<th>번호</th>
				<th style="width: 20%">홈페이지 명</th>
				<th>그룹명</th>
				<th></th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${groupListPaging.maxIdx }" />
			<c:forEach var="group" items="${groupListPaging.list}">
				<tr>
					<td><c:out value="${currIdx}"/></td>
					<td><c:out value="${group.sysNm}"/></td>
					<td><c:out value="${group.groupNm}"/></td>
					<td>
						<button type="button" onclick=" javascript:goInsertView('<c:out value="${group.groupCode}"/>') " title="그룹가입" class="btn btn_blue">그룹가입</button>
						<button type="button" onclick=" javascript:goDeleteView('<c:out value="${group.groupCode}"/>') " title="그룹탈퇴" class="btn btn_red">그룹탈퇴</button>
						<button type="button" onclick=" javascript:goViewAuthor('<c:out value="${group.groupSeq}"/>') " title="그룹정보" class="btn btn_green">그룹조회</button>
					</td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
</form>

<!-- 페이징 -->
<c:out value="${groupListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<!-- 그룹 가입 가능한 회원 리스트 -->
<div class="mbrTb ajaxTb" style="margin-top: 10px;">
	<h6 class="tit2 mgt20"><strong>그룹 가입 가능한 회원 리스트</strong></h6>
		<!-- 셀렉트박스 -->
	<div class="top_box">
		<section class="boardTop">
			<fieldset class="board-srch">
        		<input name="srchYMbr" id="srchYMbr" title="회원명 또는 아이디 입력" class="input_250" type="text" value="" placeholder="회원명 또는 아이디 입력">
				<button type="button" onclick="javascript:goSearchYMbr()" title="검색" class="btnSearch">검색</button>
			</fieldset>
		</section>
	</div>
	<table class="select_tb mbrList">
	</table>
</div>
<!-- //그룹 가입 가능한 회원 리스트  -->

<!-- 그룹 회원 리스트 -->
<div class="grpMbrTb ajaxTb" style="margin-top: 10px;">
	<h6 class="tit2 mgt20"><strong>그룹 회원 리스트</strong></h6>
	<div class="top_box">
		<section class="boardTop">
			<fieldset class="board-srch">
        		<input name="srchNMbr" id="srchNMbr" title="회원명 또는 아이디 입력" class="input_2150" type="text" value="" placeholder="회원명 또는 아이디 입력">
				<button type="button" onclick="javascript:goSearchNMbr()" title="검색" class="btnSearch">검색</button>
			</fieldset>
		</section>
	</div>
	
	<table class="select_tb grpMbrList">
	</table>
</div>
<!-- //그룹 회원 리스트 -->

<script type="text/javascript">

	$(function(){
		$("#smList").on("click",function(){
			$("#groupListForm").attr("action","/apple/gr/group/selectGroupSmList.do").submit();	
		});
	})

	//조회
	function goViewAuthor(seq) {
		$("#groupSeq").val(seq);
		$("#groupListForm").attr('action', '/apple/gr/group/selectGroupInfo.do').submit();
	}
	
	//그룹리스트검색
	function goSearch() {
		var srchTxt = $("#srchTxt").val();
		if (srchTxt == "") {
			alert("검색어를 입력해주세요.");
			$("#srchTxt").focus();
			return;
			
		} else {
			$("#groupListForm").attr('action', '/apple/gr/group/selectGroupList.do').submit();	
		}
		
	};
	
	//그룹 등록
	$(document).on('click', '#groupInsertBtn', function() {
		
		var sysId = $("#sysId").val();
		$("#groupListForm").attr('action', '/apple/gr/group/insertGroupPage.do').submit();	
		
	});
	
	//그룹가입 가능한 회원 검색
	function goSearchYMbr() {
		var groupCode = $("#groupCode").val();
		goInsertView(groupCode);
	}
	
	//그룹회원리스트 검색
	function goSearchNMbr() {
		var groupCode = $("#groupCode").val();
		goDeleteView(groupCode);
	}

	//그룹 가입 가능한 회원 리스트 조회
	function goInsertView(code) {
		$('.mbrTb').show();
		$('.grpMbrTb').hide();

		$('#groupCode').val(code);
		var groupCode = code;
		var insttCode = $("#insttCode").val();
		var srchYMbr = $("#srchYMbr").val();
		
			$.ajax({
					type : "POST",
					url : "/apple/gr/group/selectNGrpMberlist.do",
					dataType : "json",
					data : {
						insttCode : insttCode,
						groupCode : groupCode,
						srchYMbr : srchYMbr,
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
							viewList += "<th class='ac'>가입</th>";
							viewList += "</tr>";
							viewList += "</thread>";
							viewList += "<tbody>";
							for (i = 0; i < mberList.length; i++) {
								viewList += "<tr id='insertTr"+mberList[i].mberId+"'>";
								viewList += "<td class='ac'>" + mberList[i].mberId + "</td>";
								viewList += "<td class='ac'>" + mberList[i].mberNm + "</td>";
								viewList += "<td class='ac'><a href='#' id = 'insertBtn' onClick ='javascript:goInsertGrp(\""+ mberList[i].mberId + "\",\"" + groupCode+ "\")' class='btn_M btn_blue' >가입</a></td>";
								viewList += "</tr>";
							}
							viewList += "</tbody>";
							$(".mbrList").html(viewList);
							
						} else {
							alert("조회에 실패하셨습니다.");
						}
					},
					error : function(mbrList) {
						alert("관리자에게 문의해주세요");
					}
				});
	}
	
	//그룹 회원 가입
	function goInsertGrp(paraId, paraCode) {
		
		if (!confirm("회원을 그룹에 가입 하시겠습니까?"))return;
		
		$.ajax({
			type : "POST",
			url : "/apple/gr/group/insertMberGrpInfo.do",
			dataType : "json",
			data : {
				sysId : $("#sysId").val(),
				groupCode : paraCode,
				mberId : paraId
			},
			contentType : "application/x-www-form-urlencoded; charset=UTF-8",
			success : function(data) {
				if (data > 0) {
					alert("완료되었습니다.");
					$("#insertTr"+paraId).remove();
					
				} else {
					alert("가입에 실패하셨습니다.");
				}
			},
			error : function(data) {
				alert("관리자에게 문의해주세요");
			}

		});
	}

	//그룹 회원 리스트조회
	function goDeleteView(code) {
		$('.grpMbrTb').show();
		$('.mbrTb').hide();
		var insttCode = $("#insttCode").val();
		var groupCode = code;
		$('#groupCode').val(code);
		var srchNMbr = $("#srchNMbr").val();
		
				$.ajax({
					type : "POST",
					url : "/apple/gr/group/selectMberGrplist.do",
					dataType : "json",
					data : {
						insttCode : insttCode,
						groupCode : groupCode,
						srchNMbr : srchNMbr,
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
							viewList += "<th class='ac'>탈퇴</th>";
							viewList += "</tr>";
							viewList += "</thread>";
							viewList += "<tbody>";
							for (i = 0; i < mberList.length; i++) {
								viewList += "<tr id='deleteTr"+mberList[i].mberId+"'>";
								viewList += "<td class='ac'>" + mberList[i].mberId + "</td>";
								viewList += "<td class='ac'>" + mberList[i].mberNm + "</td>";
								viewList += "<td class='ac'><a href='#' id = 'deleteBtn' onClick ='javascript:goDeleteGrp(\""+ mberList[i].mberId+ "\",\""+ groupCode+ "\")' class='btn_M btn_red' >탈퇴</a></td>";
								viewList += "</tr>";
							}
							viewList += "</tbody>";
							$(".grpMbrList").html(viewList);
							
						} else {
							alert("조회에 실패하셨습니다.");
						}
					},
					error : function(mbrList) {
						alert("관리자에게 문의해주세요");
					}
				});
	}
	
	//그룹 회원 탈퇴
	function goDeleteGrp(paraId, paraCode) {
		
		if (!confirm("그룹 회원을 탈퇴 시키겠습니까?")) return;			

		$.ajax({
			type : "POST",
			url : "/apple/gr/group/deleteMberGrpInfo.do",
			dataType : "json",
			data : {
				sysId : $("#sysId").val(),
				groupCode : paraCode,
				mberId : paraId
			},
			contentType : "application/x-www-form-urlencoded; charset=UTF-8",
			success : function(data) {
				if (data>0) {
					alert("완료되었습니다.");
					$("#deleteTr"+paraId).remove();
					
				} else {
					alert("탈퇴에 실패하셨습니다.");
				}
			},
			error : function(data) {
				alert("관리자에게 문의해주세요");
			}
		});
	}

	function groupInsertAuth(){
		$("#groupListForm").attr('action', '/apple/gr/group/selectAuthorList.do').submit();
		
	};
</script>
