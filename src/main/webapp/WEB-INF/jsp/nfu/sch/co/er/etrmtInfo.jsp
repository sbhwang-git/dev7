<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/co/er/page_view.css" media="all">
<link rel="stylesheet" type="text/css" href="/ad/ce/css/con_common.css">
<script src="/js/sch/fileUpload.js"></script>
<script>
$(function () {
	$("#reportInsert").click(function () {
		if($("#file").val()== ""){
			alert("파일을 선택해주세요.");
			return;
		}
		if(!confirm("제출하시겠습니까?")) return;
			
		 $("#reportInfoForm").ajaxSubmit({
				data     : $("#reportInfoForm").serialize(),
		        url      : "/${ctx}/er/etrmt/etrmtReportInsert.do",
		        dataType : "json",
		        async    : true,
		        success  : function(result){
		        		if ( result > 0) {
		        				alert("완료되었습니다.");
		        				$("#reportInfoForm").attr("action","/${ctx}/er/etrmt/etrmtMyListPage.do").submit();
		        		} else {
		        			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		        		}
		        },
		    	error    : function(data){   
		    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
				 }
	    }); 
	});
});
</script>	     


<form id="reportInfoForm" name="reportInfoForm" method="post" enctype="multipart/form-data">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
	<input type="hidden" id="nmprSn" name="nmprSn" value="<c:out value="${etrmtInfo.nmprSn }"/>"/>
	<c:if test="${getMap.infoTy eq 'Y' }">
		<h3 class="tit1">체험학습 보고서 제출</h3>
		<div class="table_st mgt20">
			<table class="data">
				<colgroup>
					<col style="width:28%">
					<col style="width:*">
				</colgroup>
				<tbody>
     	        	<tr>
	            		<th>보고서제출</th>
		              	<td><input type="file" name="file" id="file"></td>
	             	</tr>
            	</tbody>
            </table>
   		</div>
        <div class="mgt10 ar">
        <button type="button" class="btn btn_green" id="reportInsert" >제출</button>
        </div>
	</c:if>
	     
	<h3 class="tit1">체험학습 신청 정보</h3>
   		<div class="table_st mgt20">
    	<table class="data">
	        <caption>입력 테이블</caption>
	        <colgroup>
	            <col style="width:28%">
	            <col style="width:*">
	        </colgroup>
	        <tbody>
	            <tr>
	            	<th scope="row">학생성명</th>
	   				<td><c:out value="${etrmtInfo.stdntNm }"/></td>
	            </tr>
               	<tr>
            		<th scope="row">현장체험학습기간</th>
	                <td><c:out value="${etrmtInfo.etrmtBgnde }"/>  ~ <c:out value="${etrmtInfo.etrmtEndde }"/>
	               </td>
	            </tr>
	            <tr>
	                <th scope="row">학년/반</th>
	                <td>
	                  	<c:choose>
							<c:when test="${fn:contains(etrmtInfo.clsf, 'c')}">
								<c:choose>
									<c:when test="${fn:contains(etrmtInfo.clsf, '08')}">
										<c:set var="clsf"
											value="분교 ${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'c08',''),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '00')}">
										<c:set var="clsf"
											value="${fn:replace(etrmtInfo.clsf,'00','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '08')}">
										<c:set var="clsf"
											value="${fn:replace(etrmtInfo.clsf,'07','특수학급') }" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '201')}">
										<c:set var="clsf"
											value="${fn:replace(etrmtInfo.clsf,'201c','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '202')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'202c','초등학교'),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '203')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'203c','중학교'),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '204')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'204c','고등학교'),'c',','),'0','') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '205')}">
										<c:set var="clsf"
											value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'205c','전공과'),'c',','),'0','') }학년" />
									</c:when>
									<c:otherwise>
										<c:set var="clsf"
											value="${fn:replace(fn:replace(etrmtInfo.clsf,'c',','),'0','') }학년" />
									</c:otherwise>
								</c:choose>
							</c:when>
							<c:otherwise>
								<c:choose>
									<c:when test="${fn:contains(etrmtInfo.clsf, '00')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'00','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '08')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'08','특수학급') }" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '201')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'201','유치원') }" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '202')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'202','초등학교') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '203')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'203','중등부') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '204')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'204','고등학교') }학년" />
									</c:when>
									<c:when test="${fn:contains(etrmtInfo.clsf, '205')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'205','전공과') }학년" />
									</c:when>
									<c:otherwise>
									<c:set var="clsf"
										value="${fn:replace(fn:replace(etrmtInfo.clsf,'c',','),'0','') }학년" />
									</c:otherwise>
								</c:choose>
							</c:otherwise>
						</c:choose>
						<c:if test="${etrmtInfo.clsf ne null && etrmtInfo.clsf ne ''}">
							<c:out value="${clsf }"/>
						</c:if>
						<c:if test="${etrmtInfo.dept ne null && etrmtInfo.dept ne ''}">
							<c:choose>
								<c:when test="${fn:indexOf(etrmtInfo.dept ,'반') == -1}">
									<c:out value="${etrmtInfo.dept  }" />반
								</c:when>
								<c:otherwise>
									<c:out value="${etrmtInfo.dept  }" />
								</c:otherwise>
							</c:choose>
						</c:if>
	                </td>
	            </tr>
	            <tr>
	                <th scope="row">생년월일</th>
	                <td><c:out value="${etrmtInfo.brthdy}"/></td>
	            </tr>
	            <tr>
	                <th scope="row">보호자 성명</th>
	                <td><c:out value="${etrmtInfo.prtctorNm}"/></td>
	            </tr>
	            <tr>
	                <th scope="row">관계</th>                                    
	                <td><c:out value="${etrmtInfo.relate}"/></td>
	            </tr>
	            <tr>
	                <th scope="row">전화번호</th>                                    
	                <td><c:out value="${etrmtInfo.phone}"/></td>
	            </tr>
	            <tr>
	                <th scope="row">체험 목적 및 <br/>날짜별 학생 지도 계획</th>                                    
	                <td><c:out value="${etrmtInfo.etrmtCn}"/></td>
	            </tr>
	            <tr>
	                <th scope="row">체험장소</th>                                    
	                <td><c:out value="${etrmtInfo.etrmtPlace}"/></td>
	            </tr>
	             <tr>
	                <th scope="row">보고서</th>                                    
	                <td>
	                	<c:if test="${etrmtInfo.reportFileId ne null }">
	                		<a  href="/<c:out value="${ctx}"/>/er/etrmt/downloadReportFile.do?fileKey=<c:out value="${etrmtInfo.reportFileId }"/>"><c:out value="${etrmtInfo.fileNm }"/></a>
	                	</c:if>
	                </td>
	            </tr>
	        </tbody>
	    </table>
	</div>
    <div class="ar mgt30">
   	     <a class="btn btn_dark" href="/<c:out value="${ctx}"/>/er/etrmt/selectErView.do" >목록</a>
    </div>
</form>