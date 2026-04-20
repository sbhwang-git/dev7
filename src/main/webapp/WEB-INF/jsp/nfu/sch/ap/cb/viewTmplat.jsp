<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
.tmplatImg{margin-left: 25px;}
</style>
                <!-- 오른쪽 -->
                   <!-- 템플릿 미리보기 -->
				   <div class="viewTmplatDiv">
				   <form method="post" name="clasInsertForm" id ="clasInsertForm" method="post">
                         <h4 class="tit1">학급홈페이지 템플릿 미리보기
                          </h4>
                          <table class="basic_tb addClasTb">
                          	<colgroup>
	                            <col style="width:25%;">
	                            <col style="width:25%;">
	                            <col style="width:25%;">
	                            <col style="width:25%;">
                            </colgroup>
                          	<thead>
                                    <tr>
                                      <th class="ac">템플릿번호</th>
                                      <td scope="col" >
                            	    	<c:out value="${tmMap.tmplatId }"/>
		                              </td>
                               	   </tr>
                               	   <tr>
                               	   	<td colspan='4'>
                               	   	 	<img class='tmplatImg' src="/images/sch/com/cl/<c:out value="${tmMap.tmplatId }"/>.png" width=95%  alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
                               	   	 </td>
                               	   </tr>
                            </thead>
                            <tbody class="addClasTbody">
                            </tbody>
                          </table>
                          <div class="ar mgt10">
                             <a href="javascript:" class="btn btn_dark" id ="clseTmplatBtn">닫기</a>
                          </div> 
				   </form>
				   </div>
				   <!-- //템플릿 미리보기 -->
  <script>
	//닫기
	$(document).on('click','#clseTmplatBtn',function(){
		 $(".viewTmplatDiv").html('');
	});
</script>