// jQuery
$(document).ready(function () {
  initSubMenu();
  initSubSNS();
});

// 1. 서브 메뉴
function initSubMenu() {
  var $subSidebar = $('#side_content_wb');
  if ($subSidebar.length === 0) return;

  $subSidebar.find('ul.subLnb.on').each(function () {
    $(this).slideDown(300);
  });

  $subSidebar.find('a').on('click', function (e) {
    var $this = $(this);
    var $parentLi = $this.parent('li');
    var $depthUl = $this.siblings('ul.subLnb');

    if ($depthUl.length === 0) return;

 	const href = $this.attr('href');
	//2차메뉴 a태그에 링크가 있을 경우 링크 적용
	if (!href || href === '#' || href === '' || href.startsWith('javascript')) {
		e.preventDefault();
		
	    if ($this.hasClass('on')) {
	      $this.removeClass('on');
	      $depthUl.slideUp(300);
	    } else {
	      $parentLi.siblings('li').each(function () {
	        var $sibling = $(this);
	        $sibling.find('> a').removeClass('on');
	        $sibling.find('ul.subLnb').slideUp(300);
	      });
	
	      $this.addClass('on');
	      $depthUl.slideDown(300);
	    }
	}

  });
}

// 2. 서브 SNS
function initSubSNS() {
  var $boxShare = $('.box_share_wb');
  var $btnPrint = $boxShare.find('.btn_print_wb');
  var $btnSNS = $boxShare.find('.btn_sns_wb');
  var $boxSNS = $boxShare.find('.box_sns_wb');

  if ($boxShare.length) {
    $btnPrint.on('click', function () {
      window.print();
    });

    $btnSNS.on('click', function () {
      var $btn = $(this);
      var isExpanded = $btn.attr("aria-expanded") === "true";

      if (isExpanded) {
        $btn.attr("aria-expanded", "false");
        $btn.find("span").text("공유하기 열기");
      } else {
        $btn.attr("aria-expanded", "true");
        $btn.find("span").text("공유하기 닫기");
      }

      $boxSNS.toggleClass('on');
    });
  }
}