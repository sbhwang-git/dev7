<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- confirm -->
<link href="/css/sch/com/jquery/jquery-confirm.min.css" rel="stylesheet">
<script src="/js/sch/jquery-confirm.min.js"></script>

<style>
.select2-container .select2-choice .select2-arrow{right:-5px !important}
</style>

<script>
	$(document).ready(function(){
		// 메뉴 select2
		$('#menuId').select2({
			width : '400px'
		});
	});

	// 등록
	$(document).on('click','.insertPage',function(){
		$('#dtaListForm').attr('action','/apple/dt/dta/insertDtaPage.do').submit();
	});
	
	// 조회
	$(document).on('click','.selectInfo', function(){
		$('#dtaSn').val($(this).attr('data-sn'));
		$('#dtaListForm').attr('action','/apple/dt/dta/selectDtaInfo.do').submit();
	});
	
	// 수정
	$(document).on('click','.updateInfo', function(){
		$('#dtaSn').val($(this).attr('data-sn'));
		$('#dtaListForm').attr('action','/apple/dt/dta/updateDtaPage.do').submit();
	});
	
	// 삭제
	$(document).on('click','.deleteInfo',function(){
		$('#dtaSn').val($(this).attr('data-sn'));
		
		if(!confirm("삭제하시겠습니까?")){
			return;
		}
		
		$.ajax({
			type: "POST",
			datatype:"json",
			data: $("#dtaListForm").serialize(),
			url: "/apple/dt/dta/deleteDtaInfo.do",
			success:function(result){
				if(JSON.parse(result) > 0){
					alert("삭제가 완료되었습니다.");
					$("#dtaListForm").attr("action", '/apple/dt/dta/selectDtaList.do').submit();
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	// 목록
	$(document).on('click','#cancelBtn',function(){
		$("#dtaListForm").attr("action", '/apple/dt/dta/selectDtaSysList.do').submit();
	});
	
	// 검색 (클릭)
	function goSearch() {
		$("#dtaListForm").attr("action", "/apple/dt/dta/selectDtaList.do").submit();	
	}
	
	// 검색 (엔터)
	$(document).on('keydown', '#srchMenuNm', function(key) {
		if (key.keyCode == 13) {
			goSearch();
		}
	});
	
	// 일괄 변경
	$(document).on('click','.btnUpdateDtaPage',function(){
		var sysId = $("#sysId").val();
		var sysNm = $('#sysNm').val();
		$.ajax({
			type : "post",
			url : "/apple/dt/dta/allUpdateDtaPage.do",
			data : {
				sysId : sysId,
				sysNm : sysNm
			},
			success : function(data) {
				$.confirm({
					title : '<h3 class="tit1">자료관리자 일괄 변경<h3>',
					boxWidth : '40%',
					useBootstrap : false,
					content : data,
	 				buttons : {
	 					formSubmit : {
							text : '변경',
							btnClass : 'btn-blue',
							action : function () {
								
								if($("#beforeDtaPsitn").valueEmpty()) {
						            alert("변경 전 소속을 입력하세요.");
						            $("#beforeDtaPsitn").focus();
						            return false;
						        }
								if($("#beforeDtaNm").valueEmpty()) {
						            alert("변경 전 담당자명을 입력하세요.");
						            $("#beforeDtaNm").focus();
						            return false;
						        }
								if($("#beforeDtaTelno").valueEmpty()) {
						            alert("변경 전 전화번호를 입력하세요.");
						            $("#beforeDtaTelno").focus();
						            return false;
						        }
								if($("#afterDtaPsitn").valueEmpty()) {
						            alert("변경 후 소속을 입력하세요.");
						            $("#afterDtaPsitn").focus();
						            return false;
						        }
								if($("#afterDtaNm").valueEmpty()) {
						            alert("변경 후 담당자명을 입력하세요.");
						            $("#afterDtaNm").focus();
						            return false;
						        }
								if($("#afterDtaTelno").valueEmpty()) {
						            alert("변경 후 전화번호를 입력하세요.");
						            $("#afterDtaTelno").focus();
						            return false;
						        }
								
								if(!confirm("수정하시겠습니까?")){
									return false;
								}
								
								dtaAllUpdate(); // ajax 요청
								return false;
					        }
						},
						close : {
							text: '닫기',
							btnClass: 'btn-dark popClose'
						}
					},
				})
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	// 일괄변경
	function dtaAllUpdate(){
		var data = $("#dtaAllUpdateForm").serialize();
		
		$.ajax({
			type: "POST",
			datatype:"json",
			data: data,
			url: "/apple/dt/dta/updateDtaAllInfo.do",
			success:function(result){
				if(JSON.parse(result) > 0){
					alert("수정이 완료되었습니다.");
					$("#dtaAllUpdateForm").attr("action", '/apple/dt/dta/selectDtaList.do').submit();
				} else {
					alert("정보를 다시 확인바랍니다.");
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	}
	
	<%--// 엑셀 파일 등록
	$(document).on('click','.btnInsertExcelPage',function(){
		var sysId = $("#sysId").val();

		$.ajax({
			type : "post",
			url : "/apple/dt/dta/insertExcelPage.do",
			data : {
				sysId : sysId
			},
			success : function(data) {
				$.confirm({
					title : '<h3 class="tit1">엑셀 파일 등록<h3>',
					boxWidth : '50%',
					useBootstrap : false,
					content : data,
					buttons : {
	 					formSubmit : {
							text : '등록',
							btnClass : 'btn btn_blue',
							action : function () {
								
								if($("input[name=delChk]").is(":checked") == false){
									alert("데이터 입력방식을 선택해 주세요");
									return false;
								}
								if ($("#typeFile").val() == "") {
									alert("엑셀 파일을 선택해 주세요");
									return false;
								}
								if (!confirm("등록 하시겠습니까?")){
									return;
								}
								
								// 등록처리
								$('#insertExcelForm').ajaxSubmit({
									url : "/apple/dt/dta/allInsertDta.do",
									dataType: 'json',
									processData: false,
									contentType: false,
									type: 'POST',
									success : function(result) {
										
										if(result.resultAt == "Y"){
											alert("등록되었습니다.");
											$(".popClose").click();
											$("#dtaListForm").attr("action", "/apple/dt/dta/selectDtaList.do").submit();
										}
										if(result.resultAt == "X"){
								        	alert('자료관리자 등록 파일이 선택되지 않았습니다.');
							        	}
										if(result.resultAt == "N"){
											alert('자료관리자 등록에 실패했습니다. 관리자에게 문의하세요.');
										}
									},
									error : function(data) {   
										alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
									}					
								});
							}
						},
						close : {
							text: '취소',
							btnClass: 'btn btn_dark popClose'
						}
					},
				})
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	// 엑셀 샘플다운로드
	$(document).on('click','.btnAddExcel',function(){
		$("#dtaListForm").attr("action", "/apple/dt/dta/excelSampleDown.do").submit();
	});
	
	// 엑셀다운로드
	$(document).on('click', '.btnExcelDownload', function(){
		$("#dtaListForm").attr("action", "/apple/dt/dta/excelDownload.do").submit();
	});--%>
	
</script>
	<!-- 오른쪽 -->
	<form method="post" name="dtaListForm" id ="dtaListForm" method="post">            
	<input type="hidden" id="dtaSn" name="dtaSn" />
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${retMap.sysId }"/>"/>
	<input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${retMap.sysNm }"/>"/>
                         
		<!-- 콘텐츠 -->               
		<h4 class="tit1"><c:out value="${retMap.sysNm }"/> 자료관리자 목록</h4>
		<div class="top_box">
			<section class="boardTop">
				<p class="board-total">
					<span>전체<strong>&nbsp;<c:out value="${dtaListPaging.totalCo }"/></strong>건 </span>
					&nbsp;
					<span><strong><c:out value="${dtaListPaging.currPage}"/>/<c:out value="${dtaListPaging.totalPage}"/></strong>페이지</span>
					&nbsp;
					<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수를 선택해주세요.">
						<option value=10 title="10건"  <c:if test="${retMap.pageIndex eq '10'}">selected</c:if> >10건</option>
						<option value=20 title="20건"  <c:if test="${retMap.pageIndex eq '20'}">selected</c:if> >20건</option>
						<option value=30 title="30건"  <c:if test="${retMap.pageIndex eq '30'}">selected</c:if> >30건</option>
						<option value=40 title="40건"  <c:if test="${retMap.pageIndex eq '40'}">selected</c:if> >40건</option>
						<option value=50 title="50건"  <c:if test="${retMap.pageIndex eq '50'}">selected</c:if> >50건</option>
					</select>
						&nbsp;&nbsp;메뉴&nbsp;
					<select name="menuId" id="menuId" class="" title="메뉴를 선택해주세요" style="width:200px;">
						<option value="" title="메뉴선택">메뉴선택</option>
						<c:forEach var="menu" items="${menuList }" varStatus="status">
							<option value="<c:out value="${menu.menuId }"/>" title="<c:out value="${menu.menuNm }"/>"  <c:if test="${menu.menuId eq retMap.menuId }">selected</c:if> >
								<c:out value="${menu.menuPath }" /> [<c:out value="${menu.menuLevel }"/>레벨]
							</option>
						</c:forEach>
					</select>
					&nbsp;
				</p>
				<fieldset class="board-srch" style="float:left">
					<div class="sele">
						<div class="search_input">
							<input name="srchMenuNm" id="srchMenuNm" title="검색단어" class="txt" type="text" value="<c:out value="${retMap.srchMenuNm }"/>" placeholder="메뉴명 검색">
				    		<button type="button" title="검색" onclick="javascript:goSearch()" class="btnSearch">검색</button>
						</div>
					</div>
				</fieldset>
				<fieldset class="board-srch"> 
					<!-- btn btn_red -->
					<button type="button" title="일괄 변경" class="btn btn_default btnUpdateDtaPage">일괄 변경</button>
<%-- 					<button type="button" title="엑셀 파일 등록" class="btn btn_green btnInsertExcelPage">엑셀 파일 등록</button> --%>
<%-- 					<button type="button" title="엑셀다운로드" class="btn btn_teal btnExcelDownload">엑셀다운로드</button> --%>
					<button type="button" title="등록" class="btn btn_blue insertPage">등록</button>
					<c:if test="${!empty appleAt}">
						<button type="button" id="cancelBtn" title="목록" class="btn btn_dark">홈페이지 목록</button>
					</c:if>
				</fieldset>
            </section>
		</div>
		<table class="select_tb dta_tb" id = "dta_tb">
			<thead>
				<tr>
					<th class="ac">메뉴경로</th>
					<th class="ac">메뉴명</th>
					<th class="ac">소속</th>
					<th class="ac">담당자명</th>
					<th class="ac">전화번호</th>
					<th class="ac"></th>
				</tr>
			</thead>
			<tbody class ="dta_tb" id="dta_tb" >
			<c:if test="${not empty dtaListPaging.list}">
				<c:forEach var="dtaList" items="${dtaListPaging.list}">
			    	<tr class="tr_job" >
						<td class="ac"><c:out value="${dtaList.menuPath}"/></td>
						<td class="ac"><c:out value="${dtaList.menuNm}"/></td>
						<td class="ac"><c:out value="${dtaList.dtaPsitn}"/></td>
						<td class="ac"><c:out value="${dtaList.dtaNm}"/></td>
						<td class="ac"><c:out value="${dtaList.dtaTelno}"/></td>
						<td class="ac">&nbsp;&nbsp;
							<button type="button" title="조회" class="btn btn_green selectInfo" data-sn="<c:out value="${dtaList.dtaSn }"/>">조회 </button>
							<button type="button" title="수정" class="btn btn_yellow updateInfo" data-sn="<c:out value="${dtaList.dtaSn }"/>">수정</button>
							<button type="button" title="삭제" class="btn btn_red deleteInfo" data-sn="<c:out value="${dtaList.dtaSn }"/>">삭제</button>
						</td>
					</tr>
				</c:forEach>
			</c:if>
			<c:if test="${empty dtaListPaging.list}">
		    	<tr class="tr_job" >
					<td class="ac" colspan='7'>등록된 자료관리자 정보가 없습니다.</td>
				</tr>
			</c:if>
			</tbody>
		</table>
		<div class="ar mgt20">
		 	
		</div>
	</form>
