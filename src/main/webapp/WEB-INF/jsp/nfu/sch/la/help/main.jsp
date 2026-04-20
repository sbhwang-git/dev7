<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="reqUri" value="${requestScope['javax.servlet.forward.request_uri']}"/>
<c:set var="manageYn" value="N" />
<c:if test="${fn:indexOf(reqUri,'/apple/tm/sysWidg/selectWidgManageDisp.do') > -1 }">
	<c:set var="manageYn" value="Y" />
</c:if>

    
     
        
            <div class="main_visual">
                  <div class="slogan">
    				<p class="slogan1"><img src="/images/sch/web/help/main/m_slogan1.png" alt="학교 홈페이지 지원센터입니다."></p> <!-- 200226 -->
    				<br>
	    			<p class="slogan2"><img src="/images/sch/web/help/main/m_slogan2.png" alt="기술지원, 질의답변, 최신 정보제공 등의 서비스로"><img src="/images/sch/web/help/main/m_slogan3.png" alt="학교현장의 홈페이지 운영을 지원합니다."></p><!--200221 추가--><!-- 200226 -->
				</div>
<br>
                <!-- M_link -->
                <div class="M_link01">
                    <ul>
                        <li class="link_01"><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"><img src="/images/sch/web/help/main/m_link01.png" alt="수정요청"><span>수정요청</span></a></li>
                        <li class="link_02"><a href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915"><img src="/images/sch/web/help/main/m_link02.png" alt="묻고답하기"><span>묻고답하기</span></a></li>
                        <li class="link_03"><a href="/help/na/ntt/selectNttList.do?mi=1838&bbsId=905"><img src="/images/sch/web/help/main/m_link03.png" alt="자주하는 질문"><span>자주하는 질문</span></a></li>
                        <li class="link_04"><a href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"><img src="/images/sch/web/help/main/m_link04.png" alt="업무자료실"><span>업무자료실</span></a></li>
<%--                        <li class="link_05"><a href="/help/na/ntt/selectNttList.do?mi=527943&bbsId=5035641"><img src="/images/sch/web/help/main/m_link05.png" alt="메인디자인 변경신청"><span>메인디자인 변경신청</span></a></li>--%>
                    </ul>
                </div>
                <!-- //M_link --> 
                
            </div>
            <!-- main_visual --> 
            
            <!-- main_content -->
            <div class="main_content">
                <div class="main_con1"> 
                    <!-- 공지사항01 -->
                    <div class="notice01">
                        <h2 class="tit_1"><a href="javascript:void(0);" class="current">공지사항</a></h2>
                        <div class="list_box on">
                            <ul>
                            <c:forEach var="ntt" items="${helpmininttList1}" varStatus="status">
    							<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=1837"><c:if test="${ntt.newTag ne '' }"><img src="/images/sch/co/na/new_01.gif" alt="new"></c:if>&nbsp;&nbsp;&nbsp;${ntt.nttSj}</a>  <span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
							</c:forEach>
                              <c:forEach var="ntt" items="${helpmininttList1}" varStatus="status">
    							<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=1837">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
							</c:forEach>
                            </ul>
                            <a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904" class="btn_more" title="더보기">더보기</a> </div>
                        <h2 class="tit_2"><a href="javascript:void(0);">묻고 답하기</a></h2>
                        <div class="list_box">
                            <ul>
                               <c:forEach var="ntt" items="${helpmininttList2}" varStatus="status">
    							<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=1851">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
							</c:forEach>
                            </ul>
                           <a href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915" class="btn_more" title="더보기">더보기</a> </div>
                        <h2 class="tit_3"><a href="javascript:void(0);">개선사항안내</a></h2>
                        <div class="list_box">
                            <ul>
                                <c:forEach var="ntt" items="${helpmininttList3}" varStatus="status">
    							<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=1867">${ntt.nttSj}<c:if test="${ntt.newTag ne '' }"><img src="/images/sch/co/na/new_01.gif" alt="new"></c:if></a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
							</c:forEach>
                            </ul>
                           <a href="/help/na/ntt/selectNttList.do?mi=1867&bbsId=942" class="btn_more" title="더보기">더보기</a> </div>
                    </div>
                    <!-- //공지사항01 --> 
                    
                    <!-- 운영지원센터 -->
                    <div class="main_contact">
                        <dl>
                            <dt>운영지원센터</dt>
                            <dd class="txt1">운영시간(평일) : 오전 9시~오후 6시<br>
                                (토/일/공휴일 휴무)</dd>
                            <dd class="txt2">기술지원<span>070-4018-1043~5</span></dd>
                            <dd class="txt3">통합운영<span>055-269-0773</span></dd>
                        </dl>
                    </div>
                    <!-- //운영지원센터 --> 
                </div>
                <div class="main_con2"> 
                    <!-- 이용현황 -->
                    <div class="condition_box">
                        <h2>현황</h2>
                        <div class="condit_map">
                            <div class="map_img"> <img src="/images/sch/web/help/main/img_map.png" alt="경남지도">
                                <ul>
                                    <li class="point1"><a id="area13" href="#goSearch" onclick="goSearch('GNS10000013','13');" >거창</a></li>
                                    <li class="point2"><a id="area05" href="#goSearch" onclick="goSearch('GNS10000005','05');">함양</a></li>
                                    <li class="point3"><a id="area12" href="#goSearch" onclick="goSearch('GNS10000012','12');">합천</a></li>
                                    <li class="point4"><a id="area17" href="#goSearch" onclick="goSearch('GNS10000017','17');">의령</a></li>
                                    <li class="point5"><a id="area02" href="#goSearch" onclick="goSearch('GNS10000002','02');">창녕</a></li>
                                    <li class="point6"><a id="area11" href="#goSearch" onclick="goSearch('GNS10000011','11');">밀양</a></li>
                                    <li class="point7"><a id="area21" href="#goSearch" onclick="goSearch('GNS10000021','21');">양산</a></li>
                                    <li class="point8"><a id="area10" href="#goSearch" onclick="goSearch('GNS10000010','10');">창원</a></li>
                                    <li class="point9"><a id="area08" href="#goSearch" onclick="goSearch('GNS10000008','08');">함안</a></li>
                                    <li class="point10"><a id="area19" href="#goSearch" onclick="goSearch('GNS10000019','19');">산청</a></li>
                                    <li class="point11"><a id="area04" href="#goSearch" onclick="goSearch('GNS10000004','04');">하동</a></li>
                                    <li class="point12"><a id="area07" href="#goSearch" onclick="goSearch('GNS10000007','07');">진주</a></li>
                                    <li class="point13"><a id="area14" href="#goSearch" onclick="goSearch('GNS10000014','14');">고성</a></li>
                                    <li class="point14"><a id="area15" href="#goSearch" onclick="goSearch('GNS10000015','15');">김해</a></li>
                                    <li class="point15"><a id="area06" href="#goSearch" onclick="goSearch('GNS10000006','06');">거제</a></li>
                                    <li class="point16"><a id="area03" href="#goSearch" onclick="goSearch('GNS10000003','03');">통영</a></li>
                                    <li class="point17"><a id="area09" href="#goSearch" onclick="goSearch('GNS10000009','09');">사천</a></li>
                                    <li class="point18"><a id="area20" href="#goSearch" onclick="goSearch('GNS10000020','20');">남해</a></li>
                                </ul>
                            </div>
                        </div>
                        <div class="condit_search">
                            <form name="srchForm" id="srchForm" method="post">
                            <input type="hidden" name="bsisInsttCode" id="bsisInsttCode"/> 
							<input type="hidden" name="type1" id="type1" value="${retMap.searchType1}" />
							<input type="hidden" name="type2" id="type2" value="${retMap.searchType2}" />
							<input type="hidden" name="searchValueChk" id="searchValueChk" value="${retMap.searchValue}" />
							<input type="hidden" name="areakey" id="areakey" value="${retMap.areakey}" />
							<input type="hidden" name="masterChk" id="masterChk" value="${retMap.masterChk}" />
                                <fieldset>
                                    <div class="search_t">
                                        <h3><span>학교검색</span></h3>
                                        <select name="searchType1" id="searchType1" title="지역선택">
                                            <option value="">지역선택</option>
                                            <option value="GNS10000002">창녕군</option>
											<option value="GNS10000003">통영시</option>
											<option value="GNS10000004">하동군</option>
											<option value="GNS10000005">함양군</option>
											<option value="GNS10000006">거제시</option>
											<option value="GNS10000007">진주시</option>
											<option value="GNS10000008">함안군</option>
											<option value="GNS10000009">사천시</option>
											<option value="GNS10000010">창원시</option>
											<option value="GNS10000011">밀양시</option>
											<option value="GNS10000012">합천군</option>
											<option value="GNS10000013">거창군</option>
											<option value="GNS10000014">고성군</option>
											<option value="GNS10000015">김해시</option>
											<option value="GNS10000017">의령군</option>
											<%-- <option value="GNS10000018">남해군이군</option> --%>
											<option value="GNS10000019">산청군</option>
											<option value="GNS10000020">남해군</option>
											<option value="GNS10000021">양산시</option>
                                        </select>
                                        <select name="searchType2" title="학교분류">
                                            <option value="">전체</option>
											<option value="kndrgr">단설유치원</option>
											<option value="elesch">초등학교</option>
											<option value="mskul">중학교</option>
											<option value="hgschl">고등학교</option>
											<option value="spclschl">특수학교</option>
                                        </select>
                                    </div>
                                    <div class="search_b">
                                        <input name="searchValue" id="searchValue" title="검색어 입력" class="txt inpTxt" type="text" value="">
                                        <button type="submit" onclick="javascript:srchArea();" title="검색" class="btnSearch">검색</button>
                                    </div>
                                </fieldset>
                            </form>
                            <div class="condit_list">
                                <h3>학교통합홈페이지 현황</h3>
								<c:set var="d" value="01"/>
								<c:set var="now" value="<%=new java.util.Date()%>" />
								<c:set var="y"><fmt:formatDate value="${now}" pattern="YYYY/MM" /></c:set> 
					    		<c:set var="m"><fmt:formatDate value="${now}" pattern="MM" /></c:set> 
								<c:if test ="${y eq '2020/08'}"><c:set var="d" value="11"/></c:if>
                                <p>2020. ${m}. ${d}. 기준</p>
                                <ul>
                                    <li>단설유치원 <span>${schoolMapCount.schCnt1 }</span></li>
                                    <li>초등학교 <span>${schoolMapCount.schCnt2 }</span></li>
                                    <li>중학교 <span>${schoolMapCount.schCnt3}</span></li>
                                    <li>고등학교 <span>${schoolMapCount.schCnt4 }</span></li>
                                    <li>특수학교 <span>${schoolMapCount.schCnt5 }</span></li>
                                    <li >합계 <span class="tot">${schoolMapCount.schCnt5 }</span></li>
                                      
                                </ul>
                            </div>
                        </div>
                       <a href="/help/sm/schoolMap.do?mi=1843" class="btn_more">더보기</a> </div>
                    <!-- //이용현황 --> 
                </div>
            </div>
            <!-- //main_content --> 
        </div>
       <script>
	function goSearch(code,areakey){
		for(i=1; i<=20; i++){
			$('#area'+i).removeClass("on");
		}
		
		$('#areakey').val(areakey);
		$('#bsisInsttCode').val(code);
		$('#searchType1').val(code);
		
		$('#srchForm').attr('action',"/<c:out value="${ctx}"/>/sm/schoolMap.do?mi=1843").attr('target','_self').submit();
	};
	
	function srchArea(){
		for(i=1; i<=20; i++){
			$('#area'+i).removeClass("on");
		}
	 
		var chk = $('#searchType1').val();
		if(chk != null){
			var chkStr = chk.substring(9);
			$('#areakey').val(chkStr);
		}
		 
		$('#srchForm').attr('action',"/<c:out value="${ctx}"/>/sm/schoolMap.do?mi=1843").attr('target','_self').submit();	
	}
	
$(document).ready(function(){
	var schCnt1 = "${schoolMapCount.schCnt1 }";
	var schCnt2 = "${schoolMapCount.schCnt2 }";
	var schCnt3 = "${schoolMapCount.schCnt3 }";
	var schCnt4 = "${schoolMapCount.schCnt4 }";
	var schCnt5 = "${schoolMapCount.schCnt5 }";
	var schCnt6 = Number(schCnt1)+Number(schCnt2)+Number(schCnt3)+Number(schCnt4)+Number(schCnt5);
 
 	$(".condit_list .tot").text(schCnt6);
		
	var type1 = $("#type1").val();
	var type2 = $("#type2").val();
	var searchValueChk = $("#searchValueChk").val();
	
	if(type1 != null){
		$('#searchType1').val(type1);
	}
	
	if(type2 != null){
		$('#searchType2').val(type2);
	}
	
	if(searchValueChk != null){
		$('#searchValue').val(searchValueChk);
	}
	
	var areakey = $('#areakey').val();
											
	/* var areakeyChk = type1.substring(9);
	
	alert("areakeyChk:"+areakeyChk ); */
	
	if(areakey != null){
		$('#area'+areakey).addClass("on");
	}
	/* else{
		alert("else");
		$('#area'+areakeyChk).addClass("on");
	} */
		
		
});

</script>
