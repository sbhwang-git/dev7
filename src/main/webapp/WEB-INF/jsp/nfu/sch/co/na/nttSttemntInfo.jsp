<%@page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@page import="java.io.File"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script type="text/javascript" src="/editor/sch/x_free/js/xfe_main.js"></script>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<%-- 주제별게시판 목록버튼 --%>
<style>
.sttDiv li {font-family:"NotoM"; }
</style>
<ul class="tab_st">
	<li class="on" ><a href="/<c:out value='${ctx }'/>/na/ntt/selectNttList.do?bbsId=<c:out value='${bbsInfo.bbsId}'/>">${menuTitle } 안내</a></li>
	<li ><a href='/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?mi=${mi}&bbsId=<c:out value="${bbsInfo.bbsId}"/>' ">글쓰기</a></li>
	<li ><a href="/<c:out value='${ctx}'/>/na/ntt/selectNttList.do?bbsId=<c:out value='${bbsInfo.bbsId}'/>&list=Y" class="sttemntList">결과확인</a></li>
</ul>

<!-- //머리글 -->

								<!-- 게시판 상단 -->
								<div class="box_st3 sttDiv">
									<div class="box">
								<h2 class="tit1">${menuTitle } 안내</h2>
								
								<li class="mgt10 mgl10" ><c:out value="${sttemntCn }" escapeXml="false"/></li>
								</div>
								</div>
									<div class="ar mgt10">
									<c:if test="${manageYn eq 'Y'}">
                            <button class="btn btn_blue showUpdate" type="button">안내문구 수정</button>
                            </c:if>
	                        </div>
	                        <br>
	                        <div class="sttemntInfo" style="display: none;">
	                        <h2 class="tit1">안내 문구 수정 </h2>
								<div class="BD_table " >
								
								<form id="sttemntForm" name="sttemntForm" method="post">
								<input type="hidden" name="sysId" value="${ctx }" />
								<input type="hidden" name="bbsId" value="${bbsInfo.bbsId }" />
								<table>
								<colgroup>
								  <col style="width:10%;">
	                            	<col style="width:*;">
								  </colgroup>
								<tr>
								<td scope="col">내용입력</td>
								<td scope="col"> <textarea id="sttemntCn" name="sttemntCn" style="width:100%;height:150px;display:none;" >${bbsInfo.sttemntCn}</textarea>
											<script type="text/javascript">
											var sttemntCn = new cheditor();              
											sttemntCn.config.editorHeight = '150px';     
											sttemntCn.config.editorWidth = '100%';       
											sttemntCn.inputForm = 'sttemntCn';            
											sttemntCn.run();  
										</script>
								 </td>
								</tr>
								
								</table>
								</form>
								<br>
								<div class="ar mgt10">
                            <button class="btn btn_blue sttemntUpdate" type="button"> 수정</button>
                            <button class="btn btn_dark cancel" type="button">취소</button>
	                        </div>
	                        </div>
								
								</div>
								
									<script>
									$(function () {
										
										var manageYn = "${manageYn}";
										if(manageYn == 'Y'){
											$(".sttemntList").text("결과확인(관리자)");
										}
										$(".showUpdate").click(function () {
											$(".sttemntInfo").show();
											$(".showUpdate").hide();
											
										});
										$(".cancel").click(function () {
											$(".sttemntInfo").hide();
											$(".showUpdate").show();
										});
										
										
										$(".sttemntUpdate").click(function () {
											$("#sttemntCn").val(sttemntCn.outputBodyHTML());	
											
											if($("#sttemntCn").valueEmpty()) {
													alert("안내문구를 입력해주세요");
													return;
												}
											if (!confirm("수정하시겠습니까?")) {return}
											$.ajax({
												type: "POST",
												datatype:"json",
												data:  $("#sttemntForm").serialize(),
												url: "/${ctx}/bm/bbs/updateSttemnt.do",
												success:function(result){
													if (JSON.parse(result).resultAt == "Y") {
														alert("수정이 완료되었습니다.");
														$('#sttemntForm').attr('action','/<c:out value='${ctx }'/>/na/ntt/selectNttList.do').submit();
													}
												},
												error:function(data) {   
													alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
												}
											});
										})
									})
									</script>
								<!-- //버튼 -->	

