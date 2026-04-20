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

  const widgetData = (props.items && props.items.length > 0) ? props.items : [
    { src: '/static/builder/Widgets/visual_G07/image/visual.png', alt: '비주얼 이미지 01' },
  ];

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorActive: convertColor(props.colorActive, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorActive]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorActive) {
        element.style.setProperty('--colorActive', colors.colorActive);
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

  const handleDotClick = (index) => {
    sliderRef.current.slickGoTo(index);
    setCurrentSlide(index);
  };

  const handlePausePlay = () => {
    if (isPlaying) {
      sliderRef.current.slickPause();
    } else {
      sliderRef.current.slickPlay();
    }
    setIsPlaying(!isPlaying);
  };

  return (
    <div className={`visual_G07 ${columnWidthClass || ''}`} ref={widgetRef}>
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
          {widgetData.length >= 2 && (
            <div className="control-group">
              <ul className="dot-group">
                {widgetData.map((_, index) => (
                  <li key={index} className={index === currentSlide ? 'active' : ''}>
                    <button type="button" onClick={() => handleDotClick(index)} aria-label={`슬라이드 ${index + 1}`}></button>
                  </li>
                ))}
              </ul>
              {isPlaying ? (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="일시정지">
                  <i className="xi-pause" aria-hidden="true"></i>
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
