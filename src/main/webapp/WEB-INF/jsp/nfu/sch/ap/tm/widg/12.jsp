<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="detailNm" value="RSpopList${requestScope[listNm].sysWidgDetailSn }" />
<c:set var="dataList" value="${requestScope[detailNm] }" />
<script>
$( function() {
	var imgIdx = 1;
	var imgLength = 0;
	$(document).ready(function(){
		$(".widget6_pop_img").hide();
		$(".widget6_pop_img:eq(0)").show();
		imgLength = $(".widget6_pop_img").length;
	});
	function animate( to ) {
    	$( this ).stop( true, false ).animate( to );
  	}
  	function next( event ) {console.log(imgIdx);
	    event.preventDefault();
	    imgIdx++;
	    if(imgIdx > imgLength){
	    	imgIdx = 1;
	    }
	    $(".widget6_pop_img").fadeOut();
	    $(".widget6_pop_img:eq("+(imgIdx-1)+")").fadeIn();
	    $(".widget6_pop_co").text(imgIdx);
  	}
  	function previous( event ) {
  		event.preventDefault();
  		imgIdx--;
	    if(imgIdx < 1){
	    	imgIdx = imgLength;
	    }
	    $(".widget6_pop_img").fadeOut();
	    $(".widget6_pop_img:eq("+(imgIdx-1)+")").fadeIn();
	    $(".widget6_pop_co").text(imgIdx);
  	}
 	$( ".widget6_pop_prev" ).on( "click", previous );
  	$( ".widget6_pop_next" ).on( "click", next );

  	$( ".widget6_pop img" ).on( "click", function( event ) {
    	//$( ".widget6_pop img" ).index( this ) === 0 ? previous( event ) : next( event );
  	});
});
</script>
						<!-- 팝업존 -->
						<div class="widget12_pop widgDetail">
							<h2>${requestScope[listNm].sysWidgDetailNm }</h2>
							<div class="nss_pg"> <span><strong class="widget6_pop_co">1</strong>/${fn:length(dataList) }</span> <a href="javascript:" class="pre widget6_pop_prev" title="이전페이지">이전페이지</a><a href="javascript:" class="stop widget6_pop_stop" title="일시정지">일시정지</a><a href="javascript:" class="next widget6_pop_next" title="다음페이지">다음페이지</a> </div>
		                    <ul class="pop_img widget6_pop_ul" style="overflow:hidden;">
		                    	<c:forEach var="pop" items="${dataList }" varStatus="status">
		                    	<c:set var="classOn" value="" />
		                    	<c:if test="${status.index eq 0 }">
		                    		<c:set var="classOn" value=" on" />
		                    	</c:if>
		                    	<c:if test="${status.index > 0 }">
		                    		<c:set var="classOn" value="" />
		                    	</c:if>
		                    	<li class="widget6_pop_img ${classOn }"><a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>><img src="${pop.fileStreCours }" alt="${pop.title }"></a></li>
		                    	</c:forEach>
		                    </ul>
						</div>
						<!-- //팝업존 -->