<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<!-- 컨테이너 -->
<div class="sub_content">
	<!-- 서브콘텐츠 -->
		<h4 class="tit1 mgt30">교가 조회</h4>
		<form name="infoForm" id="infoForm" enctype="multipart/form-data" method="post">
		<input type="hidden" id="fileId" name="fileId" value="">
		<input type="hidden" name="sysId" value="<c:out value="${schulSongMap.sysId}"/>" >
		
		<br>
		
		<div class="ar mgt20">
		<a href="javascript:" id = 'fileDownBtn' class="btn btn_green" onclick="fileDownload('<c:out value="${schulSongInfo.imageId}" escapeXml='false'/>')" >악보다운로드</a>
		<c:if test="${musicInfo ne null }">
			<a href="javascript:" id = 'fileDownBtn' class="btn btn_green" onclick="fileDownload('<c:out value="${schulSongInfo.musicId}" escapeXml='false'/>')" >음원다운로드</a>
		</c:if>
		</div>
		<c:if test="${not empty musicInfo.filePath ne null }">
		<div class="ac">
		<audio controls="controls">
		  <source src="<c:out value="${musicInfo.filePath}"/>" type="audio/ogg" /> 
		  <source src="<c:out value="${musicInfo.filePath}"/>" type="audio/mpeg" />
		  <source src="<c:out value="${musicInfo.filePath}"/>" type="audio/wav"/>
		  <embed src="<c:out value="${musicInfo.filePath}"/>">
		</audio> 
		</div> 	
		</c:if>
		
		<br>
		<div class="ac">
		<img src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${schulSongInfo.wsfs  }"/>" />
<%-- 		<img src="<c:out value="${imgInfo.filePath}"/>" width="200px" height="200px" alt="<c:out value="${imgInfo.orignlFileNm  }"/>" /> --%>
		</div>
		<br><br>
		
		<div class="ar mgt20">
			<a href="javascript:" title="취소" class="btn btn_dark backBtn">취소</a>
		</div>
			
		</form>
</div>

<script type="text/javascript">

	//취소
	$(document).on("click", ".backBtn", function() {
		if (!confirm("취소하시겠습니까?")) return;
		$("#infoForm").attr('action', '/apple/ss/schulSong/selectSchulSongList.do').submit();
	});
	
	
	//파일 다운로드
	function fileDownload(fileId){ 
		$("#fileId").val(fileId);
		$("#infoForm").attr('action','/apple/ss/schulSong/downloadSchulSongFile.do').submit();
	}
	

</script>