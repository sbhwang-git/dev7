<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

	<script type="text/javascript">
	$(document).ready(function(){
		test();
		localStorage.getItem('myName');
		alert(localStorage.getItem('myName'));
	})
	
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
	2
	
</div>

</body>
</html>












