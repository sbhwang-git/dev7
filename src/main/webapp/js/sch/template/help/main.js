$(function () {

  $(document).on('click', '.titTab li > a', function (e) {
    var contents = $(this.hash);

    $(this).addClass('current').parent('li').siblings().find('a').removeClass('current');
    $(this).attr('title', '선택됨').parent('li').siblings().find('a').attr('title', '');
    $(contents).addClass('on').siblings().removeClass('on');
    e.preventDefault();
  });

  //main visual
  var visualPrev = '.MC_box1 .control .prev';
  var visualNext = '.MC_box1 .control .next';
  var visualStop = '.MC_box1 .control .stop';
  var visualPlay = '.MC_box1 .control .play';
  $("#visualSlide").on('init', function (event, slick) {
    $('.MC_box1 .control .page strong').text((slick.currentSlide + 1).toString().padStart(2, '0'));
    $('.MC_box1 .control .page span').text(slick.slideCount.toString().padStart(2, '0'));
  }).slick({
    slider: '.M_visual .item',
    infinite: true,
    prevArrow: visualPrev,
    nextArrow: visualNext,
    autoplay: true,
    pauseOnFocus: false,
    pauseOnHover: false,
    autoplaySpeed: 4000,
    speed: 500,
    fade: true
  }).on('beforeChange', function (event, slick, currentSlide, nextSlide) {
    $('.MC_box1 .control .page strong').text((nextSlide + 1).toString().padStart(2, '0'));
    $(".MC_box1 .pro-bar").removeClass('pro-ani');
  }).on('afterChange', function () {
    $(".MC_box1 .pro-bar").addClass('pro-ani');
  });

  $('.MC_box1 .control > a').click(function (e) {
    slickControl($(this), '#visualSlide', visualStop, visualPlay);
    e.preventDefault();
  });

  // ====== 지도영역_제대로 작동안해 일단 주석처리함 ======
  // // area 클릭 시
  // $(document).on("click", "area", function (e) {
  //   //console.log("Area clicked:", $(this).attr("class"), $(this).attr("alt"));
  //   e.preventDefault();


  //   var cls = $(this).attr("class"); // 예: "area_01"
  //   var num = cls.match(/\d+/);      // ["01"]
  //   if (!num) return;

  //   var region = parseInt(num[0], 10);

  //   // 이미지 교체 (경로 통일)
  //   var $img = $(".imageMap");
  //   $img.attr('src', '/images/sch/template/portal/main/map_' + (region < 10 ? '0' + region : region) + '.png');

  //   // select 동기화
  //   $("#maparea").val(region).trigger("change");
  // });

  // // select 변경 시 (리스트 & 이미지 교체 함께)
  // $("#maparea").on("change", function () {
  //   var region = $(this).find('option:selected').val();
  //   var regionText = $(this).find('option:selected').text();
  //   var schGrad = $("#schgrad").val();
  //   var keyword = $("#schSearch_1").val();

  //   showInttList(regionText, schGrad, keyword);

  //   // 000 소속현황 텍스트 변경
  //   $("#areaText").text(regionText);
  //   // 이미지 교체
  //   if (region) {
  //     $(".imageMap").attr('src', '/images/sch/template/portal/main/map_' + (region < 10 ? '0' + region : region) + '.png');
  //   }
  // });

  // ====== 지도영역 ======
  // area 클릭 시
  $(document).on("click", "area", function (e) {
    console.log("Area clicked:", $(this).attr("class"));
    e.preventDefault();

    var cls = $(this).attr("class"); // 예: "area_01"
    var num = cls.match(/\d+/);      // ["01"]
    if (!num) return;

    var region = parseInt(num[0], 10);

    // 이미지 교체 (경로 통일)
    var $img = $(".imageMap");
    $img.attr('src', '/images/sch/template/help/main/map_' + (region < 10 ? '0' + region : region) + '.png');

    // select 동기화
    $("#maparea").val(region).trigger("change");
  });

  // select 변경 시 (리스트 & 이미지 교체 함께)
  $("#maparea").on("change", function () {
    var region = $(this).val();

    // 리스트 교체
    $(".hp_list").hide();
    $('.hp_list[data-region="' + region + '"]').show();

    // 이미지 교체
    if (region) {
      $(".imageMap").attr('src', '/images/sch/template/help/main/map_' + (region < 10 ? '0' + region : region) + '.png');
    }
  });
});

$(window).on('load', function () {
  // 이미지맵 반응형
  $('img[usemap]').rwdImageMaps();
});

// slider Control
function slickControl($this, slick, stop, play) {
  var $slick = $(slick);
  var $stop = $(stop);
  var $play = $(play);
  var display = $this.css("display");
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