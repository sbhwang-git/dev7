<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>화면하단 focus anchor</title>
<script type="text/javascript">
var schulSymbolBottom = {};

(function() {
	'use strict';
	
	$(function() {
		schulSymbolBottom.focusBottom = function() {
			$("#schulSymbolBottom").focus();
		}
	});
} () );
</script>
</head>
<body>
	<a href="#bottom" id="schulSymbolBottom"></a>
</body>
</html>