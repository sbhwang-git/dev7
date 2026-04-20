<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script src="/js/sch/calendar.js"></script>
<script src="/js/sch/web/common/select2_4.0/select2.js"></script>
<link href="/css/sch/com/jquery/select2_4.0/select2.css" rel="stylesheet" type="text/css" >
<style>
.select2-container{z-index: 10000000 !important;}
</style>
<script type="text/javascript">
$(function(){
	
	$(".sysWidgBbsTy").change(function () {
		var widgSn = $(this).attr("data-id");
		var widgTy = $(this).val();
		if(widgTy =="BBS"){
			$(".widgBbs"+widgSn).show();
		}else{
			$(".widgBbs"+widgSn).hide();
		}
	})
	$('select[name="bbsId"]').each(function() {
		$(this).select2();
	});
 	$('select[name="menuId"]').each(function() {
		$(this).select2();
 	});
 	
 	$(document).on('change','.sysWidgTyChg',function(){
 		value = $(this).val();
 		if(value == "LINK"){
 			$(".sysWidgLink").removeClass("common_display_none");
 		}else{
 			$(".sysWidgLink").addClass("common_display_none");
 		}
 	});
 	
 	var widgSn = "${RSwidgInfo.widgSn}";
 	var sysWidgTy = "${RSwidgInfo.sysWidgTy}";
 	var widgSnEXCP = ",923,935,943,951,959,967,975,983,991,999,1008,1016,1024,1032,1040,1048,1056,1064,1072,1080,1088,1096,1104,1112,1120,1128,1136,1144,1152,1160,1207,1214,1221,1228,1235,1242,1249,1256,1263,1270,1287,1295,1305,1317,1319,1327,1339,1345,1355,1366,1374,1378,1389,1412,1415,1432,1442,1451,1460,1463,";
 	if(widgSnEXCP.indexOf(","+widgSn+",") > -1){
 		if(sysWidgTy == "HTML"){
 		$(".widgFormDiv").hide();
 	 	}else{
 	 		$(".iconTr").hide();
 	 	}
 	}
 
})
</script>
	<input type="hidden" id="check" />
	<input type="hidden" id="iconcheck" />
	<input type="hidden" id="currWidgSn" />
	<c:set var ="widgSn" value=",923,935,943,951,959,967,975,983,991,999,1008,1016,1024,1032,1040,1048,1056,1064,1072,1080,1088,1096,1104,1112,1120,1128,1136,1144,1152,1160,1207,1214,1221,1228,1235,1242,1249,1256,1263,1270,1287,1295,1305,1317,1319,1327,1339,1345,1355,1366,1374,1378,1389,1412,1415,1432,1442,1451,1460,1463,"/>
	<c:set var ="widgSn1" value=",${RSwidgInfo.widgSn },"/>
	<c:set var ="widgSnCk" value="N"/>
	<c:if test="${fn:contains(widgSn,widgSn1)}">
	<c:set var ="widgSnCk" value="Y"/>
	</c:if>
<%-- Map RSwidgInfo, Map RSwidgDetailInfo, List RSwidgDetailList --%>
<c:if test="${widgSnCk eq 'Y'}">
	<form name="widgForm" id="widgForm" method="post" enctype="multipart/form-data">
	<input type="hidden" name="sysId" id="sysId" value="${widgInfoRetMap.sysId }" />
	<input type="hidden" name="sysWidgSn" id="sysWidgSn" value="${RSwidgInfo.sysWidgSn }" />	
	<input type="hidden" name="sysWidgDetailSn" id="sysWidgDetailSn" value="${RSwidgDetailInfo.sysWidgDetailSn }" >
	<input type="hidden" name="sysWidgDetailOrdr" id="sysWidgDetailOrdr" value="${RSwidgDetailInfo.sysWidgDetailOrdr }" >
	<input type="hidden" name="sysWidgDetailSttus" id="sysWidgDetailSttus" value="${RSwidgDetailInfo.sysWidgDetailSttus }" >
	<input type="hidden" name="widgSn" value="${RSwidgInfo.widgSn }">
	<input type="hidden" id="valueEmptyCheck" value="Y">
		<div class="BD_table">
		<table>
		<tr>
						<th>콘텐츠 타입</th>
						<td>
							<select name="upperSysWidgTy" id="htmlSysWidgTy" class="htmlSysWidgTy" style="width: 70%;">
								<option value="LINK" <c:if test="${RSwidgInfo.sysWidgTy eq 'LINK'}">selected</c:if> >바로가기링크</option>
								<option value="HTML" <c:if test="${RSwidgInfo.sysWidgTy eq 'HTML'}">selected</c:if> >학급관리</option>
							</select>
						</td>
						
						</tr>
		</table>
		<div class="mgt10 ar">
		<button type="button" class="btn btn_yellow updateDetailInfo">수정</button>
	</div>
	</div>
	</form>
	</c:if>
<c:if test="${RSwidgDetailCo > 1 }">
	<c:import url="sysWidgInsertInfo.jsp" />  
</c:if>
	<h3 class="tit3 widgFormDiv">콘텐츠 목록</h3>
	<c:choose>
		<c:when test="${RSwidgDetailCo eq '1' }">
	<form name="widgForm" id="widgForm" method="post" enctype="multipart/form-data">
	<input type="hidden" name="sysId" id="sysId" value="${widgInfoRetMap.sysId }" />
	<input type="hidden" name="sysWidgSn" id="sysWidgSn" value="${RSwidgInfo.sysWidgSn }" />	
	<input type="hidden" name="sysWidgDetailSn" id="sysWidgDetailSn" value="${RSwidgDetailInfo.sysWidgDetailSn }" >
	<input type="hidden" name="sysWidgDetailOrdr" id="sysWidgDetailOrdr" value="${RSwidgDetailInfo.sysWidgDetailOrdr }" >
	<input type="hidden" name="sysWidgDetailSttus" id="sysWidgDetailSttus" value="${RSwidgDetailInfo.sysWidgDetailSttus }" >
	<input type="hidden" name="widgSn" value="${RSwidgInfo.widgSn }">
	<input type="hidden" id="valueEmptyCheck" value="Y">
	<div class="BD_table">
		<table>
			<caption>제목, 링크, 타입을 입력할 수 있습니다.</caption>
			<colgroup>
				<col style="width: 15%;">
				<col>
			</colgroup>
			<tbody>
			<c:if test="${RSwidgInfo.widgSn ne '888' && RSwidgInfo.widgSn ne '646' }">
			
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'LINK'}">
						<c:choose>
								<c:when test="${RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>		
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2" type="text" class="input_txt" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData3">텍스트3</label></th>
					<td>
						<input name="textData3" id="textData3" type="text" class="input_txt" value="${RSwidgDetailInfo.textData3 }">
					</td>
				</tr>	
								</c:when>
								<c:when test="${RSwidgInfo.widgTy eq 'TEXT2' || RSwidgInfo.widgTy eq 'BASIC2' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2" type="text" class="input_txt" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>				
								</c:when>
									<c:when test="${RSwidgInfo.widgTy eq 'D-DAY'}">
									<tr>
										<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
										<td>
											<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
										</td>
									</tr>	
									<tr>
										<th scope="row"><label for="endDt">D-DAY 날짜</label></th>
										<td>
											<input name="textData1" id="endDt" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }" readonly>
										</td>
									</tr>	
									</c:when>
									<c:when test="${RSwidgInfo.widgTy eq 'TEXT'|| RSwidgInfo.widgTy eq 'BASIC'}">
										<tr>
											<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
											<td>
												<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
											</td>
										</tr>
										<tr>
											<th scope="row"><label for="textData1">텍스트1</label></th>
											<td>
												<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
											</td>
										</tr>	
									</c:when>
								
								<c:otherwise>
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>								
								</c:otherwise>
						</c:choose>
						<c:if test="${RSwidgInfo.widgTy ne 'D-DAY'}">
				<tr>
					<th scope="row"><label for="sysWidgDetailUrl">링크</label></th>
					<td>
						<input name="sysWidgDetailUrl" id="sysWidgDetailUrl" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailUrl }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="sysWidgDetailTrgt">새창여부</label></th>
					<td>
						<select name="sysWidgDetailTrgt" id="sysWidgDetailTrgt">
							<option value="_blank" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_blank' }">selected</c:if>>새창</option>
							<option value="_self" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_self' }">selected</c:if>>기본</option>
						</select>
					</td>
				</tr>	
						</c:if>
						<c:if test="${RSwidgInfo.widgTy eq 'BASIC' || RSwidgInfo.widgTy eq 'BASIC2' || RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr >
					<th scope="row"><label for="sysWidgDetailIcon">아이콘</label></th>
					<td>
						<input name="sysWidgDetailIcon" id="sysWidgDetailIcon${RSwidgDetailInfo.sysWidgDetailSn }" type="hidden" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
						<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpth${RSwidgDetailInfo.sysWidgDetailSn }" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
						<img id="icon${RSwidgDetailInfo.sysWidgDetailSn }" src="${RSwidgDetailInfo.sysWidgDetailFlpth }" alt="" />
						<button type="button" class="btn_M btn_green selectIcon" data-id="${widgInfoRetMap.sysId }" data-icon="${RSwidgDetailInfo.sysWidgDetailSn }">아이콘선택</button>
					</td>
				</tr>
						</c:if>
						
						
					</c:when>
					<c:otherwise>
						<input name="sysWidgDetailUrl" id="sysWidgDetailUrl" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailUrl }">
						<input name="sysWidgDetailTrgt" id="sysWidgDetailTrgt" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTrgt }">
						<input name="sysWidgDetailIcon" id="sysWidgDetailIcon" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
					</c:otherwise>
				</c:choose>
				</c:if>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'IMG' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailAlt">이미지등록</label></th>
					<td>
						<img src="${RSwidgDetailInfo.sysWidgDetailFlpth }" id="newImagePreview" alt="" style="width:100%;">
						<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpth" class="widgData" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
						<div class="mgt20">
							<input type="file" name="file" id="imageUpload" >
							<button type="button" class="btn_S btn_yellow uploadOneNewImage">이미지 변경</button>
						</div>
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="sysWidgDetailAlt">대체텍스트</label></th>
					<td>
						<input name="sysWidgDetailAlt" id="sysWidgDetailAlt" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailAlt }">
					</td>
				</tr>
						<c:choose>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2" type="text" class="input_txt" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData3">텍스트3</label></th>
					<td>
						<input name="textData3" id="textData3" type="text" class="input_txt" value="${RSwidgDetailInfo.textData3 }">
					</td>
				</tr>							
							</c:when>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC2' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2" type="text" class="input_txt" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>
							</c:when>
							<c:otherwise>
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>			
							</c:otherwise>
						</c:choose>
					</c:when>
					<c:otherwise>
						<input name="sysWidgDetailAlt" id="sysWidgDetailAlt" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailAlt }">
					</c:otherwise>
				</c:choose>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'BBS' }">
						<c:if test="${RSwidgInfo.widgTy eq 'BASIC'}">
					<tr>
					<th scope="row">타입</th>
					<td>
						<select name="sysWidgBbsTy" id="sysWidgBbsTy" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn } sysWidgBbsTy" data-id="${RSwidgDetailInfo.sysWidgDetailSn }">
						
							<option value="BBS" <c:if test="${RSwidgDetailInfo.sysWidgBbsTy eq 'BBS'}">selected</c:if>>게시판</option>
							<option value="COLCT" <c:if test="${RSwidgDetailInfo.sysWidgBbsTy eq 'COLCT'}">selected</c:if>>모아보기</option>
						</select>
					</td>
				</tr>	
				</c:if>
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="menuId">연결메뉴</label></th>
					<td>
						<select name="menuId" id="menuId" style="width: 70%;">
							<option value="0">메뉴 선택</option>
						<c:forEach var="itm" items="${RSmenuList }" varStatus="status1">
							<option value="${itm.menuId }" <c:if test="${itm.menuId eq RSwidgDetailInfo.menuId }">selected</c:if>>${itm.menuNm }(메뉴 위치 - ${itm.menuNavi}, 메뉴 번호 - ${itm.menuId }<c:if test="${itm.menuTy eq 'BBS'}">, 게시판 번호 - ${itm.cntntsId }</c:if>)</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				<tr class="widgBbs${RSwidgDetailInfo.sysWidgDetailSn }" <c:if test="${RSwidgDetailInfo.sysWidgBbsTy eq 'COLCT'}">style="display:none;"</c:if>>
					<th scope="row"><label for="bbsId">연결게시판</label></th>
					<td>
						<select name="bbsId" id="bbsId" style="width: 70%;">
							<option value="0">게시판 선택</option>
						<c:forEach var="itm" items="${RSbbsList }" varStatus="status2">
							<option value="${itm.bbsId }" <c:if test="${itm.bbsId eq RSwidgDetailInfo.bbsId }">selected</c:if>>${itm.bbsSj}(게시판 번호 - ${itm.bbsId })</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				<c:if test="${RSwidgInfo.widgTy ne 'NEWS'}">
				<tr>
					<th scope="row"><label for="sysWidgDetailCo">게시물표시갯수</label></th>
					<td>
						<input name="sysWidgDetailCo" id="sysWidgDetailCo" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" type="number"  min="1" max="10" value="${RSwidgDetailInfo.sysWidgDetailCo}"/>
					</td>
				</tr>
				</c:if>
				<tr>
					<th scope="row"><label for="sysWidgDetailTy">게시물 출력타입</label></th>
					<td>
						<select name="sysWidgDetailTy" id="sysWidgDetailTy">
							<option value="BASIC" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'BASIC' }">selected</c:if>>텍스트</option>
							<option value="PIC" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'PIC' }">selected</c:if>>사진(사진+제목)</option>
							<option value="GAL" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'GAL' }">selected</c:if>>갤러리(사진+제목+내용)</option>
							<option value="VOD" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'VOD' }">selected</c:if>>동영상(썸네일+제목)</option>
						</select>
					</td>
				</tr>
<%-- 				<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTy }"> --%>
					</c:when>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'SCHDUL' || RSwidgInfo.sysWidgTy eq 'DIET' }">
						<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTy }">
						<tr>
							<th scope="row"><label for="menuId">연결메뉴</label></th>
							<td>
								<select name="menuId" id="menuId${status.count}" style="width: 70%;">
									<option value="0">메뉴 선택</option>
								<c:forEach var="itm" items="${RSmenuList }" varStatus="status3">
									<option value="${itm.menuId }" <c:if test="${itm.menuId eq RSwidgDetailInfo.menuId }">selected</c:if>>${itm.menuNm }(메뉴 위치 - ${itm.menuNavi}, 메뉴 번호 - ${itm.menuId }<c:if test="${itm.menuTy eq 'BBS'}">, 게시판 번호 - ${itm.cntntsId }</c:if>)</option>
								</c:forEach>
								</select>
							</td>
						</tr>
						<tr>
							<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
							<td>
								<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
							</td>
						</tr>
						<c:if test="${RSwidgInfo.sysWidgTy eq 'SCHDUL' }">
						<tr>
							<th scope="row"><label for="textData1">텍스트1</label></th>
							<td>
								<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
							</td>
						</tr>
						</c:if>
					</c:when>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'POPUP'}">
						<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTy }">
						<tr>
							<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
							<td>
								<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
							</td>
						</tr>	
					</c:when>
					<c:otherwise>
						<input name="menuId" id="menuId" type="hidden" value="${RSwidgDetailInfo.menuId }">
						<input name="bbsId" id="bbsId${status.count }" type="hidden" value="${RSwidgDetailInfo.bbsId }">
						<input name="sysWidgDetailCo" id="sysWidgDetailCo" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailCo }">
						<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTy }">
					</c:otherwise>
				</c:choose>
				
					<!-- 70번템플릿 학급홈페이지 예외처리 -->
				<c:choose>
					<c:when test="${RSwidgInfo.widgSn eq 888 || RSwidgInfo.widgSn eq 646}">
						<tr>
						<th>콘텐츠 타입</th>
						<td>
							<select name="upperSysWidgTy" id="upperSysWidgTy" class="sysWidgTyChg" style="width: 70%;">
								<option value="LINK" <c:if test="${RSwidgInfo.sysWidgTy eq 'LINK'}">selected</c:if> >바로가기링크</option>
								<option value="HTML" <c:if test="${RSwidgInfo.sysWidgTy eq 'HTML'}">selected</c:if> >학급관리</option>
							</select>
						</td>
						
						</tr>
						<tr class="sysWidgLink<c:if test="${RSwidgInfo.sysWidgTy ne 'LINK' }"> common_display_none</c:if>">
							<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
							<td>
								<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
							</td>
						</tr>	
						<tr class="sysWidgLink<c:if test="${RSwidgInfo.sysWidgTy ne 'LINK' }"> common_display_none</c:if>">
							<th scope="row"><label for="textData1">텍스트1</label></th>
							<td>
								<input name="textData1" id="textData1" type="text" class="input_txt" value="${RSwidgDetailInfo.textData1 }">
							</td>
						</tr>
						<tr class="sysWidgLink<c:if test="${RSwidgInfo.sysWidgTy ne 'LINK' }"> common_display_none</c:if>">
							<th scope="row"><label for="sysWidgDetailUrl">링크</label></th>
							<td>
								<input name="sysWidgDetailUrl" id="sysWidgDetailUrl" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailUrl }">
							</td>
						</tr>
						<tr class="sysWidgLink<c:if test="${RSwidgInfo.sysWidgTy ne 'LINK' }"> common_display_none</c:if>">
							<th scope="row"><label for="sysWidgDetailTrgt">새창여부</label></th>
							<td>
								<select name="sysWidgDetailTrgt" id="sysWidgDetailTrgt">
									<option value="_blank" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_blank' }">selected</c:if>>새창</option>
									<option value="_self" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_self' }">selected</c:if>>기본</option>
								</select>
							</td>
						</tr>
						<tr class="sysWidgLink<c:if test="${RSwidgInfo.sysWidgTy ne 'LINK' }"> common_display_none</c:if>">
							<th scope="row"><label for="sysWidgDetailIcon">아이콘</label></th>
							<td>
								<input name="sysWidgDetailIcon" id="sysWidgDetailIcon${RSwidgDetailInfo.sysWidgDetailSn }" type="hidden" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
								<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpth${RSwidgDetailInfo.sysWidgDetailSn }" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
								<img id="icon${RSwidgDetailInfo.sysWidgDetailSn }" src="${RSwidgDetailInfo.sysWidgDetailFlpth }" alt="" />
								<button type="button" class="btn_M btn_green selectIcon" data-id="${widgInfoRetMap.sysId }" data-id="${widgInfoRetMap.sysId }" data-icon="${RSwidgDetailInfo.sysWidgDetailSn }">아이콘선택</button>
							</td>
						</tr>
					</c:when>
				</c:choose>
			</tbody>
		</table>
	</div>	
	</form>
	<div class="mgt10 ar">
		<button type="button" class="btn btn_yellow updateDetailInfo">수정</button>
	</div>
		</c:when>
		<c:otherwise>
	<form name="widgForm" id="widgForm" method="post">
	<input type="hidden" name="sysId" id="sysId" value="${widgInfoRetMap.sysId }" />
	<input type="hidden" name="sysWidgSn" id="sysWidgSn" value="${RSwidgInfo.sysWidgSn }" />
	<input type="hidden" id="valueEmptyCheck" value="Y">
	</form>	
	
	
	
	<c:forEach var="RSwidgDetailInfo" items="${RSwidgDetailList }" varStatus="status">
	<input type="hidden" name="sysWidgDetailSn" id="sysWidgDetailSn" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailSn }" >
	<input type="hidden" name="sysWidgDetailOrdr" id="sysWidgDetailOrdr" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailOrdr }" >
	<input type="hidden" name="sysWidgDetailSttus" id="sysWidgDetailSttus" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailSttus }" >
	<div class="widgFormDiv">
	<h4 class="tit4 mgt10">콘텐츠${status.count }</h4>
	<c:if test="${RSwidgInfo.widgTy eq 'BASIC4'}">
		<c:set var="overflow_in" value="overflow_in"></c:set>
	</c:if>
	<div class="BD_table ${overflow_in }">
		<table>
			<caption>제목, 링크, 타입을 입력할 수 있습니다.</caption>
			<colgroup>
				<col style="width: 15%;">
				<col>
			</colgroup>
			<tbody>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'LINK' }">
						<c:choose>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData3">텍스트3</label></th>
					<td>
						<input name="textData3" id="textData3" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.textData3 }">
					</td>
				</tr>								
							</c:when>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC2' || RSwidgInfo.widgTy eq 'TEXT2' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>			
							</c:when>
							<c:when test="${RSwidgInfo.widgTy eq 'TEXT' || RSwidgInfo.widgTy eq 'BASIC'}">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>	
				<tr class="iconTr">
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>	
		
							</c:when>
							<c:otherwise>
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>				
							</c:otherwise>
						</c:choose>
<!-- 				이미지(제목+이미지+텍스트) 예외처리(1번째 콘텐츠의경우 타이틀만 입력받아 처리) -->
				<tr>
				</tr>
				<c:choose>
					<c:when test="${RSwidgInfo.widgTy eq 'BASIC4'}">
						<c:if test="${status.count ne 1 }">
							<tr>
								<th scope="row"><label for="sysWidgDetailUrl">링크</label></th>
								<td>
									<input name="sysWidgDetailUrl" id="sysWidgDetailUrl" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailUrl }">
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="sysWidgDetailTrgt">새창여부</label></th>
								<td>
									<select name="sysWidgDetailTrgt" id="sysWidgDetailTrgt" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }">
										<option value="_blank" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_blank' }">selected</c:if>>새창</option>
										<option value="_self" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_self' }">selected</c:if>>기본</option>
									</select>
								</td>
							</tr>
						</c:if>
					</c:when>
					<c:otherwise>
					<tr>
						<th scope="row"><label for="sysWidgDetailUrl">링크</label></th>
						<td>
							<input name="sysWidgDetailUrl" id="sysWidgDetailUrl" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailUrl }">
						</td>
					</tr>
					<tr>
						<th scope="row"><label for="sysWidgDetailTrgt">새창여부</label></th>
						<td>
							<select name="sysWidgDetailTrgt" id="sysWidgDetailTrgt" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }">
								<option value="_blank" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_blank' }">selected</c:if>>새창</option>
								<option value="_self" <c:if test="${RSwidgDetailInfo.sysWidgDetailTrgt eq '_self' }">selected</c:if>>기본</option>
							</select>
						</td>
					</tr>
					</c:otherwise>
				</c:choose>
				
						<c:if test="${RSwidgInfo.widgTy eq 'BASIC' || RSwidgInfo.widgTy eq 'BASIC2' || RSwidgInfo.widgTy eq 'BASIC3' || RSwidgInfo.widgTy eq 'BASIC4'}">	
						<c:choose>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC4'}">
								<c:if test="${status.count ne 1 }">
									<tr>
										<th scope="row"><label for="sysWidgDetailIcon">아이콘</label></th>
										<td>
											<input name="sysWidgDetailIcon" id="sysWidgDetailIcon${RSwidgDetailInfo.sysWidgDetailSn }" type="hidden" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
											<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpth${RSwidgDetailInfo.sysWidgDetailSn }" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
											<img id="icon${RSwidgDetailInfo.sysWidgDetailSn }" src="${RSwidgDetailInfo.sysWidgDetailFlpth }" alt="" />
											<button type="button" class="btn_M btn_green selectIcon"  data-id="${widgInfoRetMap.sysId }" data-icon="${RSwidgDetailInfo.sysWidgDetailSn }">아이콘선택</button>
										</td>
									</tr>
								</c:if>
							</c:when>
							<c:otherwise>
								<tr class="iconTr">
									<th scope="row"><label for="sysWidgDetailIcon">아이콘</label></th>
									<td>
										<input name="sysWidgDetailIcon" id="sysWidgDetailIcon${RSwidgDetailInfo.sysWidgDetailSn }" type="hidden" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
										<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpth${RSwidgDetailInfo.sysWidgDetailSn }" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
										<img id="icon${RSwidgDetailInfo.sysWidgDetailSn }" src="${RSwidgDetailInfo.sysWidgDetailFlpth }" alt="" />
										<button type="button" class="btn_M btn_green selectIcon" data-id="${widgInfoRetMap.sysId }" data-icon="${RSwidgDetailInfo.sysWidgDetailSn }">아이콘선택</button>
									</td>
								</tr>
							</c:otherwise>
						</c:choose>
						</c:if>
					</c:when>
					<c:otherwise>
						<input name="sysWidgDetailUrl" id="sysWidgDetailUrl" type="hidden" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailUrl }">
						<input name="sysWidgDetailTrgt" id="sysWidgDetailTrgt" type="hidden" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailTrgt }">
						<input name="sysWidgDetailIcon" id="sysWidgDetailIcon" type="hidden" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailIcon }">
					</c:otherwise>
				</c:choose>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'IMG' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailAlt">이미지등록</label></th>
					<td>
						<img src="${RSwidgDetailInfo.sysWidgDetailFlpth }" id="imagePreview${RSwidgDetailInfo.sysWidgDetailSn }" alt="" style="width:100%;">
						<input type="hidden" name="sysWidgDetailFlpth" id="sysWidgDetailFlpth${RSwidgDetailInfo.sysWidgDetailSn }" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailFlpth }" >
						<div class="mgt20">
							<form name="widgImgForm" id="widgImgForm${RSwidgDetailInfo.sysWidgDetailSn }" method="post" enctype="multipart/form-data">
							<input type="file" name="file" id="imageUpload${RSwidgDetailInfo.sysWidgDetailSn }" >
							<input type="hidden" name="sysId" id="sysId" value="${widgInfoRetMap.sysId }" />
							<button type="button" class="btn_S btn_yellow uploadImage" data-seq="${RSwidgDetailInfo.sysWidgDetailSn }">이미지 변경</button>
							</form>
						</div>
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="sysWidgDetailAlt">대체텍스트</label></th>
					<td>
						<input name="sysWidgDetailAlt" id="sysWidgDetailAlt" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailAlt }">
					</td>
				</tr>
						<c:choose>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC3' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData3">텍스트3</label></th>
					<td>
						<input name="textData3" id="textData3${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData3 }">
					</td>
				</tr>							
							</c:when>
							<c:when test="${RSwidgInfo.widgTy eq 'BASIC2' }">
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="textData2">텍스트2</label></th>
					<td>
						<input name="textData2" id="textData2${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData2 }">
					</td>
				</tr>
							</c:when>
							<c:otherwise>
<%-- 				<tr>
					<th scope="row"><label for="textData1">텍스트1</label></th>
					<td>
						<input name="textData1" id="textData1${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData1 }">
					</td>
				</tr>	 --%>		
							</c:otherwise>
						</c:choose>
					</c:when>
					<c:otherwise>
						<input name="sysWidgDetailAlt" id="sysWidgDetailAlt" type="hidden" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }"value="${RSwidgDetailInfo.sysWidgDetailAlt }">
					</c:otherwise>
				</c:choose>
				<c:choose>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'BBS' }">
					<c:if test="${RSwidgInfo.widgTy eq 'BASIC'}">
					<tr>
					<th scope="row">타입</th>
					<td>
						<select name="sysWidgBbsTy" id="sysWidgBbsTy" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn } sysWidgBbsTy" data-id="${RSwidgDetailInfo.sysWidgDetailSn }">
						
							<option value="BBS" <c:if test="${RSwidgDetailInfo.sysWidgBbsTy eq 'BBS'}">selected</c:if>>게시판</option>
							<option value="COLCT" <c:if test="${RSwidgDetailInfo.sysWidgBbsTy eq 'COLCT'}">selected</c:if>>모아보기</option>
						</select>
					</td>
				</tr>	
				</c:if>
				<tr>
					<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
					<td>
						<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
					</td>
				</tr>	
				<tr>
					<th scope="row"><label for="menuId">연결메뉴</label></th>
					<td>
						<select name="menuId" id="menuId${status.count}" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" style="width: 70%;">
							<option value="0">메뉴 선택</option>
						<c:forEach var="itm" items="${RSmenuList }" varStatus="status1">
							<option value="${itm.menuId }" <c:if test="${itm.menuId eq RSwidgDetailInfo.menuId }">selected</c:if>>${itm.menuNm }(메뉴 위치 - ${itm.menuNavi}, 메뉴 번호 - ${itm.menuId }<c:if test="${itm.menuTy eq 'BBS'}">, 게시판 번호 - ${itm.cntntsId }</c:if>)</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				
				<tr class="widgBbs${RSwidgDetailInfo.sysWidgDetailSn }" <c:if test="${RSwidgDetailInfo.sysWidgBbsTy eq 'COLCT'}">style="display:none;"</c:if>>
					<th scope="row"><label for="bbsId">연결게시판${status.count }</label></th>
					<td> 
						<select name="bbsId" id="bbsId${status.count}" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" style="width: 70%;">
							<option value="0">게시판 선택</option>
						<c:forEach var="itm" items="${RSbbsList }" varStatus="status2">
							<option value="${itm.bbsId }"  <c:if test="${itm.bbsId eq RSwidgDetailInfo.bbsId }">selected</c:if>>${itm.bbsSj }(게시판 번호 - ${itm.bbsId })</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				<c:if test="${RSwidgInfo.widgTy ne 'NEWS'}">
				<tr>
					<th scope="row"><label for="sysWidgDetailCo">게시물표시갯수</label></th>
					<td>
						<input name="sysWidgDetailCo" id="sysWidgDetailCo" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" type="number"  min="1" max="10" value="${RSwidgDetailInfo.sysWidgDetailCo}">
					</td>
				</tr>
				</c:if>
				<tr>
					<th scope="row"><label for="sysWidgDetailTy">게시물 출력타입</label></th>
					<td>
						<select name="sysWidgDetailTy" id="sysWidgDetailTy" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }">
							<option value="BASIC" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'BASIC' }">selected</c:if>>텍스트</option>
							<option value="PIC" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'PIC' }">selected</c:if>>사진(사진+제목)</option>
							<option value="GAL" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'GAL' }">selected</c:if>>갤러리(사진+제목+내용)</option>
							<option value="VOD" <c:if test="${RSwidgDetailInfo.sysWidgDetailTy eq 'VOD' }">selected</c:if>>동영상(썸네일+제목)</option>
						</select>
					</td>
				</tr>
					
<%-- 				<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden"class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailTy }"> --%>
					
					
					</c:when>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'SCHDUL' || RSwidgInfo.sysWidgTy eq 'DIET' }">
					<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTy }">
						<tr>
									<th scope="row"><label for="menuId">연결메뉴</label></th>
									<td>
										<select name="menuId${status.count}" id="menuId${status.count}" style="width: 70%;">
											<option value="0">메뉴 선택</option>
										<c:forEach var="itm" items="${RSmenuList }" varStatus="status3">
											<option value="${itm.menuId }" <c:if test="${itm.menuId eq RSwidgDetailInfo.menuId }">selected</c:if>>${itm.menuNm }(메뉴 위치 - ${itm.menuNavi}, 메뉴 번호 - ${itm.menuId }<c:if test="${itm.menuTy eq 'BBS'}">, 게시판 번호 - ${itm.cntntsId }</c:if>)</option>
										</c:forEach>
										</select>
									</td>
								</tr>
						
						<tr>
							<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
							<td>
								<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
							</td>
						</tr>
						<c:if test="${RSwidgInfo.sysWidgTy eq 'SCHDUL' }">
						<tr>
							<th scope="row"><label for="textData1">텍스트1</label></th>
							<td>
								<input name="textData1" id="textData1${RSwidgDetailInfo.sysWidgDetailSn }" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn}" value="${RSwidgDetailInfo.textData1 }">
							</td>
						</tr>
						</c:if>	
					</c:when>
					<c:when test="${RSwidgInfo.sysWidgTy eq 'POPUP'}">
					<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden" value="${RSwidgDetailInfo.sysWidgDetailTy }">
						<tr>
							<th scope="row"><label for="sysWidgDetailNm">타이틀</label></th>
							<td>
								<input name="sysWidgDetailNm" id="sysWidgDetailNm" type="text" class="input_txt widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailNm }">
							</td>
						</tr>	
					</c:when>
					<c:otherwise>
						<input name="menuId" id="menuId${status.count}" type="hidden" class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.menuId }">
						<input name="bbsId" id="bbsId${status.count }" type="hidden"class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.bbsId }">
						<input name="sysWidgDetailCo" id="sysWidgDetailCo" type="hidden"class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailCo }">
						<input name="sysWidgDetailTy" id="sysWidgDetailTy" type="hidden"class="widgData${RSwidgDetailInfo.sysWidgDetailSn }" value="${RSwidgDetailInfo.sysWidgDetailTy }">
					</c:otherwise>
				</c:choose>
			</tbody>
		</table>
	</div>	
	<div class="mgt10 ar">
		<button type="button" class="btn btn_yellow updateDetailList" data-seq="${RSwidgDetailInfo.sysWidgDetailSn }">수정</button>
		<button type="button" class="btn btn_red deleteDetailList" data-seq="${RSwidgDetailInfo.sysWidgDetailSn }">삭제</button>
	</div>	
	</c:forEach>
		</c:otherwise>
	</c:choose>
	
	<div id="widgetIcon" style="display:none; width:100%; height:800px; overflow-y: auto"></div>
	</div>
	
