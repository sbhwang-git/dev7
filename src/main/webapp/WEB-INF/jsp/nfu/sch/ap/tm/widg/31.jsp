<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="dataList" value="${requestScope[listNm] }" />

		    <div class="mVisual">
		    <c:choose>
		    	<c:when test="${fn:length(dataList) > 1 }">
		    <c:forEach var="data" items="${dataList }" varStatus="status">
                <div class="rollU img" style="<c:choose><c:when test="${status.index eq 0 }">left:0;</c:when><c:otherwise>left:100%;</c:otherwise></c:choose> background:url(${data.sysWidgDetailFlpth }) no-repeat center center; ">
                    <div class="obj">
                        <p class="txt1">${data.textData1 }</p>
                        <p class="txt2">${data.textData2 }</p>
                    </div>
                </div>
            </c:forEach>
                <div class="btn_num_area"> 
                <c:forEach var="data" items="${dataList }" varStatus="status">
                <a href="javascript:" class="btn_num"><img src="/images/sch/web/SCNU/main/btn_M_visual_<c:choose><c:when test="${status.index eq 0 }">on</c:when><c:otherwise>off</c:otherwise></c:choose>.png" alt="첫번째 비주얼"></a>
                </c:forEach> 
                <a href="javascript:" class="play"><img src="/images/sch/web/SCNU/main/btn_M_visual_stop.png" alt="stop"></a>
                </div>
                <div class="slidesjs-container"> <a title="Previous" class="slidesjs-previous slidesjs-navigation" href="#">Previous</a><a title="Next" class="slidesjs-next slidesjs-navigation" href="#">Next</a></div>	
		    	</c:when>
		    	<c:otherwise>
		    <c:forEach var="data" items="${dataList }" varStatus="status">
                <div class="rollU img" style="left:0; background:url(${data.sysWidgDetailFlpth }) no-repeat center center; ">
                    <div class="obj">
                        <p class="txt1">${data.textData1 }</p>
                        <p class="txt2">${data.textData2 }</p>
                    </div>
                </div>
                <script>
                	//$(".data${data.sysWidgDetailSn}").css("background-url", "${data.sysWidgDetailFlpth }");
                </script>
            </c:forEach>	
		    	</c:otherwise>
		    </c:choose>
            </div>
