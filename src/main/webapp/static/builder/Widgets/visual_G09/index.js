/*

- 통 이미지 O, 이미지와 텍스트 분리 X

- 태블릿 화면(1240~)부터 높이 고정 해제

- 비주얼 뒤 빈 여백은 테마색에 따라 변경

- 컨트롤 위치는 텍스트와 상관 X

*/

import { useEffect, useRef, useMemo, useState } from 'react';
import Slider from 'react-slick';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const [isPlaying, setIsPlaying] = useState(true);
  const [currentSlide, setCurrentSlide] = useState(0);
  const widgetRef = useRef(null);
  const sliderRef = useRef(null);
  const barRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const widgetData = (props.items && props.items.length > 0) ? props.items : [
    { src: '/static/builder/Widgets/visual_G09/image/visual.png', alt: '비주얼 이미지 01' },
  ];

  const colors = useMemo(
    () => ({
      colorSlideBackground: convertColor(props.colorSlideBackground, { format: 'rgba' }),
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorBar: convertColor(props.colorBar, { format: 'rgba' }),
    }),
    [props.colorSlideBackground, props.colorBackground, props.colorBar]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorBar) {
        element.style.setProperty('--colorBar', colors.colorBar);
      }
      if (colors.colorSlideBackground) {
        element.style.setProperty('--colorSlideBackground', colors.colorSlideBackground);
      }
    }
  }, [colors]);

  const settings = {
    dots: false,
    infinite: true,
    speed: 500,
    arrows: false,
    autoplay: isPlaying,
    autoplaySpeed: 4000,
    pauseOnHover: false,
    ref: sliderRef,
    beforeChange: (oldIndex, newIndex) => setCurrentSlide(newIndex),
  };

  useEffect(() => {
    const bar = barRef.current;
    if (!bar) return;

    if (isPlaying) {
      bar.style.animation = 'none';
      void bar.offsetWidth;
      bar.style.animation = `progress ${settings.autoplaySpeed}ms linear forwards`;
    } else {
      bar.style.animationPlayState = 'paused';
    }

    return () => {
      if (bar) {
        bar.style.animation = 'none';
      }
    };
  }, [isPlaying, currentSlide]);

  const handlePausePlay = () => {
    if (isPlaying) {
      sliderRef.current.slickPause();
    } else {
      sliderRef.current.slickPlay();
    }
    setIsPlaying(!isPlaying);
  };

  const handlePrev = () => {
    sliderRef.current.slickPrev();
  };

  const handleNext = () => {
    sliderRef.current.slickNext();
  };

  const totalSlides = widgetData.length;

  return (
    <div className={`visual_G09 ${columnWidthClass || ''}`} ref={widgetRef}>
      <h2 className="hid">비주얼</h2>
      {widgetData.length > 0 ? (
        <>
          <div className="slider-wrap">
            <Slider {...settings}>
              {widgetData.map((slide, index) => (
                <div key={index}>
                  <img src={slide.src} alt={slide.alt} />
                </div>
              ))}
            </Slider>
          </div>
          {totalSlides >= 2 && (
            <div className="control-group">
              <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                <i className="xi-angle-left-min" aria-hidden="true"></i>
              </button>
              <div className="page-wrap">
                <p className="current">{(currentSlide + 1).toString().padStart(2, '0')}</p>
                <p className="bar" aria-hidden="true">
                  <span ref={barRef}></span>
                </p>
                <p className="total">{totalSlides.toString().padStart(2, '0')}</p>
              </div>
              <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                <i className="xi-angle-right-min" aria-hidden="true"></i>
              </button>
              {isPlaying ? (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="일시정지">
                  <i className="ri-pause-mini-line" aria-hidden="true"></i>
                </button>
              ) : (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="재생">
                  <i className="xi-play" aria-hidden="true"></i>
                </button>
              )}
            </div>
          )}
        </>
      ) : (
        <div className="no-data">등록된 슬라이드가 없습니다.</div>
      )}
    </div>
  );
}
