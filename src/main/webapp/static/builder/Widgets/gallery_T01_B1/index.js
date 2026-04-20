import React, { useState, useRef, useEffect } from 'react';
import Slider from 'react-slick';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const [isPlaying, setIsPlaying] = useState(true);
  const [currentSlide, setCurrentSlide] = useState(0);
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const contentGroupRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title, description } = props;
  let boardData = useFetchGalleryData(props.target, 10);
  if (!props.target) {
    boardData = [{
      ...boardData.find((menu) => menu.id === 'menu1'),
      content: boardData.find((menu) => menu.id === 'menu1')?.content.slice(0, 10), // 게시물 최대 갯수
    }];
  }
  const link = boardData[0]?.link || '';
  const isNoAuthAll = boardData[0]?.noAuthAll || false;
  const content = boardData[0]?.content || [];

  const getSlidesToShow = () => {
    if (sectionWidth > 1280) {
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
          return 2;
        case 'w-50':
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 3;
      }
    } else if (sectionWidth <= 1280 && sectionWidth > 1024) {
      return 2;
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      return 1;
    } else if (sectionWidth <= 768 && sectionWidth > 580) {
      return 2;
    } else {
      return 1;
    }
  };

  const settings = {
    dots: false,
    infinite: true,
    speed: 500,
    slidesToShow: getSlidesToShow(),
    slidesToScroll: 1,
    arrows: false,
    autoplay: isPlaying,
    autoplaySpeed: 4000,
    pauseOnHover: false,
    ref: sliderRef,
    afterChange: (index) => setCurrentSlide(index),
  };

  const handlePausePlay = () => {
    if (isPlaying) {
      sliderRef.current.slickPause();
    } else {
      sliderRef.current.slickPlay();
    }
    setIsPlaying(!isPlaying);
  };

  // react-slick이 슬라이드에 tabIndex="-1"을 강제하므로, 활성 슬라이드(slick-active)의 a.slick-slide-wrap에만 tabIndex="0" 적용 (렌더/전환 후 DOM 직접 수정)
  useEffect(() => {
    if (!contentGroupRef.current || content.length === 0) return;
    const applyTabIndex = () => {
      const slides = contentGroupRef.current.querySelectorAll('.slick-slide');
      slides.forEach((slide) => {
        const anchor = slide.querySelector('a.slick-slide-wrap');
        if (anchor) {
          anchor.setAttribute('tabIndex', slide.classList.contains('slick-active') ? '0' : '-1');
        }
      });
    };
    applyTabIndex();
    // 전환 완료 후 slick-active 반영될 수 있으므로 한 번 더 적용
    const t = setTimeout(applyTabIndex, 520);
    return () => clearTimeout(t);
  }, [currentSlide, content.length]);

  const handlePrev = () => {
    sliderRef.current.slickPrev();
  };

  const handleNext = () => {
    sliderRef.current.slickNext();
  };

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass));

  return (
    <div className={`gallery_T01_B1 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      {isNoAuthAll ? (
        <div className="no-auth">
          <p className="title">
            <i className="xi-user-o" aria-hidden="true"></i>
            <span>회원서비스</span>
          </p>
          <p className="content">
            게시글 <strong>열람 권한이 없습니다.</strong> 로그인 후 홈페이지를 이용해 주세요.
          </p>
        </div>
      ) : (
        <>
          <div className="title-group">
            <h2>{title}</h2>
            <p>{renderTextWithBreaks(description)}</p>
            <div className="control-group">
              {content.length > 0 && (
                <>
                  <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                    <i className="xi-angle-left-min" aria-hidden="true"></i>
                  </button>
                  <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                    <i className="xi-angle-right-min" aria-hidden="true"></i>
                  </button>
                  {isPlaying ? (
                    <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="일시정지">
                      <i className="xi-pause" aria-hidden="true"></i>
                    </button>
                  ) : (
                    <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="재생">
                      <i className="xi-play" aria-hidden="true"></i>
                    </button>
                  )}
                </>
              )}
              <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
                <i className="xi-plus-min" aria-hidden="true"></i>
              </a>
            </div>
          </div>
          <div className="content-group" ref={contentGroupRef}>
            {content.length > 0 ? (
              <Slider {...settings}>
                {content.map((slide, index) =>
                  slide.noAuth ? (
                    <div key={index} className="no-auth">
                      <p className="title">
                        <i className="xi-user-o" aria-hidden="true"></i>
                        <span>회원서비스</span>
                      </p>
                      <p className="content">
                        게시글 <strong>열람 권한이 없습니다.</strong>
                        <br /> 로그인 후 홈페이지를 이용해 주세요.
                      </p>
                    </div>
                  ) : (
                    <a key={index} href={slide.link} className="slick-slide-wrap">
                      <p className="img">
                        <img src={slide.src} alt={slide.title} />
                      </p>
                      <p className="txt">{slide.title}</p>
                    </a>
                  )
                )}
              </Slider>
            ) : (
              <div className="no-data">등록된 게시물이 없습니다.</div>
            )}
          </div>
        </>
      )}
    </div>
  );
}
