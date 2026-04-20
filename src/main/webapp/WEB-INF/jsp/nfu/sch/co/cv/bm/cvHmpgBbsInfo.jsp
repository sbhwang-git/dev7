<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<script>
$(document).ready(function(){
	$('#pageTitle').text("게시판 조회");
	$('#subContent h1').text("게시판 조회");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>

						<form id="chBbsForm" name="chBbsForm" method="post" >
						<input type="hidden" name="bbsId" value="<c:out value="${bbsInfo.bbsId }" />" />
						<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />        
						<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>"/>
						<input type="hidden" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                		<input type="hidden" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                		<input type="hidden" name="clasTmplatId" value="<c:out value="${sessionScope[clas].clasTmplatId }"/>" />
						<input type="hidden" name="bbsPrpos" value="CLASHMPG" />
						<input type="hidden" name="columnNmNo" value="번호" />
						<input type="hidden" name="columnNmCo" value="조회수" />
						<input type="hidden" name="columnNmRegNm" value="작성자" />
						<input type="hidden" name="columnNmRegDt" value="작성일" />
						<input type="hidden" name="searchPage" value="0" />
						<input type="hidden" name="indvdlinfoColctAgreUseAt" value="N" />
						<input type="hidden" name="infoProvdAgreUseAt" value="N" />
						<input type="hidden" name="flterUseAt" value="N" />
						<input type="hidden" name="smsUseAt" value="N" />
						<input type="hidden" name="emailUseAt" value="N" />
						<input type="hidden" name="ownerListUseAt" value="N" />
						<input type="hidden" name="nttCnEssntlAt" value="N" />
						<input type="hidden" name="editrUseAt" value="<c:out value="${bbsInfo.editrUseAt }"/>"/>
						<input type="hidden" name="fileLmttSize" value="10" />
						<input type="hidden" name="fileMxmCo" value="10" />
						<input type="hidden" name="pageNttCo" value="10" />
						<input type="hidden" name="newNttNtcnHour" value="24" />
						<input type="hidden" name="listFileDwldAt" value="N" />
						<input type="hidden" name="confmUseAt" value="N" />
						<input type="hidden" name="stsfdgUseAt" value="N" />
						<input type="hidden" name="sttusUseAt" value="N" />
						<input type="hidden" name="cvplAt" value="N" />
						<input type="hidden" name="replyAt" value="N" />
						<input type="hidden" name="prfaceUseAt" value="N" />
						<input type="hidden" name="annymtyUseAt" value="N" />
						<input type="hidden" name="clsdrUseAt" value="N" />
						<input type="hidden" name="ipinPage" value="N" />
						<input type="hidden" name="registPdUseAt" value="N" />
						
                        <!-- 게시판 기본정보 -->
                        <h6 class="tit2 mgt20">게시판 기본정보</h6>
                        <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:30%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup> 
                            <tbody>
                            	<tr>
                            		<th scope="col">게시판 아이디</th>
                            		<td scope="col"><c:out value="${bbsInfo.bbsId }"/></td>
                            		<th scope="col">학급홈페이지 명</th>
                            		<td scope="col">
                            		<c:choose>
                            			<c:when test="${bbsInfo.clasGradeCode eq '0' }"><c:out value="${bbsInfo.clasGradeCode }"/>유치원&nbsp;</c:when>
                            			<c:when test="${bbsInfo.clasGradeCode eq '7' }"><c:out value="${bbsInfo.clasGradeCode }"/>특수학급&nbsp;</c:when>
                            			<c:when test="${bbsInfo.clasGradeCode eq '99' }"><c:out value="${bbsInfo.clasGradeCode }"/>&nbsp;</c:when>                             			
                            			<c:otherwise><c:out value="${bbsInfo.clasGradeCode }"/>&nbsp;학년&nbsp;</c:otherwise>
                            		</c:choose>
<%--                             		<c:out value="${bbsInfo.clasHmpgNm }"/> --%>
                            		<c:choose>
                           				<c:when test="${fn:substring(bbsInfo.clasHmpgNm,fn:length(bbsInfo.clasHmpgNm)-1,fn:length(bbsInfo.clasHmpgNm)) ne '반'}">
                           					<c:out value="${bbsInfo.clasHmpgNm }"/>&nbsp;반
                           				</c:when>
                           				<c:otherwise>
                           					<c:out value="${bbsInfo.clasHmpgNm }"/>
                           				</c:otherwise>
                        		    </c:choose>
                            		<c:choose>
                            			<c:when test="${bbsInfo.clasCode eq 'etc' }">&nbsp;모임</c:when>
                            			<c:otherwise>반</c:otherwise>
                            		</c:choose>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 기본설정</h6>
                         <div class="BD_list">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:35%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup>
                            <tbody>
                            	<tr>
                            		<th scope="col">게시판명</th>
                            		<td scope="col"><c:out value="${bbsInfo.bbsSj }"/></td>
                            		<th scope="col">게시판종류</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.bbsTy eq 'NORMAL' }">일반게시판(자료탑재형)</c:if>
                            			<c:if test="${bbsInfo.bbsTy eq 'PIC' }">사진게시판(사진)</c:if>
                            			<c:if test="${bbsInfo.bbsTy eq 'GAL' }">갤러리게시판(사진+내용요약)</c:if>
                            			<c:if test="${bbsInfo.bbsTy eq 'VOD' }">동영상게시판(동영상탑재형)</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">공지기능 여부</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.noticeAt eq 'Y' }">사용</c:if>
                            			<c:if test="${bbsInfo.noticeAt eq 'N' }">미사용</c:if>
                            		</td>
                            		<th scope="col">게시판 타입</th>
                            		<td scope="col">
                            			<c:if test="${empty bbsInfo.noticeSe}">미사용</c:if> 
										<c:if test="${bbsInfo.noticeSe eq 'N'}">공지사항</c:if>
										<c:if test="${bbsInfo.noticeSe eq 'H'}">가정통신문</c:if>
										<c:if test="${bbsInfo.noticeSe eq 'D'}">알림장</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">댓글사용여부</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.answerTy eq 'N' }">미사용</c:if>
                                        <c:if test="${bbsInfo.answerTy eq 'Y' }">사용</c:if>
                            		</td>
                            		<th scope="col">댓글 첨부파일</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.answerFileUseAt ne 'Y' }">미사용</c:if>
                            			<c:if test="${bbsInfo.answerFileUseAt eq 'Y' }">사용</c:if>
                            		</td>
                            			
                            	</tr>
                            	<tr>
                            		
                            		<th scope="col">비밀글 사용여부</th>
                            		<td scope="col">
                            			<c:if test="${bbsInfo.secretUseAt eq 'N' }">미사용</c:if>
                            			<c:if test="${bbsInfo.secretUseAt eq 'Y' }">사용</c:if>
                            		</td>
                            			<th scope="col">정렬순서</th>
                           			<td scope="col"><c:out value="${bbsInfo.clasBbsOrdr }"/></td>
                            			
                            	</tr>
                            	<tr>
                            	
                            		<th scope="col">한페이지당 <br>게시물 갯수</th>
                            		<td scope="col">10건씩</td>
                            		<th scope="col">첨부파일 번역여부</th>
                            		<td scope="col">
										<c:if test="${bbsInfo.atchmnflTranslateAt eq 'N'}">미사용</c:if>
                           				<c:if test="${bbsInfo.atchmnflTranslateAt eq 'Y'}">사용</c:if>
                       				</td>    
                            	</tr>
                            	<tr>
                            		<th scope="col">공공누리 사용여부</th>
                            		<td scope="col">
										<c:if test="${bbsInfo.nuriUseAt eq 'N'}">미사용</c:if>
                           				<c:if test="${bbsInfo.nuriUseAt eq 'Y'}">사용</c:if>    
                            		</td>
                            		<th scope="col">자료 보존기간 사용여부</th>
                            		<td scope="col">
										<c:if test="${bbsInfo.dtaPrsrvUseAt eq 'N'}">미사용</c:if>
                           				<c:if test="${bbsInfo.dtaPrsrvUseAt eq 'Y'}">사용&nbsp;&nbsp;
                           					(<c:out value="${bbsInfo.dtaPrsrvPd }"/>개월)
                           				</c:if>
                       				</td> 
                            	</tr>
                            </tbody>
                        </table>  
                        </div>
                        
                        <h6 class="tit2 mgt20">게시판 권한설정</h6>
                        <div class="clasHmpg_List">
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:85%;">
                            </colgroup>
                            <tbody>
<%--                             	<tr>
                            		<th scope="col">게시물 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="writAuthorVal" value=",${bbsAuthor.writAuthor }," />
                            			<input type="checkbox" name="writAuthor" value="common=0" <c:if test="${fn:indexOf(writAuthorVal,',common=0,') > -1}">checked</c:if> disabled />전체 (학급홈페이지 비회원 or 회원 )&nbsp;
                            			<input type="checkbox" name="writAuthor" value="common=10" <c:if test="${fn:indexOf(writAuthorVal,',common=0,') > -1 || fn:indexOf(writAuthorVal,',common=10,') > -1}">checked</c:if> disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="writAuthor" value="common=11" <c:if test="${fn:indexOf(writAuthorVal,',common=0,') > -1 || fn:indexOf(writAuthorVal,',common=11,') > -1}">checked</c:if> disabled />교직원(학급홈페이지 회원)&nbsp;
                            			<input type="checkbox" name="writAuthor" value="common=19" <c:if test="${fn:indexOf(writAuthorVal,',common=19,') > -1}">checked</c:if> disabled />그룹
										
										<b id="writAuthorGroup" style='display:<c:if test="${fn:indexOf(writAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="writAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(writAuthorVal, groupCode) > -1}"> 
													<b id='writAuthor<c:out value="${group.groupCode}"/>' class='writAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='writAuthor' id='writAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' /></span>&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b>
									  	  
<!-- 										<p class="bul mgt10">권한 부재시 안내메세지</p> -->
										<c:out value="${bbsAuthor.writMssage}"/>
										&nbsp;<input type="checkbox" name="writButtonIndictAt" value="Y" <c:if test="${writButtonIndictAt eq 'Y'}">checked</c:if> disabled />권한 부재시 쓰기버튼 표시( 체크시 사용 )
										&nbsp;<input type="hidden" name="writButtonIndictAt" value="Y"  />
                            		</td>
                            	</tr> --%>
                            	
                            	<tr>
                            		<th scope="col">게시물 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="writAuthorVal" value=",${bbsAuthor.writAuthor }," />
                            			
									  	<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="writAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=5" <c:if test="${writAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=6" <c:if test="${writAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=5,common=6" <c:if test="${writAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=9" <c:if test="${writAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="writAuthor" value="common=1" <c:if test="${writAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
									  	  
									  	  
<%-- 										   <b id="writAuthorGroup" style='display:<c:if test="${fn:indexOf(writAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="writAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(writAuthorVal, groupCode) > -1}"> 
													<b id='writAuthor<c:out value="${group.groupCode}"/>' class='writAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='writAuthor' id='writAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>'  class='writAuthorGroupInput' /></span>&nbsp;
													 &nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b> --%>
                            		</td>
                            	</tr>
                            	
<%--                             	<tr>
                            		<th scope="col">게시물 열람권한</th>
                            		<td scope="col">
                            			<c:set var="readngAuthorVal" value=",${bbsAuthor.readngAuthor }," />
                            			<input type="checkbox" name="readngAuthor" value="common=0" <c:if test="${fn:indexOf(readngAuthorVal,',common=0,') > -1}">checked</c:if> disabled />전체 (학급홈페이지 비회원 or 회원 )&nbsp;
                            			<input type="checkbox" name="readngAuthor" value="common=10" <c:if test="${fn:indexOf(readngAuthorVal,',common=0,') > -1 || fn:indexOf(readngAuthorVal,',common=10,') > -1}">checked</c:if> disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="readngAuthor" value="common=11" <c:if test="${fn:indexOf(readngAuthorVal,',common=0,') > -1 || fn:indexOf(readngAuthorVal,',common=11,') > -1}">checked</c:if> disabled />교직원(학급홈페이지 회원)&nbsp;
                            			<input type="checkbox" name="readngAuthor" value="common=19" <c:if test="${fn:indexOf(readngAuthorVal,',common=19,') > -1}">checked</c:if> class="chkGroup" disabled />그룹
										
										   <b id="readngAuthorGroup" style='display:<c:if test="${fn:indexOf(readngAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="readngAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(readngAuthorVal, groupCode) > -1}"> 
													<b id='readngAuthor<c:out value="${group.groupCode}"/>' class='readngAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='readngAuthor' id='readngAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' /></span>&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b>
									  	  
<!-- 										<p class="bul mgt10">권한 부재시 안내메세지</p> -->
										<c:out value="${bbsAuthor.readngMssage }"/>
                            		</td>
                            	</tr> --%>
                            	
                            	<tr>
                            		<th scope="col">게시물 열람권한</th>
                            		<td scope="col">
                            			<c:set var="readngAuthorVal" value=",${bbsAuthor.readngAuthor }," />
									  	<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="readngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=5" <c:if test="${readngAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=6" <c:if test="${readngAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=5,common=6" <c:if test="${readngAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=9" <c:if test="${readngAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=1" <c:if test="${readngAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
										<input type="radio" disabled name="readngAuthor" value="common=0" <c:if test="${readngAuthorVal eq ',common=0,'}"> checked </c:if>/>&nbsp;전체공개&nbsp;
									  	  
<%-- 									    <b id="readngAuthorGroup" style='display:<c:if test="${fn:indexOf(readngAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
										<br> 
										<span class="bul mgt10">그룹 선택</span>&nbsp;
										<span id="readngAuthorGroupList">
										  <c:forEach var="group" items="${groupList}">
										  	<c:set var='groupCode' value=',${group.groupCode },'/>
											<c:if test="${fn:indexOf(readngAuthorVal, groupCode) > -1}"> 
												<b id='readngAuthor<c:out value="${group.groupCode}"/>' class='readngAuthor_group'>
												 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
												 <input type='hidden' name='readngAuthor' id='readngAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='readngAuthorGroupInput' /></span>&nbsp;
												 &nbsp;
												</b>
											</c:if>
										  </c:forEach>
										</span>
								  	  </b> --%>
                            		</td>
                            	</tr>
                            	
                            	
<%--                             	<tr <c:if test="${bbsInfo.answerTy eq 'N' }">class="common_display_none"</c:if>>
                            		<th scope="col">댓글 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="answerAuthorVal" value=",${bbsAuthor.answerAuthor }," />
                            			<input type="checkbox" name="answerAuthor" value="common=0" <c:if test="${fn:indexOf(answerAuthorVal,',common=0,') > -1}">checked</c:if> disabled />전체 (학급홈페이지 비회원 or 회원 )&nbsp;
                            			<input type="checkbox" name="answerAuthor" value="common=10" <c:if test="${fn:indexOf(answerAuthorVal,',common=0,') > -1 || fn:indexOf(answerAuthorVal,',common=10,') > -1}">checked</c:if> disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="answerAuthor" value="common=11" <c:if test="${fn:indexOf(answerAuthorVal,',common=0,') > -1 || fn:indexOf(answerAuthorVal,',common=11,') > -1}">checked</c:if> disabled />교직원(학급홈페이지 회원)&nbsp;
                            			<input type="checkbox" name="answerAuthor" value="common=19" <c:if test="${fn:indexOf(answerAuthorVal,',common=19,') > -1}">checked</c:if> class="chkGroup"  disabled />그룹
										
										   <b id="answerAuthorGroup" style='display:<c:if test="${fn:indexOf(answerAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="answerAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(answerAuthorVal, groupCode) > -1}"> 
													<b id='answerAuthor<c:out value="${group.groupCode}"/>' class='answerAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='answerAuthor' id='answerAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' /></span>&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b>
									  	  
<!-- 										<p class="bul mgt10">권한 부재시 안내메세지</p> -->
										<c:out value="${bbsAuthor.answerMssage }"/>
										&nbsp;<input type="checkbox" name="answerButtonIndictAt" value="Y" <c:if test="${answerButtonIndictAt eq 'Y'}">checked</c:if> disabled />권한 부재시 댓글 쓰기버튼 표시( 체크시 사용 )
										&nbsp;<input type="hidden" name="answerButtonIndictAt" value="Y"  />
                            		</td>
                            	</tr> --%>
                            	
                            	<tr <c:if test="${bbsInfo.answerTy eq 'N' }">class="common_display_none"</c:if>>
                            		<th scope="col">댓글 쓰기권한</th>
                            		<td scope="col">
                            			<c:set var="answerAuthorVal" value=",${bbsAuthor.answerAuthor }," />
										<c:if test="${fn:indexOf(answerAuthorVal,',common=2,') > -1 && fn:indexOf(answerAuthorVal,',common=3,') > -1 && fn:indexOf(answerAuthorVal,',common=5,') > -1 && fn:indexOf(answerAuthorVal,',common=6,') > -1 && fn:indexOf(answerAuthorVal,',common=8,') > -1 && fn:indexOf(answerAuthorVal,',common=9,') > -1}">
		                            		<c:set var="readngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="answerAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${readngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=5" <c:if test="${answerAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=6" <c:if test="${answerAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=5,common=6" <c:if test="${answerAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=9" <c:if test="${answerAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="answerAuthor" value="common=1" <c:if test="${answerAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;
<%-- 										   <b id="answerAuthorGroup" style='display:<c:if test="${fn:indexOf(answerAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
												<select name="answerAuthorGroup" id="answerAuthorGroup" class="setGroup">
													<option value="" title="선택">선택</option>
													<c:forEach var="group" items="${groupList}">
											 		 	<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"><c:out value="${group.groupNm}" /></option> 
													 </c:forEach>
											    </select>&nbsp;
											    <a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="answerAuthor">선택</a><br><br>
											    
											<span id="answerAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(answerAuthorVal, groupCode) > -1}"> 
													<b id='answerAuthor<c:out value="${group.groupCode}"/>' class='answerAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='answerAuthor' id='answerAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='answerAuthorGroupInput' /></span>&nbsp;
													 <a href='javascript:' class='grpDelBtn' data-id='<c:out value="${group.groupCode}"/>' data-ty='writAuthor'>
													 <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b> --%>
                            		</td>
                            	</tr>
                            	
                            	
<%--                             	<tr <c:if test="${bbsInfo.secretUseAt eq 'N' }">class="common_display_none"</c:if> >
                            		<th scope="col">비밀글 열람권한</th>
                            		<td scope="col">
                            			<c:set var="secretAuthorVal" value=",${bbsAuthor.secretAuthor }," />
                            			<input type="checkbox" name="secretAuthor" value="common=11" <c:if test="${fn:indexOf(secretAuthorVal,',common=11,') > -1}">checked</c:if> disabled />교직원(학급홈페이지 회원)&nbsp;
                            			<input type="checkbox" name="secretAuthor" value="common=19" <c:if test="${fn:indexOf(secretAuthorVal,',common=19,') > -1}">checked</c:if>  class="chkGroup" disabled/>그룹
										
										   <b id="secretAuthorGroup" style='display:<c:if test="${fn:indexOf(secretAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="secretAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(secretAuthorVal, groupCode) > -1}"> 
													<b id='secretAuthor<c:out value="${group.groupCode}"/>' class='secretAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='secretAuthor' id='secretAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' /></span>&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b>
									  	  
<!--                             			<p class="bul mgt10">권한 부재시 안내메세지</p> -->
                            			<c:out value="${bbsAuthor.secretMssage }"/>
                            		</td>
                            	</tr> --%>
                            	
                            	<tr <c:if test="${bbsInfo.secretUseAt eq 'N' }">class="common_display_none"</c:if>>
                            		<th scope="col">비밀글 열람권한</th>
                            		<td scope="col">
                            			<c:set var="secretAuthorVal" value=",${bbsAuthor.secretAuthor }," />
										<input type="radio" disabled name="secretAuthor" value="common=5" <c:if test="${secretAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="secretAuthor" value="common=6" <c:if test="${secretAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="secretAuthor" value="common=5,common=6" <c:if test="${secretAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" disabled name="secretAuthor" value="common=9" <c:if test="${secretAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										
<%-- 										   <b id="secretAuthorGroup" style='display:<c:if test="${fn:indexOf(secretAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="secretAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(secretAuthorVal, groupCode) > -1}"> 
													<b id='secretAuthor<c:out value="${group.groupCode}"/>' class='secretAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='secretAuthor' id='secretAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='secretAuthorGroupInput' /></span>&nbsp;
													 &nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b> --%>
                            		</td>
                            	</tr>
                            	
<%--                             	<tr>
                            		<th scope="col">게시물 인쇄권한</th>
                            		<td scope="col">
                            			<c:set var="prntngAuthorVal" value=",${bbsAuthor.prntngAuthor }," />
                            			<input type="checkbox" name="prntngAuthor" value="common=0" <c:if test="${fn:indexOf(prntngAuthorVal,',common=0,') > -1}">checked</c:if> disabled />전체 (학급홈페이지 비회원 or 회원 )&nbsp;
                            			<input type="checkbox" name="prntngAuthor" value="common=10" <c:if test="${fn:indexOf(prntngAuthorVal,',common=0,') > -1 || fn:indexOf(prntngAuthorVal,',common=10,') > -1}">checked</c:if> disabled />학급홈페이지 회원&nbsp;
                            			<input type="checkbox" name="prntngAuthor" value="common=11" <c:if test="${fn:indexOf(prntngAuthorVal,',common=0,') > -1 || fn:indexOf(prntngAuthorVal,',common=11,') > -1}">checked</c:if> disabled />교직원(학급홈페이지 회원)&nbsp;
                            			<input type="checkbox" name="prntngAuthor" value="common=19" <c:if test="${fn:indexOf(prntngAuthorVal,',common=19,') > -1}">checked</c:if> class="chkGroup" disabled />그룹
										
										   <b id="prntngAuthorGroup" style='display:<c:if test="${fn:indexOf(prntngAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span id="prntngAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(prntngAuthorVal, groupCode) > -1}"> 
													<b id='prntngAuthor<c:out value="${group.groupCode}"/>' class='prntngAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='prntngAuthor' id='prntngAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' /></span>&nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b>
                            		</td>
                            	</tr> --%>
<%--                             	<tr>
                            		<th scope="col">게시물 인쇄권한</th>
                            		<td scope="col">
                            			<c:set var="prntngAuthorVal" value=",${bbsAuthor.prntngAuthor }," />
										<c:if test="${fn:indexOf(writAuthorVal,',common=2,') > -1 && fn:indexOf(writAuthorVal,',common=3,') > -1 && fn:indexOf(writAuthorVal,',common=5,') > -1 && fn:indexOf(writAuthorVal,',common=6,') > -1 && fn:indexOf(writAuthorVal,',common=8,') > -1 && fn:indexOf(writAuthorVal,',common=9,') > -1}">
		                            		<c:set var="prntngAuthorAll" value="Y" />
		                            	</c:if>
										<input type="radio" disabled name="prntngAuthor" value="common=2,common=3,common=5,common=6,common=8,common=9" <c:if test="${prntngAuthorAll eq 'Y'}"> checked </c:if>/> &nbsp;회원&nbsp;
										<input type="radio" disabled name="prntngAuthor" value="common=5" <c:if test="${prntngAuthorVal eq ',common=5,'}"> checked </c:if>/> &nbsp;우리반 학생&nbsp;
										<input type="radio" disabled name="prntngAuthor" value="common=6" <c:if test="${prntngAuthorVal eq ',common=6,'}"> checked </c:if>/>&nbsp;우리반 학부모&nbsp;
										<input type="radio" disabled name="prntngAuthor" value="common=5,common=6" <c:if test="${prntngAuthorVal eq ',common=5,common=6,'}"> checked </c:if>/> &nbsp;우리반 학생/학부모&nbsp;
										<input type="radio" disabled name="prntngAuthor" value="common=9" <c:if test="${prntngAuthorVal eq ',common=9,'}"> checked </c:if>/>&nbsp;관리자&nbsp;
										<input type="radio" disabled name="prntngAuthor" value="common=1" <c:if test="${prntngAuthorVal eq ',common=1,'}"> checked </c:if>/>&nbsp;비회원&nbsp;

										   <b id="prntngAuthorGroup" style='display:<c:if test="${fn:indexOf(prntngAuthorVal,',common=19,') == -1}">none</c:if> '> <br>
											<br> 
											<span class="bul mgt10">그룹 선택</span>&nbsp;
											<span id="prntngAuthorGroupList">
											  <c:forEach var="group" items="${groupList}">
											  	<c:set var='groupCode' value=',${group.groupCode },'/>
												<c:if test="${fn:indexOf(prntngAuthorVal, groupCode) > -1}"> 
													<b id='prntngAuthor<c:out value="${group.groupCode}"/>' class='prntngAuthor_group'>
													 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
													 <input type='hidden' name='prntngAuthor' id='prntngAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='prntngAuthorGroupInput' /></span>&nbsp;
													 &nbsp;
													</b>
												</c:if>
											  </c:forEach>
											</span>
									  	  </b>
                            		</td>
                            	</tr> --%>
                            </tbody>
                        </table>
                        </div>
                        
                        <div class="ar mgt10">
                            <a href="javascript:" class="btn btn_dark listBtn" title="목록으로">목록</a>
                        </div>   
                        <!-- /게시판 관리 -->
                        </form>
<script>
$(function(){
 $('.listBtn').click(function(){
	 /* $('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChBbsList.do').submit(); */
	 //$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/bm/bbs/selectBbsView.do').submit();
	 window.history.back();
 });
})
</script>
