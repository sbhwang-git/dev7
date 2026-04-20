<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
 <script type="text/javascript" src="/js/sch/common.js"></script>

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

<div class="notice002">
				<c:forEach var="bbs" items="${listData }" varStatus="status">
                	<c:set var="nttNm" value="RSnttList${bbs.sysWidgDetailSn}" />
                	<c:set var="nttList" value="${requestScope[nttNm] }" />
                	<c:set var="classOn" value="" />
                	<c:set var="classCurrent" value="" />
                   	<c:if test="${status.index eq 0 }">
                   		<c:set var="classOn" value=" on" />
                   		<c:set var="classCurrent" value="current" />
                   	</c:if>
                   	<c:if test="${status.index > 0 }">
                   		<c:set var="classOn" value="" />
                   		<c:set var="classCurrent" value="" />
                   	</c:if>
                	<h2 class="tit_${status.count }"><a href="javascript:" onkeyup="javascript:focusChange(event, 'tit_${status.count }','notice002' );" title="${bbs.sysWidgDetailNm }" class="${classCurrent}">${bbs.sysWidgDetailNm }</a></h2>
                    <div class="list_box${classOn }">
                    	<ul class="ul_list">
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                    	<c:if test="${status1.count lt 6 }">
                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
                    	</c:if>
	                    </c:forEach>	
						</ul>
						<c:choose>
						<c:when test="${bbs.sysWidgBbsTy eq 'COLCT'}">
                        <a href="/${ctx }/co/col/selectColctList.do?mi=${bbs.menuId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a>			
						</c:when>
						<c:otherwise>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a> 
						</c:otherwise>
						</c:choose>
                    </div>
                </c:forEach>
			</div>
			
<script>
$( function() {
	$(".notice002 h2").on("click",function(){
		$(".notice002 h2 a").removeClass("current");
		$(".notice002 .list_box").removeClass("on");
		$(this).children("a").addClass("current");
		$(this).next(".list_box").addClass("on");
	});
});


/*function focusChange(event, name, menu){

	   var code = event.keyCode;
	  
	   if(code == 9 && menu == 0){
	      $(".notice002 h2 a").removeClass('current');
	      $(".notice002 ."+name+" a").addClass("current");
	      
	      $(".notice002 .list_box").removeClass('on');
	      $(".notice002 ."+name).next(".list_box").addClass('on');
	   }
	   
	   if(code == 9 && menu == 1){
	      $(".quickService .qs1Box ."+name+"").next().slideDown(300);
	      $('.quickService .qs1Box ul').next().css('display','block');
	   }
	   
	   
	   /*if(code == 9 && menu == 2){
	      
	      $("#tit_Notice").removeClass('current');
	      $("#tit_Announcement").removeClass('current');
	      $("#tit_Hire").removeClass('current');
	      $("#tit_WorkBoard").removeClass('current');

	      $("#tit_"+name).addClass('current');
	      
	      $(".list_box").removeClass('on');
	      
	      $("#boardMini_"+name+".list_box").addClass('on');
	      
	   }else if(code == 9 && menu == 3){
	      $(".quickService2 .qsBox .tab"+name+"").next().slideDown(300);
	   }else if(code == 9 && menu == 4){
	      $(".footBtnWrap .footBtn #"+name+"").next().slideDown(300);
	   }else if(code == 9 && menu == 5){
	      $(".footBtnWrap .footBtn #"+name+"").next().slideDown(300);
	   }
	}*/
</script>