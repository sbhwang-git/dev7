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
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const getDefaultImage = () => {
    if (props.theme) {
      const themeNumber = props.theme.replace('theme-', '').padStart(2, '0');
      return `/static/builder/Widgets/visual_T10_B1/image/visual_${themeNumber}.png`;
    }
    return '/static/builder/Widgets/visual_T10_B1/image/visual_03.png';
  };

  const widgetData =
    props.items && props.items.length > 0 ? props.items : [{ src: getDefaultImage(), alt: '비주얼 이미지 01' }];

  const colors = useMemo(() => ({
    colorSliderBackground: convertColor(props.colorSliderBackground, { format: 'rgba' }),
    colorControlPoint: convertColor(props.colorControlPoint, { format: 'rgba' }),
    colorControlText: convertColor(props.colorControlText, { format: 'rgba' }),
  }), [props.colorSliderBackground, props.colorControlPoint, props.colorControlText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorSliderBackground) {
        element.style.setProperty('--colorSliderBackground', colors.colorSliderBackground);
      }
      if (colors.colorControlPoint) {
        element.style.setProperty('--colorControlPoint', colors.colorControlPoint);
      }
      if (colors.colorControlText) {
        element.style.setProperty('--colorControlText', colors.colorControlText);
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
    <div className={`visual_T10_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <h2 className="hid">비주얼</h2>
      {widgetData.length > 0 ? (
        <>
          <Slider {...settings}>
            {widgetData.map((slide, index) => (
              <div key={index}>
                <img src={slide.src} alt={slide.alt} />
              </div>
            ))}
          </Slider>
          {totalSlides >= 2 && (
            <div className="control-group">
              <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
              </button>
              <p className="page">
                <strong>{currentSlide + 1 < 10 ? `0${currentSlide + 1}` : currentSlide + 1}</strong>
                <span>{totalSlides < 10 ? `0${totalSlides}` : totalSlides}</span>
              </p>
              <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
              </button>
              {isPlaying ? (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="일시정지">
                  <i className="ri-pause-mini-line" aria-hidden="true"></i>
                </button>
              ) : (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="재생">
                  <i className="ri-play-mini-fill" aria-hidden="true"></i>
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
