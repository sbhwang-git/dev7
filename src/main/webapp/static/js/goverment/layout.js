// jQuery
$(document).ready(function () {
	$('.footer-banner-content').slick({
		infinite: true,
		slidesToShow: 6,
		slidesToScroll: 1,
		autoplay: true,
		autoplaySpeed: 4000,
		pauseOnHover: true,
		arrows: false,
		dots: false,
		responsive: [
			{
				breakpoint: 1281,
				settings: {
					slidesToShow: 4
				}
			},
			{
				breakpoint: 1025,
				settings: {
					slidesToShow: 3
				}
			},
			{
				breakpoint: 769,
				settings: {
					slidesToShow: 2
				}
			},
			{
				breakpoint: 581,
				settings: {
					slidesToShow: 1
				}
			}
		]
	});
	
	// 26.03.09 웹접근성 수정으로 추가 start
	$('.footer-banner-content .slick-slide').each(function () {
		//즉시 tabindex 제거
	    if (this.tagName === 'DIV') {
	        this.removeAttribute('tabindex');
	    }
	});

    const observer = new MutationObserver(function (mutations) {
		//속성 변화 감지될 때 마다 tabindex 제거
	    mutations.forEach(function (mutation) {
	        var target = mutation.target;
	        // div.slick-slide 에만 tabindex 제거 (a태그 등 다른 요소는 제외)
	        if (
	            target.tagName === 'DIV' &&
	            target.classList.contains('slick-slide') &&
	            mutation.attributeName === 'tabindex'
	        ) {
	            target.removeAttribute('tabindex');
	        }
	    });
	});

    $('.footer-banner-content .slick-slide').each(function () {
        observer.observe(this, { attributes: true });
    });
    // 26.03.09 웹접근성 수정으로 추가 end

	// 이전 버튼 클릭 이벤트
	$('.footer-banner-title .control .prev').on('click', function () {
		$('.footer-banner-content').slick('slickPrev');
	});

	// 다음 버튼 클릭 이벤트
	$('.footer-banner-title .control .next').on('click', function () {
		$('.footer-banner-content').slick('slickNext');
	});

	// 일시정지/재생 버튼 클릭 이벤트
	$('.footer-banner-title .control .pause').on('click', function () {
		var $button = $(this);
		var $icon = $button.find('i');

		if ($icon.hasClass('xi-pause')) {
			// 현재 자동재생 중이면 일시정지
			$('.footer-banner-content').slick('slickPause');
			$icon.removeClass('xi-pause').addClass('xi-play');
			$button.attr('aria-label', '재생');
		} else {
			// 현재 일시정지 중이면 재생
			$('.footer-banner-content').slick('slickPlay');
			$icon.removeClass('xi-play').addClass('xi-pause');
			$button.attr('aria-label', '일시정지');
		}
	});
	
	// 전체 보기 버튼 클릭 이벤트
	$('.footer-banner-title .control .allView').on('click', function () {
		$('#footerBannerModal').addClass('active');
	});

	// 닫기 버튼 클릭 이벤트
	$('#footerBannerModal .btn-close').on('click', function () {
		$('#footerBannerModal').removeClass('active');
	});

	initSubMenu();
	initSubSNS();
	ViewModeManager();
});

// 1. 서브 메뉴
function initSubMenu() {
	var $subSidebar = $('#subSidebar');
	if ($subSidebar.length === 0) return;

	$subSidebar.find('li.active > ul[class^=depth-]').each(function () {
		$(this).slideDown(300);
	});

	$subSidebar.find('a').on('click', function (e) {
		var $this = $(this);
		var $parentLi = $this.parent('li');
		var $depthUl = $this.siblings('ul[class^=depth-]');

		if ($depthUl.length === 0) return;

		e.preventDefault();

		if ($parentLi.hasClass('active')) {
			$parentLi.removeClass('active');
			$depthUl.slideUp(300);
		} else {
			$parentLi.siblings('li').each(function () {
				var $sibling = $(this);
				$sibling.removeClass('active');
				$sibling.find('ul[class^=depth-]').slideUp(300);
			});

			$parentLi.addClass('active');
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
					$subSidebar.toggleClass('active');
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
	var $subContent = $('#subContent');
	if ($subContent.length) {
		$subContent.find('.btn-sns').on('click', function () {
			$(this).closest('li').toggleClass('active');
		});
	}
}



// Javascript
document.addEventListener('DOMContentLoaded', function () {
	const menu = document.querySelector('.header-bottom-menu');
	if (menu) {
		initMenuActive(menu);
		if (menu.classList.contains('oneDown')) {
			initPCOneDownMenu(menu);
		} else if (menu.classList.contains('fullDown')) {
			initPCFullDownMenu(menu);
		} else if (menu.classList.contains('oneFullDown')) {
			initPCOneFullDownMenu(menu);
		}
	}

	initPCFullMenu();
	initMobileMenu();
	initMobileSearch();
	initFooterFamilyGroup();
	initSkipToMainTopInput();
});

// 공통 메뉴 활성화 (PC 메뉴 공통)
function initMenuActive(menu) {
	const menuItems = menu.querySelectorAll('.depth-01 > li');
	const overlay = document.getElementById('overlayed-black');

	menuItems.forEach(item => {
		item.addEventListener('mouseenter', () => {
			menuItems.forEach(i => i.classList.remove('active'));
			item.classList.add('active');
		});
		item.addEventListener('mouseleave', () => item.classList.remove('active'));
	});

	if (overlay) {
		document.addEventListener('click', e => {
			if (isPCViewport() && !menu.contains(e.target)) {
				overlay.classList.remove('active');
				menuItems.forEach(item => item.classList.remove('active'));
				menu.querySelectorAll('.depth-02 > li.expanded').forEach(item => {
					const depth03 = item.querySelector('.depth-03');
					if (depth03) slideUpDepth03(depth03, item);
				});
			}
		});

		document.addEventListener('mouseleave', e => {
			if (isPCViewport() && !e.relatedTarget) {
				overlay.classList.remove('active');
				menuItems.forEach(item => item.classList.remove('active'));
			}
		});
	}
}

// PC 메뉴 공통 이벤트 핸들링
function initMenuInteractions(menu, isOneFullDown = false) {
	const menuItems = menu.querySelectorAll('.depth-01 > li');
	const overlay = document.getElementById('overlayed-black');

	const handleShow = (target, depth02Wrap) => {
		if (depth02Wrap) depth02Wrap.classList.add('active');
		target.classList.add('active');
		if (overlay && isPCViewport()) overlay.classList.add('active');
	};

	const handleHide = (target, depth02Wrap) => {
		if (depth02Wrap) depth02Wrap.classList.remove('active');
		target.classList.remove('active');
		setTimeout(() => {
			const isAnyActive = Array.from(menuItems).some(item =>
				item.classList.contains('active') ||
				item.querySelector('.depth-02-wrap')?.classList.contains('active')
			);
			if (!isAnyActive && overlay && isPCViewport()) overlay.classList.remove('active');
		}, 100);
	};

	menuItems.forEach(item => {
		const depth02Wrap = item.querySelector('.depth-02-wrap');
		if (!depth02Wrap) return;

		// 마우스 이벤트
		item.addEventListener('mouseenter', () => handleShow(item, depth02Wrap));
		item.addEventListener('mouseleave', () => handleHide(item, depth02Wrap));

		// 키보드 이벤트 추가 (포커스 시 2차 메뉴 표시)
		item.addEventListener('focusin', () => handleShow(item, depth02Wrap));
		item.addEventListener('focusout', (e) => {
			// 포커스가 메뉴 내부로 이동하는 경우는 숨기지 않음
			if (!item.contains(e.relatedTarget)) {
				handleHide(item, depth02Wrap);
			}
		});
	});

	// 2차 메뉴 클릭 이벤트 (depth-03 토글)
	menu.querySelectorAll('.depth-02 li > a').forEach(link => {
		const parentLi = link.parentElement;
		const depth03 = parentLi.querySelector('.depth-03');
		if (depth03) {
			link.addEventListener('click', e => {
				e.preventDefault();
				if (!isOneFullDown) {
					toggleDepth03(depth03, parentLi);
				}
			});
		}
	});
}

// 1. PC oneDown 메뉴
function initPCOneDownMenu(menu) {
	convertToType01(menu);
	menu.querySelectorAll('.depth-01 > li').forEach(li => li.classList.add('oneDown-item'));
	menu.querySelectorAll('.depth-02 li > a').forEach(link => link.classList.add('oneDown-link'));
	initMenuInteractions(menu);
}

// 2. PC fullDown 메뉴
function initPCFullDownMenu(menu) {
	convertToType01(menu);
	menu.querySelectorAll('.depth-01 > li').forEach(li => li.classList.add('fullDown-item'));
	menu.querySelectorAll('.depth-02 li > a').forEach(link => link.classList.add('fullDown-link'));
	initMenuInteractions(menu);
}

// 3. PC oneFullDown 메뉴
function initPCOneFullDownMenu(menu) {
	convertToType02(menu);
	menu.querySelectorAll('.depth-01 > li').forEach(li => li.classList.add('oneFullDown-item'));
	initMenuInteractions(menu, false);
}

// 4. PC 풀메뉴
function initPCFullMenu() {
	const originalMenu = document.querySelector('.header-bottom-menu .depth-01');
	const fullMenuContent = document.querySelector('.fullMenu-content');
	if (originalMenu && fullMenuContent) {
		fullMenuContent.innerHTML = '';
		const clonedMenu = originalMenu.cloneNode(true);
		fullMenuContent.appendChild(clonedMenu);
	}

	const openButton = document.querySelector('.btn-fullMenu-open');
	const closeButton = document.querySelector('.btn-fullMenu-close');
	const fullMenu = document.getElementById('fullMenu');
	let fullMenuPreviousFocus = null;

	if (openButton && fullMenu) {
		openButton.addEventListener('click', () => {
			fullMenuPreviousFocus = document.activeElement;
			fullMenu.classList.add('active');

			setTimeout(() => {
				const firstFocusableElement = getFirstFocusableElement(fullMenu);
				if (firstFocusableElement) {
					firstFocusableElement.focus();
				}
			}, 500);
		});
	}

	if (closeButton && fullMenu) {
		closeButton.addEventListener('click', () => {
			fullMenu.classList.remove('active');
			if (fullMenuPreviousFocus && fullMenuPreviousFocus !== document.body) {
				fullMenuPreviousFocus.focus();
			}
		});
	}

	if (fullMenu) {
		fullMenu.addEventListener('keydown', (event) => {
			if (event.key === 'Tab') {
				const focusableElements = getFocusableElement(fullMenu);
				const firstFocusableElement = getFirstFocusableElement(fullMenu);
				const lastFocusableElement = getLastFocusableElement(fullMenu);

				if (!focusableElements.length) {
					event.preventDefault();
					return;
				}

				if (event.shiftKey) {
					if (document.activeElement === firstFocusableElement) {
						event.preventDefault();
						lastFocusableElement.focus();
					}
				} else {
					if (document.activeElement === lastFocusableElement) {
						event.preventDefault();
						firstFocusableElement.focus();
					}
				}
			}
		});
	}
}

// 5. 모바일 메뉴
function initMobileMenu() {
	const clonedMenu = copyMenuElement(
		'.header-bottom-menu .depth-01',
		'#mobileMenu .mobileMenu-content',
		{ removeStyles: true, addActiveToFirst: true, addDepClass: true }
	);

	if (clonedMenu) {
		initMobileMenuInteractions(clonedMenu);
	}

	// 헤더 유틸리티 메뉴를 모바일 메뉴에 복사
	const clonedUtilMenu = (() => {
		const ul = copyMenuElement(
			'header .header-top-util ul',
			'#mobileMenu .mobileMenu-util',
			{ removeStyles: true, addActiveToFirst: false, addDepClass: false }
		);

		const deviceWidth = screen.width;
		const currentMode = localStorage.getItem('viewMode') || 'mobile';

		if (deviceWidth > 1280) {
			return ul;
		} else {
			if (currentMode === 'desktop') {
				return ul;
			} else {
				//모바일 환경 관리자시스템 이동 제거
				const mngLoginEl = ul.querySelector('li#mngLogin');
				if (mngLoginEl) mngLoginEl.remove();

				return ul;
			}
		}
	})();

	const openButton = document.querySelector('header.forResp .header-util .btn-menu');
	const closeButton = document.querySelector('#mobileMenu .mobileMenu-title .btn-menu-close');
	const mobileMenu = document.getElementById('mobileMenu');
	const overlay = document.getElementById('overlayed-black');

	if (openButton && mobileMenu && overlay) {
		openButton.addEventListener('click', () => {
			if (!isPCViewport()) {
				openMobileMenu(mobileMenu, overlay);
			}
		});
	}

	if (closeButton && mobileMenu && overlay) {
		closeButton.addEventListener('click', () => {
			if (!isPCViewport()) {
				closeMobileMenu(mobileMenu, overlay);
			}
		});
	}

	if (overlay && mobileMenu) {
		overlay.addEventListener('click', () => {
			if (!isPCViewport()) {
				closeMobileMenu(mobileMenu, overlay);
			}
		});
	}
}

// 6. 모바일 검색
function initMobileSearch() {
	const searchButton = document.querySelector('header.forResp .header-util .btn-search');
	const closeButton = document.querySelector('#mobileSearch .btn-close');
	const mobileSearch = document.getElementById('mobileSearch');
	let mobileSearchPreviousFocus = null;

	// 검색 버튼 클릭 이벤트
	if (searchButton && mobileSearch) {
		searchButton.addEventListener('click', () => {
			if (!isPCViewport()) {
				mobileSearchPreviousFocus = document.activeElement;
				mobileSearch.classList.add('active');

				setTimeout(() => {
					const firstFocusableElement = getFirstFocusableElement(mobileSearch);
					if (firstFocusableElement) {
						firstFocusableElement.focus();
					}
				}, 100);
			}
		});
	}

	// 닫기 버튼 클릭 이벤트
	if (closeButton && mobileSearch) {
		closeButton.addEventListener('click', () => {
			if (!isPCViewport()) {
				mobileSearch.classList.remove('active');
				if (mobileSearchPreviousFocus && mobileSearchPreviousFocus !== document.body) {
					mobileSearchPreviousFocus.focus();
				}
			}
		});
	}
}

// 7. 푸터 패밀리 그룹
function initFooterFamilyGroup() {
	const familyGroupButtons = document.querySelectorAll('.footer-family-group button');

	familyGroupButtons.forEach(button => {
		button.addEventListener('click', function () {
			const dl = this.closest('dl');
			const isActive = dl.classList.contains('actv');

			document.querySelectorAll('.footer-family-group dl').forEach(dlItem => {
				dlItem.classList.remove('actv');
			});
			if (!isActive) {
				dl.classList.add('actv');
			}
		});
	});
}

// 8. 건너뛰기: 본문 영역 숨김 입력(#main-top-text-input) 포커스 (iframe 내 요소 포함)
function initSkipToMainTopInput() {
  const INPUT_ID = 'main-top-text-input';
  const btn = document.getElementById('skip-to-main-top-input');
  if (!btn) return;

  function findMainTopTextInput() {
    let el = document.getElementById(INPUT_ID);
    if (el) return el;
    const iframes = document.querySelectorAll('iframe');
    for (let i = 0; i < iframes.length; i++) {
      try {
        const doc = iframes[i].contentDocument || (iframes[i].contentWindow && iframes[i].contentWindow.document);
        if (doc) {
          el = doc.getElementById(INPUT_ID);
          if (el) return el;
        }
      } catch (e) {}
    }
    return null;
  }

  function focusMainTopTextInput() {
    const input = findMainTopTextInput();
    if (!input) return false;
    if (input.style) input.style.visibility = 'visible';
    input.focus();
    return true;
  }

  function onSkipClick() {
    const mainRoot = document.getElementById('react-root');
    if (mainRoot) mainRoot.scrollIntoView({ block: 'start' });
    if (focusMainTopTextInput()) return;
    let n = 0;
    const timer = setInterval(function () {
      if (focusMainTopTextInput() || ++n >= 30) clearInterval(timer);
    }, 100);
  }

  btn.addEventListener('click', onSkipClick);
}

function initMobileMenuInteractions(container) {
	container.querySelectorAll('.depth-02 > li > a').forEach(link => {
		const parentLi = link.parentElement;
		const depth03 = parentLi.querySelector('.depth-03');
		if (depth03) {
			link.classList.add('dep');
			link.addEventListener('click', e => {
				e.preventDefault();
				toggleDepth03Menu(depth03, parentLi, container);
			});
		}
	});

	container.querySelectorAll('li > a').forEach(link => {
		const parentLi = link.parentElement;
		const depth02Wrap = parentLi.querySelector('.depth-02-wrap');
		if (depth02Wrap) {
			link.addEventListener('click', e => {
				e.preventDefault();
				container.querySelectorAll('li').forEach(li => li.classList.remove('active'));
				parentLi.classList.add('active');
			});
		}
	});
}

// 모바일 메뉴 열기 함수
function openMobileMenu(mobileMenu, overlay) {
	overlay.classList.add('active');
	mobileMenu.classList.add('active');
}

// 모바일 메뉴 닫기 함수
function closeMobileMenu(mobileMenu, overlay) {
	overlay.classList.remove('active');
	mobileMenu.classList.remove('active');
}

// 공통 유틸리티 함수
function getFocusableElement(container) {
	return container.querySelectorAll('a, button, input, select, textarea, [tabindex]:not([tabindex="-1"])');
}

function getFirstFocusableElement(container) {
	const focusableElements = getFocusableElement(container);
	return focusableElements.length > 0 ? focusableElements[0] : null;
}

function getLastFocusableElement(container) {
	const focusableElements = getFocusableElement(container);
	return focusableElements.length > 0 ? focusableElements[focusableElements.length - 1] : null;
}

function convertToType01(menu) {
	menu.classList.add('type-01');
	menu.querySelectorAll('.depth-01 > li').forEach(li => {
		const wrap = li.querySelector('.depth-02-wrap');
		if (wrap) {
			const title = wrap.querySelector('.depth-02-title');
			if (title) wrap.removeChild(title);
		}
	});
	addDepClass(menu);
}

function convertToType02(menu) {
	menu.classList.remove('type-01');
	menu.querySelectorAll('.depth-01 > li').forEach(li => {
		const wrap = li.querySelector('.depth-02-wrap');
		if (wrap && !wrap.querySelector('.depth-02-title')) {
			const menuTitle = li.querySelector('a span').textContent;
			const title = document.createElement('div');
			title.className = 'depth-02-title';
			title.innerHTML = `<p class="title">${menuTitle}</p><p class="description">${menuTitle} 정보를 안내합니다.</p>`;
			wrap.insertBefore(title, wrap.firstChild);
		}
	});
}

function addDepClass(container) {
	container.querySelectorAll('li > a').forEach(link => {
		const parentLi = link.parentElement;
		const hasSubmenu = parentLi.querySelector('.depth-02-wrap, .depth-03');
		link.classList.toggle('dep', !!hasSubmenu);
	});
}

function toggleDepth03(depth03, parentLi) {
	if (parentLi.classList.contains('expanded')) {
		slideUpDepth03(depth03, parentLi);
	} else {
		slideDownDepth03(depth03, parentLi);
	}
}

function slideDownDepth03(depth03, parentLi) {
	// 창원교육지원청인 경우 다른 활성화된 3차 메뉴 비활성화
	if (window.sysId == 'cwedu') {
		const depth02 = parentLi.closest('.depth-01');
		if (depth02) {
			depth02.querySelectorAll('li.expanded').forEach(sibling => {
				if (sibling !== parentLi) {
					const sibDepth03 = sibling.querySelector('.depth-03');
					if (sibDepth03) {
						slideUpDepth03(sibDepth03, sibling);
					}
				}
			});
		}
	}

	parentLi.classList.add('expanded');
	depth03.style.display = 'block';
	const height = depth03.scrollHeight;
	depth03.style.height = '0px';
	depth03.style.overflow = 'hidden';

	let currentHeight = 0;
	const slideDown = setInterval(() => {
		currentHeight += 5;
		depth03.style.height = `${currentHeight}px`;
		if (currentHeight >= height) {
			depth03.style.height = 'auto';
			depth03.style.overflow = 'visible';
			clearInterval(slideDown);
		}
	}, 10);
}

function slideUpDepth03(depth03, parentLi) {
	const height = depth03.scrollHeight;
	depth03.style.height = `${height}px`;
	depth03.style.overflow = 'hidden';

	let currentHeight = height;
	const slideUp = setInterval(() => {
		currentHeight -= 5;
		depth03.style.height = `${currentHeight}px`;
		if (currentHeight <= 0) {
			depth03.style.display = 'none';
			depth03.style.height = 'auto';
			depth03.style.overflow = 'visible';
			parentLi.classList.remove('expanded');
			clearInterval(slideUp);
		}
	}, 10);
}

function toggleDepth03Menu(depth03, depth2Li, container) {
	if (depth2Li.classList.contains('expanded')) {
		depth03.style.display = 'none';
		depth2Li.classList.remove('expanded');
	} else {
		container.querySelectorAll('li.expanded').forEach(sibling => {
			if (sibling !== depth2Li) {
				const sibDepth03 = sibling.querySelector('.depth-03');
				if (sibDepth03) {
					sibDepth03.style.display = 'none';
					sibling.classList.remove('expanded');
				}
			}
		});
		depth03.style.display = 'block';
		depth2Li.classList.add('expanded');
	}
}

function copyMenuElement(sourceSelector, targetSelector, options = {}) {
	const source = document.querySelector(sourceSelector);
	const target = document.querySelector(targetSelector);
	if (!source || !target) return null;

	target.innerHTML = '';
	const cloned = source.cloneNode(true);
	if (options.removeStyles) {
		cloned.removeAttribute('style');
		cloned.querySelectorAll('*').forEach(el => el.removeAttribute('style'));
	}
	if (options.addActiveToFirst) {
		const firstLi = cloned.querySelector('li:first-child');
		if (firstLi) firstLi.classList.add('active');
	}
	if (options.addDepClass) {
		addDepClass(cloned);
	}
	target.appendChild(cloned);
	return cloned;
}

function isPCViewport() {
	return window.innerWidth >= 1281;
}

//최상단 이동하기
function scrollToTop() {
	window.scrollTo({
		top: 0,
		behavior: "smooth"
	});
}

function ViewModeManager() {
	const vp = document.getElementById('viewport');
	const pcBtn = document.getElementById('pc-btn');
	const mobileBtn = document.getElementById('mobile-btn');

	function saveViewMode(mode) {
		localStorage.setItem('viewMode', mode);
		const url = new URL(location);
		url.searchParams.set('view', mode);
		history.replaceState({}, '', url);
	}

	function setViewMode(content) {
		if (vp) {
			vp.setAttribute('content', content);
		}
	}

	function updateButtons() {
		const deviceWidth = screen.width;
		const currentMode = localStorage.getItem('viewMode') || 'mobile';

		if (deviceWidth > 1280) {
			pcBtn.style.display = 'none';
			mobileBtn.style.display = 'none';
		} else {
			if (currentMode === 'desktop') {
				pcBtn.style.display = 'none';
				mobileBtn.style.display = 'flex';
			} else {
				pcBtn.style.display = 'flex';
				mobileBtn.style.display = 'none';
			}
		}
	}

	function switchToDesktop() {
		setViewMode('width=1460');
		saveViewMode('desktop');
		updateButtons();
	}

	function switchToMobile() {
		setViewMode('width=device-width, initial-scale=1.0');
		saveViewMode('mobile');
		updateButtons();
	}

	if (pcBtn) pcBtn.onclick = switchToDesktop;
	if (mobileBtn) mobileBtn.onclick = switchToMobile;

	function init() {
		const urlView = new URLSearchParams(location.search).get('view');
		const savedView = localStorage.getItem('viewMode');

		if (urlView === 'desktop' || savedView === 'desktop') {
			switchToDesktop();
		} else if (urlView === 'mobile' || savedView === 'mobile') {
			switchToMobile();
		}
	}

	init();
	updateButtons();
	window.addEventListener('resize', updateButtons);
}