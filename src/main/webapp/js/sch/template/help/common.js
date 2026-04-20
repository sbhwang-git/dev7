$(function () {
	gnb();
	popFullmenu();// 전체메뉴(사이트맵), 모바일 메인메뉴
	footerSiteLink();
	snsBox();
	ftMdLnk();
	headerLang();
	tabBtn();

	//즐겨찾기 온/오프_20230203 추가
	$(".btnBookmark").click(function () {
		if ($(this).hasClass("on")) {
			$(this).addClass("off").removeClass("on");
		} else {
			$(this).addClass("on").removeClass("off");
		}
	});

	if ($('#lnb').length > 0) {
		lnb();
	}

	if ($('#quickMenu').length > 0) {
		quickMenu();
	}

	// HASH 버튼
	var hashtarget = '';
	$('.hash').on('click', function (e) {
		$(this.hash).fadeIn(200).find('a').first().focus();
		hashtarget = $(this);
		e.preventDefault();
	});
	$('.hashClose').on('click focusout', function (e) {
		$(this.hash).fadeOut(200);
		hashtarget.focus();
		hashtarget = '';
		e.preventDefault();
	});

	// HASH TOGGLE 버튼
	$('.hashToggle').on('click', function (e) {
		($(this).hasClass('active') == true) ? $(this).removeClass('active') : $(this).addClass('active');
		$(this.hash).slideToggle(200);
		e.preventDefault();
	});

	//slick-hidden 새로고침 방지
	$(document).on('click', '.slick-arrow', function (e) {
		e.preventDefault();
	});

	//moblie search
	$("#mSearchOpen").click(function (e) {
		e.preventDefault();
		$(".totalSearch").addClass('active');
		$('#gnbblind').fadeIn(100);
	});
	$("#mSearchOpen2").click(function (e) {
		e.preventDefault();
		$("#mSearch").addClass('active');
	});
	$(".totalSearch .btnClose").click(function (e) {
		e.preventDefault();
		$(".totalSearch").removeClass('active');
		$('#gnbblind').fadeOut(100);
	});

	//resize reset
	$(window).resize(function () {
		var winWidth = $(window).width();
		if (winWidth > 1024) {
			$("#mNav, .totalSearch, #lnb h2").removeClass("active");
			$('body').removeClass('bodyFix');
		} else {
			$('#gnbblind').hide();
			$('#nav').find('.active').removeClass('active');
			$('#nav').find('.on').removeClass('on');
		}
	});

	//banner
	var bnPrev = '.banner_zone .prev';
	var bnNext = '.banner_zone .next';
	var bnStop = '.banner_zone .stop';
	var bnPlay = '.banner_zone .play';
	$("#bnSlider").slick({
		slider: '.item',
		infinite: true,
		autoplay: true,
		prevArrow: bnPrev,
		nextArrow: bnNext,
		slidesToShow: 6,
		responsive: [
			{ breakpoint: 1024, settings: { slidesToShow: 4 } },
			{ breakpoint: 768, settings: { slidesToShow: 3 } },
			{ breakpoint: 560, settings: { slidesToShow: 2 } },
			{ breakpoint: 420, settings: { slidesToShow: 1 } }
		]
	});
	$('.banner_zone .btn a').click(function (e) {
		slickControl($(this), '#bnSlider', bnStop, bnPlay);
		e.preventDefault();
	});

	// footer top button
	$('.top_btn2').click(function (e) {
		e.preventDefault();
		$('html, body').stop().animate({ scrollTop: 0 }, 400);
	});

	// top btn
	$('.btn_top').hide();
	$(window).scroll(function () {
		$('.totalSearch').removeClass('active');
		if ($(this).scrollTop() > 50) {
			$('.btn_top').fadeIn();
		} else {
			$('.btn_top').fadeOut();
		}
	});
	$('.btn_top').click(function (e) {
		e.preventDefault();
		$('html, body').stop().animate({
			scrollTop: 0
		}, 400);
	});

	// footer bottom button
	$('.btn_btm').click(function (e) {
		e.preventDefault();
		$('html, body').stop().animate({ scrollTop: $(document).height() }, 400);
	});

	//서브 바로가기
	$('.side-bar .sbar_btn').click(function () {
		if ($(this).parent().hasClass('active')) {
			$(this).parent().removeClass('active');
			$(this).find('span').text('바로가기 열기');
		}
		else {
			$(this).parent().addClass('active');
			$(this).find('span').text('바로가기 닫기');
		}
	});

	// Top 버튼 클릭시 페이지 상단으로 이동_20251022 추가
	$('.footer-info-top').click(function () {
		$('html, body').animate({ scrollTop: 0 }, 400);
		return false;
	});
});

// slider Control
function slickControl($this, slick, stop, play) {
	var $slick = $(slick); //slider wrap
	var $stop = $(stop); //Stop Button
	var $play = $(play); //Play Button
	var display = $this.css("display"); // button's display

	if ($this.is(stop)) {
		$stop.css('display', 'none');
		$play.delay(100).css('display', display);
		$slick.slick('slickPause');
	}
	if ($this.is(play)) {
		$play.css('display', 'none');
		$stop.delay(100).css('display', display);
		$slick.slick('slickPlay');
	}
}

$(window).resize(function () {
	if ($(window).width() > 1760) {
		$('.side-bar').addClass('active');
	} else {
		$('.side-bar').removeClass('active');
	}
});

// 메인메뉴
function gnb() {
	var $nav = $('#nav');
	$gnb = $('#gnb');
	$depth01 = $gnb.find('.depth01');
	$depth02 = $gnb.find('.depth02');
	$depth03 = $gnb.find('.depth03');
	$depth01.li = $depth01.find('> ul > li');
	$depth02.li = $depth02.find('> ul > li');
	$depth03.li = $depth03.find('> ul > li');
	defaultHeight = $depth01.li.innerHeight();

	//setting : 접근성 수정
	$gnb.find('.depth02 li').each(function () {
		if ($(this).find('> div').length > 0) {
			$(this).addClass('dep').find('> a').attr('title', '메뉴닫힘');
		}
	});
	$gnb.find('li').last().find('> a').addClass('lastGnb');
	$depth02.li.last().find('> a').addClass('lastGnb');

	//gnb fullDown : show
	$(document).on('focus mouseover', '#nav.fullDown #gnb a', function (e) {
		var idx = $(this).parent().index();
		$('#gnb').addClass('active');
		$(this).parent().addClass('on').siblings().removeClass('on');
		$('#gnb .depth01 > ul > li').eq(idx).addClass('on').siblings().removeClass('on');
		$('#blind').fadeIn(100);
	});
	$(document).on('focus mouseover', '#nav.fullDown .depth01 > ul > li', function (e) {
		var idx = $(this).index();
		$(this).addClass('on').siblings().removeClass('on');
	});

	//show : 접근성 수정
	//[주의!!] - 웹 메인메뉴, 웹 전체메뉴(사이트맵), 모바일 메인메뉴 2뎁스 메뉴 영역에서 공통 사용부분입니다.!!! 메뉴 중 단독으로 수정이 필요한 경우에는 분리하여 수정하시기 바랍니다.!!!
	$(document).on('click', '.depth02 li.dep > a', function (e) {
		if ($(this).parent().hasClass('active') == true) {
			$(this).parent().removeClass('active');
			$(this).attr('title', '메뉴닫힘');
		} else {
			$(this).parent().addClass('active');
			$(this).attr('title', '메뉴열림');
		}
		e.preventDefault();
	});

	$depth01.find('> ul > li > a').on('focus mouseover', function () {
		$(this).parent().addClass('on').siblings().removeClass();
	});

	$depth01.li.find('> a').on('focus mouseover', function () {
		$gnb.addClass('active');
		$('#gnbblind').fadeIn(100);
	});

	//hide
	/*$(document).on('mouseleave', '#nav:not(.oneDown) #gnb, #nav.oneDown #gnb .depth02', function () {
		gnbHide();
	});*/
	
	//hide
	$(document).on('mouseleave', '#nav #gnb', function () {
		gnbHide();
	});

	$(document).on('focusout', '#gnb .lastGnb', function () {
		if ($(this).attr('title') == "메뉴열림") {
		} else {
			gnbHide();
		}
	});

	function gnbHide() {
		$gnb.removeClass('active').find('li').removeClass('active on');
		($nav.hasClass('oneDown') == true) ? $depth02.li.removeClass('active') : '';
		$('.depth02 li.dep > a').attr('title', "메뉴닫힘");
		$('#gnbblind').fadeOut(100);
	}
}

// 전체메뉴(사이트맵), 모바일 메인메뉴
function popFullmenu() {

	// 풀메뉴 접근성 수정
	$(document).on('focus mouseover', '.fullmenu', function (e) {
		$('.popFullmenu .depth02 > ul > li.dep > a').removeAttr("title");
		e.preventDefault();
	});
	$(document).on('focus mouseover click', '.popFullmenu .depth02 > ul > li.dep > a', function (e) {
		$(this).removeAttr("title");
		e.preventDefault();
	});

	// setting
	if ($('.popFullmenu').length > 0) {
		$("#nav .depth01").clone(false).prependTo(".popFullmenu .fullmenu_group");
		$("#header .util").clone(false).prependTo(".popFullmenu .popUntil .util");
		$(".topUtil .util_wrap .user li").clone(false).prependTo(".popFullmenu .popUntil .user");
		$(".popFullmenu .depth01 > ul > li").removeAttr("style");
		$(".popFullmenu .depth01 > ul > li:first-of-type").addClass("active");
		$(".popFullmenu .depth02 > ul > li.dep > a").remove('title');
		$(".popFullmenu .depth01 > ul > li").each(function () {
			if ($(this).find('> .depth02').length > 0) {
				$(this).addClass('dep');
			}
		});
	}
	// 전체메뉴(사이트맵), 모바일 메인메뉴 활성화
	$('#fullmenuOpen').on('click', function (e) {
		$('.popFullmenu').slideDown();
		e.preventDefault();
	});
	// 전체메뉴(사이트맵), 모바일 메인메뉴 비활성화
	$('#fullmenuClose').on('click focusout', function (e) {
		$('.popFullmenu').slideUp();
		$("#fullmenuOpen").focus();
		e.preventDefault();
	});
	// 전체메뉴(사이트맵), 모바일 메인메뉴 기능 - 주의 : 뎁스 2메뉴부터는 상단에 있는 메뉴 공통 스크립트가 사용되고 뎁스 1메뉴는 조건이 달라 분리함!!
	$(document).on('click', '.popFullmenu .depth01 > ul > li.dep > a', function (e) {
		if ($(window).width() <= 1024) {
			$(this).parent().addClass('active').siblings().removeClass('active');
			e.preventDefault();
		}
	});
}

// sub navigation
function lnb() {
	$('#lnb li a').each(function () {
		var titleText = "하위메뉴 열기";
		if ($(this).attr('target') == '_blank') {
			titleText += '(새 창 열림)';
		}

		$(this).prop('title', titleText);
	});

	$('#lnb li').each(function (e) {
		if ($(this).find('ul').length > 0) {
			$(this).addClass("dep");
		}
	});

	//선택된 왼쪽메뉴 상위 클래스 부여
	var currMenuId = $('#leftCurrMi').val();

	if (currMenuId != "") {
		$("#" + currMenuId).addClass('active');
		if ($("#" + currMenuId).parent().parent().hasClass('dep')) {
			$("#" + currMenuId).parent().parent().addClass('active');
		}

		if ($("#" + currMenuId).parent().parent().parent().parent().hasClass('dep')) {
			$("#" + currMenuId).parent().parent().parent().parent().addClass('active');
		}

		$("#" + currMenuId).children('a').attr("title", "메뉴선택됨");
	}

	//선택된 탭메뉴 상위메뉴 클래스 부여
	var tabBaseMi = $('#tabBaseMi').val();
	if (tabBaseMi != "") {
		$("#" + tabBaseMi).addClass('active');
		if ($("#" + tabBaseMi).parent().parent().hasClass('dep')) {
			$("#" + tabBaseMi).parent().parent().addClass('active');
		}

		if ($("#" + tabBaseMi).parent().parent().parent().parent().hasClass('dep')) {
			$("#" + tabBaseMi).parent().parent().parent().parent().addClass('active');
		}
	}

	//메뉴 title 설정
	menuNmSet();

	var active = false;
	$(document).on('click', '#lnb li.dep > a', function (e) {
		$('#lnb li a').prop('title', '하위메뉴 열기');
		var $li = $(this).parent();
		active = !active;
		$li.toggleClass('active').siblings().removeClass('active');

		menuNmSet();

		if ($(this).parent("li").hasClass("active")) {
			$(this).prop('title', '하위메뉴 닫기');
		} else {
			$(this).prop('title', '하위메뉴 열기');
		}

		e.preventDefault();
	});

	$(document).on('click', '#lnb h2', function (e) {
		if ($(window).width() < 1241) {
			$(this).toggleClass('active');
			$('#lnb nav').slideToggle();
		}
		e.preventDefault();
	});

	//resize reset
	var delta = 10;
	var timer = null;
	$(window).on('resize', function () {
		clearTimeout(timer);
		timer = setTimeout(resizeDone, delta);
	}).resize();
	function resizeDone() {
		if ($(window).width() > 1239) {
			$('#lnb nav').removeAttr('style');
		}
	}

}

function menuNmSet() {

	$('#lnb li.dep').each(function (e) {
		if ($(this).hasClass("active")) {
			$(this).children('a').prop("title", "하위메뉴 닫기");
		}
	});

	$('.dep02 li a').each(function (e) {
		if (!$(this).parent("li").hasClass("dep")) {
			var menuNm = $(this).children('span').text();

			if ($(this).attr('target') == '_blank') {
				$(this).attr('title', menuNm + ' (새 창 열림)');
			} else {
				$(this).attr('title', menuNm);
			}

		}

	});

	$('.dep03 li a').each(function (e) {
		var menuNm = $(this).children('span').text();

		if ($(this).attr('target') == '_blank') {
			$(this).attr('title', menuNm + ' (새 창 열림)');
		} else {
			$(this).attr('title', menuNm);
		}

	});
}

function createNavi(sysId) {

	var menuLevel = $('#leftCurrLv').val();
	var currMenuId = "";
	if (menuLevel < 4) {
		currMenuId = $('#leftCurrMi').val();
	} else {
		currMenuId = $('#tabBaseMi').val();
	}

	var menuNms = new Array();
	for (var menu = $("#" + currMenuId); menu.length > 0; menu = menu.closest("ul").parent("li").children("a")) {
		menuNms.push(menu.text());
	}
	menuNms.push($("#leftMenuSj").text());
	menuNms.reverse();

	var naviHtml = "";
	naviHtml += "<ul>";
	naviHtml += "<li><a href='/" + sysId + "/main.do'><i class=\"xi-home\" aria-hidden=\"true\"></i>HOME</a></li>";

	for (var i = 0; menuNms.length > i; i++) {
		naviHtml += "<li>" + menuNms[i] + "</li>";
	}
	naviHtml += "</ul>";

	$("#webNavi").html(naviHtml);
}

// sub snsBox
function snsBox() {
	$(document).on('click', '#subContent .snsBox .btnShare', function (e) {
		if ($('#snsMore').hasClass('active') == true) {
			$('#snsMore').removeClass('active');
		} else {
			$('#snsMore').addClass('active').find('a').first().focus();
		}
		e.preventDefault();
	});
	$(document).on('click', '#subContent .snsBox .close', function (e) {
		snsHide();
		e.preventDefault();
	});

	$('#snsMore a.snsClose').on('click', function (e) {
		snsHide();
		e.preventDefault();
	});

	$('#snsMore a:last-child').on('focusout', function () {
		snsHide();
	});

	function snsHide() {
		$('#snsMore').removeClass('active');
		$('#subContent .snsBox .btnShare').removeClass('active').focus();
	}
}

// Footer 링크 모달창
function ftMdLnk() {
	$(document).on('click', '.footer_link .mdOpn', function (e) {
		$(this).parents('li').siblings('li').removeClass('actv');
		$(this).parents('li').addClass('actv').find('.mdBox').find('a').first().focus();
		e.preventDefault();
	});

	$(document).on('click', '.footer_link .mdCls', function (e) {
		$('.footer_link li').removeClass('actv');
		$(this).parent('.mdBox').prev('.mdOpn').focus();
	});

	$('.footer_link .mdCls').on('focusout', function () {
		$('.footer_link li').removeClass('actv');
		$(this).parent('.mdBox').prev('.mdOpn').focus();
	});
}

//footer 사이트링크
function footerSiteLink() {
	$(document).on('click', '#siteLink button', function (e) {
		$(this).parent().siblings().find('button').removeClass('active').next('.lst').slideUp();
		$(this).toggleClass('active').next('.lst').slideToggle();
		return false;
	});
	$(document).on('focusout', '#siteLink .lst li:last-child > a', function (e) {
		$('#siteLink .lst').slideUp();
	});
}

//퀵메뉴
function quickMenu() {
	var content = "";

	//메인페이지에서 퀵메뉴 호출시
	if ($("#container").length > 0) {
		content = document.querySelector('#container');
	}

	//서브페이지에서 퀵메뉴 호출시
	if ($("#sub_container").length > 0) {
		content = document.querySelector('#sub_container');
	}

	var quickmenu = document.querySelector('#quickMenu');
	var wing = document.querySelector('.quickMenu');
	var btnTop = document.querySelector('.btn_top');
	var btnBtm = document.querySelector('.btn_btm');

	$(document).on('click', '#quickMenuBtn', function (e) {
		$('#quickMenu').toggleClass('active');
		if ($('#quickMenu').hasClass('active')) {
			$('#quickMenuBtn span').text('영역 닫기');
			$('.quickMenu .inner2').css('top', ($(".quickMenu .inner").innerHeight() + 15) + 'px');
		} else {
			$('#quickMenuBtn span').text('영역 열기');
			$('.quickMenu .inner2').css('top', +'0');
		}
		return false;
	});

	$(document).on('focusout', '#quickMenu li:last-of-type > a', function (e) {
		$('#quickMenu').removeClass('active');
		$('#quickMenuBtn span').text('영역 열기');
		$('.quickMenu.active .inner2').css('top', 0);
	});

	window.addEventListener('scroll', function () {
		// 컨텐츠 영역부터 브라우저 최상단까지의 길이 구하기
		var contentTop = content.getBoundingClientRect().top + window.scrollY;


		if ($(window).width() > 1024) {
			if (window.scrollY >= contentTop) {
				quickmenu.classList.add('scrolled');
				wing.classList.add('fixed');
				btnTop.classList.add('fixed');
			} else {
				quickmenu.classList.remove('scrolled');
				wing.classList.remove('fixed');
				btnTop.classList.remove('fixed');
			}
		} else {
			if (window.scrollY >= 100) {
				quickmenu.classList.add('scrolled');
				wing.classList.add('fixed');
				btnTop.classList.add('fixed');
			} else {
				quickmenu.classList.remove('scrolled');
				wing.classList.remove('fixed');
				btnTop.classList.remove('fixed');
			}
		}
	});

	$(window).scroll(function () {
		// 컨텐츠 영역부터 브라우저 최상단까지의 길이 구하기
		var docHeight = $(document).height();
		var winHeight = $(window).height();

		if ($(window).scrollTop() + winHeight >= docHeight) {
			$(".btn_btm").addClass('hide')
		} else {
			$(".btn_btm").removeClass('hide')
		}
	});

	$(window).scroll(function () {
		// 컨텐츠 영역부터 브라우저 최상단까지의 길이 구하기
		var contentTop = content.getBoundingClientRect().top + window.scrollY;

		if ($(window).width() > 1024) {
			if ($(window).scrollTop() >= contentTop) {
				$(".btn_top").addClass('fixed')
			} else {
				$(".btn_top").removeClass('fixed')
			}
		} else {
			if ($(window).scrollTop() >= 100) {
				$(".btn_top").addClass('fixed')
			} else {
				$(".btn_top").removeClass('fixed')
			}
		}

	});
}

/* function valueEmpty */
jQuery.fn.valueEmpty = function () {
	if (jQuery.trim(jQuery(this).val()).length < 1) {
		return true;
	} else {
		return false;
	}
};

//full menu_20230203 추가
function fullMenu() {
	// setting
	var gnb = $('#gnb > .depth01').clone();
	var headerlogo = $('#header h1').clone();
	var headerLogin = $('#header .link').clone();

	$('#fullMenuArea .snb').append(headerlogo, "<div class='fullMenu_tit'><em>세종학교</em> 사이트맵</div>", headerLogin);
	$('#fullMenu').append(gnb);

	// open & close
	$("#fullMenuOpen").click(function (e) {
		$("#fullMenuArea").fadeIn(100);
		$('body').addClass('bodyFix');
		e.preventDefault();
	});

	$("#fullMenuClose").on('click focusout', function (e) {
		$("#fullMenuArea").fadeOut(100);
		$('body').removeClass('bodyFix');
		e.preventDefault();

		$('#fullMenuOpen').focus();
	});

	//show
	$(document).on('click', '#fullMenu li.dep > a', function (e) {
		$(this).parent('li').toggleClass('active').siblings().removeClass('active');
		e.preventDefault();
	});

	$(document).on('focus mouseover', '#fullMenu .depth02', function (e) {
		if ($(window).width() > 1240) {
			$(this).parent('li').addClass('active').siblings().removeClass('active');
		}
	});

	$(document).on('mouseleave', '#fullMenu .depth01 > ul', function (e) {
		if ($(window).width() > 1240) {
			$('#fullMenu .depth01 > ul > li').removeClass('active');
		}
	});
}

//header 언어선택
function headerLang() {
	$(document).on('click', '#lang button, #translate button', function (e) {
		$(this).parent().siblings().find('button').removeClass('active').next('.lst').slideDown();
		$(this).toggleClass('active').next('.lst').slideToggle() ? $(this).prop('title', '언어선택 닫기') : $(this).prop('title', '언어선택 열기');
		return false;
	});
	$(document).on('focusout', '#lang .lst li:last-child > a', function (e) {
		$('#lang .lst').slideUp();
	});

	$(document).on('focusout', '#translate .lst li:last-child > a', function (e) {
		$('#translate .lst').slideUp();
	});
}

var validation = function (Ty) {
	var $item = $(".nullFalse");
	var chk = true;
	$.each($item, function (index, val) {
		var title = $(this).attr("title");
		var type = $(this).attr("type");
		if (type == "checkbox") {
			var name = $(this).attr("name");
			if (!$('input:checkbox[name=' + name + ']').is(":checked")) {
				alert(title + "을(를) 입력해주세요.");
				$(this).focus();
				chk = false;
				return false;
			}
		}

		if (!$(this).val()) {
			alert(title + "을(를) 입력해주세요.");
			$(this).focus();
			chk = false;
			return false;
		}
	});
	return chk;
}

var validationExc = function (Ty) {

	if (Ty.indexOf(",")) {
		Ty = Ty.split(",");
	}

	var chk = true;
	$.each(Ty, function (index, val) {
		var title = $(Ty[index]).attr("title");
		var type = $(Ty[index]).attr("type");
		if (type == "checkbox") {
			var name = $(Ty[index]).attr("name");
			if (!$('input:checkbox[name=' + name + ']').is(":checked")) {
				alert(title + "을(를) 입력해주세요.");
				$(Ty[index]).focus();
				chk = false;
				return false;
			}
		}

		if (!$(Ty[index]).val()) {
			alert(title + "을(를) 입력해주세요.");
			$(Ty[index]).focus();
			chk = false;
			return false;
		}
	});
	return chk;
}

/* tabs */
function tabBtn() {
	$(document).ready(function () {
		$("#con_com_box > div").hide(); // Initially hide all content
		$("#tabs li:first").addClass('on').children("a").prepend('<em class="hid">�좏깮�� �섏씠吏� </em>'); // Activate first tab
		$("#con_com_box > div:first").fadeIn(); // Show first tab content

		$('#tabs a').click(function (e) {
			e.preventDefault();
			$("#con_com_box > div").hide(); //Hide all content
			$("#tabs li").removeClass('on').find("em").remove(); //Reset id's
			$(this).prepend('<em class="hid">�좏깮�� �섏씠吏� </em>').parent().addClass('on'); // Activate this
			$('#' + $(this).attr('title')).fadeIn(); // Show content for current tab
		});
	});
}

// footer 사이트링크
$(function () {
	function footer() {
		$('.footBtn button').click(function () {
			$('.footBtn button').not(this).removeClass('active');
			$(this).toggleClass('active');
			$(this).parent().siblings('div').children('div').slideUp(300);
			$(this).siblings("div").slideToggle(300);
			return false;
		});

		$('.footBtnWrap').mouseleave(function () {
			$('.footBtn button').removeClass('active');
			$('.footBtn div').each(function () {
				if ($(this).css('display') == 'block') {
					$('.footBtn div').hide();
				}
			});
		});
	}
	footer();
});