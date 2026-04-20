<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script src="//developers.kakao.com/sdk/js/kakao.min.js"></script> 
<style>
<%-- 공통 : sns --%> 
.commonSnsBox { position: absolute; top: ${commonSnsTopPxInfo}px; right: 0; text-align: right; }
.commonSnsBox button { display: inline-block; width: 26px; height: 26px; overflow: hidden; margin-left: 3px; background: url("/images/sch/web/common/sub/sch/btnSns.gif") no-repeat 0 0; }
.commonSnsBox button > span { text-indent: -1000px; font-size: 0; line-height: 0; }
.commonSnsBox .btnPrint { background-position: 0 0; }
.commonSnsBox .btnFbook { background-position: -29px 0; }
.commonSnsBox .btnTwt { background-position: -58px 0; }
.commonSnsBox .btnKakaoTalk { background-position: -87px 0; }
.commonSnsBox .btnKakaoStotry { background-position: -116px 0; }
.commonSnsBox .btnNaverBand { background-position: -145px 0; }
.commonSnsBox .btnShare { background-position: -174px 0; }
<%-- .commonSnsBox .sns_more { display: none; position: absolute; top: 30px; right: 0; width: 165px; *width:145px; border: 1px solid #bbb; border-radius: 2px; padding: 10px 10px 10px 7px; z-index: 30; background-color: #fff; } --%>
.commonSnsBox .sns_more { display: none; position: absolute; top: 30px; right: 0; width: 132px; *width:107px; border: 1px solid #bbb; border-radius: 2px; padding: 10px 10px 10px 7px; z-index: 30; background-color: #fff; }

@media (max-width:800px) {
	.commonSnsBox { position: absolute; top: 21px; right: 2%; }
}

@media (max-width:480px) {
	.commonSnsBox { top: 17px }
}

</style>
<script type="text/javascript">
	//sns
	function goCommonSns() {
		$(".sns_more").slideToggle(300);
	}
	//인쇄
	function goCommonPrint() {
		 window.print(); 
	}
	function faceLink()
	{
		window.open('https://www.facebook.com/sharer/sharer.php?u='+encodeURIComponent(location.href)+'&t='+encodeURIComponent(document.title), 'facebooksharedialog', 'menubar=no,toolbar=no,resizable=yes,scrollbars=yes,height=300,width=600');
	}
	
	function twitterLink()
	{
		window.open('https://twitter.com/intent/tweet?url='+ encodeURIComponent(location.href)+'&text='+encodeURIComponent(document.title) , 'twitter', 'width=626,height=436');
	}	
	
	function kakaostoryLink() 
	{
		if (navigator.userAgent.match(/android/i))
		{
			// Android
			setTimeout(function(){ location.href = "intent://" + o.param + "#Intent;" + o.g_proto + ";end"}, 100);
		}
		else if (navigator.userAgent.match(/(iphone)|(ipod)|(ipad)/i))
		{
			// Apple
			setTimeout(function(){ location.href = o.a_store; }, 200);		  
			setTimeout(function(){ location.href = o.a_proto + o.param }, 100);
		}
		else
		{
			alert('이 기능은 모바일에서만 사용할 수 있습니다.');
			return;
		}
		
		window.open('https://story.kakao.com/s/share?url='+ encodeURIComponent(location.href)+'&text='+encodeURIComponent(document.title), 'kakaostory', 'menubar=no,toolbar=no,resizable=yes,scrollbars=yes,height=400,width=600');
	
	}
	
	function bandLink() 
	{
		//window.open('http://band.us/plugin/share?body='+encodeURIComponent(document.title), 'band', 'width=410, height=540, resizable=no');
	    var _url = encodeURIComponent(location.href);
	    var _txt = encodeURIComponent(document.title);
	    var _br  = encodeURIComponent('\r\n');
		window.open('http://band.us/plugin/share?body=' + _txt + _br + _url, 'band', 'width=410, height=540, resizable=no');
	}
</script>
<div class="commonSnsBox">
<c:if test="${cvMap.noticeSe eq 'D'}">
	<c:import url="/sub/sch/common/homepageTranslationPage.jsp" />
</c:if>
	<button type="button" class="btnPrint" onClick="javascript:goCommonPrint()" title="인쇄"><span>인쇄</span></button>
	<button type="button" class="btnShare" title="SNS 바로가기" onClick="javascript:goCommonSns()"><span>공유</span></button>
	<div class="sns_more">
	        <button type="button" class="btnFbook" title="페이스북" onClick="javascript:faceLink()"><span>페이스북</span></button>
	        <button type="button" class="btnTwt" title="트위터" onClick="javascript:twitterLink()"><span>트위터</span></button>
       		<!--<button type="button" class="btnBlog" title="카카오톡" onClick="javascript:kakaoLink()" id="kakao-link-btn"><span>카카오톡</span></button>-->
            <button type="button" class="btnKakaoStotry" title="카카오스토리" onClick="javascript:kakaostoryLink()"><span>카카오스토리</span></button>
            <button type="button" class="btnNaverBand" title="네이버밴드" onClick="javascript:bandLink()"><span>네이버밴드</span></button>
<!--             <a href="#" onclick="javascript:window.open('https://www.facebook.com/sharer/sharer.php?u=' +encodeURIComponent(document.URL)+'&t='+encodeURIComponent(document.title), 'facebooksharedialog', 'menubar=no,toolbar=no,resizable=yes,scrollbars=yes,height=300,width=600');return false;" target="_blank" alt="Share on Facebook" ><img src="./images/sch/페이스북.png">페이스북버튼</a> -->
	</div>
</div>    
                             
<h2 id="pageTitle"><c:out value="${menuTitle}" /></h2>  
<div class="hr"></div>
