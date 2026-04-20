import { useState, useRef, useMemo, useEffect, useCallback } from 'react';
import Slider from 'react-slick';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { getPopup } from '@/components/Builder/actions/server';
import { backendUrl } from '@/components/Builder/config';
import ModalPopupzone from '@/components/Builder/ModalPopupzone';

const widgetData = [
  {
    src: '/static/builder/Widgets/popupzone_G05/image/popupzone_img.png',
    alt: '새로워진 홈페이지 방문을 환영합니다! 더 편리하고 즐거운 경험을 위해 리뉴얼되었습니다. 지금 바로 둘러보세요!',
    link: '',
    linkTarget: '',
  },
  {
    src: '/static/builder/Widgets/popupzone_G05/image/popupzone_img.png',
    alt: '새로워진 홈페이지 방문을 환영합니다! 더 편리하고 즐거운 경험을 위해 리뉴얼되었습니다. 지금 바로 둘러보세요!',
    link: '',
    linkTarget: '_blank',
  },
  {
    src: '/static/builder/Widgets/popupzone_G05/image/popupzone_img.png',
    alt: '새로워진 홈페이지 방문을 환영합니다! 더 편리하고 즐거운 경험을 위해 리뉴얼되었습니다. 지금 바로 둘러보세요!',
    link: '',
    linkTarget: '',
  },
];

export default function Widget(props) {
  const [popupData, setPopupData] = useState([]);
  const [isFocusPaused, setIsFocusPaused] = useState(false);
  const [currentSlide, setCurrentSlide] = useState(0);
  const [totalSlides, setTotalSlides] = useState(0);
  const [modalOpen, setModalOpen] = useState(false);
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const moreBtnRef = useRef(null);
  const resumeTimerRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title, description } = props;

  const fetchPopupData = useCallback(async () => {
    if (props.sysId) {
      const res = await getPopup(props.sysId);
      if (res) {
        setPopupData(
          res.popupList?.map((item) => ({
            popupSn: item.popupSn,
            src: item.fileStreCours,
            alt: item.popupCn,
            link: item.url,
            linkTarget: item.newWinAt === 'Y' ? '_blank' : '',
          }))
        );
      }
    } else {
      setPopupData(widgetData);
    }
  }, [props.sysId]);

  useEffect(() => {
    fetchPopupData();
  }, [fetchPopupData]);

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

  const getSlidesToShow = useCallback(() => {
    return 1;
  }, []);

  useEffect(() => {
    setTotalSlides(popupData.length);
  }, [popupData]);

  // react-slick이 슬라이드에 tabIndex="-1"을 강제하므로, 활성 슬라이드(slick-active)의 a에만 tabIndex="0" 적용
  useEffect(() => {
    if (!widgetRef.current || popupData.length === 0) return;
    const applyTabIndex = () => {
      const slides = widgetRef.current.querySelectorAll('.slick-slide');
      slides.forEach((slide) => {
        const anchor = slide.querySelector('a.slick-slide-wrap');
        if (anchor) {
          anchor.setAttribute('tabIndex', slide.classList.contains('slick-active') ? '0' : '-1');
        }
      });
    };
    applyTabIndex();
    const t = setTimeout(applyTabIndex, 520);
    return () => clearTimeout(t);
  }, [currentSlide, popupData.length]);

  const settings = useMemo(() => {
    const slidesToShow = getSlidesToShow();
    const validData = popupData.filter((item) => item.src);
    const total = validData.length;

    return {
      dots: false,
      infinite: total >= slidesToShow,
      speed: 500,
      slidesToShow: Math.min(slidesToShow, total),
      arrows: false,
      autoplay: true,
      autoplaySpeed: 4000,
      pauseOnHover: false,
      ref: sliderRef,
      beforeChange: (oldIndex, newIndex) => setCurrentSlide(newIndex),
    };
  }, [popupData, getSlidesToShow]);

  useEffect(() => {
    if (!sliderRef.current) return;
    const total = popupData.filter((item) => item.src).length;
    if (!isFocusPaused && total > 1) sliderRef.current.slickPlay();
    else sliderRef.current.slickPause();
  }, [isFocusPaused, popupData]);

  useEffect(() => {
    if (!isFocusPaused) return;
    const handlePointerDownOutside = (e) => {
      if (!widgetRef.current) return;
      const target = e.target;
      if (target instanceof Element && !widgetRef.current.contains(target)) setIsFocusPaused(false);
    };
    document.addEventListener('mousedown', handlePointerDownOutside, true);
    return () => document.removeEventListener('mousedown', handlePointerDownOutside, true);
  }, [isFocusPaused]);

  const handlePrev = () => {
    sliderRef.current.slickPrev();
  };

  const handleNext = () => {
    sliderRef.current.slickNext();
  };

  const handleMoreClick = () => {
    setModalOpen(true);
  };

  const handleModalClose = () => {
    setModalOpen(false);
    setTimeout(() => moreBtnRef.current?.focus(), 100);
  };

  const handleSlideAnchorFocus = useCallback(() => {
    if (resumeTimerRef.current) {
      clearTimeout(resumeTimerRef.current);
      resumeTimerRef.current = null;
    }
    setIsFocusPaused(true);
  }, []);

  const handleSlideAnchorBlur = useCallback(() => {
    resumeTimerRef.current = setTimeout(() => {
      if (modalOpen) return;
      const active = document.activeElement;
      const isStillOnSlideAnchor = active instanceof Element && active.closest('a.slick-slide-wrap');
      if (!isStillOnSlideAnchor) setIsFocusPaused(false);
    }, 50);
  }, [modalOpen]);

  const handleWidgetFocusCapture = useCallback(
    (e) => {
      if (modalOpen) return;
      const target = e.target;
      if (!(target instanceof Element)) return;
      const isSlideAnchor = !!target.closest('a.slick-slide-wrap');
      if (isSlideAnchor) setIsFocusPaused(true);
      else setIsFocusPaused(false);
    },
    [modalOpen]
  );

  useEffect(() => () => {
    if (resumeTimerRef.current) clearTimeout(resumeTimerRef.current);
  }, []);

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass));

  return (
    <div
      className={`popupzone_G05 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`}
      ref={widgetRef}
      onFocusCapture={handleWidgetFocusCapture}
    >
      <div className="title-group">
        <div className="title">
          {description ? <p>{description}</p> : null}
          {title ? <h2>{title}</h2> : null}
        </div>
        {popupData.length > 0 && (
          <div className="control">
            <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
              <i className="ri-arrow-left-line" aria-hidden="true"></i>
            </button>
            <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
              <i className="ri-arrow-right-line" aria-hidden="true"></i>
            </button>
            <button type="button" className="btn-more" ref={moreBtnRef} onClick={handleMoreClick} aria-label="더보기">
              <i className="xi-plus" aria-hidden="true"></i>
            </button>
          </div>
        )}
      </div>

      {popupData.length > 0 ? (
        <div className="content-wrap">
          <Slider {...settings}>
            {popupData.map((slide, index) => {
              const href = slide.link || '#';
              const target = slide.linkTarget || '_self';
              const rel = target === '_blank' ? 'noopener noreferrer' : undefined;
              return (
                <div key={index}>
                  <a
                    href={href}
                    target={target}
                    rel={rel}
                    title={slide.linkTarget ? '새 창 열기' : ''}
                    data-popupSn={slide.popupSn}
                    className="slick-slide-wrap"
                    onFocus={handleSlideAnchorFocus}
                    onBlur={handleSlideAnchorBlur}
                  >
                    <img src={slide.src} alt={slide.alt || '슬라이드 이미지'} loading="lazy" decoding="async" />
                  </a>
                </div>
              );
            })}
          </Slider>
        </div>
      ) : (
        <div className="no-data">등록된 슬라이드가 없습니다.</div>
      )}

      <ModalPopupzone open={modalOpen} onClose={handleModalClose} popupData={popupData} />
    </div>
  );
}
