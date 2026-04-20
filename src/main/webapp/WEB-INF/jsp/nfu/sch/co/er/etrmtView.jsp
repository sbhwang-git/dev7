<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/co/er/page_view.css" media="all">
<link rel="stylesheet" type="text/css" href="/ad/sch/ce/css/con_common.css">

<c:set var="etrmtDay" value="14"/>
<c:set var="etrmtCntnts" value="현장체험학습 , 친·인척 방문, 고적답사 및 향토행사 참여 및 국내외 교류학습"/>

<c:if test="${ctx eq  'gsdaeseong-p'}">
	<c:set var="etrmtDay" value="20"/>
</c:if>
<c:if test="${ctx eq  'saetbyeol-p'}">
	<c:set var="etrmtDay" value="17"/>
</c:if>
<c:if test="${ctx eq  'suyang-p'}">
	<c:set var="etrmtDay" value="7"/>
</c:if>
<c:if test="${ctx eq  'wanwol-p'}">
	<c:set var="etrmtDay" value="15"/>
</c:if>
<c:if test="${ctx eq  'cwjungang-h'}">
	<c:set var="etrmtDay" value="7"/>
</c:if>
<c:if test="${ctx eq  'cheolseong-p'}">
	<c:set var="etrmtDay" value="10"/>
</c:if>
<c:if test="${ctx eq  'sancheong-p'}">
	<c:set var="etrmtDay" value="10"/>
</c:if>
<c:if test="${ctx eq  'cwdaesan-p'}">
	<c:set var="etrmtDay" value="15"/>
</c:if>
<c:if test="${ctx eq  'jingyo-p'}">
	<c:set var="etrmtDay" value="15"/>
</c:if>
<c:if test="${ctx eq  'daesan-m'}">
	<c:set var="etrmtDay" value="14"/>
	<c:set var="etrmtCntnts" value="가족동반 여행, 친인척방문, 답사.견학활동, 체험활동, 가정학습(감염병 위기단계 '심각'인 경우 사용 가능)"/>
</c:if>

	     <ul class="tab_st tab_li2">
		     	<li class="on" ><a href="/<c:out value="${ctx}"/>/er/etrmt/selectErView.do">안내</a></li>
		     	<c:if test="${adminAt eq 'Y' }">
		     	<li ><a href="/<c:out value="${ctx }"/>/er/etrmt/reportInsertPage.do">보고서 양식 등록</a></li> 
		     	</c:if>
		     	<c:if test="${adminAt eq 'Y' || adminAt eq 'C'}">
		     	<li><a href="/<c:out value="${ctx }"/>/er/etrmt/manageListPage.do">신청자 관리</a></li>
		     	</c:if> 
		     	<c:if test="${userInfo ne null }">
		     	<li><a href="/<c:out value="${ctx }"/>/er/etrmt/etrmtMyListPage.do">나의신청목록</a></li>
		     	</c:if>
		    </ul>
	<img src="/images/sch/co/er/img_Tit0.png" alt="교외체험학습" style="margin: 0 auto; display: block;" class="mgt30">
    <div class="box01">
    	<h3 class="tit1">범위</h3>
        <div class="tBox">
        	<p>국 내외 현장체험학습</p>
        </div>
    </div>
    <div class="box01 mgt20">
        <h3 class="tit1">기간</h3>
        <div class="tBox">
           <p>국내 국외를 합산하여 <c:out value="${etrmtDay}"/>일 이내(공휴일 제외)</p>
           <c:if test="${ctx eq  'suyang-p'}">
           	<p>협조사항: 5일 이상(연속) 교외체험학습 신청 시 주 1회 이상 아동이 담임교사와 통화할 수 있게 하여 <br>아동의 안전, 건강을 확인시키겠습니다.</p>
           </c:if>
        </div>
    </div>
    <div class="box01 mgt20">
	    <h3 class="tit1">내용</h3>
	    <div class="tBox">
	       <p><c:out value="${etrmtCntnts}"/></p>
	    </div>
    </div>
    <div class="box01 mgt20">
    	<h3 class="tit1">보고서양식</h3>
	    <div class="btn_st2">
	    	<c:if test="${reportInfo.fileId eq '' ||reportInfo.fileId eq null }">
	    		<a href="javascript:alert('등록된 보고서양식이 없습니다.')" class="btn_down"><span>다운로드</span></a>
	    	</c:if>
	    	<c:if test="${reportInfo.fileId ne '' && reportInfo.fileId ne null}">
	    		<a href="/<c:out value="${ctx}"/>/er/etrmt/downloadReportFile.do?fileKey=<c:out value="${reportInfo.fileId }"/>" class="btn_down"><span>다운로드</span></a>
	    	</c:if>
	    	
	    </div>
	</div>

	
	<div class="box01 mgt20">
    	<h3 class="tit1">절차</h3>      
   		<div class="tBox02 t01">
    		<h4>구두신청</h4>
        	<p>온라인으로 신청하기 전 학급 담임선생님께 구두로 신청합니다.</p>
   		</div>
    	<div class="tBox02 t02">
    	<h4>온라인신청</h4>
        <p>아래[신청하기] 버튼을 클릭해 양식에 맞게 작성해서 제출합니다.</p>
        </div>
        <div class="tBox02 t03">
	        <h4>교외체험학습 실시</h4>
            <p>일정에 맞춰 개별체험학습을 실시합니다.</p>
        </div>
        <div class="tBox02 t04">
	        <h4>교외체험학습 보고서 제출</h4>
            <p>체험학습 후 신청목록에서  [보고서 제출] 버튼을 클릭해 보고서를 제출합니다.</p>
        </div>
        <div class="tBox02 t05">
	        <h4>출석인정</h4>
            <p><span class="font_blue">기간 내 보고서 제출 시 출석으로 인정되며,</span>
								학교생활기록부 등에 반영됩니다.</p>
        </div>
	</div>
                                
    <div class="btn_st02 ar mgt30">
		<p><a href="/<c:out value="${ctx}"/>/er/etrmt/etrmtInsertPage.do" title="새창" class="b1">신청하기</a>
		</p>
	</div>
