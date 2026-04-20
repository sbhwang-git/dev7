<%@page import="java.util.Map"%>
<%@page import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%
	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	//시스템 총관리자 권한	
	if(CommonAuth.hasAppleAuth(userInfo)){
		request.setAttribute("superAuth","Y");
	}else{
		request.setAttribute("superAuth","N");
	}

%>
<style>
.vote_box .box .vote_ques li #selectVoteMulit { width:130px !important;height: 30px !important; line-height: 30px !important;}
@media (max-width:800px) {	
.voteradio{margin-left:0px !important;}
}

</style>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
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
<script>
$(function(){
	$(document).on('click','#voteList',function(){
		$("#voteListForm").attr("action","/"+$("#sysNm").val()+"/vv/vote/selectVoteViewList.do").submit();
		history.back();
	});
		
	$('input[name="orginlId"]').keydown(function() {
		  if (event.keyCode === 13) {
		    event.preventDefault();
		  };
		});	
	
	$("#voteResult").click(function () {
		
			
			var data = $("#voteListForm");
			
			var url = "/${ctx}/vv/vote/selectVoteResult.do";	
			data.attr("action", url);
			data.attr("method", "post");
			data.attr("target", "voteListForm");
			window.open("", "voteListForm", "scrollbars=yes,resizable=yes,directories=no,toolbar=no,left=480,top=160,width=600,height=800");
			data.submit();    

		});
})


function viewVote(iemSn,voteId){
	var forms = document.voteListForm;
	$("#iemSn").val(iemSn);
	$("#voteNm").val(voteId);
	
	kind = $("#kind").val();
	voteAuthor = $("#voteAuthor").val();
	
	if (kind != '진행') {
		alert("투표상황이 "+kind+"이므로 투표를 할 수 없습니다.");
		return;
	}
	
	var check ="";	
	$( "input[name='chk']:checked" ).each (function (){
		check = check + $(this).val()+"," ;
	});
	check = check.substring(0,check.lastIndexOf(",")); //맨끝 콤마 지우기
	
	if ($("#voteKind").val() == "복수투표") {
		$("#iemSn").val(check);
		
		if (check.length == 0) {
			alert("투표하실 번호를 체크해 주세요.");
			return;
		}
	}
	
	if (voteAuthor == 'voteListChk') {
		if ($("#orginlId").val().length==0) {
			alert("투표아이디를 입력해주세요!!");
			return;
		}
		var orginlId = $.trim($("#orginlId").val());
		$("#orginlId").val(orginlId);
	}
	
	if (confirm("투표하시겠습니까?") == true){    //확인
		$.ajax({
			type : "post",
			url : "/"+$("#sysNm").val()+"/vv/vote/voteCompt.do",
			data : $("form[name='voteListForm']").serialize(),
			dataType : "json",
			success:function(data){
				if (data == 1){
					alert("투표되었습니다.");
					$("#voteListForm").attr("action","/"+$("#sysNm").val()+"/vv/vote/selectVoteViewList.do").submit();	
				}else if(data == 3){
					alert("투표 대상자가 아닙니다.");
				}else if(data == 2){
					alert("투표를 이미 하셨습니다.");
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
	}else{   //취소
	    return;
	}
	
}

</script>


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
<input type="hidden" id="voteMulit" name="voteMulit" value="${voteinfo.voteMulit}"/>
<c:set var ="voteKind" value="${voteinfo.voteKind }"/>
<c:if test ="${voteinfo.voteKind eq '다중투표' }">
<c:set var ="voteKind" value="다건투표"/>
</c:if>
<!-- 투표하기 -->
<div class="vote_box">
	<div class="box">
		<div class="vote_top">
			<h3><span>${voteKind}</span>${voteinfo.voteSj }</h3>
			<p>진행기간 : <span>${voteinfo.voteBgnde } ~ ${voteinfo.voteEndde }</span></p>
		</div>
		<h4 class="tit_vote">투표안내</h4>
		<%-- --%><div class="vote_txt">
<!-- 			<ul> -->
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
<%-- 				<li class="w50"><strong>참여자 수 : </strong>${votePrtcpnt.cnt }</li> --%>
<!-- 				<li class="w50"><strong>참고사항3 : </strong>참고3</li> -->
<!-- 				<li class="w50"><strong>참고사항4 : </strong>참고4</li> -->
<!-- 				<li><strong>참고사항5 : </strong>참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5 참고5</li>길이가 길 경우 -->
<!-- 			</ul> -->
			<br>
			<%-- ${voteinfo.voteDc } --%>
			<c:out value="${voteCn }" escapeXml="false" />
			<br><br>
		</div>
		
		<input type="hidden" id="iemSn" name="iemSn" value=""/>  
		<c:choose>
			<c:when test="${voteinfo.voteKind eq '일반투표'}">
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
				<c:if test="${voteinfo.kind == '진행'}">
				<br>
				<c:if test="${voteinfo.voteAuthor eq 'voteListChk'}"><br><br>
				<b><span style="float: left; font-size:18px;color:#006bb6;" >투표아이디 입력&nbsp;&nbsp;:&nbsp;&nbsp;<input type="text" id="orginlId" name="orginlId" ></span></b>
				<br><br></c:if>
				<br>
				<h4 class="tit_vote">투표문항</h4>
				</c:if>
				<c:if test="${voteinfo.kind == '종료'}"><h4 class="tit_vote">투표결과</h4></c:if>
				
				<!-- 복수투표 -->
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
								
								<c:if test="${voteinfo.kind == '진행'}">
									<span class="vote_check">
										<input class="chk" id="vote${vT.iemSn }" type="checkbox" name='chk' value='${vT.iemSn }' >
										<label class="" for="vote${vT.iemSn }" id="votelabel${vT.iemSn }">선택하기</label>
									</span> 
								</c:if>
		                  		</c:when>
		                  		<c:otherwise>
		                  		<c:if test="${vT.image ne null}">
				                  	<img src="<c:out value="${vT.image}"/>" alt="" onerror="this.src='/images/sch/co/na/noImg.gif'"/>
				                  	<br><br>
		                  		</c:if>
		                  		<p class="ques"><span class="num">${vT.iemSn }</span><c:out value="${vT.voteQesitm }" escapeXml="false"/>
								<c:if test="${voteinfo.kind == '진행'}">
									<span class="vote_check">
										<input class="chk" id="vote${vT.iemSn }" type="checkbox" name='chk' value='${vT.iemSn }' >
										<label class="" for="vote${vT.iemSn }" id="votelabel${vT.iemSn }">선택하기</label>
									</span> 
								</c:if>
								</p>
		                  		</c:otherwise>
		                  	</c:choose>
		                  	
							<!-- 결과표시 -->
							<c:set var="item">${vT.iemSn}count</c:set>
							<c:if test="${voteinfo.kind == '종료'}">
								<c:if test="${voteinfo.voteResultSe eq 'Y'}">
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
							</c:if>
							
							
						</li>
		       		</c:forEach>
					</ul>
		       		<!-- 버튼 -->
					<div class="btn_vote mgt20 ac">
					<c:if test="${superAuth eq 'Y' }">
					<a class="blue" id="voteResult" href="javascript:">투표결과보기</a>
					</c:if>
						<c:if test="${voteinfo.kind == '진행'}">
						<a href = 'javascript:' class="blue" onClick ="viewVote('${vT.iemSn }','<c:out value="${voteinfo.voteSn }"/>')" id='selectVoteBtn'>투표하기</a>
						<a  id="voteList" href = 'javascript:'>취소하기</a>
						</c:if>
<%-- 						<a href="/<c:out value="${ctx }"/>/vv/vote/selectVoteViewList.do?sysId=<c:out value="${voteinfo.sysId }"/>" title="목록">취소하기</a> --%>
						<c:if test="${voteinfo.kind == '종료'}">
						<a  id="voteList" href = 'javascript:'>목록</a>
						</c:if>
						<!-- 버튼 기타 -->
						<!-- <a href="" class="green">투표하기</a>
						<a href="" class="line">취소하기</a>
						<a href="" class="blue_l">취소하기</a>
						<a href="" class="green_l">취소하기</a> -->
						<!-- //버튼 기타 -->
					</div>
				</c:if>
				<!-- 복수투표 -->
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
							<c:if test="${voteinfo.kind == '진행'}">
							<span id="selectVoteMulit"><input type="radio" class="selectVote" value="${vT.iemSn}" data-sn="${vT.groupIem}" name="selectVote${vT.groupIem}" style="width:20px;height:20px;">투표하기</span>
<%-- 								<a href = 'javascript:' onClick ="viewVote('${vT.iemSn }','<c:out value="${vT.voteSn }"/>')" id='selectVoteBtn'>투표하기</a> --%>
								</c:if>
							</c:when>
		                  	<c:otherwise>
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
								</span>
								<c:if test="${voteinfo.kind == '진행'}">
								<span id="selectVoteMulit"><input type="radio" class="selectVote" value="${vT.iemSn}" data-sn="${vT.groupIem}" name="selectVote${vT.groupIem}"  style="width:20px;height:20px;">투표하기</span>
<%-- 								<a href = 'javascript:' onClick ="viewVote('${vT.iemSn }','<c:out value="${vT.voteSn }"/>')" id='selectVoteBtn'>투표하기</a> --%>
								</c:if>
								<br>
								<br>
								<c:out value="${vT.voteQesitm }" escapeXml="false"/>
								 
		                  	</c:otherwise>
		                  	</c:choose>
							<br/><br/>
							<c:set var="item">${var.count}count</c:set>
							<!-- //결과값이 표기 되어야 할때 -->
<%-- 							<c:if test="${voteinfo.kind == '종료'}"> --%>
								<c:if test="${voteinfo.voteResultSe eq 'Y'}">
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
<%-- 							</c:if> --%>
						</li>
		       		</c:forEach>
		       		</ul>
				</c:when>
				<c:otherwise>
				<ul class="vote_ques"> 
				<c:forEach var="vT" items="${voteIteminfo }" > 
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
								<a href = 'javascript:' onClick ="viewVote('${vT.iemSn }','<c:out value="${vT.voteSn }"/>')" id='selectVoteBtn'>투표하기</a>
								</c:if>
							</c:when>
		                  	<c:otherwise>
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
								</span>
								<br>
								<br>
								<c:out value="${vT.voteQesitm }" escapeXml="false"/>
								<c:if test="${voteinfo.kind == '진행'}">
								<a href = 'javascript:' onClick ="viewVote('${vT.iemSn }','<c:out value="${vT.voteSn }"/>')" id='selectVoteBtn'>투표하기</a>
								</c:if>
		                  	</c:otherwise>
		                  	</c:choose>
							<br/><br/>
							<c:set var="item">${vT.iemSn}count</c:set>
							
							<!-- //결과값이 표기 되어야 할때 -->
							<c:if test="${voteinfo.kind == '종료'}">
								<c:if test="${voteinfo.voteResultSe eq 'Y'}">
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
							</c:if>
						</li>
		       		</c:forEach>
		       		</ul>
				
				</c:otherwise>
				</c:choose>
				
		       		<c:if test="${voteinfo.kind == '종료'}">
		       		<div class="btn_vote mgt20 ac">
		       		<c:if test="${superAuth eq 'Y' }">
					<a class="blue" id="voteResult" href="javascript:">투표결과보기</a>
					</c:if>
						<a  id="voteList" href = 'javascript:'>목록</a>
					</div>
					</c:if>
				</c:if>
				<!-- 복수투표X -->
			</c:when>
			<c:when test="${voteinfo.voteKind eq '다중투표'}">
			<br>
				<c:if test="${voteinfo.voteAuthor eq 'voteListChk'}"><br>
				<b><span style="float: left; font-size:18px;color:#006bb6;" >투표아이디 입력&nbsp;&nbsp;:&nbsp;&nbsp;<input type="text" id="orginlId" name="orginlId" ></span></b>
				<br><br><br><br></c:if>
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
						<c:if test="${vT.voteKind eq '찬반투표' && vT.voteKind ne null }">
						<c:set var="groupIem" value="${vT.voteGroupSn}"/>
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
						 <ul class="vote_ques2">
							<li><input type="radio" name='selectVote${groupIem}' class="selectVote voteradio" data-sn="${groupIem }" value="1" style="width:25px; height:25px;float:left;margin-top:20px;margin-left: 50px;"><a href = 'javascript:' class='btn btn_yellow' style="float:left; width: 40%; line-height:40px; margin-left: 15px;">찬성</a></li>
							<li><input type="radio" name='selectVote${groupIem}' class="selectVote voteradio" data-sn="${groupIem }" value="2" style="width:25px; height:25px; float:left;margin-top:20px;margin-left: 50px;"><a href = 'javascript:' class='btn btn_yellow' style="float:left;width: 40%; line-height:40px;  margin-left: 15px;">반대</a></li>
						</ul>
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
							<c:if test="${voteinfo.kind == '진행'}">
								<c:choose>
								<c:when test="${vT.votePluralSe eq 'Y' }">
								<span id="selectVoteMulit"><input class="chk selectVote"  type="checkbox"data-sn="${vT.groupIem}"  name='selectVote${vT.groupIem}' value='${vT.iemSn }' >투표하기</span>
								</c:when>
								<c:otherwise>
								<span id="selectVoteMulit"><input type="radio" class="selectVote" value="${vT.iemSn}" data-sn="${vT.groupIem}" name="selectVote${vT.groupIem}"  style="width:20px;height:20px;">투표하기</span>
								</c:otherwise>
								</c:choose>

								</c:if>
							</c:when>
		                  	<c:otherwise>
			                  	<span class="ques"><span class="num">${vT.iemSn }</span>
								</span>
								<c:if test="${voteinfo.kind == '진행'}">
								<c:choose>
								<c:when test="${vT.votePluralSe eq 'Y' }">
								<span id="selectVoteMulit"><input class="chk selectVote"  type="checkbox" c data-sn="${vT.groupIem}"  name='selectVote${vT.groupIem}' value='${vT.iemSn }' >투표하기</span>
								</c:when>
								<c:otherwise>
								<span id="selectVoteMulit"><input type="radio" class="selectVote" value="${vT.iemSn}" data-sn="${vT.groupIem}" name="selectVote${vT.groupIem}"  style="width:20px;height:20px;">투표하기</span>
								</c:otherwise>
								</c:choose>
								</c:if>
								<br>
								<br>
								<c:out value="${vT.voteQesitm }" escapeXml="false"/>
								 
		                  	</c:otherwise>
		                  	</c:choose>
							<br/><br/>
							</c:if>
							<c:set var="item">${var.count}count</c:set>
							<!-- //결과값이 표기 되어야 할때 -->
<%-- 							<c:if test="${voteinfo.kind == '종료'}"> --%>
								<c:if test="${voteinfo.voteResultSe eq 'Y'}">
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
<%-- 							</c:if> --%>
						</li>
		       		</c:forEach>
		       		</ul>
					
					
					
					
			</c:when>
			<c:otherwise>
				<!-- 찬반투표 -->
				<c:if test="${voteinfo.kind == '진행'}">
				<c:if test="${voteinfo.voteAuthor eq 'voteListChk'}">
					<br>
						<b><span style="font-size:18px;color:#006bb6;" >투표아이디 입력&nbsp;&nbsp;:&nbsp;&nbsp;<input type="text" id="orginlId" name="orginlId" ></span></b>
<!-- 					<span class="ac">고유번호 입력&nbsp;&nbsp;:&nbsp;&nbsp;<input type="text" id="orginlId" name="orginlId"></span> -->
					<br>
				</c:if>
				<ul class="vote_ques2">
					<li><a href = 'javascript:' class='btn btn_yellow' onClick ="viewVote('1','<c:out value="${voteinfo.voteSn }"/>')" id='selectVoteBtn'>찬성</a></li>
					<li><a href = 'javascript:' class='btn btn_yellow' onClick ="viewVote('2','<c:out value="${voteinfo.voteSn }"/>')" id='selectVoteBtn'>반대</a></li>
				</ul>
				</c:if>
				
				<!-- //결과값이 표기 되어야 할때 -->
				<c:if test="${voteinfo.kind == '종료'}">
					<c:if test="${voteinfo.voteResultSe eq 'Y'}">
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
					</c:if>
					<div class="btn_vote mgt20 ac">
					<c:if test="${superAuth eq 'Y' }">
					<a class="blue" id="voteResult" href="javascript:">투표결과보기</a>
					</c:if>
						<a  id="voteList" href = 'javascript:'>목록</a>
					</div>
				</c:if>
			</c:otherwise>
		</c:choose>
		
	</div>											
</div>


	<c:if test="${voteinfo.votePluralSe ne 'Y' and voteinfo.kind == '진행'}">
	<div class="btn_st ar mgt20">
		<c:if test="${superAuth eq 'Y' }">
					<a class="blue" id="voteResult" href="javascript:">투표결과보기</a>
					</c:if>
					<c:if test="${voteinfo.voteMulit eq 'B' }">
					<a class="yellow" id="voteSelect" href="javascript:">투표하기</a>
					</c:if>
		<a class="black" id="voteList" href="javascript:">취소하기</a>
<%-- 		<a href="/<c:out value="${ctx }"/>/vv/vote/selectVoteViewList.do?sysId=<c:out value="${voteinfo.sysId }"/>" title="목록" class="black">목록</a> --%>
	</div>
	</c:if>
</div>
</form>
<script>
$(function () {
	
		$(".voteGroup").hide();
		var groupSn = $("#firstGroup").val();
		$(".group"+groupSn).show();

		
	
	$("#voteSelect").click(function () {
		var voteCk = false;
		var dataSj ="";
		var check="";
		$(".groupSn").each(function (index) {
			var groupSn = $(this).val();
			dataSj = $(this).attr("data-sj");
			var selVote= $("[name='selectVote"+groupSn+"']:checked").length;
			if(selVote < 1){
				voteCk = false;
				return false;
			}else{
			    voteCk = true;
				return true
			}
			
		});
		if(!voteCk){
			alert(dataSj+" 투표 문항을 선택해주세요");
		}else{
			
			$(".selectVote:checked").each (function (){
			 var dataSn= $(this).attr("data-sn");
				check = check + dataSn + "/" +$(this).val()+"," ;
			});
		
			
			check = check.substring(0,check.lastIndexOf(",")); //맨끝 콤마 지우기
			
			
			voteAuthor = $("#voteAuthor").val();
			if (voteAuthor == 'voteListChk') {
				if ($("#orginlId").val().length==0) {
					alert("투표아이디를 입력해주세요!!");
					return;
				}
			}
				var orginlId = $.trim($("#orginlId").val());
				$("#orginlId").val(orginlId);
				
				$("#iemSn").val(check);
			if (confirm("투표하시겠습니까?") == true){    //확인
				$.ajax({
					type : "post",
					url : "/"+$("#sysNm").val()+"/vv/vote/voteCompt.do",
					data : $("form[name='voteListForm']").serialize(),
					dataType : "json",
					success:function(data){
						if (data == 1){
							alert("투표되었습니다.");
		$("#voteListForm").attr("action","/"+$("#sysNm").val()+"/vv/vote/selectVoteViewList.do").submit();	
						}else if(data == 3){
							alert("투표 대상자가 아닙니다.");
						}else if(data == 2){
							alert("투표를 이미 하셨습니다.");
						}else{
							alert("잘못된 접속 정보 입니다.");
						}
						
					},
					error : function(data) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}	
				});
			}else{   //취소
			    return;
			}
		}
			
});
	});
	
	
function groupMove(targetId,hideClass,group,voteTem,voteKind){
	$("."+hideClass).hide();
	if(voteKind =='일반투표'){
		if(voteTem == "B"){
			$(".voteCss").html('<link href="/css/sch/co/vv/voteB.css" rel="stylesheet">');
		}else{
			$(".voteCss").html('<link href="/css/sch/co/vv/voteA.css" rel="stylesheet">');
		}
	}else{
		$(".voteCss").html('<link href="/css/sch/co/vv/vote.css" rel="stylesheet">');
	}
	$("#groupDiv"+targetId).show(); 
	$(".tab_st li").removeClass("on");
	$(".tab_st li[data-id="+targetId+"]").addClass("on");
	
	$(".voteGroup").hide();
	$(".group"+group).css("display","block");
	}
</script>
