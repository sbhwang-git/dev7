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
      return `/static/builder/Widgets/visual_T15_D1/image/visual_${themeNumber}.png`;
    }
    return '/static/builder/Widgets/visual_T15_D1/image/visual_07.png';
  };

  const widgetData =
    props.items && props.items.length > 0 ? props.items : [{ src: getDefaultImage(), alt: '비주얼 이미지 01' }];

  const colors = useMemo(() => ({
    colorBar: convertColor(props.colorBar, { format: 'rgba' }),
  }), [props.colorBar]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBar) {
        element.style.setProperty('--colorBar', colors.colorBar);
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

  const handleDotClick = (index) => {
    sliderRef.current.slickGoTo(index);
    setCurrentSlide(index);
  };

  return (
    <div className={`visual_T15_D1 ${columnWidthClass || ''}`} ref={widgetRef}>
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
          {widgetData.length >= 2 && (
            <div className="control-group">
              <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                <i className="xi-angle-left-min" aria-hidden="true"></i>
              </button>

              <ul className="dot">
                {widgetData.map((_, index) => (
                  <li key={index} className={index === currentSlide ? 'active' : ''}>
                    <button
                      type="button"
                      onClick={() => handleDotClick(index)}
                      aria-label={`슬라이드 ${index + 1}`}
                    ></button>
                  </li>
                ))}
              </ul>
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
            </div>
          )}
        </>
      ) : (
        <div className="no-data">등록된 슬라이드가 없습니다.</div>
      )}
    </div>
  );
}
