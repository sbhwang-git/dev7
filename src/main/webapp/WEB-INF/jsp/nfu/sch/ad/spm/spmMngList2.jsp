<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<script src="/js/fileUpload.js"></script>
<script src="/js/jquery-confirm.min.js"></script>
<script>
function doSearch(searchType) {
	var frm = document.spmForm;
	
	frm.action = "selectSpmMngList.do";
	frm.submit();
}

function searchEvent() {
	var frm = document.getElementById('spmForm');
	
	frm.action = '/${ctx}/func/spm/selectSpmMngList.do';
	frm.submit();
}

$(function(){
	
	$('.btn_submit').keypress(function(event){
		if( event.which == 13){
			searchEvent();
			return false;
		}	
	});
	
	//검색
	$(".btn_submit").click(function(){
		$("#spmForm").attr('action', "/${ctx}/func/spm/selectSpmMngList.do").submit();
	});
	
	//엑셀 다운로드
	$('.excelSpmPage').click(function(){
		<c:if test="${srchMap.regId == null}">
			alert("로그인 후 이용해주세요.");
			return false;
		</c:if>
		
		$("#spmForm").attr('action', "/<c:out value='${ctx}'/>/func/spm/spmMngExcelDown.do").submit();
	});
	
	//등록
	$('.btnInsert').click(function(){
		<c:if test="${srchMap.regId == null}">
			alert("로그인 후 이용해주세요.");
			return false;
		</c:if>
		<c:if test="${adminAt == 'N'}">
			<c:if test="${not empty spmListPaging.list}">
				alert("담당학교 1개만 등록할 수 있습니다.");
				return false;
			</c:if>
		</c:if>
		$("#spmForm").attr('action', "/${ctx}/func/spm/insertSpmPage.do").submit();
	});
	
	/* //검색조건 초기화
	$('#reset').on('click', function(){
		location.href="/apple/func/spm/selectSpmMngList.do";
	}); */
});
</script>
<body>
<div>
	<form name="spmForm" id="spmForm" method="post">
	<input type="hidden" id="mi" name="mi" value="<c:out value='${currMenuId }' />" />
		<div class="box_st2 input_box_st">
			<div class="sch_box1">
				<label for="areaCode">
					<span>지역</span>
					<select title="지역" name="areaCode" id="areaCode" class="InpSel_mob100">
						<option value="">전체</option>
						<option value="01" <c:if test="${srchMap.areaCode == '01'}">selected</c:if>>조치원읍</option>
					</select>
				</label>
				<label for="establishment">
					<span>설립별</span>
					<select title="설립별" name="establishment" id="establishment" class="InpSel_mob100">
						<option value="">전체</option>
						<option value="공립" <c:if test="${srchMap.establishment == '공립'}">selected</c:if>>공립</option>
						<option value="사립" <c:if test="${srchMap.establishment == '사립'}">selected</c:if>>사립</option>
					</select>
				</label>
				<label for="schul">
					<span>학급</span>
					<select title="학급" name="schul" id="schul" class="InpSel_mob100">
						<option value="">전체</option>
						<option value="1" <c:if test="${srchMap.schul == '1'}">selected</c:if>>유치원</option>
						<option value="2" <c:if test="${srchMap.schul == '2'}">selected</c:if>>초등학교</option>
						<option value="3" <c:if test="${srchMap.schul == '3'}">selected</c:if>>중학교</option>
						<option value="4" <c:if test="${srchMap.schul == '4'}">selected</c:if>>고등학교</option>
						<option value="5" <c:if test="${srchMap.schul == '5'}">selected</c:if>>특수학교</option>
						<option value="6" <c:if test="${srchMap.schul == '6'}">selected</c:if>>각종학교</option>
					</select>
				</label>
				<label for="search">
					<span>검색어</span>
					<select title="검색 구분" name="search" id="search" class="InpSel_mob100">
						<option value="00" <c:if test="${srchMap.search == '00'}">selected</c:if>>전체</option>
						<option value="01" <c:if test="${srchMap.search == '01'}">selected</c:if>>학교명</option>						
					</select>
					<input type="text" name="searchWord" class="InpSel_mob100" size="80" value="${srchMap.searchWord }" title="검색어 "/> 
				</label>			
			</div>
			<div class="sch_box2">
				<a href="javascript:;" class="btn_submit btn btn_blue w_200">검색</a>
				<a href="javascript:;" class="excelSpmPage btn_green2 w_200">엑셀다운로드<i class="xi-valign-bottom" aria-hidden="true"></i></a>
			</div>
		</div>
	</form>
	<div class="pageinfo">
		<p class="pge_totle">Total <strong><c:out value="${spmListPaging.totalCoComma }" /></strong><strong class="pc_black">건</strong></p>
		<p class="pge_num">페이지 <strong title="현재페이지"><c:out value="${spmListPaging.currPage }" /></strong><span>/</span><c:out value="${spmListPaging.totalPage }" /></p>
	</div>
	<div class="bbs_ListA">
		<table>
			<caption>일반게시판 리스트 (체크박스, 순번, 이름, 성별, 희망직종, 학교급, 과목, 채용여부, 승인상태, 작성일)</caption>
			<colgroup>
				<col style="width: 4%">
				<col style="width: 9%">
				<col style="width: 10%" span="2">
				<col style="width: 20%">
				<col style="width: 10%" span="5">
			</colgroup>
			<thead>
				<tr>
					<th scope="col">순번</th>
					<th scope="col">설립구분</th>
					<th scope="col">지역</th>
					<th scope="col">학교급</th>
					<th scope="col">학교명</th>
					<th scope="col">전화번호</th>
					<th scope="col">팩스번호</th>
					<th scope="col">담당자</th>
					<th scope="col">사용여부</th>
					<th scope="col">최종수정일</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="list" items="${spmListPaging.list }">						
					<tr>
						<td><c:out value="${list.num}"/></td>
						<td><c:out value="${list.fondSe}"/></td>
						<td><c:out value="${list.area}"/></td>
						<td class="bbs_none"><c:out value="${list.schul}"/></td>
						<td><a href='selectSpmInfo.do?schulSn=${list.schulSn}&mi=52309'><c:out value="${list.schulNm}"/></a></td>
						<td class="bbs_none"><c:out value="${fn:split(list.schulTelno,'-')[1]}"/>-<c:out value="${fn:split(list.schulTelno,'-')[2]}"/></td>
						<td class="bbs_none"><c:out value="${fn:split(list.schulFax,'-')[1]}"/>-<c:out value="${fn:split(list.schulFax,'-')[2]}"/></td>
						<td class="bbs_none"><c:out value="${list.chargerNm}"/></td>
						<td>
						<c:if test="${list.useAt eq '사용' }">
							<p href="javascript:;" class="btn_b_org mini"><c:out value="${list.useAt}"/></p>
						</c:if>
						<c:if test="${list.useAt eq '미사용' }">
							<p href="javascript:;" class="btn_b_gray mini"><c:out value="${list.useAt}"/></p>
						</c:if>
						</td>
						<td class="bbs_none"><fmt:formatDate value="${list.updtDtm}" pattern="yyyy.MM.dd" /></td>
					</tr>
				</c:forEach>
				<c:if test="${empty spmListPaging.list }">
					<tr class="no_date">
						<td colspan="10">등록된 학교가 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>
	
	<!-- 페이징 -->
	<c:out value="${spmListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->	
	<form name="excelForm" id="excelForm" method="post">
		<div class="ar mgt30" id="fileDiv">
			<input type="hidden" name = "fileName" id="fileName" value=""/>
			<div>
				<c:if test="${adminAt == 'Y' }">
					<a href="javascript:;" class="spmExcelUp btn_gray w_150">엑셀업로드</a>
				</c:if>
				<a href="javascript:;" class="btnInsert btn_yellow w_120">등록</a>
			</div>
		</div>
	</form>
</div>
</body>
<script type="text/javascript">
$(document).on("click",".btnIns",function(){
	$("#spmForm").attr('action', "/${ctx}/func/spm/insertSpmPage.do").submit();
});

$(document).on("click",".spmExcelUp",function(){
	<c:if test="${srchMap.regId == null}">
		alert("로그인 후 이용해주세요.");
		return false;
	</c:if>
	
	var file = "<input type='file' name='spmExcelFile' id='spmExcelFile' />";
	var insert = "<a href='javascript:spmExcelInsert()' class='ExcelUpload btn_gray w_150'>엑셀업로드</a>";
	var list = "<a href='javascript:;' class='btnIns btn_yellow w_120'>등록</a>";
	$(this).parent().remove();
	
	$("#fileDiv").append(file);
	$("#fileDiv").append(insert);
	$("#fileDiv").append(list);

	
	$("#spmExcelFile").on("change", function () {

	    var file = this.files[0];
	    fileName = file.name
	    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
	    
	    if ( fileName.indexOf("학교현황관리") < 0  ) {
	    	 alert("올바른 양식 파일이  아닙니다.\n등록양식을 다운로드해주세요.");
	    	 $("#spmExcelFile").val("");
	    	 
	    } else if ( filesExt != "xlsx" ) {
	    	alert("올바른 양식 파일이  아닙니다.\n등록양식을 다운로드해주세요.");
	    	$("#spmExcelFile").val("");
	    	
	    } else {
	    	$("#fileName").val(fileName);
	    }
	});
});

//엑셀 파일 업로드
function spmExcelInsert() {
	
	var fileObj = $("#spmExcelFile").val();
	if ( fileObj == "" ) {
		 alert("학교현황 등록양식을 첨부해주세요.");
		 $("#spmExcelFile").focus();
		 return;
				
	}
	
	if(!confirm("기존의 데이터는 삭제됩니다.\n엑셀업로드 하시겠습니까?")){
		return false;
	}
	
	/* $('#excelForm').ajaxSubmit({
		type : "post",
		data : $("#excelForm").serialize(),
        url  : "/<c:out value='${ctx}'/>/func/spm/spmExcelUpload.do",
        processData: false,
	    contentType: false,
        success  : function(result){
       				alert("엑셀업로드 완료되었습니다.");
       				location.href="/${ctx}/func/spm/selectSpmMngList.do?mi=52309";
        },
    	error    : function(data){   
    		 alert("오류가 발생했습니다\n관리자에게 문의해주세요");
		}
    }); */
    
 	//html5 지원 여부 파악
	var formData = "";
    var formDataObj = new Object();
	if (fn_html5Support() && fn_FormDataSupport("excelForm")) {
		
		// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#excelForm")[0]);
		//첨부파일 체크
		for (key in formDataObj) {
			formData.append("multifile", formDataObj[key]);
		}
		
	} else {
		formData = $("#excelForm").serialize();
	}
	
	if (fn_html5Support() && fn_FormDataSupport("excelForm")) {
		 
		$('#excelForm').ajaxSubmit({
			type : "post",
			formData : formData,
	        url  : "/<c:out value='${ctx}'/>/func/spm/spmExcelUpload.do",
	        dataType : "json",
	        success : function(result){
	        	// 초기화
        		formDataObj = new Object();
        		formDataKeyindex = 0;
   				alert("엑셀업로드 완료되었습니다.");
   				location.href="/${ctx}/func/spm/selectSpmMngList.do?mi=52309";
	        },
	    	error : function(data){   
	    		 alert("오류가 발생했습니다\n관리자에게 문의해주세요");
			}
		});
		
	} else {
		
		$('#excelForm').ajaxForm({
			type : "post",
	        url  : "/<c:out value='${ctx}'/>/func/spm/spmExcelUpload.do",
	        dataType : "json",
	        success  : function(result){
	        	// 초기화
        		formDataObj = new Object();
        		formDataKeyindex = 0;
   				alert("엑셀업로드 완료되었습니다.");
   				location.href="/${ctx}/func/spm/selectSpmMngList.do?mi=52309";
	        },
	    	error    : function(data){   
	    		 alert("오류가 발생했습니다\n관리자에게 문의해주세요");
			}
	    }).submit();
	}				
	
}
</script>
