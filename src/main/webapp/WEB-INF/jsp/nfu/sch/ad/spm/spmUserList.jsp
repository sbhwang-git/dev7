<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<script>
function doSearch(searchType) {
	var frm = document.spmForm;
	
	var schul = $('#schul').attr('value');
	
	frm.action = '/${ctx}/func/spm/selectSpmUserList.do?schulSe=' + schul;
	frm.submit();
}

function searchEvent() {
	var frm = document.getElementById('spmForm');
	
	var schul = $('#schul').attr('value');
	
	frm.action = '/${ctx}/func/spm/selectSpmUserList.do?schulSe=' + schul;
	frm.submit();
}

$(function(){
	//탭 검색
	$('a.btnTab').click(function(){
		var schul = $(this).attr('value');
		if(schul != null){
			location.href="/${ctx}/func/spm/selectSpmUserList.do?mi=52358&schulSe=" + schul;
		}else{		
			location.href="/${ctx}/func/spm/selectSpmUserList.do?mi=52358";
		}
	});
	
	//엑셀 다운로드
	$('.excelSpmPage').click(function(){
		
		var schul = $('#schul').attr('value');
		
		/* <c:if test="${adminAt != 'Y'}">
			alert("권한이 없습니다.");
			return false;
		</c:if> */
		
		if(schul != null){
			$("#spmForm").attr('action', "/${ctx}/func/spm/spmUserExcelDown.do?schulSe=" + schul).submit();
			
		}else{
			$("#spmForm").attr('action', "/${ctx}/func/spm/spmUserExcelDown.do").submit();
			
		}
		
	});	
	
	$('#searchWord').keypress(function(event){
		if( event.which == 13){
			searchEvent();
			return false;
		}	
	});
	
	//검색
	$(".btn_submit").click(function(){
		/* $("#spmForm").attr('action', "/${ctx}/func/spm/selectSpmUserList.do").submit(); */
		var frm = document.spmForm;
		
		var schul = $('#schul').attr('value');
		
		frm.action = '/${ctx}/func/spm/selectSpmUserList.do?schulSe=' + schul;
		frm.submit();
	});

	// title 2023-07-11 추가
	var headTitle = '';
	<c:if test="${empty srchMap.schulSe }">headTitle = '전체';</c:if>
	<c:if test="${srchMap.schulSe eq '1' }">headTitle = '유치원';</c:if>
	<c:if test="${srchMap.schulSe eq '2' }">headTitle = '초등학교';</c:if>
	<c:if test="${srchMap.schulSe eq '3' }">headTitle = '중학교';</c:if>
	<c:if test="${srchMap.schulSe eq '4' }">headTitle = '고등학교';</c:if>
	<c:if test="${srchMap.schulSe eq '5' }">headTitle = '특수학교';</c:if>
	<c:if test="${srchMap.schulSe eq '6' }">headTitle = '각종학교';</c:if>
	if (headTitle != '') {
		$(document).attr("title", $(document).attr("title") + ' > ' + headTitle);		
	}
});
</script>
<body>
<div>
<form name="spmForm" id="spmForm" method="post">
	<input type="hidden" id="mi" name="mi" value="<c:out value='${currMenuId }' />" />
	<input type="hidden" name="schul" id="schul" value="${srchMap.schulSe }" />
	<div class="tab_st1_box">
		<!-- 반응형 탭 박스 -->
		<ul class="tab_st1">
			<li <c:if test="${empty srchMap.schulSe }">class="on"</c:if> ><a href="javascript:" class="btnTab"><span>전체</span></a></li>
			<li <c:if test="${srchMap.schulSe eq '1' }">class="on"</c:if> ><a href="javascript:" title="현재페이지" class="btnTab" value="1"><span>유치원</span></a></li>
			<li <c:if test="${srchMap.schulSe eq '2' }">class="on"</c:if> ><a href="javascript:" class="btnTab" value="2"><span>초등학교</span></a></li>
			<li <c:if test="${srchMap.schulSe eq '3' }">class="on"</c:if> ><a href="javascript:" class="btnTab" value="3"><span>중학교</span></a></li>
			<li <c:if test="${srchMap.schulSe eq '4' }">class="on"</c:if> ><a href="javascript:" class="btnTab" value="4"><span>고등학교</span></a></li>
			<li <c:if test="${srchMap.schulSe eq '5' }">class="on"</c:if> ><a href="javascript:" class="btnTab" value="5"><span>특수학교</span></a></li>
			<li <c:if test="${srchMap.schulSe eq '6' }">class="on"</c:if> ><a href="javascript:" class="btnTab" value="6"><span>각종학교</span></a></li>
		</ul>
	</div> 
	<div class="box_st2 input_box_st">
		<div class="sch_box1">
			<label for="areaCode">
				<span>지역</span>
				<select name="areaCode" id="areaCode" class="InpSel_mob100" title="지역">
					<option value="">전체</option>
					<option value="01" <c:if test="${srchMap.areaCode == '01'}">selected</c:if>>조치원읍</option>
					<option value="02" <c:if test="${srchMap.areaCode == '02'}">selected</c:if>>연기면</option>
					<option value="03" <c:if test="${srchMap.areaCode == '03'}">selected</c:if>>연동면</option>
					<option value="04" <c:if test="${srchMap.areaCode == '04'}">selected</c:if>>부강면</option>
					<option value="05" <c:if test="${srchMap.areaCode == '05'}">selected</c:if>>금남면</option>
					<option value="06" <c:if test="${srchMap.areaCode == '06'}">selected</c:if>>장군면</option>
					<option value="07" <c:if test="${srchMap.areaCode == '07'}">selected</c:if>>연서면</option>
					<option value="08" <c:if test="${srchMap.areaCode == '08'}">selected</c:if>>전의면</option>
					<option value="09" <c:if test="${srchMap.areaCode == '09'}">selected</c:if>>전동면</option>
					<option value="10" <c:if test="${srchMap.areaCode == '10'}">selected</c:if>>소정면</option>
					<option value="11" <c:if test="${srchMap.areaCode == '11'}">selected</c:if>>한솔동</option>
					<option value="12" <c:if test="${srchMap.areaCode == '12'}">selected</c:if>>새롬동</option>
					<option value="13" <c:if test="${srchMap.areaCode == '13'}">selected</c:if>>다정동</option>
					<option value="14" <c:if test="${srchMap.areaCode == '14'}">selected</c:if>>도담동</option>
					<option value="15" <c:if test="${srchMap.areaCode == '15'}">selected</c:if>>해밀동</option>
					<option value="16" <c:if test="${srchMap.areaCode == '16'}">selected</c:if>>아름동</option>
					<option value="17" <c:if test="${srchMap.areaCode == '17'}">selected</c:if>>종촌동</option>
					<option value="18" <c:if test="${srchMap.areaCode == '18'}">selected</c:if>>고운동</option>
					<option value="19" <c:if test="${srchMap.areaCode == '19'}">selected</c:if>>보람동</option>
					<option value="20" <c:if test="${srchMap.areaCode == '20'}">selected</c:if>>대평동</option>
					<option value="21" <c:if test="${srchMap.areaCode == '21'}">selected</c:if>>소담동</option>
					<option value="22" <c:if test="${srchMap.areaCode == '22'}">selected</c:if>>반곡동</option>
					<option value="23" <c:if test="${srchMap.areaCode == '23'}">selected</c:if>>집현동</option>
					<option value="24" <c:if test="${srchMap.areaCode == '24'}">selected</c:if>>나성동</option>
					<option value="25" <c:if test="${srchMap.areaCode == '25'}">selected</c:if>>산울동</option>
				</select>
			</label>
			<label for="establishment">
				<span>설립별</span>
				<select name="establishment" id="establishment" class="InpSel_mob100" title="설립별">
					<option value="">전체</option>
					<option value="공립" <c:if test="${srchMap.establishment == '공립'}">selected</c:if>>공립</option>
					<option value="사립" <c:if test="${srchMap.establishment == '사립'}">selected</c:if>>사립</option>
				</select>
			</label>
			<label for="schul">
				<span>학급</span>
				<select title="학급" name="schul" id="schul" class="InpSel_mob100" disabled>
					<option value="">전체</option>
					<option value="1" <c:if test="${srchMap.schulSe == '1'}">selected</c:if>>유치원</option>
					<option value="2" <c:if test="${srchMap.schulSe == '2'}">selected</c:if>>초등학교</option>
					<option value="3" <c:if test="${srchMap.schulSe == '3'}">selected</c:if>>중학교</option>
					<option value="4" <c:if test="${srchMap.schulSe == '4'}">selected</c:if>>고등학교</option>
					<option value="5" <c:if test="${srchMap.schulSe == '5'}">selected</c:if>>특수학교</option>
					<option value="6" <c:if test="${srchMap.schulSe == '6'}">selected</c:if>>각종학교</option>
				</select>
			</label>
			<label for="search">
				<span>검색어</span>
				<select title="검색 구분" name="search" id="search" class="InpSel_mob100">
					<option value="00" <c:if test="${srchMap.search == '00'}">selected</c:if>>전체</option>
					<option value="01" <c:if test="${srchMap.search == '01'}">selected</c:if>>학교명</option>						
				</select>
				<input type="text" name="searchWord" id="searchWord" class="InpSel_mob100" size="80" value="${srchMap.searchWord }" title="검색어" />
			</label>			
		</div>
		<div class="sch_box2">
			<a href="javascript:;" class="btn_submit btn btn_blue w_200">검색</a>
			<a href="javascript:;" class="excelSpmPage btn_green2 w_200">엑셀다운로드<i class="xi-valign-bottom" aria-hidden="true"></i></a>
		</div>
	</div>
	<div class="pageinfo">
		<p class="pge_totle">Total <strong><c:out value="${spmUserListPaging.totalCoComma }" /></strong><strong class="pc_black">건</strong></p>
		<p class="pge_num">페이지 <strong title="현재페이지"><c:out value="${spmUserListPaging.currPage }" /></strong><span>/</span><c:out value="${spmUserListPaging.totalPage }" /></p>
	</div>
	<div class="bbs_ListA">
		<table>
			<caption>학교현황조회 게시판은 순번, 설립구분, 지역, 학교명, 주소, 전화번호, 팩스번호, 홈페이지 링크 정보를 제공합니다.</caption>
			<colgroup>
				<col style="width: 6%">
				<col style="width: 8%">
				<col style="width: 10%">
				<col style="width: 18%">
				<col style="width: 35%">
				<col style="width: 10%" span="3">
			</colgroup>
			<thead>
				<tr>
					<th scope="col">순번</th>
					<th scope="col">설립구분</th>
					<th scope="col">지역</th>
					<th scope="col">학교명</th>
					<th scope="col">주소</th>
					<th scope="col">전화번호</th>
					<th scope="col">팩스번호</th>
					<th scope="col">홈페이지</th>
				</tr>
			</thead>
			<tbody>
				<c:if test="${not empty spmUserListPaging }">
					<c:forEach var="list" items="${spmUserListPaging.list }">
						<tr><!-- 리스트 맨 앞에 번호가 아닌 공지 혹은 상태를 표시 할 경우 -->
							<td><c:out value="${list.num}"/></td>
							<td class="bbs_none"><c:out value="${list.fondSe}"/></td>
							<td><c:out value="${list.area}"/></td>							
							<td><!-- 자세히보기 삭제 요청 -->
								<%-- <a href='selectSpmUserInfo.do?schulSn=${list.schulSn}&mi=52358' class="pc_blue"><c:out value="${list.schulNm}"/></a> --%>
								<c:out value="${list.schulNm}"/>
							</td>
							<td><c:out value="${list.schulAdres }"/></td>
							<td><c:out value="${fn:split(list.schulTelno,'-')[1]}"/>-<c:out value="${fn:split(list.schulTelno,'-')[2]}"/></td>
							<td><c:out value="${fn:split(list.schulFax,'-')[1]}"/>-<c:out value="${fn:split(list.schulFax,'-')[2]}"/></td>
							<td><p class="sch_home"><a href="${list.hmpgAdres }" target="_blank" class="xi-home" title="${list.schulNm} 홈페이지 새 창 열림"></a></p></td>
						</tr>
					</c:forEach>
				</c:if>
				<c:if test="${empty spmUserListPaging.list }">
					<tr class="no_date">
						<td colspan="10">등록된 글이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>
	</form>
	<!-- 페이징 -->
	<c:out value="${spmUserListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
</div>

</body>
