$(function () {
	// ====== 탭 ======
	$(document).on('click', '.titTab li > a', function (e) {
		var contents = $(this.hash);

		$(this).addClass('current')
			.attr('title', '선택됨')
			.parent('li').siblings().find('a')
			.removeClass('current')
			.attr('title', '');

		$(contents).addClass('on').siblings().removeClass('on');
		e.preventDefault();
	});

	// HASH 버튼
	var hashtarget = '';
	$('.hash').on('click', function (e) {
		const $popup = $($(this).attr('href')); // #noticePop
		$popup.fadeIn(200).find('a').first().focus();
		hashtarget = $(this);

		// 🔽 메인 공지사항 레이어 관련 분기 처리
		if ($(this).hasClass('btn_more')) {
			// "공지사항 더보기" → 리스트만 보이기
			$('#noticeList').show();
			$('#noticeDetail').hide();
		} else {
			// "공지사항 항목 클릭" → 상세보기만 보이기
			$('#noticeList').hide();
			$('#noticeDetail').show();
		}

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

	ftSiteLink();

	//우리 학교 일정
	var popupPrev = '.sch_sche .prev';
	var popupNext = '.sch_sche .next';
	var popupStop = '.sch_sche .stop';
	var popupPlay = '.sch_sche .play';
	$("#schscheSlide").on("init", function (event, slick) {
		var totalSlides = slick.slideCount;
		var currentSlideNumber = slick.currentSlide + 1;
		var currentSlideDisplay = currentSlideNumber.toString().padStart(2, '0');
		var totalSlidesDisplay = totalSlides.toString().padStart(2, '0');
		$('.sch_sche .page strong').text(currentSlideDisplay);
		$('.sch_sche .page span').text(totalSlidesDisplay);
	}).slick({
		slider: '.item',
		infinite: true,
		autoplaySpeed: 4000,
		speed: 500,
		autoplay: true,
		prevArrow: popupPrev,
		nextArrow: popupNext
	}).on("beforeChange", function (event, slick, currentSlide, nextSlide) {
		var nextSlideNumber = nextSlide + 1;
		var nextSlideDisplay = nextSlideNumber.toString().padStart(2, '0');
		$('.sch_sche .page strong').text(nextSlideDisplay);
	});
	$('.sch_sche .control a').click(function (e) {
		slickControl($(this), '#schscheSlide', popupStop, popupPlay);
		e.preventDefault();
	});

	//tab
	if ($('div[class^="tab_st"]').length > 0) {
		reactTab();
	}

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

// tab
function reactTab() {
	var $tab = $('div[class^="tab_st"]:not(".notJS")');

	$(window).resize(function () {
		this.resizeTO = setTimeout(function () {
			$(this).trigger('resizeEnd');
		}, 100);
	}).resize();

	$(window).on('resizeEnd', function () {
		$tab.each(function () {
			if ($(window).width() < 769) {
				$(this).addClass('reactTab');
			} else {
				$(this).removeClass('reactTab').find('> ul').removeAttr('style');
			}
		});
	});


	$tab.each(function (idx) {
		var $link = $(this).find(' > ul > li.on > a');
		var $linkCopy = $link.addClass('select').clone();

		$link.attr('title', $link.text() + ' 선택된 페이지');
		$(this).find('> ul').before($linkCopy);
	});

	$(document).on('click', '.reactTab > a.select', function (e) {

		var $tabBox = $(this).next('ul');
		$tabBox.slideToggle();

		return false;
	});
}

//footer Site Llink
function ftSiteLink() {
	$('.ftBtn button').click(function (e) {
		$(this).parent().siblings('div').children('div').stop().slideUp(300);
		$(this).siblings("div").stop().slideToggle(300);

		if ($(this).parent('.ftBtn').hasClass('on')) {
			$('.ftBtn').removeClass('on');
		} else {
			$('.ftBtn').removeClass('on');
			$(this).parent('.ftBtn').addClass('on');
		}
		e.preventDefault();
	});
}