// jQuery
$(document).ready(function () {
  initSubMenu();
  initSubSNS();
  resetImgZoom();
});

// 1. 서브 메뉴
function initSubMenu() {
  var $subSidebar = $('#menu');
  if ($subSidebar.length === 0) return;

  $subSidebar.find('li.on > ul.subLnb').each(function () {
    $(this).slideDown(300);
  });

  $subSidebar.find('a').on('click', function (e) {
    var $this = $(this);
    var $parentLi = $this.parent('li');
    var $depthUl = $this.siblings('ul.subLnb');

    if ($depthUl.length === 0) return;

    e.preventDefault();

    if ($parentLi.hasClass('on')) {
      $parentLi.removeClass('on');
      $depthUl.slideUp(300);
    } else {
      $parentLi.siblings('li').each(function () {
        var $sibling = $(this);
        $sibling.removeClass('on');
        $sibling.find('ul.subLnb').slideUp(300);
      });

      $parentLi.addClass('on');
      $depthUl.slideDown(300);
    }
  });

  function handleSubSidebarResponsive() {
    var $h1Element = $subSidebar.find('h1');
    var $buttonElement = $subSidebar.find('button');
    var $navElement = $subSidebar.find('nav');
    var isMobile = $(window).width() <= 1280;

    if (isMobile) {
      if ($h1Element.length) {
        var $button = $('<button></button>')
          .html($h1Element.html())
          .attr('aria-label', '서브메뉴 열기/닫기')
          .addClass($h1Element.attr('class'));

        $h1Element.replaceWith($button);

        $button.on('click', function () {
          $subSidebar.toggleClass('on');
          $navElement.slideToggle(300);
        });
      }
    } else {
      if ($buttonElement.length) {
        var $h1 = $('<h1></h1>')
          .html($buttonElement.html())
          .addClass($buttonElement.attr('class'));

        $buttonElement.replaceWith($h1);
      }
    }
  }

  handleSubSidebarResponsive();

  var resizeTimeout;
  $(window).on('resize', function () {
    clearTimeout(resizeTimeout);
    resizeTimeout = setTimeout(handleSubSidebarResponsive, 100);
  });
}

// 2. 서브 SNS
function initSubSNS() {
  var $subContent = $('#sub_content');
  var $snsBox = $subContent.find('.snsBox');
  if ($snsBox.length) {
    $snsBox.find('.btnShare').on('click', function () {
      $snsBox.addClass('on');
    });
    $snsBox.find('.snsClose').on('click', function () {
      $snsBox.removeClass('on');
    });
  }
}

// 3. 이미지 확대보기
function resetImgZoom() {
  var zwObj = $('.rsp_img');
  zwObj.each(function () {
    var this_s = $(this);
    var zwObjImg = this_s.children("img");
    var zwObjUrl = zwObjImg.attr("src");
    var win_w = $(window).innerWidth();

    this_s.find('.btn-zoom').remove();

    if (win_w <= 768) {
      if (zwObjImg.length && zwObjUrl) {
        this_s.append("<a href='" + zwObjUrl + "' class='btn-zoom' target='_blank' title='새창열림'><span class='blind'>이미지 확대보기</span></a>");
        zwObjImg.addClass("zoom");
      }
    } else {
      $(".btn-zoom", this_s).remove();
      zwObjImg.removeClass("zoom");
    }
  });
}

var resizeTimeout;
$(window).on('resize', function () {
  clearTimeout(resizeTimeout);
  resizeTimeout = setTimeout(resetImgZoom, 100);
});