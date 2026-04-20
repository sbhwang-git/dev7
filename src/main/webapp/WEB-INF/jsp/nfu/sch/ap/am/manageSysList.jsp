<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <!-- 오른쪽 -->
                    <form  name="manageSysListForm" id ="manageSysListForm" method="post">
					<input type="hidden" name="manageSysId" id="manageSysId" value=""/>                                
                    <!-- 콘텐츠 -->               
                    <h6 class="tit2 mgt20">관리자 시스템 목록</h6>
                    
                       <div class="top_box">
							<fieldset class="board-srch">
								<div class="sele">
									<button class="btn btn_dark" id="closeBtn" type="button">닫기</button>
								</div>
							</fieldset>
                        </div>
                        
                        <table class="select_tb">
                        	<colgroup>
	                            <col style="width:10%;">
	                            <col style="width:35%;">
	                            <col style="width:40%;">
	                            <col style="width:15%;">
                            </colgroup>
                            <thead>
                                <tr>
                                      <th class="ac">번호</th>
                                      <th class="ac">기관코드</th>
                                      <th class="ac">관리자시스템</th>
                                      <th class="ac"></th>
                               </tr>
                             </thead>
                            <tbody class ="chsTbody" id="chsTbody" >
                            <c:forEach var="sys" items="${manageList }" varStatus="status">
                            	<tr>
	                            	<td class="ac"><c:out value="${status.count }"/></td>
	                            	<td class="ac"><c:out value="${sys.insttCode }"/></td>
	                            	<td class="al"><c:out value="${sys.sysNm }"/></td>
	                            	<td class="ac">
	                            	<a href="javascript:" class="btn_M btn_blue goAppleBtn" data-id="<c:out value="${sys.sysId }"/>" data-nm="<c:out value="${sys.sysNm }"/>">전환</a>
	                            	</td>
						    	</tr>
                       		</c:forEach>
                           	</tbody>
                        </table>
                     </form>
	               
<script>
//선택
$(document).on('click','.goAppleBtn',function(){
		
	var sysNm = $(this).attr('data-nm');
	
	if(!confirm(sysNm+" 관리자 시스템으로 이동하시겠습니까?"))return;
	
	var sysId = $(this).attr('data-id');
	$("#manageSysId").val(sysId);
	$("#manageSysListForm").attr('action', '/apple/main.do').submit();
	$('#selectSysInfoDiv').bPopup().close();
		
});

//닫기
$(document).on('click','#closeBtn',function(){
	$('#selectSysInfoDiv').bPopup().close();
});

</script>