import { useState, useRef, useMemo, useEffect, useCallback } from 'react';
import Slider from 'react-slick';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { getPopup } from '@/components/Builder/actions/server';
import { backendUrl } from '@/components/Builder/config';
import { convertColor } from '@/components/Builder/Utils/color';
import ModalPopupzone from '@/components/Builder/ModalPopupzone';

const widgetData = [
  {
    src: '/static/builder/Widgets/popupzone_G09/image/popupzone_img.png',
    alt: '새로워진 홈페이지 방문을 환영합니다! 더 편리하고 즐거운 경험을 위해 리뉴얼되었습니다. 지금 바로 둘러보세요!',
    link: '',
    linkTarget: '',
  },
  {
    src: '/static/builder/Widgets/popupzone_G09/image/popupzone_img.png',
    alt: '새로워진 홈페이지 방문을 환영합니다! 더 편리하고 즐거운 경험을 위해 리뉴얼되었습니다. 지금 바로 둘러보세요!',
    link: '',
    linkTarget: '_blank',
  },
  {
    src: '/static/builder/Widgets/popupzone_G09/image/popupzone_img.png',
    alt: '새로워진 홈페이지 방문을 환영합니다! 더 편리하고 즐거운 경험을 위해 리뉴얼되었습니다. 지금 바로 둘러보세요!',
    link: '',
    linkTarget: '',
  },
];

export default function Widget(props) {
  const [popupData, setPopupData] = useState([]);
  const [isPlaying, setIsPlaying] = useState(true);
  const [isFocusPaused, setIsFocusPaused] = useState(false);
  const [currentSlide, setCurrentSlide] = useState(0);
  const [totalSlides, setTotalSlides] = useState(0);
  const [modalOpen, setModalOpen] = useState(false);
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const moreBtnRef = useRef(null);
  const resumeTimerRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const title = props.title;

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorBorder: convertColor(props.colorBorder, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgb' }),
    }),
    [props.colorBackground, props.colorBorder, props.colorText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorBorder) {
        element.style.setProperty('--colorBorder', colors.colorBorder);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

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
      // setPopupData(widgetData); // 프론트엔드용 테스트 코드
    } else {
      setPopupData(widgetData);
    }
  }, [props.sysId]);

  useEffect(() => {
    fetchPopupData();
  }, [fetchPopupData]);

  const settings = useMemo(() => {
    const slidesToShow = 1;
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
  }, [popupData]);

  useEffect(() => {
    if (!sliderRef.current) return;

    const slidesToShow = 1;
    const total = popupData.filter((item) => item.src).length;

    if (isPlaying && !isFocusPaused && total >= slidesToShow) {
      sliderRef.current.slickPlay();
    } else {
      sliderRef.current.slickPause();
    }
  }, [isPlaying, isFocusPaused, sectionWidth, popupData]);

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

  useEffect(() => {
    setTotalSlides(popupData.length);
  }, [popupData]);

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
  }, [currentSlide, popupData.length, sectionWidth]);

  const handlePausePlay = () => setIsPlaying((prev) => !prev);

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

  const isSmall = sectionWidth < 1480 && sectionWidth > 1280 && ['w-25'].includes(columnWidthClass);

  return (
    <div
      className={`popupzone_G12 ${columnWidthClass || ''} ${isSmall ? 'isSmall' : ''}`}
      ref={widgetRef}
      onFocusCapture={handleWidgetFocusCapture}
    >
      <div className="title-group">
        <h2>{title}</h2>
        {popupData.length > 0 && (
          <div className="control-group">
            <p className="page">
              <strong>{currentSlide + 1}</strong>
              <span>{totalSlides}</span>
            </p>
            <div className="control">
              <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
              </button>
              {isPlaying ? (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="일시정지">
                  <i className="ri-pause-mini-fill" aria-hidden="true"></i>
                </button>
              ) : (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="재생">
                  <i className="xi-play" aria-hidden="true"></i>
                </button>
              )}
              <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
              </button>
              <button type="button" className="btn-more" ref={moreBtnRef} onClick={handleMoreClick} aria-label="더보기">
                <i className="xi-plus-min" aria-hidden="true"></i>
              </button>
            </div>
          </div>
        )}
      </div>
      <div className="content-group">
        {popupData.length > 0 ? (
          <Slider {...settings}>
            {popupData.map((slide, index) => (
              <div key={index}>
                <a
                  href={slide.link}
                  target={slide.linkTarget || '_self'}
                  title={slide.linkTarget ? '새 창 열기' : ''}
                  data-popupSn={slide.popupSn}
                  className="slick-slide-wrap"
                  onFocus={handleSlideAnchorFocus}
                  onBlur={handleSlideAnchorBlur}
                >
                  <img src={slide.src} alt={slide.alt} />
                </a>
              </div>
            ))}
          </Slider>
        ) : (
          <div className="no-data">등록된 슬라이드가 없습니다.</div>
        )}
      </div>

      <ModalPopupzone open={modalOpen} onClose={handleModalClose} popupData={popupData} />
    </div>
  );
}
