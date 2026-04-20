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
<script type="text/javascript" src="//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>