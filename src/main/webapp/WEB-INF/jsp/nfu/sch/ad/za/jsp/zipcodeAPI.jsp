<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%
	request.setAttribute("zipCode",(String)request.getParameter("zipCode"));
	request.setAttribute("addr",(String)request.getParameter("addr"));
	request.setAttribute("type",AddonUtil.nvlEmpty((String)request.getParameter("type"),"0"));
	request.setAttribute("returnFocus",(String)request.getParameter("returnFocus"));
%>
<!doctype html>
<html lang="ko">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
<script type="text/JavaScript" src="/ad/sch/za/js/jquery-latest.js"></script>
<script type="text/JavaScript" src="/ad/sch/za/js/jquery-2.0.0.min.js"></script>
<link type="text/css" href="/ad/sch/za/css/common.css" rel="stylesheet" media="screen"/>
<script type="text/javascript">
//<![CDATA[
document.oncontextmenu = function anonymous() { alert('마우스 오른쪽 버튼은 사용하실 수 없습니다'); return } ;
<%-- 팝업사이즈조정 --%>
var windowRate = (((window.innerHeight/454)-1)*-1)+1;
popupResizeTo(616,334*windowRate);
//popupResizeTo(window.innerWidth+10,window.innerHeight-150);

//var vWinPopWidth = innerWidth+10; /* 팝업 width size */
//var vWinPopHeight = innerHeight-150; /* 팝업 height size */
//var vWinPopTop = Math.floor((screen.height/2)-(vWinPopHeight/2)); /*left 중앙설정 */
//var vWinPopLeft = Math.floor((screen.width/2)-(vWinPopWidth/2)); /*top 중앙설정 */
//window.moveTo(vWinPopLeft, vWinPopTop);

function popupResizeTo(width,height){
	window.resizeTo(width,height);
}
function getAddr(){
	$.ajax({
		 url :"http://www.juso.go.kr/addrlink/addrLinkApiJsonp.do"  //인터넷망
		,type:"post"
		,data:$("#form").serialize()
		,dataType:"jsonp"
		,crossDomain:true
		,success:function(xmlStr){
			if(navigator.appName.indexOf("Microsoft") > -1){
				var xmlData = new ActiveXObject("Microsoft.XMLDOM");
				xmlData.loadXML(xmlStr.returnXml)
			}else{
				var xmlData = xmlStr.returnXml;
			}
			
			var errCode = $(xmlData).find("errorCode").text();
			var errDesc = $(xmlData).find("errorMessage").text();
			
			if(errCode != "0"){
				alert(errCode+"="+errDesc);
				$("#currentPage").val(1);
				$("#totalCurrentPage").val(1);
				<%-- 검색결과 초기화 --%>
				makeEmptyList();	
				<%-- 팝업사이즈조정 --%>
				popupResizeTo(614,334*windowRate);
			}else{
				
				<%-- 총페이지보다 현재 선택된 페이지가 초과된 경우 현재페이지 선택값을 1로 초기화하고 재검색을 시도한다. --%>
				if(Number($(xmlData).find("totalCount").text())/Number($(xmlData).find("countPerPage").text()) < Number($("#currentPage").val()) && Number($("#currentPage").val()) > 1){
					$("#currentPage").val(1);
					getAddr();
				}else{
					$("#currentPage").val($(xmlData).find("currentPage").text());
				}
				
				$("#totalCount").val($(xmlData).find("totalCount").text());
				$("#totalCurrentPage").val(Number($(xmlData).find("totalCount").text())/Number($(xmlData).find("countPerPage").text()));

				if(Number($("#totalCurrentPage").val()) > 0){
					$("#totalCurrentPage").val(Math.ceil($("#totalCurrentPage").val()));
				}else{
					$("#totalCurrentPage").val(1);
				}
				if(xmlStr != null){
					makeList(xmlData);
				}
				
				<%-- 팝업사이즈조정 --%>
				realSize = 0;
				realCount = 0;
				if(Number($("#totalCount").val())>0){
					realCount = Number($("#totalCount").val());
				}
				if(realCount > 10){
					realCount = 10;
				}
				if(realCount > 0){
					minusCount = (10 - realCount)*1.25;
					addRealCount = (realCount*realCount)+realCount-minusCount;
					realSize = (realCount * 35)+addRealCount;
				}
				popupResizeTo(614,(334*windowRate)+realSize);
			}
		}
	    ,error: function(xhr,status, error){
	    	alert("에러발생");
	    }
	});
}

<%--
function getAddrLoc(){
	$.ajax({
		 url :"/sample/getAddrApi.do"
		,type:"post"
		,data:$("#form").serialize()
		,dataType:"xml"
		,success:function(xmlStr){
			$("#list").html("");
			var errCode = $(xmlStr).find("errorCode").text();
			var errDesc = $(xmlStr).find("errorMessage").text();
			if(errCode != "0"){
				alert(errCode+"="+errDesc);
			}else{
				if(xmlStr != null){
					makeList(xmlStr);
				}
			}
		}
	    ,error: function(xhr,status, error){
	    	alert("에러발생");
	    }
	});
}
--%>


function makeEmptyList(){
	var htmlStr = "";
	    
	htmlStr += "<table class=\"table_01\">";
		htmlStr += "<caption>주소검색정보[도로명주소, 지번, 우편번호]를 제공</caption>";
		htmlStr += "<colgroup>";
		htmlStr += "	<col style=\"width:42%\">";
		htmlStr += "	<col style=\"width:42%\">";
		htmlStr += "	<col style=\"width:16%\">";
		htmlStr += "</colgroup>";
		htmlStr += "<tbody>";
		htmlStr += "<tr>";
		<%--htmlStr += "<th scope=\"col\">전체 도로명주소</th>";--%>
		htmlStr += "<th scope=\"col\">도로명주소</th>";
		<%--htmlStr += "<th scope=\"col\">도로명주소 상세</th>";--%>
		htmlStr += "<th scope=\"col\">지번</th>";
		<%--htmlStr += "<th scope=\"col\">도로명주소(영문)</th>";--%>
		htmlStr += "<th scope=\"col\">우편번호</th>";
		<%--htmlStr += "<th scope=\"col\">행정구역코드</th>";--%>
		<%--htmlStr += "<th scope=\"col\">도로명코드</th>";--%>
		<%--htmlStr += "<th scope=\"col\">건물관리번호</th>";--%>
		htmlStr += "</tr>";
		htmlStr += "<tr>";
		htmlStr += "<td colspan=\"3\">검색결과가 존재하지 않습니다.</td>";
		htmlStr += "</tr>";
		htmlStr += "</tbody>";
	htmlStr += "</table>";
	$("#list").html(htmlStr);
}

function makeList(xmlStr){
	var htmlStr = "";
		
	htmlStr += "<table class=\"table_01\">";
		htmlStr += "<caption>주소검색정보[도로명주소, 지번, 우편번호]를 제공</caption>";
		htmlStr += "<colgroup>";
		htmlStr += "	<col style=\"width:42%\">";
		htmlStr += "	<col style=\"width:42%\">";
		htmlStr += "	<col style=\"width:16%\">";
		htmlStr += "</colgroup>";
		htmlStr += "<tbody>";
		htmlStr += "<tr>";
		<%--htmlStr += "<th scope=\"col\">전체 도로명주소</th>";--%>
		htmlStr += "<th scope=\"col\">도로명주소</th>";
		<%--htmlStr += "<th scope=\"col\">도로명주소 상세</th>";--%>
		htmlStr += "<th scope=\"col\">지번</th>";
		<%--htmlStr += "<th scope=\"col\">도로명주소(영문)</th>";--%>
		htmlStr += "<th scope=\"col\">우편번호</th>";
		<%--htmlStr += "<th scope=\"col\">행정구역코드</th>";--%>
		<%--htmlStr += "<th scope=\"col\">도로명코드</th>";--%>
		<%--htmlStr += "<th scope=\"col\">건물관리번호</th>";--%>
		htmlStr += "</tr>";
	var jusoCount = false;
	$(xmlStr).find("juso").each(function(){
		htmlStr += "<tr>";
		<%--htmlStr += "<td>"+$(this).find('roadAddr').text()      +"</td>";--%>
		htmlStr += "<td><a href=\"javascript:string_send('"+$(this).find('zipNo').text()+"', '"+$(this).find('roadAddrPart1').text()+"')\">"+$(this).find('roadAddrPart1').text()      +"</a></td>";
		<%--htmlStr += "<td>"+$(this).find('roadAddrPart2').text()      +"</td>";--%>
		htmlStr += "<td><a href=\"javascript:string_send('"+$(this).find('zipNo').text()+"', '"+$(this).find('roadAddrPart1').text()+"')\">"+$(this).find('jibunAddr').text()     +"</a></td>";
		<%--htmlStr += "<td>"+$(this).find('engAddr').text()     +"</td>";--%>
		htmlStr += "<td><a href=\"javascript:string_send('"+$(this).find('zipNo').text()+"', '"+$(this).find('roadAddrPart1').text()+"')\">"+$(this).find('zipNo').text()      +"</a></td>";
		<%--htmlStr += "<td>"+$(this).find('admCd').text()      +"</td>";--%>
		<%--htmlStr += "<td>"+$(this).find('rnMgtSn').text()      +"</td>";--%>
		<%--htmlStr += "<td>"+$(this).find('bdMgtSn').text()      +"</td>";--%>
		htmlStr += "</tr>";
		jusoCount = true;
	});
	if(!jusoCount){
		htmlStr += "<tr>";
		htmlStr += "<td colspan=\"3\">검색결과가 존재하지 않습니다.</td>";
		htmlStr += "</tr>";
	}
	htmlStr += "</tbody>";
	htmlStr += "</table>";
	$("#list").html(htmlStr);
}

function enterSearch() {
	var evt_code = (window.netscape) ? ev.which : event.keyCode;
	if (evt_code == 13) {    
		event.keyCode = 0;  
		getAddr(); //jsonp사용시 enter검색 
		<%--//getAddrLoc(); // controller사용시 enter검색--%>
	} 
}

function moveSearch(value){
	if(value == 'prev'){
		if($('#currentPage').val() < 2){
			if($('#totalCount').val() < 10){
				alert("검색결과값이 10건 미만입니다.");
			}else{
				alert("첫번째페이지입니다.");
			}
		}else{
			$('#currentPage').val(Number($('#currentPage').val())-1);
			getAddr();
		}
	}else{
		if(($('#totalCount').val() / $('#countPerPage').val()) > $('#currentPage').val()){
			$('#currentPage').val(Number($('#currentPage').val())+1);
			getAddr();
		}else{
			if($('#totalCount').val() < 10){
				alert("검색결과값이 10건 미만입니다.");
			}else{
				alert("마지막페이지입니다.");
			}
		}
	}
}
function string_send(postnum, address){	
	if('${type}' == '1'){
		opener.document.all["${zipCode}"].value=postnum;
		opener.document.all["${addr}"].value+=" "+address;
	}else{
		opener.document.all["${zipCode}"].value=postnum;
		opener.document.all["${addr}"].value=address;
	}
	if('${returnFocus}' != ''){
		opener.document.all["${returnFocus}"].focus();
	}
	self.close();
}

function clearValue(){
	$('#keyword').val('');
}
function settingValue(){
	if($('#keyword').val() == ''){
		$('#keyword').val('예)판교역로 235, 한남동 714');
	}
}

$(function(){
	$("#keyword").focus();
});
//]]>
</script>
<title>우편번호검색</title>
</head>
<body style="width:600px;">
<div id="title_area">
<!-- 	<h1><img src="/ad/za/images/sch/tit.png" alt="주소찾기"/></h1> -->
	<h1 class="titleName">주소찾기</h1>
    <p class="close"><a href="javascript:self.close();" title="닫기"><img src="/ad/sch/za/images/close_icon.png" alt="닫기"/></a></p>
</div>
<form name="form" id="form" method="post">
 	<%-- 검색결과는 최대 1000건 --%>
	<input type="hidden" name="countPerPage" id="countPerPage" value="10"/> 
	<c:import url="/ad/sch/za/key/realkey.jsp" /> 
	<input type="hidden" name="totalCount" id="totalCount" value="0" />
	<div id="select_area">
	    <div class="search">
		<input type="text" name="keyword" id="keyword" value="예)판교역로 235, 한남동 714" title="주소입력" onBlur="settingValue();" onfocus="clearValue();" onkeydown="enterSearch();"/>
		<a href="javascript:void(0);" onClick="getAddr();" title="주소찾기"><img src="/ad/sch/za/images/search_icon.png" alt="검색"/></a>
		<%-- <input type="button" onClick="getAddrLoc();" value="주소가져오기_ipChk"/> --%>
		</div>
	</div>
	<div id="list">
		<table class="table_01">
		<caption>주소검색정보[도로명주소, 지번, 우편번호]를 제공</caption>
		<colgroup>
	    	<col style="width:42%"/>
	    	<col style="width:42%"/>
	    	<col style="width:16%"/>
	    </colgroup>
	    <tbody>
			<tr>
			<%--<th scope="col">전체 도로명주소</th>--%>
			<th scope="col">도로명주소</th>
			<%--<th scope="col">도로명주소 상세</th>--%>
			<th scope="col">지번</th>
			<%--<th scope="col">도로명주소(영문)</th>--%>
			<th scope="col">우편번호</th>
			<%--<th scope="col">행정구역코드</th> --%>
			<%--<th scope="col">도로명코드</th> --%>
			<%--<th scope="col">건물관리번호</th> --%>
			</tr>
		<tr>
			<td colspan="3">검색결과가 존재하지 않습니다.</td>
		</tr>
		</tbody>
		</table>
	</div>
	<div class="pasing">
		<a href="javascript:void(0);" onClick="moveSearch('prev');" class="mLeft" title="이전"><img src="/ad/sch/za/images/btn_pasing_first.gif" alt="이전"/></a>&nbsp;
		<input type="text" name="currentPage" id="currentPage" value="1" title="이전" readonly style="text-align:right;"/>
		/<input type="text" name="totalCurrentPage" id="totalCurrentPage" value="1" title="다음" readonly style="text-align:left;">&nbsp;
		<a href="javascript:void(0);" onClick="moveSearch('next');" class="mRight" title="다음"><img src="/ad/sch/za/images/btn_pasing_last.gif" alt="다음"/></a>
	</div>
</form>
</body>
</html>