<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
				<div class="board_box">
					<section class="boardTop">
						 <!-- 오른쪽 -->
					    <form method="post" name="clubHmpgListForm" id ="clubHmpgListForm" method="post">            
					        <input type="hidden" id="sysId" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>     
					        <input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>     
					        <input type="hidden" id="sysSize" name="sysSize" value="<c:out value="${caMap.sysSize }"/>"/>     
					        <input type="hidden" id="clubHmpgId" name="clubHmpgId" value=""/>
					        <input type="hidden" id ="ordrNm" name="ordrNm" value="${caMap.ordrNm }"/>
					        <input type="hidden" id ="ordrVal" name="ordrVal" value="${caMap.ordrVal }"/>
 					        
					        <p class="board-total">
								<span>전체<strong>&nbsp;<c:out value="${clubHmpgListPaging.totalCo }"/></strong>건 </span>
								&nbsp;
								<span><strong><c:out value="${clubHmpgListPaging.currPage}"/>/<c:out value="${clubHmpgListPaging.totalPage}"/></strong>페이지</span>
							</p>
							<fieldset class="board-srch">
								<div>
									<select name="listCo" class="BD_tm_none selTxt" title="페이지 목록 수">
									   <option value=10 title="10건" <c:if test="${caMap.listCo eq '10'}">selected</c:if> >10건</option>
									   <option value=20 title="20건" <c:if test="${caMap.listCo eq '20'}">selected</c:if> >20건</option>
									   <option value=30 title="30건" <c:if test="${caMap.listCo eq '30'}">selected</c:if> >30건</option>
									   <option value=40 title="40건" <c:if test="${caMap.listCo eq '40'}">selected</c:if> >40건</option>
									   <option value=50 title="50건" <c:if test="${caMap.listCo eq '50'}">selected</c:if> >50건</option>
									</select>
                                <input name="srchClub" id="srchClub" title="동아리 명 입력" class="txt inpTxt common_imemode_active" type="text" value="${caMap.srchClub}" placeholder="동아리 명 입력">
								<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
								</div>
							</fieldset>
						</form>
					</section>
				</div>
                
                <div class="board-text">
                	<table class="select_tb" id = "clubTb">
                     	<colgroup>
                     		<col style="width:10%;">
                          <col style="width:55%;">
                          <col style="width:20%;">
                          <col style="width:15%;">
                         </colgroup>
                         <thead>
                             <tr>
                               <th class="ac">번호</th>
                               <th class="ac" >
                               <span style="position: relative;top:7px; padding-right: 6px;">동아리 명</span>	
                               <span><a href="javascript:" class="ordr" data-id="desc" data-nm="CLUB_HMPG_NM"  >
							   <img id="viewCheck" src="/images/sch/co/na/up.gif"/></a><br>
								<a href="javascript:" class="ordr" data-id="asc"  data-nm="CLUB_HMPG_NM"  >
								<img id="viewCheck" src="/images/sch/co/na/down.gif" style="padding-left:55px;"/></a>
								</span></th>
                                <th class="ac" >
                               <span style="position: relative;top:7px; padding-right: 6px;">생성일</span>	
                               <span><a href="javascript:" class="ordr"  data-id="desc" data-nm="CLUB_CREAT_DT"  >
							   <img id="viewCheck" src="/images/sch/co/na/up.gif"/></a><br>
								<a href="javascript:" class="ordr" data-id="asc" data-nm="CLUB_CREAT_DT"  >
								<img id="viewCheck" src="/images/sch/co/na/down.gif" style="padding-left:41px;"/></a>
								</span></th>
                               <th class="ac" >
                               <span style="position: relative;top:7px; padding-right: 6px;">회원수</span>	
                               <span><a href="javascript:" class="ordr"  data-id="desc" data-nm="CLUB_MBER_COUNT" >
							   <img id="viewCheck" src="/images/sch/co/na/up.gif"/></a><br>
								<a href="javascript:" class="ordr"  data-id="asc" data-nm="CLUB_MBER_COUNT">
								<img id="viewCheck" src="/images/sch/co/na/down.gif" style="padding-left:41px;"/></a>
								</span></th>
                            </tr>
                          </thead>
                         <tbody class ="clubTbody" id="clubTbody" >
                         <c:set var="currIdx" value="${clubHmpgListPaging.maxIdx }" />
                         <c:forEach var="club" items="${clubHmpgListPaging.list }" varStatus="status">
                         	<tr>
                         	  <td class="ac">
                         	  	${currIdx }
                       	  	  </td>
                       	  	  <td class="ac">
                       	  	  	 <a href="/${ctx}/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=${club.clubHmpgId}" target="_blank"> <c:out value="${club.clubHmpgNm }"/></a>
                       	  	  </td>
                       	  	  <td>
                       	  	   	${club.clubCreatDt }
                       	  	  </td>
                       	  	  <td>
                       	  	  	${club.clubMberCount }
                       	  	  </td>
			    			</tr>
                           <c:set var="currIdx" value="${currIdx-1 }" />
                    		</c:forEach>
                        	</tbody>
                     </table>
                </div>        
                        
	               
	               	<!-- 페이징 -->
					<c:out value="${clubHmpgListPaging.pageTag }" escapeXml="false"/>
				   <!-- //페이징 -->
				   
				   	
<script>

//검색
function goSearch(){
	$("#clubHmpgListForm").attr("action","/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgList.do?mi=${mi}").submit();	
};

$(function(){
	$(".ordr").click(function () {
		var ordrNm = $(this).attr("data-nm");
		var ordrVal = $(this).attr("data-id");
		$("#ordrNm").val(ordrNm);
		$("#ordrVal").val(ordrVal);
		$("#clubHmpgListForm").attr("action","/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgList.do?mi=${mi}").submit();	
	});
	
	//검색 ( 엔터 )
	$('#srchHmpgNm').keypress(function(event){
	    if ( event.which == 13 ) {
			 goSearch();
	         return false;
	    }
	});

}); 

</script>