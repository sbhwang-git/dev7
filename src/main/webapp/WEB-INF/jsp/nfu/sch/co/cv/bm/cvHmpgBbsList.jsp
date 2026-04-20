<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<style>
.chBbsTb{text-align: center;}     
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("게시판 관리");
	$('#subContent h1').text("게시판 관리");
	$('#subContent p strong ').text("콘텐츠 관리");
});
</script>
						<form id="chBbsForm" name="chchBbsForm" method="post">
						<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
						<input type="hidden" id = "srchClasYear" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                		<input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />  
						<input type="hidden" name="bbsId" id="bbsId" />
						
                        <!-- 게시판 관리 -->
                         <div class="BD_Top">
                            <fieldset class="BD_srch">
	                              <div class="search_input">
	                                 <input name="bbsSearchValue" id="bbsSearchValue" title="검색단어" class="txt" type="text" value="<c:out value="${RSsearchMap.bbsSearchValue}"/>" placeholder="게시판명  or 아이디">
	                                 <button type="button" title="검색" class="btn_M btn_dark srchBtn">검색</button>
	                               </div>
                            </fieldset>
                        </div>
                        
                        <div class="BD_list">
                        <table class="chBbsTb">
                            <colgroup>
                            	<col style="width:30%;">
	                            <col style="width:40%;">
	                            <col style="width:30%;">
                            </colgroup>
                            <thead>
                              <tr>
                            	<th class="ac">게시판아이디</th>
                            	<th class="ac">게시판명</th>
                            	<th class="ac">조회/수정/삭제</th>
                              </tr>
                            </thead>
                            <tbody>
                            	<c:forEach var="bbsInfo" items="${bbsList.list }" varStatus="status">
                            	<tr>
                            		<td scope="col"><c:out value="${bbsInfo.bbsId}"/></td>
                            		<td scope="col"><c:out value="${bbsInfo.bbsSj}"/></td>
                            		<td scope="col" class="ac">
                            			<button class="btn btn_sky bbsSelectInfo" type="button" data-seq="<c:out value="${bbsInfo.bbsId}"/>">조회</button>
                            			<button class="btn btn_green bbsUpdatePage" type="button" data-seq="<c:out value="${bbsInfo.bbsId}"/>">수정</button>
                            			<button class="btn btn_red bbsDelete" type="button" data-seq="<c:out value="${bbsInfo.bbsId}"/>">삭제</button>
                            		</td>
                            	</tr>
                            	</c:forEach>
                            </tbody>
                        </table>  
                        </div>
                        </form>
                        
                        <div class="ar mgt10">
                            <button class="btn btn_yellow bbsInsertPage" type="button">게시판 추가</button>
                        </div>   
                        
                        <!-- 페이징 -->
						<c:out value="${bbsList.pageTag }" escapeXml="false"/>
						<!-- //페이징 -->
                       
                        <!-- /게시판 관리 -->
                        
<script>
	$(function(){
		//게시판 검색
		$('.srchBtn').click(function(){
			$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChBbsList.do').submit();	
		});
		//게시판 추가 페이지
		$('.bbsInsertPage').click(function(){
			$('#chBbsForm').attr('action','/<c:out value="${ctx }" />/cv/clashmpg/insertChBbsPage.do').submit();
		});
		//게시판 수정 페이지		
		$('.bbsUpdatePage').click(function(){
			$('#bbsId').val($(this).attr('data-seq'));
			$('#chBbsForm').attr('action','/<c:out value="${ctx }" />/cv/clashmpg/updateChBbsPage.do').submit();
		});
		//게시판 조회 페이지
		$('.bbsSelectInfo').click(function(){
			$('#bbsId').val($(this).attr('data-seq'));
			$('#chBbsForm').attr('action','/<c:out value="${ctx }" />/cv/clashmpg/selectChBbsInfo.do').submit();
		});
		//게시판 삭제
		$('.bbsDelete').click(function(){
			if(confirm("게시판을 삭제하시겠습니까?")){
				$('#bbsId').val($(this).attr('data-seq'));
				$.ajax({
					type: "POST",
					url: "/<c:out value="${ctx }" />/cv/clashmpg/deleteChBbsInfo.do",
					dataType : "json",
					data : $("#chBbsForm").serialize(),
					success:function(result){
						if(result.resultAt == "Y")
						{
							alert("삭제가 완료되었습니다.");
							$('#chBbsForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChBbsList.do').submit();
						}else{
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
						}
					},
					error:function(data) {   
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				});
			}
		});
	})
</script>

