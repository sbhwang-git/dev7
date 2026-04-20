import React, { useRef, useState, useCallback, useMemo, useEffect } from 'react';
import Slider from 'react-slick';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const [isPlaying, setIsPlaying] = useState(true);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;
  let boardData = useFetchGalleryData(props.target, 10);
  if (!props.target) {
    boardData = [
      {
        ...boardData.find((menu) => menu.id === 'menu1'),
        content: boardData.find((menu) => menu.id === 'menu1')?.content.slice(0, 10),
      },
    ];
  }
  const link = boardData[0]?.link || '';
  const isNoAuthAll = boardData[0]?.noAuthAll || false;
  const content = boardData[0]?.content || [];

  const getSlidesToShow = useCallback(() => {
    if (sectionWidth >= 1480) {
      switch (columnWidthClass) {
        case 'w-75':
          return 3;
        case 'w-66':
        case 'w-50':
        case 'w-33':
          return 2;
        case 'w-25':
          return 1;
        default:
          return 4;
      }
    } else if (sectionWidth < 1480 && sectionWidth > 1280) {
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
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 3;
      }
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 2;
      }
    } else if (sectionWidth <= 768 && sectionWidth > 580) {
      return 2;
    }
    return 1;
  }, [sectionWidth, columnWidthClass]);

  const settings = useMemo(() => {
    const slidesToShow = getSlidesToShow();
    const total = content.filter((item) => item.src).length;

    return {
      dots: false,
      infinite: total >= slidesToShow,
      speed: 500,
      slidesToShow: Math.min(slidesToShow, total),
      arrows: false,
      autoplay: isPlaying,
      autoplaySpeed: 4000,
      slidesToScroll: 1,
      pauseOnHover: false,
      ref: sliderRef,
    };
  }, [content, getSlidesToShow, isPlaying]);

  useEffect(() => {
    if (!sliderRef.current) return;

    const slidesToShow = getSlidesToShow();
    const total = content.filter((item) => item.src).length;

    if (isPlaying && total >= slidesToShow) {
      sliderRef.current.slickPlay();
    } else {
      sliderRef.current.slickPause();
    }
  }, [isPlaying, sectionWidth, content, getSlidesToShow]);

  const handlePrev = () => {
    sliderRef.current.slickPrev();
  };

  const handleNext = () => {
    sliderRef.current.slickNext();
  };

  const handlePlay = () => {
    setIsPlaying(true);
  };

  const handlePause = () => {
    setIsPlaying(false);
  };

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 768;

  return (
    <div className={`gallery_G14 ${columnWidthClass || ''} ${isType2 ? 'isType2' : ''}`} ref={widgetRef}>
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
            <h2>{renderTextWithBreaks(title)}</h2>
            <div className="control-group">
              {content.length > 0 && (
                <>
                  <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                    <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
                  </button>
                  {isPlaying ? (
                    <button type="button" className="btn-pause" onClick={handlePause} aria-label="일시정지">
                      <i className="ri-pause-mini-line" aria-hidden="true"></i>
                    </button>
                  ) : (
                    <button type="button" className="btn-play" onClick={handlePlay} aria-label="재생">
                      <i className="xi-play" aria-hidden="true"></i>
                    </button>
                  )}
                  <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                    <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
                  </button>
                  <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
                    <i className="ri-add-line" aria-hidden="true"></i>
                  </a>
                </>
              )}
            </div>
          </div>
          <div className="content-group">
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
                      <div className="txt">
                        <p className="tit">{slide.title}</p>
                        <span className="date">
                          <i className="ri-time-line" aria-hidden="true"></i>
                          {slide.date}
                        </span>
                      </div>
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
