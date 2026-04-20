<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<link href="/css/sch/temp.css" rel="stylesheet" type="text/css">

<script src="/js/sch/jquery.min.js"></script>
<script src="/js/sch/jquery.form.js"></script>
<script src="/js/sch/custom-func2.js"></script>
<script type="text/javascript">
	function fn_testFileDownload(fileKey){
		$("#fileKey").val(fileKey);
		$("#testForm").submit();
	}	
</script>

<div id="downloadTest">
	<form action="/common/fileDownload.do" method="post" id="testForm">
		<input type="hidden" name="fileKey" id="fileKey" value="" />
		<input type="hidden" name="sqlId" id="sqlId" value="cmm_file.fileInfo" />
	</form>
</div>
<ul id="fileList">
	<li>
		<span class="file_hw">
			<a onclick='fn_testFileDownload("210797");' href="#none">ModelAttribute.txt</a>
		</span>
	</li>
</ul>
