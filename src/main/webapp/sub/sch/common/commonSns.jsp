<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script src="//developers.kakao.com/sdk/js/kakao.min.js" defer></script> 
<style>
<%-- 공통 : sns --%> 
.commonSnsBox { position: absolute; top: ${commonSnsTopPxInfo}px; right: 0; text-align: right; }
.commonSnsBox button { display: inline-block; width: 26px; height: 26px; overflow: hidden; margin-left: 3px; background: url("/images/sch/web/common/sub/btnSns.gif") no-repeat 0 0; }
.commonSnsBox button > span { text-indent: -1000px; font-size: 0; line-height: 0; }
.commonSnsBox .btnPrint { background-position: 0 0; }
.commonSnsBox .btnFbook { background-position: -29px 0; }
.commonSnsBox .btnTwt { background-position: -58px 0; }
.commonSnsBox .btnKakaoTalk { background-position: -87px 0; }
.commonSnsBox .btnKakaoStotry { background-position: -116px 0; }
.commonSnsBox .btnNaverBand { background-position: -145px 0; }
.commonSnsBox .btnShare { background-position: -174px 0; }
<%-- .commonSnsBox .sns_more { display: none; position: absolute; top: 30px; right: 0; width: 165px; *width:145px; border: 1px solid #bbb; border-radius: 2px; padding: 10px 10px 10px 7px; z-index: 30; background-color: #fff; } --%>
.commonSnsBox .sns_more { display: none; position: absolute; top: 30px; right: 0; width: 100px; *width:107px; border: 1px solid #bbb; border-radius: 2px; padding: 10px 10px 10px 7px; z-index: 30; background-color: #fff; }

@media (max-width:800px) {
	.commonSnsBox { position: absolute; top: 21px; right: 2%; }
}

@media (max-width:480px) {
	.commonSnsBox { top: 17px }
}

</style>
<script type="text/javascript">
	//sns
	function goCommonSns(link) {
		var isExpanded = link.getAttribute("aria-expanded") === "true";
		
		if(isExpanded){
			link.setAttribute("aria-expanded", "false");
			link.querySelector("span").textContent = "공유하기 열기";
		}
		else{
			link.setAttribute("aria-expanded", "true");
			link.querySelector("span").textContent = "공유하기 닫기";
		}
		
		$(".sns_more").slideToggle(300);
	}
	
	function faceLink()
	{
		window.open('https://www.facebook.com/sharer/sharer.php?u='+encodeURIComponent(location.href)+'&t='+encodeURIComponent(document.title), 'facebooksharedialog', 'noopener menubar=no,toolbar=no,resizable=yes,scrollbars=yes,height=300,width=600');
	}
	
	function twitterLink()
	{
		window.open('https://twitter.com/intent/tweet?url='+ encodeURIComponent(location.href)+'&text='+encodeURIComponent(document.title) , 'twitter', 'noopener width=626,height=436');
	}	
	
	/*function kakaostoryLink() 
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
		
		window.open('https://story.kakao.com/s/share?url='+ encodeURIComponent(location.href)+'&text='+encodeURIComponent(document.title), 'kakaostory', ' noopener menubar=no,toolbar=no,resizable=yes,scrollbars=yes,height=400,width=600');
	
	}*/
	
	function bandLink() 
	{
		//window.open('http://band.us/plugin/share?body='+encodeURIComponent(document.title), 'band', 'width=410, height=540, resizable=no');
	    var _url = encodeURIComponent(location.href);
	    var _txt = encodeURIComponent(document.title);
	    var _br  = encodeURIComponent('\r\n');
		window.open('http://band.us/plugin/share?body=' + _txt + _br + _url, 'band', 'noopener width=410, height=540, resizable=no');
	}
	<%--
	function sendSnsLink(sns)
	{
	    var o;
	    var _url = encodeURIComponent(location.href);
	    var _txt = encodeURIComponent(document.title);
	    var _br  = encodeURIComponent('\r\n');

		var _url_real = location.href;
	    var _txt_real = document.title;
		var _agentInfo = false;

		_url_real = _url_real.split('http://koreg.or.kr').join('http://www.koreg.or.kr');

		var userAgent = navigator.userAgent.toLowerCase();

	    switch(sns)
	    {
	        case 'facebook':
	            o = {
	                method:'popup',
	                url:'http://www.facebook.com/sharer/sharer.php?u=' + _url
	            };
	            break;
	 
	        case 'twitter':
	            o = {
	                method:'popup',
	                url:'http://twitter.com/intent/tweet?text=' + _txt + '&url=' + _url
	            };
	            break;
	 
	        case 'me2day':
	            o = {
	                method:'popup',
	                url:'http://me2day.net/posts/new?new_post[body]=' + _txt + _br + _url + '&new_post[tags]=epiloum'
	            };
	            break;

	        case 'kakaotalk':
				o = {
	                method:'web2appKakao',
	            };
				break;

	        case 'kakaostory':
	            o = {
				
	                method:'web2appkakaostory',
	            };
				break;
	 
	        case 'band':
	            o = {
	                method:'web2app',
	                param:'create/post?text=' + _txt + _br + _url,
	                a_store:'itms-apps://itunes.apple.com/app/id542613198?mt=8',
	                g_store:'market://details?id=com.nhn.android.band',
	                a_proto:'bandapp://',
	                g_proto:'scheme=bandapp;package=com.nhn.android.band'
	            };
	            break;
	 
	        default:
	            alert('지원하지 않는 SNS입니다.');
	            return false;
	    }
	 
	    switch(o.method)
	    {
			case 'popup':
	            window.open(o.url, "sns", 'width=626,height=436');
	            break;
	 
	        case 'web2app':
	            if(userAgent.match(/android/i))
	            {
	                // Android
	                setTimeout(function(){ location.href = 'intent://' + o.param + '#Intent;' + o.g_proto + ';end'}, 100);
	            }
	            else if(userAgent.match(/(iphone)|(ipod)|(ipad)/i))
	            {
	                // Apple
	                setTimeout(function(){ location.href = o.a_store; }, 200);          
	                setTimeout(function(){ location.href = o.a_proto + o.param }, 100);
	            }
	            else
	            {
	                alert('이 기능은 모바일에서만 사용할 수 있습니다.');
	            }
	            break;

	        case 'web2appKakao':
	     	    if (userAgent.match(/iPhone|iPod|Android|Windows CE|BlackBerry|Symbian|Windows Phone|webOS|Opera Mini|Opera Mobi|POLARIS|IEMobile|lgtelecom|nokia|SonyEricsson/i) != null || userAgent.match(/LG|SAMSUNG|Samsung/) != null) {
	     	    	 Kakao.Link.sendDefault({
	 					objectType : 'feed',
	 					content:{
	 						title : '경남학교통합',
	 						link:{
	 							mobileWebUrl:''+ window.location.href+'',
	 							webUrl : ''+ window.location.href+''
	 						},
	 						description :  '경남학교통합 | '+$('#menuTit').text(),
	 						imageUrl:'https://www.cne.go.kr/images/sch/template/01012/common/logo180706.png',
	 				
	 					}
	 			
	 				});
				}else{
					alert('이 기능은 모바일에서만 사용할 수 있습니다.');
				}
	            break;

			case 'web2appkakaostory':
				if(userAgent.match(/android/i))
	            {
	                // Android
	                _agentInfo = true;
	            }
	            else if(userAgent.match(/(iphone)|(ipod)|(ipad)/i))
	            {
	                // Apple
	                _agentInfo = true;
	            }
				if(_agentInfo){
					Kakao.Story.open({
					  url: _url_real,
					  text: '경남학교통합 바로가기'
					});
					
				}else{
					alert('이 기능은 모바일에서만 사용할 수 있습니다.');
				}
	            break;
	    }
	}
	--%>
</script>
<div class="commonSnsBox">
	<button type="button" class="btnPrint" title="인쇄"><span>인쇄</span></button>
	<button type="button" class="btnShare" title="SNS 바로가기" aria-expanded="false" onClick="javascript:goCommonSns(this)"><span>공유하기 열기</span></button>
	<div class="sns_more">
	        <button type="button" class="btnFbook" title="페이스북 새창 열림" onClick="javascript:faceLink()"><span>페이스북 새창열림</span></button>
	        <button type="button" class="btnTwt" title="트위터 새창 열림" onClick="javascript:twitterLink()"><span>트위터</span></button>
       		<!--<button type="button" class="btnBlog" title="카카오톡" onClick="javascript:kakaoLink()" id="kakao-link-btn"><span>카카오톡</span></button>-->
            <!-- <button type="button" class="btnKakaoStotry" title="카카오스토리 새창 열림" onClick="javascript:kakaostoryLink()"><span>카카오스토리</span></button> -->
            <button type="button" class="btnNaverBand" title="네이버밴드 새창 열림" onClick="javascript:bandLink()"><span>네이버밴드</span></button>

	</div>
</div>    
                             
<h2 id="pageTitle">${menuTitle}</h2>  
<div class="hr"></div>
