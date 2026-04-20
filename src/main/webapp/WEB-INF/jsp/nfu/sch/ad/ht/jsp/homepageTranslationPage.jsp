<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!--번역기-->
<div id="google_translate_element"></div>
<script type="text/javascript">
	function googleTranslateElementInit() {
		new google.translate.TranslateElement({
			pageLanguage : 'ko',
			includedLanguages : 'gl,gu,el,nl,ne,no,da,de,lo,lv,la,ru,ro,lb,lt,mr,mi,mk,mg,ml,ms,mt,mn,hmn,my,eu,vi,be,bn,bs,bg,sm,sr,ceb,st,so,sn,su,sw,sv,gd,es,sk,sl,sd,si,ar,hy,is,ht,ga,az,af,sq,am,et,eo,en,yo,ur,uz,uk,cy,ig,yi,it,id,ja,jw,ka,zu,zh-CN,zh-TW,ny,cs,kk,ca,kn,co,xh,ku,hr,km,ky,tl,ta,tg,th,tr,te,ps,pa,fa,pt,pl,fr,fy,fi,haw,ha,ko,hu,iw,hi',
			layout : google.translate.TranslateElement.InlineLayout.SIMPLE,
			multilanguagePage : true
		}, 'google_translate_element');
	}
</script>
<script type="text/javascript"
	src="//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
<%--<script type="text/javascript" src="/ad/ht/js/element.js?cb=googleTranslateElementInit"></script>--%>

케이엘정보통신 KL
<br />

<%--
includedLanguages : 'en,ja,ko,zh-CN,zh-TW,gl,vi',
gl,gu,el,nl,ne,no,da,de,lo,lv,la,ru,ro,lb,lt,mr,mi,mk,mg,ml,ms,mt,mn,hmn,my,eu,vi,be,bn,bs,bg,sm,sr,ceb,st,so,sn,su,sw,sv,gd,es,sk,sl,sd,si,ar,hy,is,ht,ga,az,af,sq,am,et,eo,en,yo,ur,uz,uk,cy,ig,yi,it,id,ja,jw,ka,zu,zh-CN,zh-TW,ny,cs,kk,ca,kn,co,xh,ku,hr,km,ky,tl,ta,tg,th,tr,te,ps,pa,fa,pt,pl,fr,fy,fi,haw,ha,ko,hu,iw,hi
<select	id=gt-sl name=sl class="jfk-button jfk-button-standard nje"
	tabindex=0><option value=auto>언어 감지</option>
	<option value=separator disabled>&#8212;</option>
	<option value=gl>갈리시아어</option>
	<option value=gu>구자라트어</option>
	<option value=el>그리스어</option>
	<option value=nl>네덜란드어</option>
	<option value=ne>네팔어</option>
	<option value=no>노르웨이어</option>
	<option value=da>덴마크어</option>
	<option value=de>독일어</option>
	<option value=lo>라오어</option>
	<option value=lv>라트비아어</option>
	<option value=la>라틴어</option>
	<option value=ru>러시아어</option>
	<option value=ro>루마니아어</option>
	<option value=lb>룩셈부르크어</option>
	<option value=lt>리투아니아어</option>
	<option value=mr>마라티어</option>
	<option value=mi>마오리어</option>
	<option value=mk>마케도니아어</option>
	<option value=mg>말라가시어</option>
	<option value=ml>말라얄람어</option>
	<option value=ms>말레이어</option>
	<option value=mt>몰타어</option>
	<option value=mn>몽골어</option>
	<option value=hmn>몽어</option>
	<option value=my>미얀마어 (버마어)</option>
	<option value=eu>바스크어</option>
	<option value=vi>베트남어</option>
	<option value=be>벨라루스어</option>
	<option value=bn>벵골어</option>
	<option value=bs>보스니아어</option>
	<option value=bg>불가리아어</option>
	<option value=sm>사모아어</option>
	<option value=sr>세르비아어</option>
	<option value=ceb>세부아노</option>
	<option value=st>세소토어</option>
	<option value=so>소말리아어</option>
	<option value=sn>쇼나어</option>
	<option value=su>순다어</option>
	<option value=sw>스와힐리어</option>
	<option value=sv>스웨덴어</option>
	<option value=gd>스코틀랜드 게일어</option>
	<option value=es>스페인어</option>
	<option value=sk>슬로바키아어</option>
	<option value=sl>슬로베니아어</option>
	<option value=sd>신디어</option>
	<option value=si>신할라어</option>
	<option value=ar>아랍어</option>
	<option value=hy>아르메니아어</option>
	<option value=is>아이슬란드어</option>
	<option value=ht>아이티 크리올어</option>
	<option value=ga>아일랜드어</option>
	<option value=az>아제르바이잔어</option>
	<option value=af>아프리칸스어</option>
	<option value=sq>알바니아어</option>
	<option value=am>암하라어</option>
	<option value=et>에스토니아어</option>
	<option value=eo>에스페란토어</option>
	<option SELECTED value=en>영어</option>
	<option value=yo>요루바어</option>
	<option value=ur>우르두어</option>
	<option value=uz>우즈베크어</option>
	<option value=uk>우크라이나어</option>
	<option value=cy>웨일즈어</option>
	<option value=ig>이그보어</option>
	<option value=yi>이디시어</option>
	<option value=it>이탈리아어</option>
	<option value=id>인도네시아어</option>
	<option value=ja>일본어</option>
	<option value=jw>자바어</option>
	<option value=ka>조지아어</option>
	<option value=zu>줄루어</option>
	<option value=zh-CN>중국어</option>
	<option value=ny>체와어</option>
	<option value=cs>체코어</option>
	<option value=kk>카자흐어</option>
	<option value=ca>카탈로니아어</option>
	<option value=kn>칸나다어</option>
	<option value=co>코르시카어</option>
	<option value=xh>코사어</option>
	<option value=ku>쿠르드어</option>
	<option value=hr>크로아티아어</option>
	<option value=km>크메르어</option>
	<option value=ky>키르기스어</option>
	<option value=tl>타갈로그어</option>
	<option value=ta>타밀어</option>
	<option value=tg>타지크어</option>
	<option value=th>태국어</option>
	<option value=tr>터키어</option>
	<option value=te>텔루구어</option>
	<option value=ps>파슈토어</option>
	<option value=pa>펀자브어</option>
	<option value=fa>페르시아어</option>
	<option value=pt>포르투갈어</option>
	<option value=pl>폴란드어</option>
	<option value=fr>프랑스어</option>
	<option value=fy>프리지아어</option>
	<option value=fi>핀란드어</option>
	<option value=haw>하와이어</option>
	<option value=ha>하우사어</option>
	<option value=ko>한국어</option>
	<option value=hu>헝가리어</option>
	<option value=iw>히브리어</option>
	<option value=hi>힌디어</option></select>
--%>