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
    { src: '/static/builder/Widgets/visual_G05/image/visual.png', alt: '비주얼 이미지 01' },
  ];

  const colors = useMemo(() => ({
    colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
    colorControl: convertColor(props.colorControl, { format: 'rgba' }),
    colorControlCurrent: convertColor(props.colorControlCurrent, { format: 'rgba' }),
  }), [props.colorBackground, props.colorControl, props.colorControlCurrent]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorControl) {
        element.style.setProperty('--colorControl', colors.colorControl);
      }
      if (colors.colorControlCurrent) {
        element.style.setProperty('--colorControlCurrent', colors.colorControlCurrent);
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
    <div className={`visual_G05 ${columnWidthClass || ''}`} ref={widgetRef}>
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
                <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
              </button>
              <div className="page-wrap">
                <div className="page">
                  <p className="current">{currentSlide + 1 < 10 ? `0${currentSlide + 1}` : currentSlide + 1}</p>
                  <p className="total">{totalSlides < 10 ? `0${totalSlides}` : totalSlides}</p>
                </div>
              </div>
              {isPlaying ? (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="일시정지">
                  <i className="ri-pause-mini-line" aria-hidden="true"></i>
                </button>
              ) : (
                <button type="button" className="btn-pause-play" onClick={handlePausePlay} aria-label="재생">
                  <i className="ri-play-mini-line" aria-hidden="true"></i>
                </button>
              )}
              <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
              </button>
            </div>
          )}
        </>
      ) : (
        <div className="no-data">등록된 슬라이드가 없습니다.</div>
      )}
    </div>
  );
}
