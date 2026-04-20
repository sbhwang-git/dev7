<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
</head>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@page import="java.util.Map"%>
<%@page import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="/css/sch/web/common/schl_con_common.css" rel="stylesheet">
  <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>

<c:if test="${voteinfo.voteKind eq '일반투표'}">
<c:if test="${voteinfo.voteTemplate eq 'A'}">
<link href="/css/sch/co/vv/voteA.css" rel="stylesheet">
</c:if>
<c:if test="${voteinfo.voteTemplate eq 'B'}">
<link href="/css/sch/co/vv/voteB.css" rel="stylesheet">
</c:if>
</c:if>
<c:if test="${voteinfo.voteKind ne '일반투표'}">
<link href="/css/sch/co/vv/vote.css" rel="stylesheet">
</c:if>



<form method="post" name="voteListForm" id ="voteListForm" method="post">   
<div class="BD_table">
<input type="hidden" id="sysNm" name="sysNm" value="${ctx}"/>   
<input type="hidden" id="kind" name="kind" value="${voteinfo.kind}"/>  
<input type="hidden" id="voteAuthor" name="voteAuthor" value="${voteinfo.voteAuthor}"/>  
<input type="hidden" id="voteKind" name="voteKind" value='<c:if test="${voteinfo.votePluralSe eq 'Y'}">복수투표</c:if>'/>  

<input type="hidden" id="srchVoteAt" name="srchVoteAt" value='<c:if test="${voteMap.srchVoteAt}"></c:if>'/>  
<input type="hidden" id="srchVoteOp" name="srchVoteOp" value='<c:if test="${voteMap.srchVoteOp}"></c:if>'/>  
<input type="hidden" id="srchVote" name="srchVote" value='<c:if test="${voteMap.srchVote}"></c:if>'/>  
<input type="hidden" id="startDate" name="startDate" value='<c:if test="${voteMap.startDate}"></c:if>'/>  
<input type="hidden" id="endDate" name="endDate" value='<c:if test="${voteMap.endDate}"></c:if>'/>  
<input type="hidden" id="voteNm" name="voteNm" value="${voteinfo.voteSn}"/>


<!-- 투표하기 -->
<div class="vote_box">
	<div class="box">
		<div class="vote_top">
			<h3><span>${voteinfo.voteKind }</span>${voteinfo.voteSj }</h3>
			<p>진행기간 : <span>${voteinfo.voteBgnde } ~ ${voteinfo.voteEndde }</span></p>
		</div>
		<h4 class="tit_vote">투표안내</h4>
		<%-- --%><div class="vote_txt">
 			<ul> 
				<c:if test="${voteinfo.voteResultSe eq 'Y'}">
<!-- 				<li class="w50"><strong>참고사항 : </strong>결과표시</li>길이가 짧을 경우 li에 class="w50" 추가 -->
				</c:if>
				<c:if test="${voteinfo.voteResultSe ne 'Y'}">
<!-- 				<li class="w50"><strong>참고사항 : </strong>결과표시안함</li>길이가 짧을 경우 li에 class="w50" 추가 -->
				</c:if>
				<c:if test="${voteinfo.voteAnnymtySe eq 'Y'}">
<!-- 				<li class="w50"><strong>참고사항 : </strong>익명투표</li>길이가 짧을 경우 li에 class="w50" 추가 -->
				</c:if>
				<c:if test="${voteinfo.votePluralSe eq 'Y'}">
<!-- 				<li class="w50"><strong>참고사항 : </strong>복수투표</li>길이가 짧을 경우 li에 class="w50" 추가 -->
				</c:if>
	<li class="w50"><b>참여자 수 :</b> ${votePrtcpnt.cnt }</li> 
<!-- 				<li class="w50"><strong>참고사항3 : </strong>참고3</li> -->
<!-- 				<li class="w50"><strong>참고사항4 : </strong>참고4</li> -->
<!-- 				<li><strong>참고사항5 : </strong>참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5</li>길이가 길 경우 -->
			</ul>
			<br>
			<%-- ${voteinfo.voteDc } --%>
			<c:out value="${voteCn }" escapeXml="false" />
			<br><br>
		</div>
		
		<input type="hidden" id="iemSn" name="iemSn" value=""/>  
		<c:choose>
			<c:when test="${voteinfo.voteKind eq '일반투표'}">
				<h4 class="tit_vote">투표결과</h4>
				<!-- 복수투표 -->
				<c:if test="${voteinfo.voteMulit eq 'B'}">
					<br>
					<ul class="tab_st tab_li2">
					<c:forEach var="vG" items="${voteGroupList }" varStatus="status" >
		  				<li data-id="${status.count }"   style="width:auto;" <c:if test="${status.count eq 1}">class="on"</c:if>><a href="javascript:groupMove('${status.count }','hideClass','${vG.voteGroupSn}')"  style="width:auto;" title="">${vG.voteGroupSj} </a></li>
		  					<input type="hidden" class="groupSn" value ="${vG.voteGroupSn}" data-id ="${status.count }"  data-sj="${vG.voteGroupSj}"/>
		  				<c:if test="${status.count  eq 1 }">
		  					<input type="hidden" id="firstGroup" value ="${vG.voteGroupSn}" />
		  				</c:if>
					</c:forEach>
					</ul>
				</c:if>
				
				<c:if test="${voteinfo.votePluralSe eq 'Y'}">
				<ul class="vote_ques"> 
					<c:forEach var="vT" items="${voteIteminfo }" > 
						<li>
		                  	<c:choose>
		                  		<c:when test="${voteinfo.voteTemplate eq 'B'}">
		                  		<c:if test="${vT.image ne null}">
				                  	<img src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
				                  	<br><br>
		                  		</c:if>
		                  		<div class="iemSn">
		                  		<span class="ques"><span class="num">${vT.iemSn }</span>
		                  		<br><br><c:out value="${vT.voteQesitm }" escapeXml="false"/>
								</span>
								</div>
								<br>
								<br>
		                  		</c:when>
		                  		<c:otherwise>
		                  		<c:if test="${vT.image ne null}">
				                  	<img src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
				                  	<br><br>
		                  		</c:if>
		                  		<p class="ques"><span class="num">${vT.iemSn }</span><c:out value="${vT.voteQesitm }" escapeXml="false"/>
								</p>
		                  		</c:otherwise>
		                  	</c:choose>
		                  	
							<!-- 결과표시 -->
							<c:set var="item">${vT.iemSn}count</c:set>
									<p class="result">
									<c:if test="${voteCountMap.total != 0}">
										<span class="graph" style="width:${100*voteCountMap[item] / voteCountMap.total}%;"></span>
									</c:if>
									<c:if test="${voteCountMap.total == 0}">
										<span class="graph" style="width:${voteCountMap[item]}%;"></span>
									</c:if>
									<span class="parti">${voteCountMap[item]}명</span>
									</p><!-- //결과값이 표기 되어야 할때 -->
						</li>
		       		</c:forEach>
					</ul>
		       		<!-- 버튼 -->
					</div>
				</c:if>
				<!-- 복수투표X -->
				<c:if test="${voteinfo.votePluralSe ne 'Y'}">
				<c:choose>
				<c:when test="${voteinfo.voteMulit eq 'B'}">
				<ul class="vote_ques"> 
				<c:forEach var="vT" items="${voteIteminfo }" varStatus="var" > 
						<li class="voteGroup group${vT.groupIem }">
							<c:if test="${vT.image ne null}">
			                  	<img src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
			                  	<br><br>
		                  	</c:if>
		                  	<c:choose>
		                  	<c:when test="${voteinfo.voteTemplate eq 'B'}">
		                  	<div class="iemSn">
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
			                  	<br><br>
			                  	<span class="voteQesitm"><c:out value="${vT.voteQesitm }" escapeXml="false"/></span>
							</span>
							</div>
							</c:when>
		                  	<c:otherwise>
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
								</span>
								<br>
								<br>
								<c:out value="${vT.voteQesitm }" escapeXml="false"/>
		                  	</c:otherwise>
		                  	</c:choose>
							<br/><br/>
							<c:set var="item">${var.count}count</c:set>
							<!-- //결과값이 표기 되어야 할때 -->
									<p class="result">
									<c:if test="${voteCountMap.total != 0}">
										<span class="graph" style="width:${100*voteCountMap[item] / votePrtcpnt.cnt}%;"></span>
									</c:if>
									<c:if test="${voteCountMap.total == 0}">
										<span class="graph" style="width:${voteCountMap[item]}%;"></span>
									</c:if>
									<span class="parti">${voteCountMap[item]}명</span>
									</p><!-- //결과값이 표기 되어야 할때 -->
						</li>
		       		</c:forEach>
		       		</ul>
				
				
				</c:when>
				<c:otherwise>
				<ul class="vote_ques"> 
				<c:forEach var="vT" items="${voteIteminfo }" varStatus="var" > 
						<li>
							<c:if test="${vT.image ne null}">
			                  	<img src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
			                  	<br><br>
		                  	</c:if>
		                  	<c:choose>
		                  	<c:when test="${voteinfo.voteTemplate eq 'B'}">
		                  	<div class="iemSn">
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
			                  	<br><br>
			                  	<span class="voteQesitm"><c:out value="${vT.voteQesitm }" escapeXml="false"/></span>
			                  	
							</span>
							
							</div>
							<c:if test="${voteinfo.kind == '진행'}">
								</c:if>
							</c:when>
		                  	<c:otherwise>
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
								</span>
								<br>
								<br>
								<c:out value="${vT.voteQesitm }" escapeXml="false"/>
								<c:if test="${voteinfo.kind == '진행'}">
								</c:if>
		                  	</c:otherwise>
		                  	</c:choose>
							<br/><br/>
							<c:set var="item">${var.count}count</c:set>
							<!-- //결과값이 표기 되어야 할때 -->
									<p class="result">
									<c:if test="${voteCountMap.total != 0}">
										<span class="graph" style="width:${100*voteCountMap[item] / votePrtcpnt.cnt}%;"></span>
									</c:if>
									<c:if test="${voteCountMap.total == 0}">
										<span class="graph" style="width:${voteCountMap[item]}%;"></span>
									</c:if>
									<span class="parti">${voteCountMap[item]}명</span>
									</p><!-- //결과값이 표기 되어야 할때 -->
						</li>
		       		</c:forEach>
		       		</ul>
		       		</c:otherwise>
		       		</c:choose>
				</c:if>
				<!-- 복수투표X -->
			</c:when>
			<c:when test="${voteinfo.voteKind eq '다중투표'}"><br>
					<ul class="tab_st tab_li2">
					<c:forEach var="vG" items="${voteGroupList }" varStatus="status" >
					
		  				<li data-id="${status.count }"  data="${vG.voteKind }" data-nm="${vG.voteTemplate }" style="width:auto;" <c:if test="${status.count eq 1}">class="on"</c:if>><a href="javascript:groupMove('${status.count }','hideClass','${vG.voteGroupSn}','${vG.voteTemplate}','${vG.voteKind }')"  style="width:auto;" title="">${vG.voteGroupSj} </a></li>
		  					<input type="hidden" class="groupSn" value ="${vG.voteGroupSn}" data-id ="${status.count }"  data-sj="${vG.voteGroupSj}"/>
		  				<c:if test="${status.count  eq 1 }">
		  					<input type="hidden" id="firstGroup" value ="${vG.voteGroupSn}" />
		  				</c:if>
		  				
					</c:forEach>
					<span class="voteCss">
		  				<c:choose>
		  					 <c:when test="${voteGroupList[0].voteKind eq '일반투표' && voteGroupList[0].voteTemplate eq 'A'}">
		  					 	<link href="/css/sch/co/vv/voteA.css" rel="stylesheet">
		  					 </c:when>
		  					 <c:when test="${voteGroupList[0].voteKind eq '일반투표' && voteGroupList[0].voteTemplate eq 'B'}">
		  					 	<link href="/css/sch/co/vv/voteB.css" rel="stylesheet">
		  					 </c:when>
		  					 <c:otherwise>
		  					 	<link href="/css/sch/co/vv/vote.css" rel="stylesheet">
		  					 </c:otherwise>
		  				</c:choose>
						</span>
					</ul>
					
					
					
					<ul class="vote_ques"> 
				<c:forEach var="vT" items="${voteIteminfo }" varStatus="var" >
						<li class="voteGroup group${vT.voteGroupSn }">
	<c:set var="ck1" value="apprvl${vT.voteGroupSn}"/>
	<c:set var="ck2" value="opps${vT.voteGroupSn}"/>
	<c:set var="item">${var.count}count</c:set> 
						<c:if test="${vT.voteKind eq '찬반투표' && vT.voteKind ne null }">
						<c:if test="${vT.voteQesitm ne null }">
						 	<div class="iemSn" style="text-align:center;">
						 <c:if test="${vT.image ne null }">
			                  	<img style="width:30%; height:250px;" src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
			                  	<br><br>
		                  	</c:if>
		                 
			                  	<br><br>
			                  	<span class="voteQesitm"><c:out value="${vT.voteQesitm }" escapeXml="false"/></span>
			                  	
							</span>
							</div>
							</c:if>
						 <c:if test="${voteCountMap.total != 0}">
							<c:forEach varStatus="var" begin="1" end="2">
								<c:if test="${var.count eq 1 }">
									<p class="ques"><span class="num">1</span>찬성</p>
									<p class="result"><span class="graph" style="width:${100*voteCountMap[ck1]  / voteCountMap.total}%;"></span><span class="parti">${voteCountMap[ck1]}명</span></p><!-- //결과값이 표기 되어야 할때 -->
									<br>
								</c:if>
								<c:if test="${var.count ne 1 }">
									<p class="ques"><span class="num">2</span>반대</p>
									<p class="result"><span class="graph" style="width:${100*voteCountMap[ck2]/ voteCountMap.total}%;"></span><span class="parti">${voteCountMap[ck2]}명</span></p><!-- //결과값이 표기 되어야 할때 -->
								</c:if>
							</c:forEach>
						</c:if>
						<c:if test="${voteCountMap.total == 0}">
							<c:forEach varStatus="var" begin="1" end="2">
								<c:if test="${var.count eq 1 }">
									<p class="ques"><span class="num">1</span>찬성</p>
									<p class="result"><span class="graph" style="width:${voteCountMap[ck1]}%;"></span><span class="parti">${voteCountMap[ck1]}명</span></p><!-- //결과값이 표기 되어야 할때 -->
									<br>
								</c:if>
								<c:if test="${var.count ne 1 }">
									<p class="ques"><span class="num">2</span>반대</p>
									<p class="result"><span class="graph" style="width:${voteCountMap[ck2]}%;"></span><span class="parti">${voteCountMap[ck2]}명</span></p><!-- //결과값이 표기 되어야 할때 -->
								</c:if>
							</c:forEach>
						</c:if>
						</c:if>
						<c:if test="${vT.voteKind eq '일반투표' }">
						
							<c:if test="${vT.image ne null}">
			                  	<img src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
			                  	<br><br>
		                  	</c:if>
		                  	<c:choose>
		                  	<c:when test="${voteinfo.voteTemplate eq 'B'}">
		                  	<div class="iemSn">
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
			                  	<br><br>
			                  	<span class="voteQesitm"><c:out value="${vT.voteQesitm }" escapeXml="false"/></span>
							</span>
							</div>
							</c:when>
		                  	<c:otherwise>
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
								</span>
								<br>
								<br>
								<c:out value="${vT.voteQesitm }" escapeXml="false"/>
								 
		                  	</c:otherwise>
		                  	</c:choose>
							<br/><br/>
						
							
							<!-- //결과값이 표기 되어야 할때 -->
									<p class="result">
									<c:if test="${voteCountMap.total != 0}">
										<span class="graph" style="width:${100*voteCountMap[item] / voteCountMap.total}%;"></span>
									</c:if>
									<c:if test="${voteCountMap.total == 0}">
										<span class="graph" style="width:${voteCountMap[item]}%;"></span>
									</c:if>
									<span class="parti">${voteCountMap[item]}명</span>
									</p><!-- //결과값이 표기 되어야 할때 -->
										</c:if>
						</li>
		       		</c:forEach>
		       		</ul>
			</c:when>
			<c:otherwise>
				<!-- //결과값이 표기 되어야 할때 -->
						<h4 class="tit_vote">투표결과</h4>
						<ul class="vote_ques">
						<li>
							<c:if test="${voteCountMap.total != 0}">
								<p class="ques"><span class="num">1</span>찬성</p>
								<p class="result"><span class="graph" style="width:${100*voteCountMap.apprvl / voteCountMap.total}%;"></span><span class="parti">${voteCountMap.apprvl}명</span></p><!-- //결과값이 표기 되어야 할때 -->
								<br>
								<p class="ques"><span class="num">2</span>반대</p>
								<p class="result"><span class="graph" style="width:${100*voteCountMap.opps / voteCountMap.total}%;"></span><span class="parti">${voteCountMap.opps}명</span></p><!-- //결과값이 표기 되어야 할때 -->
							</c:if>
							<c:if test="${voteCountMap.total == 0}">
								<p class="ques"><span class="num">1</span>찬성</p>
								<p class="result"><span class="graph" style="width:${voteCountMap.apprvl}%;"></span><span class="parti">${voteCountMap.apprvl}명</span></p><!-- //결과값이 표기 되어야 할때 -->
								<br>
								<p class="ques"><span class="num">2</span>반대</p>
								<p class="result"><span class="graph" style="width:${voteCountMap.opps}%;"></span><span class="parti">${voteCountMap.opps}명</span></p><!-- //결과값이 표기 되어야 할때 -->
							</c:if>
						</li>
						</ul>
					<div class="btn_vote mgt20 ac">
					</div>
			</c:otherwise>
		</c:choose>
		
	</div>											
</div>
</div>
</form>
<script>
$(function () {
	$(".voteGroup").hide();
	var groupSn = $("#firstGroup").val();
	$(".group"+groupSn).show();
});
function groupMove(targetId,hideClass,group){
	$("."+hideClass).hide();
	$("#groupDiv"+targetId).show(); 
	$(".tab_st li").removeClass("on");
	$(".tab_st li[data-id="+targetId+"]").addClass("on");
	
	$(".voteGroup").hide();
	$(".group"+group).show();
	}

</script>
