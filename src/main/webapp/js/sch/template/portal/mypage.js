$(function () {
  $(window).on('load', function () {
    $('div[class*="notice"] .titTab li').eq(0).children('a').attr('title', '선택됨');
  });
  //notice tab
  $(document).on('click', 'div[class*="notice"] .titTab li > a', function (e) {
    var contents = $(this.hash);

    $(this).addClass('current').parent('li').siblings().find('a').removeClass('current');
    $(this).attr('title', '선택됨').parent('li').siblings().find('a').attr('title', '');
    $(contents).addClass('on').siblings().removeClass('on');
    e.preventDefault();
  });

  //우리 학교 일정
  var popupPrev = '.MC_apply .prev';
  var popupNext = '.MC_apply .next';
  var popupStop = '.MC_apply .stop';
  var popupPlay = '.MC_apply .play';
  $("#applySlide").slick({
    slider: '.apply_box',
    slidesToShow: 4,
    slidesToScroll: 1,
    infinite: true,
    autoplaySpeed: 4000,
    speed: 500,
    autoplay: false,
    prevArrow: popupPrev,
    nextArrow: popupNext,
    responsive: [
      { breakpoint: 1240, settings: { slidesToShow: 3 } },
      { breakpoint: 768, settings: { slidesToShow: 2 } },
      { breakpoint: 480, settings: { slidesToShow: 1 } }
    ]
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