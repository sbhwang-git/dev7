<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<link href="/css/sch/com/fm/fileUpload.css" rel="stylesheet" type="text/css">

<script src="/js/sch/fileUpload.js"></script>
<link rel="stylesheet" href="/css/sch/com/loading.css" media="all">
<script type="text/javascript" src="/js/sch/co/na/loading.js"></script>
<script type="text/javascript">
	



var bbsTy = "<c:out value='${bbsTy}'/>";
var bbsId = "<c:out value='${RQbbsId}'/>";
var fileAllowExt = "<c:out value='${fileAllowExt}'/>";//파일 확장자 타입
var mimeType = "|application/octet-stream|application/x-msdownload|text/x-sh|"
var vodFileType = "<c:out value='${vodFileType}'/>";//동영상 확장자 타입
var fileLmttSize = parseInt("<c:out value='${fileSizeInfo.fileLmttSize}'/>"); // 게시판 파일 용량 제한
var fileTotSize = parseInt("<c:out value='${fileSizeInfo.fileTotSize}'/>"); // 게시판 파일 용량 제한
var fileMxmCo = parseInt("<c:out value='${fileMxmCo}'/>"); // 게시판 파일 용량 제한
var formDataObj = new Object();
var formDataKeyindex = 0;

var bar;
var percent;
var status;

$(document).ready(function(){
	bar = $('.bar');
    percent = $('.percent');
    status = $('#status');
    
    
    // html5 지원할 때 (fileUpload.js)
	if (fn_html5Support()) {
		// fdOver 변수에 function 담기
	    var fdOver = function (e) {
            e.stopPropagation(); // 부모태그로 이벤트 전파 stop
            e.preventDefault();  // a 태그 같은 별도의 브라우저 행동을 막기 위해 사용
        }

	 	// fdUpload 변수에 function 담기
        var fdUpload = function (e) {
            e.stopPropagation();
            e.preventDefault();
            // e.target (클릭되고 있는 요소를 찾을 수 있다)
            var files = e.target.files || e.dataTransfer.files;
            
            var fileNm = "";   // 파일명
            var fileExt = "";  // 파일확장자
            var fileType="";
            
            // 파일 드래그 앤 드랍 파일 개수 체크
         	var fileCnt = $("#file-list li span b").length + files.length;
            if ( fileCnt > fileMxmCo ) {
            	 alert("첨부파일은 최대"+ fileMxmCo + "개까지 가능합니다\n첨부된 파일을 먼저 지워주세요.");
            	 return;
            } 
            
            // 클릭된 파일이 있는 경우
            if (files) {
            	
            	// 파일 확장자
                var filesExt = "";
                
                for (var i=0; i<files.length; i++) {
                    var fileLi = $("<li></li>");
                    filesExt = files[i].name.substring(files[i].name.lastIndexOf(".") + 1);
                    fileType = files[i].type;
                    if(fileType !="" && fileType != null && mimeType.indexOf(fileType) > -1){
            			alert("제한된 확장자입니다");
            			return;
            		}
                    if (fileAllowExt && fileAllowExt.indexOf(filesExt.toLowerCase()) < 0) {
                    	if(bbsTy == 'GAL' || bbsTy == 'PIC' || bbsTy == 'PICVOD'){
                    		alert("이미지 파일만 첨부 가능합니다.");
                            return;
                    	} else if(bbsTy == 'VOD'){
                    		alert("MP4 파일만 첨부 가능합니다.");
                            return;
                    	} else if(bbsTy == 'MUSIC'){
                    		alert("MP3 파일만 첨부 가능합니다.");
                            return;
                    	}
                    	else{
                    		if(filesExt.toLowerCase() == "hwpx"){
                    			alert("hwpx는 제한된 확장자입니다. hwp로 변환 후 첨부해주시기 바랍니다.");
                    		}else{
                    			alert("첨부 할 수 없는 파일형식입니다.");
                    		}
                            return;	
                    	}
                    }
                    
                    // 실질적인 설정은 context-common.xml (100메가로 설정되어 있음)
                    //일반,동영상게시판이고 동영상 업로드하는데  500메가 이상 올리는경우
                    if ((bbsTy == 'NORMAL' || bbsTy == 'VOD') && vodFileType.indexOf(filesExt) >-1  &&  bbsId != '10' ) {
                    	if(files[i].size > 1024*1024*500){                    
                    		alert("동영상파일 용량이 500MB 초과하여 업로드 할 수 없습니다.");
                        	return;
                    	}
                    }else if (files[i].size > 1024*1024*500 &&  bbsId != '10') {
                    	alert("한 파일당 최대"+500+"MB 까지 올릴수 있습니다.");
                        return;
                    }

                    fileNm = "<b>"+files[i].name+"</b>";

                    formDataKeyindex++;
                    formDataObj["file" + formDataKeyindex] = files[i];

                    // 파일 형식 (fileUpload.js)
                    $(fileLi).html("<span class='fileName " + fn_getFileExtClass(filesExt) + "'>" + fileNm + "</span>" + "<button id='delete' class='file"+formDataKeyindex+"' aria-label='삭제'><img src='/images/sch/com/fm/delete.png' style='width:15px;' alt='삭제'/></button><span class='fileSize'>" + files[i].size + " bytes</span><div style='clear: both; height:0'></div>");
					
                    // 삭제이미지 클릭 이벤트 주입
                    $(fileLi).find("button").click(function() {
                    	                    	
                        $(this).parent().remove();
                        var fileDelKey = $(this).attr("class");
                        delete formDataObj[fileDelKey];
                    });
                    
                 
                    $("#file-list").append(fileLi);	
                }
            }
        }
	 	
	 	// 파일 드래그 앤 드랍 - element.addEventListener(event, function, useCapture)
        $("#fileListDiv").get(0).addEventListener("dragover", fdOver, false);
        $("#fileListDiv").get(0).addEventListener("dragleave", fdOver, false);
        $("#fileListDiv").get(0).addEventListener("drop", fdUpload, false);
        $("#fileListDiv").prepend("<div class='fileNoti'>※ 파일을 Drag & Drop으로 첨부할 수 있습니다.</div>")
	}

    // 웹 브라우저 구분 (ie8)
	if (navigator.appVersion.indexOf("MSIE 8") > -1) {
		$("#fileListDiv").css("padding", "0 0 0 0");
		$("#fileListDiv").css("height", "220px");
		$("#file-list").css("padding", "0 0 0 0");
		$("#file-list").find("li").attr("style", "padding:5px 10px 5px 10px;border-top:0;border-bottom:1px solid #eee;");
		$("#file-list").find("img").attr("style", "margin-top:3px;");
		$("#file-list").find("span").attr("style", "margin-top:5px;");

		$(".progress, .bar, .percent").hide();
		$("#fileSelectButton").text("파일추가");
		fn_fileFind(null);
	}
	
});

//--------------------------------------------------------------------------------------------------------------
// 파일찾기
function fn_fileFind(obj) {
// 	var fileLmttSize =$('#fileLmttSize').val();
// 	var fileLmttNtcn = $('#fileLmttNtcn').val();
// 	var fileLmttMssage = $('#fileLmttMssage').val();
// 	if(fileLmttNtcn =='Y'){
// 		alert("파일의 총 권장 용량은 "+fileLmttSize+"MB 입니다. \n\n알림말:\n"+fileLmttMssage);
// 	}
	
	var nav = navigator.userAgent.toLowerCase();
	
    if ((nav.indexOf("safari") < 0 || nav.indexOf("chrome") > -1) && navigator.appVersion.indexOf("MSIE 8")==-1) {
        var fileObj = $("<input type='file' id='file' name='file' multiple style='display:none;'/>");
        var fileLi = $("<li class= 'fileLi' ></li>");

        $(fileObj).bind("change", function() {
        	var fileNm = "";   // 파일명
            var fileExt = "";  // 파일확장자
            var fileSizeSpan = "";

            if (this.files) {
            	var files = this.files;
            	var filesExt = "";
            	var filesSize = 0;
            	var fileType = "";
            	
            	//파일 개수 체크
            	var fileCnt = $("#file-list li span b").length+files.length;
            	if ( fileCnt > fileMxmCo ) {
            		 alert("첨부파일은 최대"+ fileMxmCo + "개까지 가능합니다\n첨부된 파일을 먼저 지워주세요.");
            		 return;
            	}
            	
            	for (var i=0; i<files.length; i++) {
            		fileType =files[i].type;
            		filesExt = files[i].name.substring(files[i].name.lastIndexOf(".") + 1);
            		if(fileType !="" && fileType != null && mimeType.indexOf(fileType) > -1){
            			alert("제한된 확장자입니다");
            			return;
            		}
            		if (fileAllowExt && fileAllowExt.indexOf(filesExt.toLowerCase()) < 0) {
            			if(bbsTy == 'GAL' || bbsTy == 'PIC' || bbsTy == 'PICVOD'){
                    		alert("이미지 파일만 첨부 가능합니다.");
                            return;
                    	} else if(bbsTy == 'VOD'){
                    		alert("MP4 파일만 첨부 가능합니다.");
                            return;
                    	} else if(bbsTy == 'MUSIC'){
                    		alert("MP3 파일만 첨부 가능합니다.");
                            return;
                    	} else{
                    		if(filesExt.toLowerCase() == "hwpx"){
                    			alert("hwpx는 제한된 확장자입니다. hwp로 변환 후 첨부해주시기 바랍니다.");
                    		}else{
                    			alert("첨부 할 수 없는 파일형식입니다.");
                    		}
                            return;	
                    	}
                    }

            		var fileIndvdlzSize = $('#fileIndvdlzSize').val();
            		var fileIndvdlzNtcn= $('#fileIndvdlzNtcn').val();
            		var fileIndvdlzMssage= $('#fileIndvdlzMssage').val();
            		
            		var fileISize= Math.round(Number(files[i].size)/(1*1024*1024));
            		
            		if(fileIndvdlzSize==null || fileIndvdlzSize ==""){
            			//기본 10MB로 잡기
            			if (files[i].size > (100*1024*1024) && bbsId != '10') {
            				alert("[업로드 용량 제한]\n한 파일당 제한된 최대 용량은 10 MB 까지 올릴수 있습니다.\n현재  "+(i+1)+"번쨰의 파일의 용량은 "+fileISize+" MB 입니다");
            				return;
            			}
            		}else{
            			if(bbsTy == 'NORMAL' && vodFileType.indexOf(filesExt) >-1  &&  bbsId != '10'){
            				if(files[i].size > 1024*1024*500){
            				alert("동영상파일 용량이 500MB 초과하여 업로드 할 수 없습니다.");
                            return;
                           }
                        }else{
		            		if (files[i].size > (Number(fileIndvdlzSize)*1024*1024) && bbsId != '10') {
		            			var message="";
		            			if(fileIndvdlzNtcn == 'Y'){
			            			message += "[업로드 용량 제한]\n한 파일당 제한된 최대 용량은"+fileLmttSize+" MB 까지 올릴수 있습니다.\n현재  "+(i+1)+"번쨰의 파일의 용량은 "+fileISize+" MB 입니다.\n\n관리자 알림말:\n"+fileIndvdlzMssage;
		            			}else{
		            				message +="[업로드 용량 제한]\n한 파일당 제한된 최대 용량은"+fileLmttSize+" MB 까지 올릴수 있습니다.\n현재  "+(i+1)+"번쨰의 파일의 용량은 "+fileISize+" MB 입니다.";
		            			}
		            			alert(message);
		                        return;
		                    }
	            		}
            			}
            		

            		fileNm += (i>0 ? ", " : "") + "<b>"+files[i].name+"</b>";
            		filesSize += files[i].size;
            	}
            	
            	var fileSizeSum = $('#fileSizeSum').val();
            	var fileSizeSum_N=filesSize+Number(fileSizeSum)
            	$('#fileSizeSum').val(fileSizeSum_N);
				
            	fileSizeSpan = "<span class='fileSize'>" +"<span id='filesSize'>"+filesSize +"</span>"+ " bytes</span>";
            } else {
                fileNm = $(fileObj).val().substring($(fileObj).val().lastIndexOf("\\") + 1);
                fileExt = fileNm.substring(fileNm.lastIndexOf(".") + 1);
                if (fileAllowExt && fileAllowExt.indexOf(fileExt.toLowerCase()) < 0) {
                	if(bbsTy == 'GAL' || bbsTy == 'PIC' || bbsTy == 'PICVOD' ){
                		alert("이미지 파일만 첨부 가능합니다.");
                        return;
                	}else if(bbsTy == 'VOD'){
                		alert("MP4 파일만 첨부 가능합니다.");
                        return;
                	}else{
                		alert("첨부 할 수 없는 파일형식입니다.");
                        return;	
                	}
                }
            }
            if(fileNm.indexOf('xls') > -1 || fileNm.indexOf('xlsx') > -1){
            	filesExt ="xls";
            } 
			$(fileLi).html("<span class='fileName " + fn_getFileExtClass(filesExt) + "'>" + fileNm + "</span>" + "<button id='delete' aria-label='삭제'><img src='/images/sch/com/fm/delete.png' style='width:15px;' alt='삭제'/></button>" + fileSizeSpan +"<div style='clear: both; height:0'></div>");

            // 추가된 파일리스트삭제이미지 클릭 이벤트 주입
            $(fileLi).find("button").click(function() {
            	//파일사이즈값 삭제하기!!
            	var delFile = $(this).next("span").children("span").text();
            	var delSize = Number($('#fileSizeSum').val())-Number(delFile);
            	$('#fileSizeSum').val(delSize);
            	
            	
            	$(this).parent().remove();
                
            });
            $(fileLi).find("button").keydown(function(event) {
            	//파일사이즈값 삭제하기!!
            	var event=(event.keyCode ? event.keyCode : event.which);
            	if(event=="13"){
	            	var delFile = $(this).next("span").children("span").text();
	            	var delSize = Number($('#fileSizeSum').val())-Number(delFile);
	            	$('#fileSizeSum').val(delSize);
	            	
	            	$(this).parent().remove();
	            	if($("#fileListDiv").find("li").hasClass("fileLi")){
	            		$('#file-list').children('li:eq(0)').find("img").focus();
	            	}else{
	            		$(".nttInsert").parent("div").focus(); 
	            	}
            	}                
            });
			
            $(fileLi).append(fileObj);
            $("#file-list").append(fileLi);
        });

        $(fileObj).click();

        
    } else {
    	
        var fileObj = "<input type='file' id='file' name='file' style='height:25px;'/>";
        var fileLi = $("<li class= 'fileLi' style='padding:5px 10px 5px 10px;border-top:0;border-bottom:1px solid #eee;'></li>");

        $(fileLi).html(fileObj + "<button id='delete' aria-label='삭제'><img src='/images/sch/com/fm/delete.png' style='margin-top:3px;width:15px;' alt='삭제'/></button>");

        // 파일 확장자 체크
        $(fileLi).find("#file").change(function() {
            var fileNm = "";   // 파일명
            var fileExt = "";  // 파일확장자
            var fileSizeSpan = "";

            if (this.files) {
                var files = this.files;
                var filesExt = "";
                var filesSize = 0;
                var fileType = "";
                for (var i=0; i<files.length; i++) {
                	fileType= files[i].type;
                	alert(fileType);
                    filesExt = files[i].name.substring(files[i].name.lastIndexOf(".") + 1);
                    if (fileAllowExt && fileAllowExt.indexOf(filesExt.toLowerCase()) < 0) {
                    	if(bbsTy == 'GAL' || bbsTy == 'PIC' || bbsTy == 'PICVOD' ){
                    		alert("이미지 파일만 첨부 가능합니다.");
                            return;
                    	}else{
                    		alert("첨부 할 수 없는 파일형식입니다.");
                            return;	
                    	}
                    }
                    fileNm += (i>0 ? ", " : "") + files[i].name;
                }
            } else {
                fileNm = $(this).val().substring($(this).val().lastIndexOf("\\") + 1);
                fileExt = fileNm.substring(fileNm.lastIndexOf(".") + 1);

                if (fileAllowExt && fileAllowExt.indexOf(fileExt.toLowerCase()) < 0) {
                	if(bbsTy == 'GAL' || bbsTy == 'PIC' || bbsTy == 'PICVOD'){
                		alert("이미지 파일만 첨부 가능합니다.");
                	}else{
                		alert("첨부 할 수 없는 파일형식입니다.");
                	}
                    $(this).val("");
                    return;
                }
            }
        });

     // 추가된 파일리스트삭제이미지 클릭 이벤트 주입
        $(fileLi).find("button").click(function() {
        	$(this).parent().remove();
        });
        $("#file-list").append(fileLi);
    }
    
    
   
}


 
//--------------------------------------------------------------------------------------------------------------//



</script>
<style>
#fileListDiv {height: 110px !important}
</style>
<div id="popup">
   <c:if test="${bbsTy eq 'NORMAL' }">	
 	<h2>첨부파일 <span style="font-size:11px;">용량제한 : 개별파일 50MB(동영상 500MB) 전체용량 500MB</span></h2>
 	</c:if>
 	<c:if test="${bbsTy ne 'NORMAL' }">
 	<h2>첨부파일 <span style="font-size:11px;">용량제한 : 개별파일 50MB 전체용량 500MB</span></h2>
 	</c:if>
 	
	
	<div class="ar" style="padding: 0 10px 10px 10px;">
		<a class="button_file" href="#none" onclick="fn_fileFind(this)" id="fileSelectButton">파일선택</a>
	</div>
		<input type="hidden" id="fileSizeSum" value="0">
		<input type="hidden" name="fileGrpKey" value="<c:out value='${fileGrpKey}'/>" />
		
		<input type="hidden" id="cmmnBbsCodeNm" name="cmmnBbsCodeNm" value="<c:out value="${fileSizeInfo.cmmnBbsCodeNm}"/>"/>
		<input type="hidden" id="cmmnBbsCode" name="cmmnBbsCode" value="<c:out value="${fileSizeInfo.cmmnBbsCode}"/>"/>
		
		<input type="hidden" id="fileIndvdlzSize" name="fileIndvdlzSize" value="<c:out value="${fileSizeInfo.fileIndvdlzSize}"/>"/>
		<input type="hidden" id="fileIndvdlzNtcn" value="<c:out value="${fileSizeInfo.fileIndvdlzNtcn}"/>"/>
		<input type="hidden" id="fileIndvdlzMssage" value="<c:out value="${fileSizeInfo.fileIndvdlzMssage}"/>"/>
		
		<input type="hidden" id="fileTotSize" name="fileTotSize" value="<c:out value="${fileSizeInfo.fileTotSize}"/>"/>
		<input type="hidden" id="fileTotNtcn" value="<c:out value="${fileSizeInfo.fileTotNtcn}"/>"/>
		<input type="hidden" id="fileTotMssage" value="<c:out value="${fileSizeInfo.fileTotMssage}"/>"/>
		
		<input type="hidden" id="fileLmttSize" name="fileLmttSize" value="<c:out value="${fileSizeInfo.fileLmttSize}"/>"/>
		<input type="hidden" id="fileLmttNtcn" value="<c:out value="${fileSizeInfo.fileLmttNtcn}"/>"/>
		<input type="hidden" id="fileLmttMssage" value="<c:out value="${fileSizeInfo.fileLmttMssage}"/>"/>
		
		<div id="fileListDiv">
            <ul id="file-list" style="height:65px;">
            <c:forEach var="file" items="${fileList}" varStatus="status">
				<input type="hidden" name="fileKey" value="<c:out value="${file.fileKey}"/>" />
                <!-- 동영상 게시판  -->            
                <c:if test="${bbsTy eq 'VOD' && file.fileTy eq 'vod' }">
                <li class='fileLi'>
                	<span class='fileName'>
                	<a href="#none" onclick="fn_fileDownload('<c:out value="${file.dwldUrl}"/>')"><b><c:out value="${file.fileNm}"/></b></a>
                	</span>
                	<button id='delete' class ="deteBtn"  name="<c:out value="${file.fileSn}"/>" aria-label='삭제'>
                		<img src='/images/sch/com/fm/delete.png' style='width:15px;' alt='삭제'/>
                	</button>
                	<span class='fileSize'><c:out value="${file.fileSize}"/> bytes</span>
                	<div style='clear: both; height:0'></div>
                </li>
                </c:if>
                 <!-- 일반, 사진, 갤러리 게시판  -->
                <c:if test="${bbsTy ne 'VOD'}">
                <li class='fileLi'>
                	<span class='fileName'>
                	<a href="#none" onclick="fn_fileDownload('<c:out value="${file.dwldUrl}"/>')"><b><c:out value="${file.fileNm}"/></b></a>
                	</span>
                	<button id='delete' type="button" class ="deteBtn" name="<c:out value="${file.fileSn}"/>" aria-label='삭제' data-id="<c:out value="${file.fileNm}"/>">
                		<img src='/images/sch/com/fm/delete.png' style="width:15px;" alt='삭제' />
                	</button>
                	<span class='fileSize'><c:out value="${file.fileSize}"/> bytes</span>
                	<div style='clear: both; height:0'></div>
                </li>
                </c:if>
            </c:forEach>
            </ul>
		</div>
</div>
<script type="text/javascript">

    //파일 삭제
	$(document).on("click",".deteBtn",function(){
	  	 var fileKey = $(this).attr("name");
	  	 var parent = $(this).parent();
	  	 var bbsTy = "<c:out value='${bbsTy}'/>";
	  	 var nttSn = "<c:out value='${nttSn}'/>";
	  	 var aditCol13 = "<c:out value='${param.aditCol13}'/>";
	  	 var id = $(this).data("id");
	     loadingStart();
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: {
					 fileSn : fileKey
					,bbsTy  : bbsTy
					,tempAt : "<c:out value='${tempAt}'/>"
					,nttSn : nttSn
					,aditCol13 : aditCol13
					,fileNm : id
				},
				url: "/<c:out value="${ctx}"/>/na/ntt/deleteFileInfo.do",
				success:function(data){
					var result = JSON.parse(data);
	            	loadingEnd();
				
					if(result.resultAt == "Y"){
						alert("삭제되었습니다.");
						parent.remove();
					} else if(result.resultAt == "U"){
						alert("유효하지 않은 요청입니다.");
					} else {	// N
						alert("삭제에 실패했습니다. 관리자에게 문의해주세요.");
					}
				},
				error:function(data){
					alert("관리자에게 문의해주세요");
	            	loadingEnd();
				}
			});
	
	});
    
	$(document).on("keydown",".deteBtn",function(event){
		
		var event=(event.keyCode ? event.keyCode : event.which);
		if(event=="13"){
	  	 var fileKey = $(this).attr("name");
	  	 var bbsTy = "<c:out value='${bbsTy}'/>";
	     loadingStart();
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: {
					 fileSn : fileKey
					,bbsTy  : bbsTy
					,tempAt : "<c:out value='${tempAt}'/>"
				},
				url: "/<c:out value="${ctx}"/>/na/ntt/deleteFileInfo.do",
				success:function(data){
						alert("삭제되었습니다.");
		            	loadingEnd();
					},
					error:function(data){
						alert("관리자에게 문의해주세요");
		            	loadingEnd();
					}
			});
		 $(this).parent().remove();
		}
	});
	
	//파일 다운로드
	function fn_fileDownload(fileKey){
		location.href="/common/nttFileDownload.do?fileKey="+fileKey;	
	};
</script>