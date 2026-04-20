<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
.vote_box .box .vote_ques {margin-top:10px; overflow:hidden;}
.vote_box .box .vote_ques li {position:relative; padding:15px 0; border-bottom:1px dashed #b2b7c7;}
.vote_box .box .vote_ques li .ques {position:relative; min-height:20px; padding:5px 80px 5px 40px;}
.vote_box .box .vote_ques li .num {position:absolute; top:0; left:0; display:block; width:30px; height:30px; line-height:30px; color:#fff; font-family:'NanumBold'; text-align:center; border-radius:15px; background:#757e9b;}
.vote_box .box .vote_ques li .result {position:relative; margin:10px 80px 0 0; height:8px; border:1px solid #e3e8eb; background:#f5f7f8;}
.vote_box .box .vote_ques li .graph {position:absolute; top:-1px; left:0; display:block; height:8px; border:1px solid #037bc4; background:#048bdd;}
.vote_box .box .vote_ques li .parti {position:absolute; top:-5px; right:-80px; padding-left:25px; background:url('/images/sch/ap/vv/icon_vote.gif') no-repeat left 2px;}

.btn_M {display:inline-block; *display:inline; zoom:1; margin:0 3px 3px 0; font-family:"NanumBold"; font-size:13px; color:#fff; line-height:20px; text-align:center; border-radius:3px; vertical-align:middle; -ms-touch-action:manipulation; touch-action:manipulation; border:1px solid transparent; white-space:nowrap; padding:3px 10px}
</style>


<script>
$(document).ready(function(){
	$('#pageTitle').text("투표 관리");
	$('#subContent h1').text("투표결과");
	$('#subContent p strong ').text("투표 관리");
});
</script>

                <!-- 오른쪽 -->
				<c:if test="${!empty chVoteInfo }">
                <form method="post" name="chForm" id ="chForm" method="post"> 
                	<input type="hidden" id="voteNm" name="voteNm" value="<c:out value="${voteinfo.voteSn }"/>"/>            
                    <input type="hidden" id="sysNm" name="sysNm" value=""/>  
                    <c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
					<input type="hidden" id = "srchClasYear" name="srchClasYear"  value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                	<input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                    
                    <!-- 콘텐츠 -->               
                       <h6 class="tit2 mgt20">투표 정보</h6>
                       <div class="BD_list">
                        <table class="basic_tb">
                        	<colgroup>
	                            <col style="width:20%;">
	                            <col style="width:80%;">
                            </colgroup>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>제목</th>
									<td><c:out value="${chVoteInfo.voteSj }"/></td>
								</tr>
								<tr>
									<th scope="row"><span class="ess_itm">*</span>진행기간</th>
									<td>시작일&nbsp; : &nbsp;<c:out value="${chVoteInfo.voteBgnde }"/> 
										&nbsp;&nbsp;&nbsp;&nbsp;
										종료일&nbsp; : &nbsp;<c:out value="${chVoteInfo.voteEndde }"/> 
									</td>	
								</tr>
                        </table>
                        </div>
				</form>
                        
				<h6 class="tit2 mgt20">투표현황</h6>
			    <c:forEach var="vT" items="${voteIteminfo }" > 
			    	<div class="vote_box">
					<div class="box">
				    <ul class="vote_ques"> 
				    	<li>
				    		<p class="ques"><span class="num"><c:out value="${vT.iemSn }"/></span><c:out value="${vT.voteQesitm }"/></p>
							<c:set var="item"><c:out value="${vT.iemSn}"/>count</c:set>
							<p class="result">
							<c:if test="${voteCountMap.total != 0}">
								<span class="graph" style="width:<c:out value="${100*voteCountMap[item] / voteCountMap.total}"/>%;"></span>
							</c:if>
							<c:if test="${voteCountMap.total == 0}">
								<span class="graph" style="width:<c:out value="${voteCountMap[item]}"/>%;"></span>
							</c:if>
							<span class="parti"><c:out value="${voteCountMap[item]}"/>명</span>
							</p>
						</li>
				    </ul>
				    </div>
				    </div>
			    </c:forEach>
				</c:if>
				   	
