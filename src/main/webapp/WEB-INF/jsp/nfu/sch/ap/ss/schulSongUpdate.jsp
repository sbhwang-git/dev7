<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<!-- 컨테이너 -->
<div class="sub_content">
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>
	<!-- 서브콘텐츠 -->
		<h4 class="tit1 mgt30">교가 수정</h4>
		<form name="updateForm" id="updateForm" enctype="multipart/form-data" method="post">
		<input type="hidden" id="schulSongSn" name="schulSongSn" value="<c:out value="${schulSongInfo.schulSongSn}"/>">
		<input type="hidden" name="schulImgId" value="<c:out value="${schulSongInfo.imageId}"/>">
		<input type="hidden" name="schulAudId" id="schulAudId" value="<c:out value="${schulSongInfo.musicId}"/>">
		<input type="hidden" id="fileId" name="fileId" value="">
		<input type="hidden" name="sysId" value="<c:out value="${schulSongMap.sysId}"/>" >
		<input type="hidden" name="sysNm" value="<c:out value="${schulSongMap.sysNm}"/>" >
		<input type="hidden" id="imgAllowExt" value="<c:out value="${schulSongMap.imgAllowExt}"/>" >
		<input type="hidden" id="audioAllowExt" value="<c:out value="${schulSongMap.audioAllowExt}"/>" >
		<input type="hidden" id="newFileAt" name="newFileAt" value="N">

			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row" class="ac">홈페이지</th>
						<td>
							<c:out value="${schulSongMap.sysNm}"/>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>악보 </th>
						<td>
							<img src="<c:out value="${imgInfo.filePath}"/>" width="200px" height="200px" alt="<c:out value="${imgInfo.orignlFileNm  }"/>" />
							<br><br>
							<a href="javascript:" id = 'fileDownBtn' onclick="fileDownload('<c:out value="${schulSongInfo.imageId}" escapeXml='false'/>')"  class="btn_M btn_green">악보다운로드</a>
							<br><br>	
							<input type="hidden"  name="imgChk" id = 'imgChk'  value="N" alt="악보를 업로드 해주세요">
							<input type="file" id="imageFile" name="file/1"/>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">음원</th>
						<td>
							<a href="javascript:" id = 'fileDownBtn' onclick="fileDownload('<c:out value="${schulSongInfo.musicId}" escapeXml='false'/>')" ><c:out value="${musicInfo.orignlFileNm}" escapeXml='false'/></a>
							
							<c:if test="${musicInfo ne null}">
							<input type="hidden" name="fileGrpKey" value="<c:out value="${musicInfo.fileGrpKey}"/>">
							<input type="hidden" name="fileKey" value="<c:out value="${musicInfo.fileKey}"/>">
							<!-- form action 값이 없어 updateSchulSongPage.do가 두 번 호출되는 현상 방지를 위해 button type 지정 -->
							&nbsp;&nbsp;&nbsp;	<button type="button"  id ='fileDel' class="btn_S btn_red">음원삭제</button> 
							</c:if>
							<br><br>
							<input type="hidden"  name="audChk" id = 'audChk'  value="N">
							<input type="file" id="musicFile" name="file/2"/>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>가사</th>
						<td>
							<textarea name='wsfs' id ='wsfs' cols='45' rows='3' maxlength='300' style='width: 100%'><c:out value='${schulSongInfo.wsfs}' /></textarea>
						</td>
					</tr>
				</tbody>
			</table>
			
			<div class="ar mgt20">
				<a href="javascript:void(0);" title="수정" class="btn btn_yellow updateBtn">수정</a> 
				<jsp:include page="../inc/incListBtn.jsp" >
					<jsp:param name="is_cancel_avail" value="<c:out value="${schulSongMap.isCombine}"/>" />
					<jsp:param name="form_name" value="updateForm" />
					<jsp:param name="form_action" value="/apple/ss/schulSong/selectSchulSongSmList.do" />
					<jsp:param name="btn_name" value="목록" />
				</jsp:include>
			</div>
			
		</form>
</div>
<script type="text/javascript" src="/js/sch/ap/ss/ss.js"></script>
<script type="text/javascript">

	//취소
	$(document).on("click", ".backBtn", function() {
		if (!confirm("취소하시겠습니까?")) return;
		$("#updateForm").attr('action', '/apple/ss/schulSong/selectSchulSongList.do').submit();
	});
	
	$(function() {
		
		$("#fileDel").on("click",function (e) {
			e.preventDefault();
			
			$.ajax({
				   type : "post",
				  	 data : $("#updateForm").serialize(),
					 url : "/apple/ss/schulSong/deleteMusicFile.do",
				dataType : "json",
					
					success : function(result) {
				 		if ( result >= 1) {
							alert("완료되었습니다.");
							$("#updateForm").attr('action', '/apple/ss/schulSong/selectSchulSongList.do').submit();
				 			
				 		} else {
				 			alert("오류발생 관리자에게 문의해주세요");	
				 		}
				 									
					},
			   error : function(result) {
						alert("오류발생 관리자에게 문의해주세요");
					}
					
				});
		});	
		
		var domEleArray = [$('#imageFile').clone()]; // 원본 복사
		var domEleArray2 = [$('#musicFile').clone()]; // 원본 복사
		
		//파일 확장자 체크
		$("#imageFile").on("change", function () {

		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
// 		    	 $("#imageFile").val("");
		    	 domEleArray[1] = domEleArray[0].clone(true); // 쌔거(0번) -> 복사(1번)
		    	 $('#imageFile').replaceWith(domEleArray[1]);
		    	 
		    } else {
		    	$("#newFileAt").val("Y");
		    	$("#imgChk").val("Y");
		    }



		});
		
		//파일 확장자 체크
		$("#musicFile").on("change", function () {

		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#audioAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("음원 파일을 올려주세요.");
// 		    	 $("#musicFile").val("");
		    	 domEleArray2[1] = domEleArray2[0].clone(true); // 쌔거(0번) -> 복사(1번)
		    	 $('#musicFile').replaceWith(domEleArray2[1]);
		    } else {
		    	$("#newFileAt").val("Y");
		    	$("#audChk").val("Y");
		    }

		});
		
	});
	
	//파일 다운로드
	function fileDownload(fileId){ 
		$("#fileId").val(fileId);
		  $("#updateForm").attr('action','/apple/ss/schulSong/downloadSchulSongFile.do').submit();
	}
	
	//수정
	$(document).on(	"click", ".updateBtn", function() {
					
		var imageFile = $("#imageFile").val();
		var imgChk = $("#imgChk").val();
		var musicFile = $("#musicFile").val();
		
		switch (ss.chckSong() ) {
			case false:
				return;
		}
		
		if (!confirm("수정하시겠습니까?")) return;
			
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			$("#updateForm").ajaxSubmit({
					data : $("#updateForm").serialize(),
					 url : "/apple/ss/schulSong/updateSchulSong.do",
				dataType : "json",
				   async : true,
				 success : function(result) {
					 		
					 		if ( result >= 1) {
					 			
								alert("완료되었습니다.");
								$("#updateForm").attr('action', '/apple/ss/schulSong/selectSchulSongList.do').submit();
					 			
					 		} else {
					 			alert("오류발생 관리자에게 문의해주세요");	
					 		}
					 				
							
						},
				   error : function(result) {
							alert("오류발생 관리자에게 문의해주세요");
						}
			});

 	});
</script>