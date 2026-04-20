<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<c:choose>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000010'}">
<c:set var="categoryCode" value="G1"/>
<c:set var="regionSearch" value="창원"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000007'}">
<c:set var="categoryCode" value="G2"/>
<c:set var="regionSearch" value="진주"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000003'}">
<c:set var="categoryCode" value="G3"/>
<c:set var="regionSearch" value="통영"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000009'}">
<c:set var="categoryCode" value="G4"/>
<c:set var="regionSearch" value="사천"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000015'}">
<c:set var="categoryCode" value="G5"/>
<c:set var="regionSearch" value="김해"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000011'}">
<c:set var="categoryCode" value="G6"/>
<c:set var="regionSearch" value="밀양"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000006'}">
<c:set var="categoryCode" value="G7"/>
<c:set var="regionSearch" value="거제"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000021'}">
<c:set var="categoryCode" value="G8"/>
<c:set var="regionSearch" value="양산"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000017'}">
<c:set var="categoryCode" value="G9"/>
<c:set var="regionSearch" value="의령"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000008'}">
<c:set var="categoryCode" value="H1"/>
<c:set var="regionSearch" value="함안"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000002'}">
<c:set var="categoryCode" value="H2"/>
<c:set var="regionSearch" value="창녕"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000014'}">
<c:set var="categoryCode" value="H3"/>
<c:set var="regionSearch" value="고성"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000020'}">
<c:set var="categoryCode" value="H4"/>
<c:set var="regionSearch" value="남해"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000004'}">
<c:set var="categoryCode" value="H5"/>
<c:set var="regionSearch" value="하동"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000019'}">
<c:set var="categoryCode" value="H6"/>
<c:set var="regionSearch" value="산청"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000005'}">
<c:set var="categoryCode" value="H7"/>
<c:set var="regionSearch" value="함양"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000013'}">
<c:set var="categoryCode" value="H8"/>
<c:set var="regionSearch" value="거창"/>
</c:when>
<c:when test="${selectInsttCode.upperInsttCode eq 'GNS10000012'}">
<c:set var="categoryCode" value="H9"/>
<c:set var="regionSearch" value="합천"/>
</c:when>


</c:choose>
<link rel="stylesheet" type="text/css" href="/ad/sch/ce/css/con_common.css" />
<link href="/ad/sch/ce/css/page_view.css" rel="stylesheet">
<link href="/css/sch/co/na/ntt.css" rel="stylesheet">
<div>
	
	<div id="all-scroll">
		<div class="page">
			<div class="box_st1 ac">
				<br /> <br />도교육청에서 제공하는 구인·구직포털로 이동합니다.<br/>아래 사이트 바로가기를 클릭해주세요<br /> <br /> <a
					style="color: red;"
					href="https://www.cne.go.kr/works/user/recruitment/BD_recruitmentList.do?chckSrch=<c:out value='${regionSearch}'/>&regionSearch=<c:out value='${regionSearch}'/>" target="_blank" title="새창열기">☞
					사이트 바로가기</a><br /> <br />
			</div>
		</div>
	</div>
</div>
<%--


  
    <div >
    <ul class="tab_st tab_li2">
        
        <li style="width:30%; background-color:#264988;">	<a href="javascript:" title="등록" class="blue" id="btnInt" style=" color:#fff; background: url(/ad/ce/images/sch/sub/btn_link_w.png) no-repeat right center !important;">도교육청 채용공고 등록
</a></li>
    </ul>
     <div class="btn_st ar nttInsDiv">
  
  </div>
  <iframe id="rcrit_iframe" width="100%" style="min-height: 830px;"src="" title="채용모집"></iframe>
 
  </div>
  <script>
  $(function () {
	  
	  var date = new Date();
	  var year = date.getFullYear();
	  var month = date.getMonth()+1;
	  var day = date.getDate();
	  if((day+"").length<2){
	      day="0"+day;
	  }
	  if((month+"").length<2){
	      month="0"+month;
	  }
	  var sDate = ""+year+"-"+month+"-"+day;
	  if((month+"")=="01"){
	      month = 12;
	  }else{
	      month=month-1;
	  }
	  if((month+"").length<2){
	      month="0"+month;
	  }
	  if(date.getMonth()+1 =="01"){
		  year= date.getFullYear()-1;
	  }
	  var eDate = ""+year+"-"+month+"-"+day;
	  var categoryCode = "${categoryCode}";
	  $('#rcrit_iframe').attr('src','https://www.cne.go.kr/board/list.cne?boardId=BBS_0000448&menuCd=DOM_000000169000000000&startPage=1&categoryCode3='+categoryCode+'&searchStartDt='+eDate+'&searchEndDt='+sDate);

	  
	  $("#btnInt").click(function () {
			
			if(confirm("채용정보 등록을 위하여 경상남도교육청 홈페이지로 이동합니다. 기관(학교) 관리자 아이디로 로그인 후 글쓰기 가능합니다.") == true){
				window.open('http://www.cne.go.kr/board/list.cne?boardId=BBS_0000448&menuCd=DOM_000000105013001000&contentsSid=2196&cpath=', '_blank'); 
				
			}else{
				return;
			}
			
		});
});
  
  </script>
  --%>
  