<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page	import="egovframework.nfu.utlsch.CommonUtil"%>

	<script type="text/javascript">
	
	$(document).ready(function() {
		//test();
		//스토리지에 데이터 추가
		localStorage.setItem('myName', '김병준11');
		//localStorage['myName'] = 'silver';
		//localStorage.myName = 'silver';
		//key값을 파라미터로 넘겨 value값 받아오기
		localStorage.getItem('myName');
		
		
		
		
	});
	
	function fnClassMark(val){
	 	alert("${ctx}"+val);
	 	localStorage.setItem("${ctx}"+val, "Y");
	 	alert(localStorage.getItem("${ctx}"+val));
	}
	
	function fnClassMarkSetting(val){
	 	alert("${ctx}"+val);
	 	localStorage.setItem("${ctx}"+val, "Y");
	 	alert(localStorage.getItem("${ctx}"+val));
	}
	
	
	function test(){
		alert(storageAvailable('localStorage'));
		// 브라우저에서 사용가능 검사
		if(storageAvailable('localStorage')) {
		   // 사용 가능
		   alert("로컬스토리지를 사용할 수 있습니다.");
		}
		else {
		   // 사용 불가
		   alert("로컬스토리지를 사용할 수 없습니다.");
		}
	}
	

	

	
	function storageAvailable(type) {
	    try {
	        var storage = window[type],
	            x = '__storage_test__';
	        storage.setItem(x, x);
	        storage.removeItem(x);
	        return true;
	    }
	    catch(e) {
	        return e instanceof DOMException && (
	            // everything except Firefox
	            e.code === 22 ||
	            // Firefox
	            e.code === 1014 ||
	            // test name field too, because code might not be present
	            // everything except Firefox
	            e.name === 'QuotaExceededError' ||
	            // Firefox
	            e.name === 'NS_ERROR_DOM_QUOTA_REACHED') &&
	            // acknowledge QuotaExceededError only if there's something already stored
	            storage.length !== 0;
	    }
	}
	</script>

<div id="usim-menu" class="picii">
	<div class="header">
		<h1>메뉴 목록</h1>
	</div>
	<div>
		<uL id="classMark">
			<li><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581" title="지원센터란?">지원센터란?</a><a href="javascript:fnClassMark('1831')">즐겨찾기</a><span id="<c:out value='${ctx}'/>1831_on" class="common_display_none">on</span><span id="<c:out value='${ctx}'/>1831_off">off</span></li>
			<li><a href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946" title="디자인시안-유치원">디자인시안-유치원</a><a href="javascript:fnClassMark('1871')" title="즐겨찾기">즐겨찾기</a><span id="<c:out value='${ctx}'/>1871_on" class="common_display_none">on</span><span id="<c:out value='${ctx}'/>1871_off">off</span></li>
			<li><a href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947" title="디자인시안-초등학교">디자인시안-초등학교</a><a href="javascript:fnClassMark('1872')" title="즐겨찾기">즐겨찾기</a><span id="<c:out value='${ctx}'/>1872_on" class="common_display_none">on</span><span id="<c:out value='${ctx}'/>1872_off">off</span></li>
			<li><a href="/help/na/ntt/selectNttList.do?mi=1873&bbsId=948" title="디자인시안-중학교">디자인시안-중학교</a><a href="javascript:fnClassMark('1873')" title="즐겨찾기">즐겨찾기</a><span id="<c:out value='${ctx}'/>1873_on" class="common_display_none">on</span><span id="<c:out value='${ctx}'/>1873_off">off</span></li>
			<li><a href="/help/na/ntt/selectNttList.do?mi=1874&bbsId=949" title="디자인시안-고등학교">디자인시안-고등학교</a><a href="javascript:fnClassMark('1874')" title="즐겨찾기">즐겨찾기</a><span id="<c:out value='${ctx}'/>1874_on" class="common_display_none">on</span><span id="<c:out value='${ctx}'/>1874_off">off</span></li>
			<li><a href="/help/na/ntt/selectNttList.do?mi=1875&bbsId=950"  title="디자인시안-특수학교">디자인시안-특수학교</a><a href="javascript:fnClassMark('1875')" title="즐겨찾기">즐겨찾기</a><span id="<c:out value='${ctx}'/>1875_on" class="common_display_none">on</span><span id="<c:out value='${ctx}'/>1875_off">off</span></li>
		</ul>
	</div>
	
</div>

</body>
</html>












