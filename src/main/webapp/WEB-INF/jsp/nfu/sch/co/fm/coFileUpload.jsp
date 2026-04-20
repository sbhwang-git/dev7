<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<link href="/css/sch/com/fm/fileUpload.css" rel="stylesheet" type="text/css">
<script src="/js/sch/fileUpload.js"></script>
<script type="text/javascript">

//파일 허용 확장자 체크
var fileAllowExt = "<c:out value="${fileAllowExt}"/>";
var coformDataObj = new Object();
var coformDataKeyindex = 0;
var status;

$(document).ready(function(){
	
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

            // 클릭된 파일이 있는 경우
            if (files) {
            	
            	// 파일 확장자
                var filesExt = "";
                
            	if ( files.length > 1 ) {
            		 alert("파일은 1개만 추가 가능합니다.");
           		  	 return;
           		  		
            	} else {
            		
            		  for (var i=0; i< files.length ; i++) {
                          var fileLi = $("<li></li>");

                          filesExt = files[i].name.substring(files[i].name.lastIndexOf(".") + 1);
                          if (fileAllowExt && fileAllowExt.indexOf(filesExt.toLowerCase()) < 0) {
                              alert("첨부 할 수 없는 파일형식입니다.");
                              return;
                          }

                          // 실질적인 설정은 context-common.xml (100메가로 설정되어 있음)
                          if (files[i].size > 1024*1024*100) {
                              alert("한 파일당 최대 100MB까지 올릴수 있습니다.");
                              return;
                          }

                          fileNm = files[i].name;

                          coformDataKeyindex++;
                          coformDataObj["file" + coformDataKeyindex] = files[i];

                       	// 파일 형식 (fileUpload.js)
                          $(fileLi).html("<span class='fileName " + fn_getFileExtClass(filesExt) + "'>" + fileNm + "</span>" + "<img id='delete' class='file" + coformDataKeyindex + "' src='/images/sch/com/fm/delete.png'/><span class='fileSize'>" + files[i].size + " bytes</span><div style='clear: both; height:0'></div>");
      					
      					
                          // 삭제이미지 클릭 이벤트 주입
                          $(fileLi).find("img").click(function() {
                              $(this).parent().remove();
                              var fileDelKey = $(this).attr("class");
                              delete coformDataObj[fileDelKey];
                          });

                          // 파일 드래그 앤 드랍 파일 개수 체크
                          var fileCnt = $("#file-list li").length;
                          if ( fileCnt >= 1) {
                          	 alert("파일은 1개만 추가 가능합니다\n첨부된 파일을 먼저 지워주세요.");
                          	 return;
                          	 
                          } else {
                          	$("#file-list").prepend(fileLi);	
                          }
                          
                      }
            		  
            		
            	}
              
            }
        }
	 	
     	// 파일 드래그 앤 드랍 - element.addEventListener(event, function, useCapture)
        $("#fileListDiv").prepend("<div class='fileNoti'>※ 파일을 Drag & Drop으로 첨부할 수 있습니다.</div>")
        $("#fileListDiv").get(0).addEventListener("dragover", fdOver, false);
        $("#fileListDiv").get(0).addEventListener("dragleave", fdOver, false);
        $("#fileListDiv").get(0).addEventListener("drop", fdUpload, false);
        
	}

    // 웹 브라우저 구분 (ie8)
	if (navigator.appVersion.indexOf("MSIE 8") > -1) {
		$("#fileListDiv").css("padding", "0 0 0 0");
		$("#fileListDiv").css("height", "220px");
		$("#file-list").css("padding", "0 0 0 0");
		$("#file-list").find("li").attr("style", "padding:5px 10px 5px 10px;border-top:0;border-bottom:1px solid #eee;");
		$("#file-list").find("img").attr("style", "margin-top:3px;");
		$("#file-list").find("span").attr("style", "margin-top:5px;");

		$("#fileSelectButton").text("파일추가");
		fn_fileFind(null);
	}
	
});

//--------------------------------------------------------------------------------------------------------------
// 파일찾기
function fn_fileFind(obj) {
	
	//파일 허용 확장자 체크
	var fileAllowExt = "<c:out value="${fileAllowExt}"/>";
	
	//추가한 첨부된 파일 개수 파악
	var regFileSize = $("#fileListDiv").find("input[type='file']").length + Object.keys(coformDataObj).length;
	
	//첨부된 파일은 하나만 가능
	if (regFileSize >= 1) {
		alert("첨부파일은 하나만 가능합니다\n첨부된 파일을 먼저 지워주세요.");
		return;
	}
	
	//기존에 첨부되있는 파일 개수 파악
	var oriFileSize = $("#fileListDiv").find("#file-list li").length + Object.keys(coformDataObj).length;
	if (oriFileSize >= 1) {
		alert("첨부파일은 하나만 가능합니다\n첨부된 파일을 먼저 지워주세요.");
		return;
	}
	
	var nav = navigator.userAgent.toLowerCase();
	
    if ((nav.indexOf("safari") < 0 || nav.indexOf("chrome") > -1) && navigator.appVersion.indexOf("MSIE 8")==-1) {
        var fileObj = $("<input type='file' id='file' name='file'  style='display:none;'/>");
        var fileLi = $("<li></li>");

        $(fileObj).bind("change", function() {
        	var fileNm = "";   // 파일명
            var fileExt = "";  // 파일확장자
            var fileSizeSpan = "";

            if (this.files) {
            	var files = this.files;
            	var filesExt = "";
            	var filesSize = 0;
            	
            	for (var i=0; i<files.length; i++) {
            		filesExt = files[i].name.substring(files[i].name.lastIndexOf(".") + 1);
            		if (fileAllowExt && fileAllowExt.indexOf("|"+filesExt.toLowerCase()+"|") < 0) {
                        alert("첨부 할 수 없는 파일형식입니다.");
                        return;
                    }

            		if (files[i].size > 1024*1024*100) {
            			alert("한 파일당 최대 100MB까지 올릴수 있습니다.");
                        return;
                    }

            		fileNm += (i>0 ? ", " : "") + files[i].name;
            		filesSize += files[i].size;
            	}

            	fileSizeSpan = "<span class='fileSize'>" + filesSize + " bytes</span>";
            } else {
                fileNm = $(fileObj).val().substring($(fileObj).val().lastIndexOf("\\") + 1);
                fileExt = fileNm.substring(fileNm.lastIndexOf(".") + 1);
                if (fileAllowExt && fileAllowExt.indexOf(fileExt.toLowerCase()) < 0) {
                    $.alert("첨부 할 수 없는 파일형식입니다.");
                    return;
                }
            }

            $(fileLi).html("<span class='fileName " + fn_getFileExtClass(filesExt) + "'>" + fileNm + "</span>" + "<img id='delete' src='/images/sch/com/fm/delete.png''/>" + fileSizeSpan +"<div style='clear: both; height:0'></div>");

            // 추가된 파일리스트삭제이미지 클릭 이벤트 주입
            $(fileLi).find("img").click(function() {
                $(this).parent().remove();
            });

            $(fileLi).append(fileObj);
            $("#file-list").prepend(fileLi);
        });

        $(fileObj).click();
        
    } else {
    	
        var fileObj = "<input type='file' id='file' name='file' style='height:25px;'/>";
        var fileLi = $("<li style='padding:5px 10px 5px 10px;border-top:0;border-bottom:1px solid #eee;'></li>");

        $(fileLi).html(fileObj + "<img id='delete' src='/images/sch/com/fm/delete.png' style='margin-top:3px;'/>");

        // 파일 확장자 체크
        $(fileLi).find("#file").change(function() {
            var fileNm = "";   // 파일명
            var fileExt = "";  // 파일확장자
            var fileSizeSpan = "";

            if (this.files) {
                var files = this.files;
                var filesExt = "";
                var filesSize = 0;
                for (var i=0; i<files.length; i++) {
                    filesExt = files[i].name.substring(files[i].name.lastIndexOf(".") + 1);
                    if (fileAllowExt && fileAllowExt.indexOf(filesExt.toLowerCase()) < 0) {
                        $.alert("첨부 할 수 없는 파일형식입니다.");
                        return;
                    }
                    fileNm += (i>0 ? ", " : "") + files[i].name;
                }
            } else {
                fileNm = $(this).val().substring($(this).val().lastIndexOf("\\") + 1);
                fileExt = fileNm.substring(fileNm.lastIndexOf(".") + 1);

                if (fileAllowExt && fileAllowExt.indexOf(fileExt.toLowerCase()) < 0) {
                    $.alert("첨부 할 수 없는 파일형식입니다.");
                    $(this).val("");
                    return;
                }
            }
        });

     // 추가된 파일리스트삭제이미지 클릭 이벤트 주입
        $(fileLi).find("img").click(function() {
        	$(this).parent().remove();
        });
        $("#file-list").prepend(fileLi);
    }
}
//--------------------------------------------------------------------------------------------------------------//



</script>
<style>
#fileListDiv {height: 90px !important}
</style>
<div id="popup">
	<h2>첨부파일</h2>
	<div class="ar" style="padding: 0 10px 10px 10px;">
		<a class="button_file" href="#none" onclick="fn_fileFind(this)" id="fileSelectButton">파일선택</a>
	</div>
		<input type="hidden" name="fileSavePath" id ="fileSavePath" value="<c:out value="${fileSavePath}"/>" />
		<input type="hidden" name="fileGrpKey" value="<c:out value="${fileGrpKey}"/>" />
		<div id="fileListDiv">
            <ul id="file-list" style="height:65px;">
            <c:forEach var="file" items="${fileList}" varStatus="status">
				<input type="hidden" name="fileKey" value="<c:out value="${file.fileKey}"/>" />            
                <li>
                	<span class='fileName'>
                	<a href="#none" onclick="fn_fileDownload('<c:out value="${file.fileKey}"/>');"><c:out value="${file.orignlFileNm}"/></a>
                	</span>
                	<img id='delete' src='/images/sch/com/fm/delete.png' class ="deteBtn"  name="<c:out value="${file.fileKey}"/>"/>
                	<span class='fileSize'><c:out value="${file.fileSize}"/> bytes</span>
                	<div style='clear: both; height:0'></div>
                </li>
            </c:forEach>
            </ul>
		</div>
</div>
<script type="text/javascript">
	//파일 삭제
	$(document).on("click",".deteBtn",function(){
	  	 var fileKey = $(this).attr("name");
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: {
					fileKey : fileKey
				},
				url: "/common/fileDelete.do",
				success:function(data){
						alert("삭제되었습니다.");
					},
					error:function(data){
						alert("관리자에게 문의해주세요");
					}
			});
		 $(this).parent().remove();
	});
	
	//파일 다운로드
	function fn_fileDownload(fileKey){
		if(fileKey != "" || fileKey == null){
			location.href="/common/fileDownload.do?fileKey="+fileKey;	
		}
	};
</script>