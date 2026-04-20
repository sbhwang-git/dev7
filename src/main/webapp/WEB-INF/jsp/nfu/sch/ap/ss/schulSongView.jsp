<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!-- 페이지뷰 -->
<div>
	<div class="page">
		<!-- 서브콘텐츠 -->
		<form name="infoForm" id="infoForm" enctype="multipart/form-data" method="post">
			<input type="hidden" id="fileId" name="fileId" value=""> <input type="hidden" name="sysId" value="<c:out value="${schulSongMap.sysId}"/>"> <br>
			<div class="ac">
				<img class="tempimg" src="<c:out value="${imgInfo.filePath}"/>" alt="<c:out value="${schulSongInfo.wsfs  }"/>" />
			</div>
			<br>
			<c:if test="${not empty musicInfo.filePath && (fn:indexOf(musicInfo.filePath,'.mp4') gt -1 || fn:indexOf(musicInfo.filePath,'.mp3') gt -1)}">
				<div class="ac">
					<audio controls="controls">
						<source src="<c:out value="${musicInfo.filePath}"/>" type="audio/ogg" />
						<source src="<c:out value="${musicInfo.filePath}"/>" type="audio/mpeg" />
						<source src="<c:out value="${musicInfo.filePath}"/>" type="audio/wav" />
						<embed src="<c:out value="${musicInfo.filePath}"/>">
					</audio>
				</div>
			</c:if>
			<div class="ar mgt20">
				<a href="javascript:" id='fileDownBtn' class="btn btn_green" onclick="fileDownload('<c:out value="${schulSongInfo.imageId}"/>')">악보다운로드</a>
				<c:if test="${musicInfo ne null }">
					<a href="javascript:" id='fileDownBtn' class="btn btn_green" onclick="fileDownload('<c:out value="${schulSongInfo.musicId}"/>')">음원다운로드</a>
				</c:if>
			</div>
		</form>
	</div>
</div>
<!-- //페이지뷰 -->
<script type="text/javascript">

	//파일 다운로드
	function fileDownload(fileId){ 
		$("#fileId").val(fileId);
		$("#infoForm").attr('action','/<c:out value='${ctx}'/>/ss/schulSong/downloadSchulSongFile.do').submit();
	}
	

</script>