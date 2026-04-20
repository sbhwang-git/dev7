import React, { useRef, useState, useEffect } from 'react';
import Slider from 'react-slick';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const contentGroupRef = useRef(null);
  const [currentSlide, setCurrentSlide] = useState(0);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;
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
    if (sectionWidth >= 1480) {
      switch (columnWidthClass) {
        case 'w-75':
          return 4;
        case 'w-66':
          return 3;
        case 'w-50':
          return 2;
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 5;
      }
    } else if (sectionWidth < 1480 && sectionWidth > 1280) {
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
          return 3;
        case 'w-50':
          return 2;
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 4;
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
    } else if (sectionWidth <= 768 && sectionWidth > 680) {
      return 4;
    } else if (sectionWidth <= 680 && sectionWidth > 580) {
      return 3;
    } else if (sectionWidth <= 580 && sectionWidth > 380) {
      return 2;
    } else if (sectionWidth <= 380 && sectionWidth > 280) {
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
    autoplay: false,
    autoplaySpeed: 4000,
    pauseOnHover: false,
    ref: sliderRef,
    afterChange: (index) => setCurrentSlide(index),
  };

  // react-slick이 슬라이드에 tabIndex="-1"을 강제하므로, 활성 슬라이드(slick-active)의 a.item-wrap에만 tabIndex="0" 적용 (렌더/전환 후 DOM 직접 수정)
  useEffect(() => {
    if (!contentGroupRef.current || content.length === 0) return;
    const applyTabIndex = () => {
      const slides = contentGroupRef.current.querySelectorAll('.slick-slide');
      slides.forEach((slide) => {
        const anchor = slide.querySelector('a.item-wrap');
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

  return (
    <div className={`gallery_G08 ${columnWidthClass || ''}`} ref={widgetRef}>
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
            <div className="control-group">
              {content.length > 0 && (
                <div className="control-wrap">
                  <button type="button" onClick={handlePrev} aria-label="이전 슬라이드">
                    <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
                  </button>
                  <button type="button" onClick={handleNext} aria-label="다음 슬라이드">
                    <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
                  </button>
                </div>
              )}
              <a href={link} className="btn-more" aria-label={`${title} 더보기`}>
                <i className="ri-add-circle-fill" aria-hidden="true"></i>
              </a>
            </div>
          </div>
          <div className="content-group" ref={contentGroupRef}>
            {content.length > 0 ? (
              <Slider {...settings}>
                {content.map((slide, index) =>
                  slide.noAuth ? (
                    <div key={index} className="item-wrap no-auth">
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
                    <a key={index} href={slide.link} className="item-wrap">
                      <img src={slide.src} alt={slide.title} />
                      <div className="text-wrap">
                        <p className="title">{slide.title}</p>
                        <p className="btn-more"><span>더보기</span><i className="ri-arrow-right-circle-fill"></i></p>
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
