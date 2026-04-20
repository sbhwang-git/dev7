import React, { useRef, useCallback } from 'react';
import Slider from 'react-slick';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title, description } = props;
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
          return 2;
        default:
          return 4;
      }
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 3;
      }
    } else if (sectionWidth <= 768 && sectionWidth > 580) {
      return 3;
    } else if (sectionWidth <= 580 && sectionWidth > 380) {
      return 2;
    }
    return 1;
  }, [sectionWidth, columnWidthClass]);

  const settings = {
    dots: false,
    infinite: true,
    speed: 500,
    slidesToShow: getSlidesToShow(),
    slidesToScroll: 1,
    arrows: false,
    pauseOnHover: false,
    ref: sliderRef,
  };

  const handlePrev = () => {
    sliderRef.current.slickPrev();
  };

  const handleNext = () => {
    sliderRef.current.slickNext();
  };

  const isType2 = (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) || sectionWidth <= 1280;

  return (
    <div className={`gallery_G06 ${columnWidthClass || ''} ${isType2 ? 'isType2' : ''}`} ref={widgetRef}>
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
                </>
              )}
              <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
                <i className="ri-more-fill" aria-hidden="true"></i>
              </a>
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
                        <span className="date">{slide.date.replace(/-/g, '.')}</span>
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
