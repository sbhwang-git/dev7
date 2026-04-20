<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script src="/js/sch/jquery-ui.min.js"></script>
<link href="/css/sch/co/jo/page_view.css" rel="stylesheet">
<style>
.select_tb {
	margin-top: 50px;
	width: 100%;
	margin: auto;
	text-align: center;
}

.select_tb th {
	text-align: center;
}

.chrg_job {
	text-align: center;
	margin-left: 70px;
}

.th_btn {
	text-align: left;
}

.flagB{
	float: left; margin-right: 80%; margin-bottom: 2%;
}
</style>
<script type="text/javascript">
$(document).ready(function(){
    mergeCell("job_share");
    
    var last = null;
    $("table tbody tr td:nth-child(3)").each(function() {
        if ((last) && (last != this.innerText)) {
            $(this).parent().addClass("group");
        } 
        last = this.innerText;
    });
    
});

	// cell merge
function mergeCell(tableId) {
	// variable 정의
	var first = true;
	var prevRowspan1 = 1;
	var prevCell1 = null;
	var prevRowspan2 = 1;
	var prevCell2 = null;
	var prevRowspan3 = 1;
	var prevCell3 = null;
	// tr 모두 추출
	var rows = $("#" + tableId + " > tbody").children();
		for (var i = 0; i < rows.length; i++ ) {
			// first row
			if (first) {
				prevRow = rows[i];
				prevCell1 = $(prevRow).find("td").eq(0); // 직위
				prevCell2 = $(prevRow).find("td").eq(1); // 성명
				prevCell3 = $(prevRow).find("td").eq(2); // 담임
				first = false;
				continue;
			}
			var row = rows[i]; // row
			var tdList = $(row).find("td"); // row > td 리스트
			var firstCell = $(tdList).eq(0); // 첫 번째 행
			var secondCell = $(tdList).eq(1); // 두 번째 행
			var thirdCell = $(tdList).eq(2); // 세번째 행
			
			var firstCellText = $(firstCell).attr('data-id'); // 첫 번째 행 seq 추출
			var secondCellText = $(secondCell).attr('data-id');// 두 번째 행 seq 추출
			
			// 두 번째 row 부터 텍스트 비교
			if (prevCell1.attr('data-id') == firstCellText) {
				if (prevCell2.attr('data-id') == secondCellText) { // 성명 비교
					prevRowspan2++; // 중복되는 값이 있으므로 rowspan +1
					$(prevCell2).attr("rowspan", prevRowspan2); // 첫 번째 row의 두 번째 cell에 rowspan 추가 (성별)
					$(secondCell).remove(); // 중복 cell element 삭제
					
					prevRowspan3++; 
					$(prevCell3).attr("rowspan", prevRowspan3); 
					$(thirdCell).remove(); 
				} else {
					prevRowspan2 = 1;
					prevCell2 = secondCell;
					prevRowspan3 = 1;
					prevCell3 = thirdCell;
				}
				prevRowspan1++;
				$(prevCell1).attr("rowspan", prevRowspan1);
				$(firstCell).remove();
			} 
			else {
				prevRowspan1 = 1;
				prevRowspan2 = 1;
				prevRowspan3 = 1;
				prevCell1 = firstCell;
				prevCell2 = secondCell;
				prevCell3 = thirdCell;
			}
		}
}
	</script>
		
		
                            	<!-- 페이지뷰2 -->
                                <div>
                                	
										<div class="page notranslate">
										
												
		<c:choose>
			<c:when test="${jobTypeInfo.type eq 'A' }">
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<!-- 오른쪽 -->
				<div class="table_st">
				<table id="job_share">
						<caption>${menuTitle }</caption>
						<thead>
							<tr> 
								<th scope="col" width="15%">직위</th>
								<th scope="col" width="15%">성명</th>
								<th scope="col" width="20%">담임</th>
								<th scope="col" width="50%">담당업무</th>
								
							</tr>
						</thead>
						<tbody class="job_tb" id="select_job">
							<c:forEach var="shareList" items="${jobShareList}">
								<tr>
									<td class="ac" scope="row" data-id="<c:out value="${shareList.jobShareSeq}"/>"><c:out value="${shareList.ofcps}" escapeXml="false" /></td>
									<td class="ac"><c:out value="${shareList.nm}" escapeXml="false" /></td>
									<td class="ac"><c:out value="${shareList.telno}" escapeXml="false" /></td>
									<td <c:if test="${ctx eq 'myungshin-h'}">class="ac"</c:if>
									<c:if test="${ctx ne 'myungshin-h'}">class="al"</c:if>
									><c:out value="${shareList.chrgJob}" escapeXml="false" /></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div> 
				</c:if>
				
				<!-- 부서보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<!-- 오른쪽 -->
				<div class="table_st">
					<c:forEach var="list" items="${list }" varStatus="status">
						<h3 class="tit_02 mgt30">${list[0].deptNm}</h3>
						<table id="job_share${status.count }">
						<c:if test="${list[0].deptNm eq null}"><caption>${menuTitle}</caption></c:if>
						<c:if test="${list[0].deptNm ne null}">	<caption>${list[0].deptNm}</caption></c:if>
						<colgroup>
							<col style="width: 15%;" >
							<col style="width: 20%;" >
							<col style="width: 20%;" >
							<col style="width: 45%;" >
						</colgroup>
						<thead>
							<tr> 
								<th>직위</th>
								<th>성명</th>
								<th>담임</th>
								<th>담당업무</th>
							</tr>
						</thead>
						<tbody class="job_tb" id="select_job${status.count }">
							<c:forEach var="shareList" items="${list}">
								<tr>
									<td scope="row" data-id="<c:out value="${shareList.jobShareSeq}"/>"><c:out value="${shareList.ofcps}" escapeXml="false" /></td>
									<td><c:out value="${shareList.nm}" escapeXml="false" /></td> 
									<td class="ac"><c:out value="${shareList.telno}" escapeXml="false" /></td>
									<td <c:if test="${ctx eq 'myungshin-h'}">class="ac"</c:if>
									<c:if test="${ctx ne 'myungshin-h'}">class="al"</c:if>
									><c:out value="${shareList.chrgJob}" escapeXml="false" /></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					</c:forEach>
				</div>   
				</c:if>
			</c:when>
			
			<c:when test="${jobTypeInfo.type eq 'C' }">
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }"> 
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers01">
					<p class="ep_img"><img src="/images/sch/co/jo/img_edu_pers01.gif" alt="이미지를 준비중입니다."></p>
					<dl class="ep_txt1">
						<dt class="bu_epT01">성명</dt>
						<dd class="bu_epC01"><c:out value="${shareList.nm}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT01">직위</dt>
						<dd class="bu_epC01"><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT01">담임</dt> -->
<%-- 						<dd class="bu_epC01"><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT01">과목(업무)</dt>
						<dd class="bu_epC01"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT01">학년/반</dt>
						<dd class="bu_epC01"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers01">
					<p class="ep_img"><img src="/images/sch/co/jo/img_edu_pers01.gif" alt="이미지를 준비중입니다."></p>
					<dl class="ep_txt1">
						<dt class="bu_epT01">성명</dt>
						<dd class="bu_epC01"><c:out value="${shareList.nm}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT01">직위</dt>
						<dd class="bu_epC01"><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT01">담임</dt>
						<dd class="bu_epC01"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT01">과목(업무)</dt>
						<dd class="bu_epC01"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT01">학년/반</dt> -->
<%-- 						<dd class="bu_epC01"><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:when>
			
			<c:when test="${jobTypeInfo.type eq 'D' }">
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers02">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT02">직위</dt>
						<dd><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT02">담임</dt> -->
<%-- 						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT02">과목(업무)</dt>
						<dd class="al"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT02">학년/반</dt>
						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers02">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT02">직위</dt>
						<dd><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT02">담임</dt>
						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT02">과목(업무)</dt>
						<dd class="al"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT02">학년/반</dt> -->
<%-- 						<dd><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:when>
			
			<c:when test="${jobTypeInfo.type eq 'E' }">
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers03">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT03">직위</dt>
						<dd class="bu_epC03"><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT03">담임</dt> -->
<%-- 						<dd class="bu_epC03"><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT03">과목(업무)</dt>
						<dd class="bu_epC03"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT03">학년/반</dt>
						<dd class="bu_epC03"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers03">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT03">직위</dt>
						<dd class="bu_epC03"><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT03">담임</dt>
						<dd class="bu_epC03"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT03">과목(업무)</dt>
						<dd class="bu_epC03"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT03">학년/반</dt> -->
<%-- 						<dd class="bu_epC03"><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:when>
			
			<c:when test="${jobTypeInfo.type eq 'F' }">
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers04">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT04">직위</dt>
						<dd class="bu_epC04"><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT04">담임</dt> -->
<%-- 						<dd class="bu_epC04"><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT04">과목(업무)</dt>
						<dd class="bu_epC04"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT04">학년/반</dt>
						<dd class="bu_epC04"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers04">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT04">직위</dt>
						<dd class="bu_epC04"><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT04">담임</dt>
						<dd class="bu_epC04"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT04">과목(업무)</dt>
						<dd class="bu_epC04"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT04">학년/반</dt> -->
<%-- 						<dd class="bu_epC04"><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:when>
			
			<c:when test="${jobTypeInfo.type eq 'G' }">
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers05">
					<p class="ep_task"><c:out value="${shareList.ofcps}" escapeXml="false" /></p>
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT05">담임</dt> -->
<%-- 						<dd class="bu_epC05"><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT05">과목(업무)</dt>
						<dd class="bu_epC05"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT05">학년/반</dt>
						<dd class="bu_epC05"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers05">
					<p class="ep_task"><c:out value="${shareList.ofcps}" escapeXml="false" /></p>
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT05">담임</dt>
						<dd class="bu_epC05"><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT05">과목(업무)</dt>
						<dd class="bu_epC05"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT05">학년/반</dt> -->
<%-- 						<dd class="bu_epC05"><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:when>
			
			<c:when test="${jobTypeInfo.type eq 'H' }">
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers06">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT06">직위</dt>
						<dd><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT06">담임</dt> -->
<%-- 						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT06">과목(업무)</dt>
						<dd class="al"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT06">학년/반</dt>
						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers06">
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT06">직위</dt>
						<dd><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT06">담임</dt>
						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT06">과목(업무)</dt>
						<dd class="al"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT06">학년/반</dt> -->
<%-- 						<dd><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:when>
			
			<c:otherwise>
				<!-- 전체보기 -->
				<c:if test="${jobTypeInfo.flag eq 'A' }">
				<div class="edu_pers_box">
				<c:forEach var="shareList" items="${jobShareList}">
					<div class="edu_pers07">
					<p class="ep_img"><img src="/images/sch/co/jo/img_edu_pers07.gif" alt="이미지를 준비중입니다."></p>
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT07">직위</dt>
						<dd><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT07">과목(업무)</dt>
						<dd class="al"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT07">담임</dt> -->
<%-- 						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					<dl class="ep_txt1">
						<dt class="bu_epT07">학년/반</dt>
						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					</div>
				</c:forEach>
				</div>
				</c:if>
				
				<!-- 부서별보기 -->
				<c:if test="${jobTypeInfo.flag eq 'B' }">
				<div class="edu_pers_box">
				<c:forEach var="list" items="${list }" varStatus="status">
					<h3 class="tit_02 mgt30 flagB">${list[0].deptNm}</h3>
					<c:forEach var="shareList" items="${list}">
					<div class="edu_pers07">
					<p class="ep_img"><img src="/images/sch/co/jo/img_edu_pers07.gif" alt="이미지를 준비중입니다."></p>
					<h4 class="ep_name"><c:out value="${shareList.nm}" escapeXml="false" /></h4>
					<dl class="ep_txt1">
						<dt class="bu_epT07">직위</dt>
						<dd><c:out value="${shareList.ofcps}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT07">담임</dt>
						<dd><c:out value="${shareList.telno}" escapeXml="false" /></dd>
					</dl>
					<dl class="ep_txt1">
						<dt class="bu_epT07">과목(업무)</dt>
						<dd class="al"><c:out value="${shareList.chrgJob}" escapeXml="false" /></dd>
					</dl>
<!-- 					<dl class="ep_txt1"> -->
<!-- 						<dt class="bu_epT07">학년/반</dt> -->
<%-- 						<dd><c:out value="${shareList.deptNm}" escapeXml="false" /></dd> --%>
<!-- 					</dl> -->
					</div>
					</c:forEach>
				</c:forEach>
				</div>
				</c:if>
			</c:otherwise>
			
		</c:choose>
		

									</div>
                                </div>
                                <!-- //페이지뷰 -->

<c:if test="${hasAuth eq 'Y' && ctx eq 'school'}">
	<form id="updateUserJobShareForm" name="updateUserJobShareForm" method="post">
		<input type="hidden" name="mi" value="${mi}"/>
		<div class="ar mgt20">
			<a href="javascript:" title="수정" class="btn btn_yellow updateJobPageBtn">수정</a>
		</div>
	</form>
	
	<script>
		$(document).on(	"click", ".updateJobPageBtn", function() {
			$("#updateUserJobShareForm").attr('action', '/<c:out value="${ctx }"/>/jo/jobshare/selectUserJobShareList.do').submit();
		});
	</script>
</c:if>