<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<script>
	
	// 번역 여부
	var transAt = '<c:out value="${atchTransInfo.atchmnflTranslateAt}" />';
	// 번역 언어
	var langs = '<c:out value="${atchTransInfo.translateSe}" />';
	
	// 문서뷰어(사이냅)
	function fileView(dwldUrl, bbsSysId) {
		var fileKey = dwldUrl;
		
		if(fileKey == ''){
			alert("존재하지 않는 파일입니다.");
			return false;
		}

		$.ajax({
			type : "POST",
			url: "/common/nttFileCheckForSynap.do",
			data : {
				fileKey : fileKey,
				bbsSysId : bbsSysId
			},
			success : function(data) {
				var jsonData = JSON.parse(data);
				if(jsonData.resultAt == 'Y') {
					// 번역여부 사용할 경우 true
					if(transAt == 'true'){
						try {
		                    $.ajax({
		                        type: "POST",
		                        url: "https://doc.cne.go.kr/SynapDocViewServer/jobJson",
		                        data: {
		                            "fileType": "URL",
		                            "filePath": jsonData.urlPath +'/common/nttFileDownloadForSynap.do?synap=Y&fileKey='+fileKey,
		                            "convertType": "0",
		                            "fid": "test",
		                            "sync": "true",
		                        },
		                        dataType: "JSON",
		                        async: true,
		                        cache: false,
		                        xhrFields: {withCredentials: true},
		                        success: function (data) {
		                            const jobJsonData = JSON.stringify(data);
		                            const viewUrlPath = JSON.parse(jobJsonData).viewUrlPath;
		                            const key = JSON.parse(jobJsonData).key;
		                            const viewerUrl = "https://doc.cne.go.kr/SynapDocViewServer/" + viewUrlPath + "?tl=true&langs=" + langs;
		                            window.open(viewerUrl, "view_windows");
		                        },
		                        error: function (error) {
		                            alert(error.status + " : " + error.statusText);
		                        }
		                    });
		                } catch (ex) {
			                alert(ex.message);
			            }
					}else{
						var dwUrl = jsonData.urlPath +'/common/nttFileDownloadForSynap.do?synap=Y&fileKey='+fileKey;
						$('#synap_filePath').val(dwUrl);
						$('#synap_fid').val(fileKey);
						$('#synap').attr('target', "_blank").submit();
					}
					
				} else {
					alert(jsonData.msg);
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	};
	
	// 민원관리 문서뷰어(사이냅)
	function cvCvplFileView(dwldUrl, bbsSysId) {
		var fileKey = dwldUrl;
		
		if(fileKey == ''){
			alert("존재하지 않는 파일입니다.");
			return false;
		}

		$.ajax({
			type : "POST",
			url: "/common/cvCvplFileCheckForSynap.do",
			data : {
				fileKey : fileKey,
				bbsSysId : bbsSysId
			},
			success : function(data) {
				var jsonData = JSON.parse(data);
				if(jsonData.resultAt == 'Y') {
					// 번역여부 사용할 경우 true
					if(transAt == 'true'){
						try {
		                    $.ajax({
		                        type: "POST",
		                        url: "https://doc.cne.go.kr/SynapDocViewServer/jobJson",
		                        data: {
		                            "fileType": "URL",
		                            "filePath": jsonData.urlPath +'/common/cvCvplFileDownloadForSynap.do?synap=Y&fileKey='+fileKey,
		                            "convertType": "0",
		                            "fid": "test",
		                            "sync": "true",
		                        },
		                        dataType: "JSON",
		                        async: true,
		                        cache: false,
		                        xhrFields: {withCredentials: true},
		                        success: function (data) {
		                            const jobJsonData = JSON.stringify(data);
		                            const viewUrlPath = JSON.parse(jobJsonData).viewUrlPath;
		                            const key = JSON.parse(jobJsonData).key;
		                            const viewerUrl = "https://doc.cne.go.kr/SynapDocViewServer/" + viewUrlPath + "?tl=true&langs=" + langs;
		                            window.open(viewerUrl, "view_windows");
		                        },
		                        error: function (error) {
		                            alert(error.status + " : " + error.statusText);
		                        }
		                    });
		                } catch (ex) {
			                alert(ex.message);
			            }
					}else{
						var dwUrl = jsonData.urlPath +'/common/cvCvplFileDownloadForSynap.do?synap=Y&fileKey='+fileKey;
						$('#synap_filePath').val(dwUrl);
						$('#synap_fid').val(fileKey);
						$('#synap').attr('target', "_blank").submit();
					}
					
				} else {
					alert(jsonData.msg);
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	};
</script>

<!-- 문서뷰어(사이냅) -->
<form name="synap" id="synap" action="https://doc.cne.go.kr/SynapDocViewServer/job" method="POST">
   <input name="fid" id="synap_fid" type="hidden" value="">
   <input name="fileType" id="synap_fileType" type="hidden" value="URL">
   <input name="convertType" id="synap_convertType" type="hidden" value="0"> <!-- 문서변환에서 번역 이미지 잠시 나왔다가 사라진다는 것을 문제삼으면 글자 긁어서 복사/붙혀넣기 기능이 안되어도 상관없다면 설정값을 1번으로 변경. 1:이미지로 변환하고 위에 text 노출함(복사/붙혀넣기 개행안됨), 0: htsml형태로 변환 -->
   <input name="filePath" id="synap_filePath" type="hidden" value="">
   <input name="sync" id="synap_sync" type="hidden" value="true">
</form>