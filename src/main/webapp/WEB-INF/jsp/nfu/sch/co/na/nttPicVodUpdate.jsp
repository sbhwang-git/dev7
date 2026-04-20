<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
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

	function decodeHtml(html) {
	  const txt = document.createElement("textarea");
	  txt.innerHTML = html;
	  return txt.value;
	}
	$(function(){
		$('#uploadCk').text("용량제한 : 100MB");
		$('.xfeDesignFrame').attr('title','내용 입력');
		$('.xfeHtmlFrame').attr('title','HTML 내용 입력 ');
		$('.xfePreviewFrame').attr('title','미리보기 화면');	
		
	
		$('.noticeSelect').click(function(){
			if($(this).val() == 'Y'){
				$('#noticeDtDiv').show();
			} else {
				$('#noticeDtDiv').hide();
			}
		});
		$('.nttUpdate').click(function(){
			
			<%--개인정보수집 동의 --%>
			<c:if test="${RQbbsInfo.indvdlinfoColctAgreUseAt eq 'Y'}">
			if(!fnIndvdlinfoColctAgre()){
				alert("개인정보수집에 동의 후 수정이 가능합니다.");
				$("#indvdlinfoColctAgreUseAt2").focus();
				return;
			}
	 		</c:if>
	 		<%-- 제3자 정보제공 동의 --%>
	 		<c:if test="${RQbbsInfo.infoProvdAgreUseAt eq 'Y'}">
			if(!fnInfoProvdAgreUseAt()){
				alert("제3자 정보제공에 동의 후 수정이 가능합니다.");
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
		


				
			if($("#nttUpdateAt").val() == "Y"){
				alert("게시물이 수정중입니다.");
				return;
			}
			
			//승인 게시판 체크
			var confmUseAt = $("input[name=confmUseAt]").val();
			var noticeUseAt = $("input[name=noticeAt]:checked").val();
			var noticeAt = "<c:out value="${noticeAt}"/>";
			if ( noticeAt == "N") {
					noticeUseAt = "N";
			} else {
				noticeUseAt = $("input[name=noticeAt]:checked").val();
			}
			var alertTxt = "";
				
					if ( noticeUseAt == "N") {
						if ( confmUseAt == 'Y') {
							alertTxt = "수정하시겠습니까?";
							
							if ($("#confmBeginDt").val() == "" ) {
								 alert("시작일을 설정해주세요.");
								 $("#confmBeginDt").focus();
								 return;
								
							}
							if ($("#confmEndDt").val() =="" ) {
								alert("종료일을 설정해주세요.");
								 $("#confmEndDt").focus();
								 return;					
							} 
							
							if ( $("#confmBeginDt").val() >= $("#confmEndDt").val() ){
								 alert("게시기간을 잘못설정하셨습니다.\n다시 확인해주세요.");
								 $("#confmBeginDt").focus();
								 return;
							}
							
						} else {
							alertTxt = "수정하시겠습니까?";
						}
						
						
					} else {
						alertTxt = "수정하시겠습니까?";
					}
			
			if (!confirm(alertTxt)){
				return;
			}
			
			// 수정체크
		    $("#nttUpdateAt").val("Y");
		    
			//html5 지원 여부 파악
			var formData = "";
			var formDataSize = 0;
			if (fn_html5Support() && fn_FormDataSupport("nttVodUpdateForm")) {
				// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
				var formDataObj = new Object();
				formData = new FormData($("#nttVodUpdateForm")[0]);
				for (key in formDataObj) {
					formData.append("file", formDataObj[key]);f
					formDataSize += 1;
				}
			}else{
				formData = $("#nttVodUpdateForm").serialize();
			}
			
			if(formDataSize == 0){
				formData = null;
			}
			loadingStart();
			$("#nttVodUpdateForm").ajaxSubmit({
				formData : formData,
	            url: "/${ctx}/na/ntt/updateNttInfo.do",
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
			
		
		});
		
		function fn_saveSuccess(result) {
			if(result.resultAt == "Y")
			{
				alert("완료되었습니다.");
				location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId="+result.bbsId+"<c:out value="${selHmpgId}"/>&currPage=<c:out value="${param.currPage}"/>";
			}
		}
})

	//취소
	function goBack(){
		$("#nttVodUpdateForm").attr('action',"/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do").submit();
	}
</script>

<%-- 개인정보수집 및  제3자 정보제공 --%>
<c:import url="/WEB-INF/jsp/nfu/sch/co/na/NttCommonAgre.jsp"/>

							<form name="nttVodUpdateForm" id="nttVodUpdateForm" method="post" enctype="multipart/form-data">
								<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
								<input type="hidden" name="clubHmpgId" value="<c:out value="${clubHmpgId}"/>" />
								<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
								<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>" />
								<input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }" />" />
								<input type="hidden" name="bbsTy" value="<c:out value="${RQbbsInfo.bbsTy }"/>" />
								<input type="hidden" id="fileLmttSize" value="<c:out value="${RQbbsInfo.fileLmttSize }"/>" />
								<input type="hidden" name="currPage" value="<c:out value="${param.currPage}"/>" />
								<c:set var="upperSn" value="${RQupperNttSn }" />
								<c:if test="${empty upperSn }"><c:set var="upperSn" value="0" /></c:if>
								<input type="hidden" name="upperNttSn" value="<c:out value="${RQnttInfo.upperNttSn }"/>" />
								<input type="hidden" name="cvplAt" value="<c:out value="${RQbbsInfo.cvplAt }"/>" />
								<input type="hidden" name="smsAt" value="N" />
								<input type="hidden" name="emailAt" value="N" />
								<input type="hidden" id="nttUpdateAt" value="N" />
								<c:if test="${noticeAt eq 'N'}">
								<input type="hidden" name="noticeAt" value="N" />
								</c:if>
								<c:if test="${RQbbsInfo.secretUseAt eq 'N'}">
								<input type="hidden" name="secretAt" value="N" />
								</c:if>
								<input type="hidden" name="vod_url" id="vod_url" value="<c:out value='${RQnttInfo.aditCol2 }' />" />
								<input type="hidden" name="thumbnail_url" id="thumbnail_url"  value="<c:out value='${RQnttInfo.aditCol1 }' />" />
									<div class="BD_table">
										<table>
											<caption><c:out value="${RQnttInfo.nttSj }"/> 수정 </caption>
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
														<input name="nttSj" id="nttSj" type="text" value="<c:out value="${RQnttInfo.nttSj }"/>" class="input_txt">
													</td>
												</tr>
												<tr>
														<td colspan="2">
																	<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
																	<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style='display:none;'><c:out value="${RQnttInfo.nttCn }"/></textarea>
																	<div id='nttCn' style="display:inline-block"></div>
																	<script type='text/javascript'>
																		xfe = new XFE({
																		basePath : '/editor/sch/x_free', 
																		height:'400px'
																	});
																	xfe.render('nttCn');
																	xfe.setBodyValue(decodeHtml(nttVodUpdateForm.nttCn.value));
																	</script>
																	</c:if>
																	<c:if test="${empty RQbbsInfo.editrUseAt || RQbbsInfo.editrUseAt eq 'N'}">
																	<textarea name="nttCn" id="nttCn" class="write_txt setKorea" title="내용 입력"><c:out value="${RQnttInfo.nttCn }"/></textarea>
																	</c:if>
															</td>
												</tr>
												</c:when>
											</c:choose>
												<c:if test="${noticeAt eq 'Y'}">
												<tr>
													<th scope="row"><label for="nttSj">공지설정</label></th>
													<td>
														<input name="noticeAt" id="noticeAt1" type="radio" value="N" class="noticeSelect" <c:if test="${RQnttInfo.noticeAt eq 'N' }">checked</c:if> readonly/>설정안함
														<input name="noticeAt" id="noticeAt2" type="radio" value="Y" class="noticeSelect" <c:if test="${RQnttInfo.noticeAt eq 'Y' }">checked</c:if> readonly/>공지설정 ( ※ 공지설정시 게시물 목록의 제일 상단에 표시됩니다. )
														<div id="noticeDtDiv" <c:if test="${RQnttInfo.noticeAt eq 'N' }">style="display:none;"</c:if>>
														<p class="bu_st1 mgl10 mgt10">기간설정 : 
															<c:set var="noticeBeginDt" value="${RQnttInfo.noticeBeginDt} "/>
															<c:if test="${fn:length(noticeBeginDt) >= 10 }">
																<c:set var="noticeBeginDt" value="${fn:substring(noticeBeginDt,0,10)}"/>
															</c:if>
															<c:set var="noticeEndDt" value="${RQnttInfo.noticeEndDt} "/>
															<c:if test="${fn:length(noticeEndDt) >= 10 }">
																<c:set var="noticeEndDt" value="${fn:substring(noticeEndDt,0,10)}"/>
															</c:if>
															<input name="noticeBeginDt" id="beginDt" type="text" value="<c:out value="${noticeBeginDt}"/>"  readonly /> ~ 
															<input name="noticeEndDt" id="endDt" type="text" value="<c:out value="${noticeEndDt}"/>" readonly />
														</p>
														</div>
													</td>
												</tr>
												</c:if>
												<c:if test="${RQbbsInfo.clsdrUseAt eq 'Y'}">
												<tr>
													<th scope="row"><label for="nttSj">비공개 설정</label></th>
													<td>
														<input name="clsdrAt" id="clsdrAt1" type="radio" value="N" <c:if test="${RQnttInfo.clsdrAt eq 'N' }">checked</c:if>/>설정안함
														<input name="clsdrAt" id="clsdrAt2" type="radio" value="Y" <c:if test="${RQnttInfo.clsdrAt eq 'Y' }">checked</c:if>/>비공개설정 ( ※  비공개 설정시 게시글을 관리자 및 본인만 볼 수 있습니다. )
													</td>
												</tr>
												</c:if>													
												<c:if test="${RQbbsInfo.secretUseAt eq 'Y'}">
												<c:if test="${RQbbsInfo.secretUseAt eq 'Y' && (RQbbsInfo.secretTy eq 'Y' || RQbbsInfo.secretTy eq null) }">
														<tr>
															<th scope="row"><label for="nttSj">비밀글설정  </label></th>
															<td>
															<input name="secretAt" id="secretAt1" type="radio" value="N" <c:if test="${RQnttInfo.secretAt eq 'N' }">checked</c:if> title="설정안함"/>설정안함
														<input name="secretAt" id="secretAt2" type="radio" value="Y" <c:if test="${RQnttInfo.secretAt eq 'Y' }">checked</c:if> title="비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )" />비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )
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
														
												
												
												</c:if>
												<c:if test="${RQbbsInfo.nuriUseAt eq 'Y'}">
													<tr>
														<th scope="row"><label for="nuriType">공공누리 타입</label></th>
														<td colspan="3">
															<ul class="nuri_list">
																<c:forEach begin="1" end="4" varStatus="status">
																	<li>
																		<input name="nuriType" type="radio" id="nuriType_${status.count }" value="${status.count}" <c:if test="${RQnttInfo.nuriType eq status.count }">checked</c:if>>
																		<label for="nuriType_${status.count }"><img alt="본 저작물은 공공누리 ${status.count} 출처표시 조건에 따라 이용할 수 있습니다." src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opentype0${status.count}.png"></label>
																	</li>
																</c:forEach>
																<li>
																	<input name="nuriType" type="radio" id="nuriType_9" value="9" <c:if test="${RQnttInfo.nuriType eq 9 }">checked</c:if>>
																	<label for="nuriType_9"><img alt="본 저작물은 공공누리 9 출처표시 조건에 따라 이용할 수 있습니다." src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opentype09.png"></label>
																</li>
																<li>
																	<input name="nuriType" type="radio" id="nuriType_0" value="0"<c:if test="${RQnttInfo.nuriType eq 0 }">checked</c:if>>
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
				                                    	<c:param name="fileLmttSize" value="${RQbbsInfo.fileLmttSize}"/>
				                                    	<c:param name="atchmnflExtsn" value="${RQbbsInfo.atchmnflExtsn}"/>
					                                    <c:param name="fileMxmCo" value="${RQbbsInfo.fileMxmCo}"/> 
				                                    	<c:param name="bbsTy" value="${RQbbsInfo.bbsTy}"/> 
				                                    </c:import>
				                                    <div class="progress">
														<div class="bar"></div>
														<div class="percent">0%</div>
													</div>
												</tr>
												<jsp:include page="./inc/ntcePd.jsp"></jsp:include>
											</tbody>
										</table>
									</div>
									
									<!-- 버튼 -->
									<div class="btn_st ar mgt20">
										<a href="javascript:" title="글쓰기" class="blue nttUpdate">수정</a>
										<a href="javascript:" onClick = 'goBack()' title="목록" class="black">취소</a>
									</div>
									<!-- //버튼 -->
									
								</form>
								
								
