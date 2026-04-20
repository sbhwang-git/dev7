<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!-- <link rel="stylesheet" type="text/css" href="/css/sch/ad/sm/common.css" /> -->
<!-- <link rel="stylesheet" type="text/css" href="/css/sch/ad/sm/layout.css" /> -->
<!-- <link rel="stylesheet" type="text/css" href="/css/sch/ad/sm/main.css" /> -->
<link rel="stylesheet" type="text/css" href="/css/sch/ad/sm/page_view.css" />
<!-- <link rel="stylesheet" type="text/css" href="/css/sch/ad/sm/sub.css" /> -->
<!-- <link rel="stylesheet" type="text/css" href="/css/sch/web/common/schl_con_common.css" /> -->
<link type="text/css" rel="stylesheet" href="/css/sch/web/help/common.css" />
<!-- <link type="text/css" rel="stylesheet" href="/css/sch/web/help/layout.css" /> -->
<link type="text/css" rel="stylesheet" href="/css/sch/web/help/main.css" />
<link type="text/css" rel="stylesheet" href="/css/sch/web/help/sub.css" />
<link type="text/css" rel="stylesheet" href="/css/sch/web/help/common.css" />
<script>
	function goSearch(code,areakey){
		for(i=1; i<=20; i++){
			$('#area'+i).removeClass("on");
		}
		
		$('#areakey').val(areakey);
		
		$('#bsisInsttCode').val(code);
		$('#searchType1').val(code);
		
		$('#srchForm').attr('action',"/<c:out value="${ctx}"/>/sm/schoolMap.do").attr('target','_self').submit();
	};
	
	function schoolMapExcelDown(){
		
		$('#srchForm').attr('action',"/<c:out value="${ctx}"/>/sm/schoolMapExcelDown.do").attr('target','_self').submit();
	}
	
	function srchArea(){
		for(i=1; i<=20; i++){
			$('#area'+i).removeClass("on");
		}
	 
		var chk = $('#searchType1').val();
		if(chk != null){
			var chkStr = chk.substring(9);
			$('#areakey').val(chkStr);
		}
		 
		$('#srchForm').attr('action',"/<c:out value="${ctx}"/>/sm/schoolMap.do").attr('target','_self').submit();	
	}
	
$(document).ready(function(){
	var schCnt1 = "${schoolMapCount.schCnt1 }";
	var schCnt2 = "${schoolMapCount.schCnt2 }";
	var schCnt3 = "${schoolMapCount.schCnt3 }";
	var schCnt4 = "${schoolMapCount.schCnt4 }";
	var schCnt5 = "${schoolMapCount.schCnt5 }";
	var schCnt6 = Number(schCnt1)+Number(schCnt2)+Number(schCnt3)+Number(schCnt4)+Number(schCnt5);
 
 	$(".condit_list .viewTot").text(schCnt6);
		
	var type1 = $("#type1").val();
	var type2 = $("#type2").val();
	var searchValueChk = $("#searchValueChk").val();
	
	if(type1 != null){
		$('#searchType1').val(type1);
	}
	
	if(type2 != null){
		$('#searchType2').val(type2);
	}
	
	if(searchValueChk != null){
		$('#searchValue').val(searchValueChk);
	}
	
	var areakey = $('#areakey').val();
											
	/* var areakeyChk = type1.substring(9);
	
	alert("areakeyChk:"+areakeyChk ); */
	
	if(areakey != null){
		$('#area'+areakey).addClass("on");
	}
	/* else{
		alert("else");
		$('#area'+areakeyChk).addClass("on");
	} */
		
		
});

</script>
<!-- 페이지뷰 -->
<div>

	<!-- 이용현황 -->
	<div class="s_condition_box">
		<div class="condit_map">
			<div class="map_img">
				<img src="/images/sch/ad/sm/main/img_map.png" alt="경남지도">
				<ul>
					<li class="point7"> <a id="area02" href="#goSearch"  onclick="goSearch('GNS10000002','02');">창녕</a></li>
					<li class="point16"><a id="area03" href="#goSearch"  onclick="goSearch('GNS10000003','03');">통영</a></li>
					<li class="point13"><a id="area04" href="#goSearch"  onclick="goSearch('GNS10000004','04');">하동</a></li>
					<li class="point1"> <a id="area05" href="#goSearch"  onclick="goSearch('GNS10000005','05');">함양</a></li>
					<li class="point17"><a id="area06" href="#goSearch"  onclick="goSearch('GNS10000006','06');">거제</a></li>
					<li class="point12"><a id="area07" href="#goSearch"  onclick="goSearch('GNS10000007','07');">진주</a></li>
					<li class="point6"> <a id="area08" href="#goSearch"  onclick="goSearch('GNS10000008','08');">함안</a></li>
					<li class="point14"><a id="area09" href="#goSearch"  onclick="goSearch('GNS10000009','09');">사천</a></li>
					<li class="point11"><a id="area10" href="#goSearch"  onclick="goSearch('GNS10000010','10');">창원</a></li>
					<li class="point8"> <a id="area11" href="#goSearch"  onclick="goSearch('GNS10000011','11');">밀양</a></li>
					<li class="point4"> <a id="area12" href="#goSearch"  onclick="goSearch('GNS10000012','12');">합천</a></li>
					<li class="point2"> <a id="area13" href="#goSearch"  onclick="goSearch('GNS10000013','13');">거창</a></li>
					<li class="point15"><a id="area14" href="#goSearch"  onclick="goSearch('GNS10000014','14');">고성</a></li>
					<li class="point10"><a id="area15" href="#goSearch"  onclick="goSearch('GNS10000015','15');">김해</a></li>
					<li class="point5"> <a id="area17" href="#goSearch"  onclick="goSearch('GNS10000017','17');">의령</a></li>
					<li class="point3"> <a id="area19" href="#goSearch"  onclick="goSearch('GNS10000019','19');">산청</a></li>
					<li class="point18"><a id="area20" href="#goSearch"  onclick="goSearch('GNS10000020','20');">남해</a></li>
					<li class="point9"> <a id="area21" href="#goSearch"  onclick="goSearch('GNS10000021','21');">양산</a></li>
				</ul>
			</div>
		</div>
		<div class="condit_search">
			<form name="srchForm" id="srchForm" method="post">
				<input type="hidden" name="bsisInsttCode" id="bsisInsttCode" value="" /> 
				<input type="hidden" name="type1" id="type1" value="<c:out value="${retMap.searchType1}"/>" />
				<input type="hidden" name="type2" id="type2" value="<c:out value="${retMap.searchType2}"/>" />
				<input type="hidden" name="searchValueChk" id="searchValueChk" value="<c:out value="${retMap.searchValue}"/>" />
				<input type="hidden" name="areakey" id="areakey" value="<c:out value="${retMap.areakey}"/>" />
				<input type="hidden" name="masterChk" id="masterChk" value="<c:out value="${retMap.masterChk}"/>" />
				<fieldset>
					<div class="search_t">
						<h3>
							<span>학교검색</span>
						</h3>
						<select name="searchType1" id="searchType1" title="지역선택">
							<option value="">지역선택</option>
							<option value="GNS10000002">창녕군</option>
							<option value="GNS10000003">통영시</option>
							<option value="GNS10000004">하동군</option>
							<option value="GNS10000005">함양군</option>
							<option value="GNS10000006">거제시</option>
							<option value="GNS10000007">진주시</option>
							<option value="GNS10000008">함안군</option>
							<option value="GNS10000009">사천시</option>
							<option value="GNS10000010">창원시</option>
							<option value="GNS10000011">밀양시</option>
							<option value="GNS10000012">합천군</option>
							<option value="GNS10000013">거창군</option>
							<option value="GNS10000014">고성군</option>
							<option value="GNS10000015">김해시</option>
							<option value="GNS10000017">의령군</option>
							<%-- <option value="GNS10000018">남해군이군</option> --%>
							<option value="GNS10000019">산청군</option>
							<option value="GNS10000020">남해군</option>
							<option value="GNS10000021">양산시</option>
						</select> 
						<select name="searchType2" id="searchType2" title="학교분류">
							<option value="">전체</option>
							<option value="kndrgr">단설유치원</option>
							<option value="elesch">초등학교</option>
							<option value="mskul">중학교</option>
							<option value="hgschl">고등학교</option>
							<option value="spclschl">특수학교</option>
						</select>
					</div>
					<div class="search_b">
						<input name="searchValue" id="searchValue" title="검색어 입력" class="txt inpTxt" type="text" value="">
						<a href="javascript:srchArea();">검색</a>
					</div>
				</fieldset>
			</form>
			<div class="condit_list">
				<h3>학교누리집 현황</h3>
				
							<c:set var="d" value="01"/>
								<c:set var="now" value="<%=new java.util.Date()%>" />
								<c:set var="y"><fmt:formatDate value="${now}" pattern="YYYY" /></c:set> 
					    		<c:set var="m"><fmt:formatDate value="${now}" pattern="MM" /></c:set> 
							
                                <p><c:out value="${y}"/>. <c:out value="${m}"/>. <c:out value="${d}"/>. 기준</p>
                             
				<ul>
					<li>단설유치원 <span><c:out value="${schoolMapCount.schCnt1}"/></span></li>
					<li>초등학교 <span><c:out value="${schoolMapCount.schCnt2}"/></span></li>
					<li>중학교 <span><c:out value="${schoolMapCount.schCnt3}"/></span></li>
					<li>고등학교 <span><c:out value="${schoolMapCount.schCnt4}"/></span></li>
					<li>특수학교 <span><c:out value="${schoolMapCount.schCnt5}"/></span></li>
					<li>합계 <span class="viewTot"></span></li>
				</ul>
				<c:if test="${retMap.masterChk eq 'Y' }">
				<div class="btn_st ar mgt20">
					<!-- <button type="button" onclick="javascript:schoolMapExcelDown(); return;">엑셀 다운로드</button> -->
					<a class="blue" href="#excel" onclick="schoolMapExcelDown(); return;">엑셀 다운로드</a>
				</div>	
				</c:if>
			</div>
		</div>
	</div>
	<!-- //이용현황 -->
	<table class="sch_map_tb">
		<caption>학교현황</caption>
		<colgroup>
			<col span="2" width="8%" />
			<col width="*" />
			<col width="40%" />
			<%-- <col width="10%" /> --%>
			<col width="10%" />
		</colgroup>
		<thead>
			<tr>
				<th class="division">구분</th>
				<th class="location">지역</th>
				<th class="name">학교명</th>
				<th class="url">학교누리집 URL</th>
				<!-- <th class="date">개설일</th> -->
				<th class="homepage">누리집</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="list" items="${schoolMapList }">
			<tr>
				<td>
				 <c:if test="${list.insttGrad eq 'kndrgr' }">유</c:if>
				 <c:if test="${list.insttGrad eq 'elesch' }">초</c:if>
				 <c:if test="${list.insttGrad eq 'mskul'  }">중</c:if>
				 <c:if test="${list.insttGrad eq 'hgschl' }">고</c:if>
				 <c:if test="${list.insttGrad eq 'spclschl' }">특</c:if>
				</td>
				<td><c:out value="${list.bsisInsttNm}"/></td>
				<td><c:out value="${list.insttNm}"/></td>
				<c:set var="realLinkUrl" value="${list.linkUrl}"/>
				<c:if test="${empty realLinkUrl || realLinkUrl eq ''}">
					<c:set var="realLinkUrl" value="${list.sysId}.cne.go.kr"/>
					<c:if test="${list.sysId eq 'samcheonpo-p-s'}">
					<c:set var="realLinkUrl" value="samcheonpo-p.cne.go.kr/samcheonpo-p-s/main.do"/>
					</c:if>
				</c:if>	
				<td class="url al">http://<c:out value="${realLinkUrl}"/></td>
				<%-- <td>${list.estblde }</td> --%>
				<td><a href="http://<c:out value="${realLinkUrl}"/>" target="_blank" title="새창 열림"><img src="/images/sch/ad/sm/sub/ico_home.gif" alt="홈페이지 바로가기" /></a></td>
			</tr>
			</c:forEach>
		</tbody>
	</table>
</div>
<!-- //페이지뷰 -->
