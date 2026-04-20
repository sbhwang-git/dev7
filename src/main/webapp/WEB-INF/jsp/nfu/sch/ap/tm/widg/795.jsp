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
	
	<!-- 단건 게시판 게시물 -->
<c:set var="detailNm" value="RSwidgDetailInfo${infoData.sysWidgDetailSn}" />
<c:set var="dataNm" value="RSdietList${infoData.sysWidgDetailSn}" />
<c:set var="dataList" value="${requestScope[dataNm] }" />

<form method="post"  name="dietWidgForm" class="dietWidgForm" >
<input type="hidden" name ="mi"  value="<c:out value="${infoData.menuId}"/>">
<input type="hidden" name ="dietSeq" id ="dietSeq" value ="${dataList[0].dietSeq}" />
</form>

	<!-- 오늘의 식단 -->
  	<div class="meal_menu054">
			<h2>${infoData.sysWidgDetailNm } </h2>
			
			<div class="dietDiv">
				<c:forEach var="diet" items="${dataList}" varStatus="status">
					<c:set var="menuId" value="${diet.menuId}"/>
					<c:choose>
						<c:when test="${diet.dietOrdr eq 1}">
							<h3 class="tit_${status.count}"><a href="javascript:" class="current">중식</a></h3>
			                <div class="meal_box on">
				                <p class="meal_info">${diet.dietTy }</p>
				                <p class="meal_list">
				                ${diet.dietCn }
				                <c:if test="${dataList[0].dietSeq eq null}">
									<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="더보기">더보기</a>
 								</c:if>
 								<c:if test="${dataList[0].dietSeq ne null}">
 									<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more" title="더보기">더보기</a>
 								</c:if>
				                </p>
			                </div>
						</c:when>
						<c:when test="${diet.dietOrdr eq 2}">
							<h3 class="tit_${status.count}"><a href="javascript:" >석식</a></h3>
			                <div class="meal_box">
				                <p class="meal_info">${diet.dietTy }</p>
				                <p class="meal_list">
				                ${diet.dietCn }
				               <c:if test="${dataList[0].dietSeq eq null}">
									<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="더보기">더보기</a>
 								</c:if>
 								<c:if test="${dataList[0].dietSeq ne null}">
 									<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more" title="더보기">더보기</a>
 								</c:if>
				                
				                </p>
			                </div>
						
						</c:when>
					</c:choose>
	            </c:forEach>
              <span class="imgBg"><img src="/images/sch/template/00178/main/054_img_lunch.png" alt="식단이미지"></span>
			</div>
			 <c:if test="${dataList[0].dietSeq eq null}">
									<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="더보기">더보기</a>
 								</c:if>
 								<c:if test="${dataList[0].dietSeq ne null}">
 									<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more" title="더보기">더보기</a>
 								</c:if>
				                
 	</div>  
	<!-- // 오늘의 식단 --> 
	
	
<script>
$( function() {
	$(".dietDiv h3").on("click",function(){
		$(".dietDiv h3 a").removeClass("current");
		$(".dietDiv .meal_box").removeClass("on");
		$(this).children("a").addClass("current");
		$(this).next(".meal_box").addClass("on");
		
		var current = $(".dietDiv .current").text();
		if (current == "중식"){
			$('#dietSeq').val(${dataList[0].dietSeq});
		}else{
			$('#dietSeq').val(${dataList[1].dietSeq});
		}
	});
});


</script>
