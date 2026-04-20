<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="listData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />
<c:set var="sysInfo1" value="${ssId }_SSsysInfo_${ctx }" />	
<c:set var="sysInfo" value="${sessionScope[sysInfo1]}" />
<!-- <style>
.M_link060_1 .list_box{top: 0px;}
</style> -->

<div class="M_link060_1">
<c:choose>
<%-- 	<c:when test="${listData[0].sysWidgTy eq 'HTML' || empty listData}"> --%>
	<c:when test="${listData[0].sysWidgTy eq 'HTML'}">
		<h2>학급홈페이지</h2>
						<h3 class="tit_1"><a href="javascript:moveInfo(1,'01');">1학년</a></h3>
						  <div class="list_box on">
                            <ul class="gradeList1">
							</ul>
                        </div>
                        
						<h3 class="tit_2"><a href="javascript:moveInfo(2,'02');">2학년</a></h3>
						 <div class="list_box on">
                            <ul class="gradeList2">
							</ul>
                        </div>
                        <h3 class="tit_3"><a href="javascript:moveInfo(3,'03');">3학년</a></h3>
                        <div class="list_box on">
                            <ul class="gradeList3">
							</ul>
                        </div>
	</c:when>
	<c:otherwise>
	<h2>${infoData.sysWidgDetailNm }</h2>
	<div class="list_box on">
		<p><a href="${infoData.sysWidgDetailUrl }" target="${infoData.sysWidgDetailTrgt }">${infoData.textData1 }</a></p>
		<ul>
			<li>
			<c:choose>
				<c:when test="${not empty infoData.sysWidgDetailFlpth }">
					<li><img src="${infoData.sysWidgDetailFlpth }" alt="${infoData.sysWidgDetailAlt }"></li>
				</c:when>
				<c:otherwise>
					<li><img src="/images/sch/template/00202/main/img01.png" alt="바로가기"></li>
				</c:otherwise>
			</c:choose>
		</ul>
	</div>
	
	</c:otherwise>
</c:choose>

</div>	
<c:if test="${infoData.sysWidgTy eq 'HTML' }">
	<script type="text/javascript">
	$(function(){
		moveInfo(1,'01');
	})
	
	function moveInfo(inStatus,inSrchGradeCode){
			$(".M_link060_1 .list_box li").remove(); //초기화
						
			var srchGradeCode = inSrchGradeCode;
			var status = inStatus;
			var html="";
			var optionPtrn = "<li><a href='${domainName}/${ctx}/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=%I&srchClasYear=%Y' target='_blank' title='%T(새창)'>%T</a></li>";
			
			$(".M_link060_1 h3").removeClass("current");
			$(".M_link060_1 .list_box").removeClass("on");
			$(".M_link060_1 .tit_"+status).addClass("current");
			$(".M_link060_1 .tit_"+status).next(".list_box").addClass("on");	
			
			<%--
			var srchGrade = $(this).text();
			if(srchGrade=="1학년"){
				srchGradeCode='01';
				status=1;
			}else if(srchGrade=="2학년"){
				srchGradeCode='02';
				status=2;
			}if(srchGrade=="3학년"){
				srchGradeCode='03';
				status=3;
			}
			--%>
			$.ajax({
				type : "POST",
				url : "/<c:out value="${ctx}"/>/cv/clashmpg/selectAutoClassViewList.do",  
				data : {
					srchGradeCode:srchGradeCode
				},
				success : function(result){
					for(var i=0;i<result.length;i++){
						var clasDivNm = "";
						var clasHmpgNm = result[i].clasHmpgNm;
						var clasHmpgId = result[i].clasHmpgId;
						var clasYear = result[i].clasYear;
						if(clasHmpgNm.length>0){
							if(clasHmpgNm.substring(clasHmpgNm.length-1,clasHmpgNm.length) != "반"){
								clasDivNm = "반";
							}
						}
						html += optionPtrn.replace('%T',clasHmpgNm+clasDivNm).replace('%T',clasHmpgNm+clasDivNm).replace('%I',clasHmpgId).replace('%Y',clasYear);
					}
					$(".gradeList"+status).html(html);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		}
	
	</script>
</c:if>

	
