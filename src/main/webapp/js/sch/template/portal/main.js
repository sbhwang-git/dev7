$(function () {
  // 페이지 로드 후 첫 탭 타이틀 처리
  $(window).on('load', function () {
    $('.titTab li').eq(0).children('a').attr('title', '선택됨');
  });

  // ====== 우리 학교 일정 (슬라이더) ======
  var popupPrev = '.MC_popup .prev';
  var popupNext = '.MC_popup .next';
  var popupStop = '.MC_popup .stop';
  var popupPlay = '.MC_popup .play';

  $("#popSlide").on("init", function (event, slick) {
    var totalSlides = slick.slideCount;
    var currentSlideNumber = slick.currentSlide + 1;
    $('.MC_popup .page strong').text(currentSlideNumber.toString().padStart(2, '0'));
    $('.MC_popup .page span').text(totalSlides.toString().padStart(2, '0'));
  }).slick({
    slider: '.item',
    slidesToShow: 2,
    slidesToScroll: 1,
    infinite: true,
    autoplaySpeed: 4000,
    speed: 500,
    autoplay: true,
    prevArrow: popupPrev,
    nextArrow: popupNext,
    responsive: [
      { breakpoint: 1240, settings: { slidesToShow: 2 } },
      { breakpoint: 768, settings: { slidesToShow: 2 } },
      { breakpoint: 480, settings: { slidesToShow: 1 } }
    ]
  }).on("beforeChange", function (event, slick, currentSlide, nextSlide) {
    $('.MC_popup .page strong').text((nextSlide + 1).toString().padStart(2, '0'));
  });

  $('.MC_popup .control a').click(function (e) {
    slickControl($(this), '#popSlide', popupStop, popupPlay);
    e.preventDefault();
  });

  // ====== 지도영역 ======
  // 이미지맵 반응형
  $('img[usemap]').rwdImageMaps();

  // area 클릭 시
  $(document).on("click", "area", function (e) {
    //console.log("Area clicked:", $(this).attr("class"), $(this).attr("alt"));
    e.preventDefault();

    var cls = $(this).attr("class"); // 예: "area_01"
    var num = cls.match(/\d+/);      // ["01"]
    if (!num) return;

    var region = parseInt(num[0], 10);

    // 이미지 교체 (경로 통일)
    var $img = $(".imageMap");
    $img.attr('src', '/images/sch/template/portal/main/map_' + (region < 10 ? '0' + region : region) + '.png');

    // select 동기화
    $("#maparea").val(region).trigger("change");
  });

  // select 변경 시 (리스트 & 이미지 교체 함께)
  $("#maparea").on("change", function () {
    var region = $(this).find('option:selected').val();
    var regionText = $(this).find('option:selected').text();
    var schGrad = $("#schgrad").val();
    var keyword = $("#schSearch_1").val();

    showInttList(regionText, schGrad, keyword);

    // 000 소속현황 텍스트 변경
    $("#areaText").text(regionText);
    // 이미지 교체
    if (region) {
      $(".imageMap").attr('src', '/images/sch/template/portal/main/map_' + (region < 10 ? '0' + region : region) + '.png');
    }
  });

  $("#schgrad").on("change", function () {
    var region = $("#maparea").find('option:selected').text();
    var schGrad = $(this).val();
    var keyword = $("#schSearch_1").val();
    var $tabs = $('.titTab.tab2 a');

    // 모두 초기화
    $tabs.removeClass('current').removeAttr('title').attr('aria-selected', 'false');
    // 해당 값과 href가 같은 탭만 활성화
    var $target = $tabs.filter('[href="' + schGrad + '"]');
    if ($target.length) {
      $target.addClass('current').attr('title', '선택됨').attr('aria-selected', 'true');
    }

    showInttList(region, schGrad, keyword);
  });

  $('.titTab.tab2').on('click', 'a', function (e) {
    e.preventDefault();
    var val = $(this).attr('href'); // "kndrgr" 등
    $('#schgrad').val(val).trigger('change');
  });

  $('#schgrad').val("kndrgr").trigger('change');

  //엑셀 다운로드
  $(document).on('click', 'a.all_down', function (e) {
    e.preventDefault();
    $.ajax({
      url: '/potal/excelDown.do',
      method: 'POST',
      xhrFields: { responseType: 'blob' }, // 바이너리로 받기
      success: function (data, status, xhr) {
        var today = (function () {
          var d = new Date();
          var mm = ('0' + (d.getMonth() + 1)).slice(-2);
          var dd = ('0' + d.getDate()).slice(-2);
          return '' + d.getFullYear() + mm + dd;   // YYYMMDD
        })();
        var filename = '경상남도 교육기관 및 학교 누리집 현황_' + today + '.xls';

        // MIME 타입 (없으면 엑셀 기본)
        var mime = xhr.getResponseHeader('Content-Type')
          || 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

        // Blob → 다운로드 트리거
        var blob = new Blob([data], { type: mime });
        var url = window.URL.createObjectURL(blob);
        var a = document.createElement('a');
        a.style.display = 'none';
        a.href = url;
        a.download = filename;
        document.body.appendChild(a);
        a.click();
        setTimeout(function () {
          window.URL.revokeObjectURL(url);
          document.body.removeChild(a);
        }, 0);
      },
      error: function (xhr) {
        alert('다운로드 실패 (' + xhr.status + '): ' + (xhr.responseText || ''));
      }
    });
  });
});

//학교 리스트 제어
/** ========== [데이터 읽기] li의 data-* 추출 ========== */
function showInttList(region, schGrad, keyword) {
  var totCnt = 0;
  var schCnt = 0;
  var kndrgrCnt = 0;
  var eleschCnt = 0;
  var mskulCnt = 0;
  var hgschlCnt = 0;
  var spclschlCnt = 0;

  var orgCnt = 0;

  //학교 리스트
  var ul = document.querySelector("#schList ul");
  var lis = ul.getElementsByTagName("li");
  var cnt = lis.length;
  totCnt += cnt;
  for (var i = 0; i < cnt; i++) {
    var li = lis[i];
    var reg = li.getAttribute("data-region");
    var grad = li.getAttribute("data-grad");
    var insttNm = li.getAttribute("data-insttNm");

    // 조건: 값이 비어있으면 그 조건은 패스
    var okReg = !region || reg === region;           // 정확일치
    var okSch = !schGrad || grad === schGrad;           // 정확일치
    var okInsttNm = !keyword || insttNm.indexOf(keyword) > -1; // 부분일치
    if (okReg) {
      schCnt++;
      if (grad == 'kndrgr') {
        kndrgrCnt++;
      } else if (grad == 'elesch') {
        eleschCnt++;
      } else if (grad == 'mskul') {
        mskulCnt++;
      } else if (grad == 'hgschl') {
        hgschlCnt++;
      } else if (grad == 'spclschl') {
        spclschlCnt++;
      }
    }
    li.style.display = (okReg && okSch && okInsttNm) ? "" : "none";
  }
  $("#schCnt").text(schCnt + "개");
  $("#kndrgrCnt").text(kndrgrCnt + "개");
  $("#eleschCnt").text(eleschCnt + "개");
  $("#mskulCnt").text(mskulCnt + "개");
  $("#hgschlCnt").text(hgschlCnt + "개");
  $("#spclschlCnt").text(spclschlCnt + "개");

  //행정기관 리스트
  var ul = document.querySelector("#orgList ul");
  var lis = ul.getElementsByTagName("li");
  var cnt = lis.length;
  totCnt += cnt;
  for (var i = 0; i < cnt; i++) {
    var li = lis[i];
    var reg = li.getAttribute("data-region");
    var grad = li.getAttribute("data-grad");
    var insttNm = li.getAttribute("data-insttNm");

    // 조건: 값이 비어있으면 그 조건은 패스
    var okReg = !region || reg === region;           // 정확일치
    var okInsttNm = !keyword || insttNm.indexOf(keyword) > -1; // 부분일치
    //25.09.25 현재 주소관리 안되고있음
    //if(okReg){
    orgCnt++;
    //}
    li.style.display = (okInsttNm) ? "" : "none";
  }
  $("#orgCnt").text(orgCnt + "개");
  $("#totCnt").text(totCnt);
}
//학교 리스트 제어

// ====== slider Control ======
function slickControl($this, slick, stop, play) {
  var $slick = $(slick);
  var $stop = $(stop);
  var $play = $(play);
  var display = $this.css("display");

  if ($this.is(stop)) {
    $stop.hide();
    $play.delay(100).css('display', display);
    $slick.slick('slickPause');
  }
  if ($this.is(play)) {
    $play.hide();
    $stop.delay(100).css('display', display);
    $slick.slick('slickPlay');
  }
}
