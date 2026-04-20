<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link href="/css/sch/calendar/jquery-ui.css" rel="stylesheet">
<script type="text/javascript" src="/editor/sch/x_free/js/xfe_main.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/fileUpload.js"></script>
<link rel="stylesheet" href="/css/sch/com/loading.css" media="all">
<script type="text/javascript" src="/js/sch/co/na/loading.js"></script>
<style>
/* 위젯 레이어 */
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	height:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
	overflow: auto;
}
.imgClass{text-align:center};
</style>


<script language="javascript">
var file_name = "";
var popup;
function upload() {
	var url = "/sub/sch/common/vodPopup.html";
	popup = window.open(url,'_blank','width=660, height=300, toolbar=no, status=no, menubar=no, scrollbars=no, resizable=no');
}

function getData(qry) {
	var val = decodeURIComponent(qry);
		  var tmp = val.split("&");
		  tmp[0]= tmp[0].replace('http://vod.cne.go.kr:8000','https://vod.cne.go.kr:8443');
		  document.getElementById("vod_url").value = tmp[0];
		  document.getElementById("thumbnail_url").value = tmp[1];
		 $('#uploadCk').text("동영상 업로드 완료");
		  
		  popup.close();
}

</script>

<script>
$(document).ready(function() {
	$('#uploadCk').text("용량제한 : 100MB");
	$("#confmBeginDt, #confmEndDt").datepicker({
		 dateFormat: 'yy/mm/dd',
		 closeText: '닫기',
		 prevText: '이전 달',
		 nextText: '다음 달',
		 currentText: '오늘',
		 yearRange: 'c-100:c+10',
		 monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		 monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		 dayNames: ['일','월','화','수','목','금','토'],
		 dayNamesShort: ['일','월','화','수','목','금','토'],
		 dayNamesMin: ['일','월','화','수','목','금','토'],
		 weekHeader: 'Wk',
		 firstDay: 0,
		 isRTL: false,
		 buttonImageOnly: true, //이미지표시
		 showMonthAfterYear: true,
		 showButtonPanel: true, 
		 changeMonth: true, 
		 changeYear: true,
	 });
	
});


	$(function(){
		
		$('.xfeDesignFrame').attr('title','내용 입력');
		$('.xfeHtmlFrame').attr('title','HTML 내용 입력 ');
		$('.xfePreviewFrame').attr('title','미리보기 화면');	
	
		//공지설정
		$('.noticeSelect').click(function(){
			
			if ($(this).val() == 'Y'){
				$('#noticeDtDiv').show();
				$(".confmUseDt").hide();
			} else {
				$('#noticeDtDiv').hide();
				$(".confmUseDt").show();
			}
		});
		
		$('.nttInsert').click(function(){
			
			<%--개인정보수집 동의 --%>
			<c:if test="${RQbbsInfo.indvdlinfoColctAgreUseAt eq 'Y'}">
			if(!fnIndvdlinfoColctAgre()){
				alert("개인정보수집에 동의 후 등록이 가능합니다.");
				$("#indvdlinfoColctAgreUseAt2").focus();
				return;
			}
	 		</c:if>
	 		<%-- 제3자 정보제공 동의 --%>
	 		<c:if test="${RQbbsInfo.infoProvdAgreUseAt eq 'Y'}">
			if(!fnInfoProvdAgreUseAt()){
				alert("제3자 정보제공에 동의 후 등록이 가능합니다.");
				$("#infoProvdAgreUseAt2").focus();
				return;
			}
			</c:if>

			<c:choose>
			  <c:when test="${empty RQbbsAdit }">
			if($("#nttSj").valueEmpty()) {
	            alert("제목을 입력해주세요.");
	            $("#nttSj").focus();
	            return;
	        }	
			 </c:when>
			</c:choose>

			<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
				$('textarea[name=nttCn]').val(xfe.getBodyValue()); 
			</c:if>	
		
			//동영상 파일 요소체크
// 			if($("#vod_url").valueEmpty() || $("#thumbnail_url").valueEmpty()){
// 				alert("동영상을 업로드 해주세요.");
// 				return;
// 			}else{
				
				if($("#nttUpdateAt").val() == "Y"){
					alert("게시물이 등록중입니다.");
					return;
				}
				
				//승인 게시판 체크
				var confmUseAt = $("input[name=confmUseAt]").val();
				var alertTxt = "";
				if ( confmUseAt == 'Y') {
						alertTxt = "관리자 승인 후, 게시물이 등록됩니다.\n등록하시겠습니까?";
						
						if ($("#beginDt").val() == "" ) {
							 alert("시작일을 설정해주세요.");
							 $("#beginDt").focus();
							 return;
							
						}
						if ($("#endDt").val() =="" ) {
							alert("종료일을 설정해주세요.");
							 $("#endDt").focus();
							 return;					
						} 
						
						if ( $("#beginDt").val() >= $("#endDt").val() ){
							 alert("게시기간을 잘못설정하셨습니다.\n다시 확인해주세요.");
							 $("#beginDt").focus();
							 return;
						}
						
				} else {
					alertTxt = "등록하시겠습니까?";
				}
				
				//게시물 등록
				if (!confirm(alertTxt)){
					return;
				}
				
				// 등록체크
				$("#nttUpdateAt").val("Y");
				
				//html5 지원 여부 파악
				var formData = "";
				var formDataSize = 0;
				if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
					// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
					formData = new FormData($("#nttInsForm")[0]);
					for (key in formDataObj) {
						formData.append("file", formDataObj[key]);
						formDataSize += 1;
					}
				}else{
					formData = $("#nttInsForm").serialize();
				}
				
				if(formDataSize == 0){
					formData = null;
				}

				loadingStart();
				$("#nttInsForm").ajaxSubmit({
					formData : formData,
		            url: "/${ctx}/na/ntt/insertNttInfo.do",
		            dataType: "json",
		            async: true,
		            success: function(responseText, statusText){
		                var temp = responseText[0];
		                fn_saveSuccess(responseText); // <-- DB 처리
		                // 초기화
		                formDataObj = new Object();
		                formDataKeyindex = 0;
		            },error : function(responseText, statusText){
		            	loadingEnd();
		            	if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
		            		msg = responseText.responseJSON.resultMsg;
		            		privateInfoLimit(responseText.responseJSON.resultAt,msg);
		            	}else{
		            		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
		            		privateInfoLimit(responseText.resultAt,msg);
		            	}
		            	
					    $("#nttUpdateAt").val("N");
					}
		        });
				
// 			}
		
		});
		
		function fn_saveSuccess(result) {
			if(result.resultAt == "Y")
			{
				alert("등록이 완료되었습니다.");
				location.href="/${ctx}/na/ntt/selectNttList.do?bbsId="+result.bbsId+"${selHmpgId}";
			}
		}
		
		//이미지 파일 요소 체크
		$('#imgFile').on('change',function(){
			//파일 확장자 체크
			var imgFile = $(this).val();
			var index = imgFile.lastIndexOf('.');
			var extsn = imgFile.substring(index+1, imgFile.length);
			var chkExtsn = "|jpg|gif|bmp|jpeg|png|";
			if(chkExtsn.indexOf(extsn) == -1 ){
				alert("이미지 파일만 업로드 가능합니다.");
				$(this).val("");
				return;
			}else{
				
				//파일 용량 체크
				var imgfileSize = this.files[0].size;
				var fileLmttSize = $("#fileLmttSize").val();
				if( imgfileSize > 1024*1024*fileLmttSize ){
					alert("파일은 최대 "+fileLmttSize+"까지 업로드 가능합니다.");
					$(this).val("");
					return;
			    }
			}
		});
		
})
</script>

<%-- 개인정보수집 및  제3자 정보제공 --%>
<c:import url="/WEB-INF/jsp/nfu/sch/co/na/NttCommonAgre.jsp"/>

								<form name="nttInsForm" id="nttInsForm" method="post" enctype="multipart/form-data">
								<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
								<input type="hidden" name="clubHmpgId" value="<c:out value="${clubHmpgId}"/>" />
								<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
								<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
								<c:set var="upperSn" value="${RQupperNttSn }" />
								<c:if test="${empty upperSn }"><c:set var="upperSn" value="0" /></c:if>
								<input type="hidden" name="upperNttSn" value="<c:out value="${upperSn }"/>" />
								<input type="hidden" name="smsAt" value="N" />
								<input type="hidden" name="emailAt" value="N" />
								<input type="hidden" id="nttUpdateAt" value="N" />
								<input type="hidden" name="bbsTy" value="<c:out value="${RQbbsInfo.bbsTy }"/>" />
								<input type="hidden" id="fileLmttSize" value="<c:out value="${RQbbsInfo.fileLmttSize }"/>" />
								<input type="hidden" name="cvplAt" value="<c:out value="${RQbbsInfo.cvplAt }"/>" />
								<input type="hidden" name="confmUseAt" value="<c:out value="${RQbbsInfo.confmUseAt }"/>" />
								<input type="hidden" name="nttAnnymtyUseAt" value="<c:out value="${RQbbsInfo.annymtyUseAt }"/>" />
								<c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
									<input type="hidden" name="confmAt" value="N" />
								</c:if>
								<c:if test="${noticeAt eq 'N'}">
								<input type="hidden" name="noticeAt" value="N" />
								</c:if>
								<c:if test="${RQbbsInfo.secretUseAt eq 'N'}">
								<input type="hidden" name="secretAt" value="N" />
								</c:if>
								<input type="hidden" name="vod_url" id="vod_url" value="" />
								<input type="hidden" name="thumbnail_url" id="thumbnail_url"  value="" />
																<c:if test="${subjectBbsId != null}">
									<input type="hidden" name="subjectBbsId" value="<c:out value="${subjectBbsId }"/>" />
								</c:if>
								
								
								
									<div class="BD_table">
										<table>
											<caption><c:out value="${RQnttInfo.nttSj}"/> 글쓰기</caption>
											<colgroup>
												<col style="width: 15%;">
												<col>
											</colgroup>
											<tbody>
											<c:choose>
												<c:when test="${empty RQbbsAdit }">
												<tr>
													<th scope="row"><label for="nttSj">제목</label></th>
													<td>
														<input name="nttSj" id="nttSj" type="text" class="input_txt">
													</td>
												</tr>
												<tr>
													<td colspan="2">
															<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
															<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style='display:none;'></textarea>
															<div id='nttCn' style="display:inline-block"></div>
															<script type='text/javascript'>
																xfe = new XFE({
																basePath : '/editor/sch/x_free', 
																height:'400px'
															});
															xfe.render('nttCn');
															xfe.setBodyValue(nttInsForm.nttCn.value);
															</script>
															</c:if>
															<c:if test="${empty RQbbsInfo.editrUseAt || RQbbsInfo.editrUseAt eq 'N'}">
															<textarea name="nttCn" id="nttCn" class="write_txt setKorea" title="내용 입력"></textarea>
															</c:if>
													</td>
												</tr>
												</c:when>
											</c:choose>
											
											<c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
											  		<tr class="confmUseDt">
														<th scope="row"><label for="nttSj">게시기간 설정</label></th>
														<td>
															<input name="confmBeginDt" id="confmBeginDt" type="text" value="" placeHolder=" 시작일 설정 클릭" readOnly/>&nbsp;<strong>~</strong>&nbsp;
															<input name="confmEndDt" id="confmEndDt" type="text" value="" placeHolder=" 종료일 설정 클릭" readOnly/>
														</td>
													</tr>
											  	</c:if>
											  	
												<c:if test="${noticeAt eq 'Y'}">
												<tr>
													<th scope="row"><label for="nttSj">공지설정</label></th>
													<td>
														<input name="noticeAt" id="noticeAt1" type="radio" value="N" class="noticeSelect" checked/>설정안함
														<input name="noticeAt" id="noticeAt2" type="radio" value="Y" class="noticeSelect"/>공지설정 ( ※ 공지설정시 게시물 목록의 제일 상단에 표시됩니다. )
														<div id="noticeDtDiv" style="display:none;">
														<p class="bu_st1 mgl10 mgt10">기간설정 : 
															<input name="noticeBeginDt" type="text" id="beginDt" value="<c:out value="${RQnoticeSDt }"/>" readonly /> ~ 
															<input name="noticeEndDt" type="text" id="endDt" value="<c:out value="${RQnoticeYear }"/>/12/31" readonly />
														</p>
														</div>
													</td>
												</tr>
												</c:if>
												<c:if test="${RQbbsInfo.secretUseAt eq 'Y' && (RQbbsInfo.secretTy eq 'Y' || RQbbsInfo.secretTy eq null) }">
													<tr>
														<th scope="row"><label for="nttSj">비밀글설정  </label></th>
														<td>
														<input name="secretAt" id="secretAt1" type="radio" value="N" title="설정안함" checked/>설정안함
														<input name="secretAt" id="secretAt2" type="radio" value="Y" title="비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )"/>비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )
														</td>
													</tr>
												</c:if>
												<c:if test="${RQbbsInfo.secretUseAt eq 'Y' && RQbbsInfo.secretTy eq 'N' }">
													<tr>
															<th scope="row"><label for="nttSj">비밀글설정  </label></th>
															<td>
																<input name="secretAt" id="secretAt2" checked="checked" type="radio" value="Y" title="비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )"/>비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )
															</td>
														</tr>
												</c:if>
												<c:if test="${RQbbsInfo.clsdrUseAt eq 'Y'}">
												<tr>
													<th scope="row"><label for="nttSj">비공개 설정</label></th>
													<td>
														<input name="clsdrAt" id="clsdrAt1" type="radio" value="N" checked/>설정안함
														<input name="clsdrAt" id="clsdrAt2" type="radio" value="Y" />비공개설정 ( ※  비공개 설정시 게시글을 관리자 및 본인만 볼 수 있습니다. )
													</td>
												</tr>
												</c:if>				
												<c:if test="${RQbbsInfo.nuriUseAt eq 'Y'}">
													<tr>
														<th scope="row"><label for="nuriType">공공누리 타입</label></th>
														<td>
															<ul class="nuri_list">
																<c:forEach begin="1" end="4" varStatus="status">
																	<li>
																		<input name="nuriType" type="radio" id="nuriType_<c:out value="${status.count }"/> value="<c:out value="${status.count}"/>  <c:if test="${1 eq status.count }">checked</c:if> >
																		<label for="nuriType_<c:out value="${status.count }"/>"><img alt="본 저작물은 공공누리 <c:out value="${status.count}"/> 출처표시 조건에 따라 이용할 수 있습니다." src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opentype0<c:out value="${status.count}"/>.png"></label>
																	</li>
																</c:forEach>
																<li>
																	<input name="nuriType" type="radio" id="nuriType_9" value="9" >
																	<label for="nuriType_9"><img alt="본 저작물은 공공누리 9 출처표시 조건에 따라 이용할 수 있습니다." src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opentype09.png"></label>
																</li>
																<li>
																	<input name="nuriType" type="radio" id="nuriType_0" value="0">
																	<label for="nuriType_0"><img alt="자유이용 불가" src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode0.jpg"></label>
																</li>
															</ul>
														</td>
													</tr>
												</c:if>												
												<tr>
													<th scope="row">동영상</th>	
													<td>
														 <span class="btn btn_sky"><a href="javascript:upload();" class="common_color_white">동영상업로드</a></span>
														 &nbsp;&nbsp;&nbsp;<span id="uploadCk" name="uploadCk"></span>
													</td>
												</tr>
												<tr class="fileUploadTr" id="fileUploadTr">
													<td colspan="2">
														<c:import url="/common/nttFileUpload.do">
					                                    	<c:param name="nttIns" value="Y"/> 
					                                    	<c:param name="fileLmttSize" value="${RQbbsInfo.fileLmttSize}"/> 
					                                    	<c:param name="bbsTy" value="${RQbbsInfo.bbsTy}"/> 
					                                    	<c:param name="atchmnflExtsn" value="${RQbbsInfo.atchmnflExtsn}"/>
					                                    	<c:param name="fileMxmCo" value="${RQbbsInfo.fileMxmCo}"/>
					                                    </c:import>
					                                    <div class="progress">
															<div class="bar"></div>
															<div class="percent">0%</div>
														</div>
													</td>
												</tr>
												<jsp:include page="./inc/ntcePd.jsp"></jsp:include>
											</tbody>
										</table>
									</div>
									
									<!-- 버튼 -->
									<div class="btn_st ar mgt20">
										<a href="javascript:" title="저장" class="blue nttInsert">저장</a>
										<a href="/<c:out value="${ctx }"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId }"/>${selHmpgId}" title="취소" class="black">취소</a>
									</div>
									<!-- //버튼 -->
									
								</form>
								
								
