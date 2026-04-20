/*


- 폴더에 아이콘 넣을 때, 아이콘들의 사이즈들을 150px으로 통일


- 아이콘 추가 기능 고려해서 hover, focus 시 아이콘 변화 주지 X

  : 아이콘 감싸고 있는 박스에 변화를 주는 방식으로 hover, focus 효과 삽입

  : 디자인이 그러할 경우, 디자이너에게 수정 요청


- 25~100% 단 내에서 디자인이

  : 깨지지 않으면 : 디자인 그대로 유지 (텍스트 2줄도 필수 체크)

  : 깨지면
  
    1) 텍스트로 출력 (모바일 화면에서의 레이아웃01 바로가기 위젯 참고)
    
    2) 슬라이더로 출력 (레이아웃02 바로가기 위젯 참고)

    3) 모두 해당 안 되면 디자이너에게 디자인 요구


*/

import { useRef, useEffect, useMemo, useState } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperRef = useRef(null);
  const [isAtBeginning, setIsAtBeginning] = useState(true);
  const [isAtEnd, setIsAtEnd] = useState(false);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, description } = props;

  const colors = useMemo(() => ({
    titleBackground: convertColor(props.titleBackground, { format: 'rgba' }),
    titleText: convertColor(props.titleText, { format: 'rgba' }),
  }), [props.titleBackground, props.titleText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.titleBackground) {
        element.style.setProperty('--titleBackground', colors.titleBackground);
      }
      if (colors.titleText) {
        element.style.setProperty('--titleText', colors.titleText);
      }
    }
  }, [colors]);

  const updateEdgeStates = (swiper) => {
    setIsAtBeginning(swiper.isBeginning);
    setIsAtEnd(swiper.isEnd);
  };

  const widgetDataMenu = [
    {
      id: 'menu1',
      label: '메뉴1',
      link: '',
    },
    {
      id: 'menu2',
      label: '메뉴2',
      link: '',
    },
    {
      id: 'menu3',
      label: '메뉴3',
      link: '',
    },
    {
      id: 'menu4',
      label: '메뉴4',
      link: '',
    },
    {
      id: 'menu5',
      label: '메뉴5',
      link: '',
    },
  ];

  const widgetDataItem = useMemo(() => {
    let items = [];
    if (!props.target || !Array.isArray(props.target)) {
      items = widgetsIcons.find((item) => item.widget === 'link_G05')?.icons || [];
    } else {
      items = props.target.map((item) => {
        const link =
          item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
        return {
          src: item.src || '',
          alt: item.alt || '',
          link: link,
          linkTarget: item.linkTarget || '',
        };
      });
    }
    return items.filter((item) => item.src && item.alt);
  }, [props.target]);

  const validItems = widgetDataItem.filter((item) => item.src && item.alt);

  const slidesPerView = useMemo(() => {
    if (sectionWidth >= 1480) {
      if (columnWidthClass === 'w-25') return 3;
      if (columnWidthClass === 'w-33') return 4;
      if (columnWidthClass === 'w-50') return 5;
      if (columnWidthClass === 'w-66') return 2;
      if (columnWidthClass === 'w-75') return 3;
      return 5;
    } else if (sectionWidth < 1480 && sectionWidth > 1280) {
      if (columnWidthClass === 'w-25') return 2;
      if (columnWidthClass === 'w-33') return 3;
      if (columnWidthClass === 'w-50') return 4;
      if (columnWidthClass === 'w-66') return 1;
      if (columnWidthClass === 'w-75') return 2;
      return 4;
    } else if (sectionWidth <= 1280 && sectionWidth > 1024) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75') return 4;
      return 5;
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75') return 3;
      return 3;
    } else if (sectionWidth <= 768 && sectionWidth > 680) {
      return 5;
    } else if (sectionWidth <= 680 && sectionWidth > 580) {
      return 4;
    } else if (sectionWidth <= 580 && sectionWidth > 480) {
      return 3;
    } else if (sectionWidth <= 480 && sectionWidth > 380) {
      return 3;
    }
    return 2;
  }, [sectionWidth, columnWidthClass]);

  useEffect(() => {
    const swiper = swiperRef.current;
    if (!swiper) return;

    swiper.update();

    const totalSlides = swiper.slides?.length ?? 0;
    const perView = swiper.params?.slidesPerView ?? slidesPerView;
    const numericPerView = typeof perView === 'number' ? perView : 1;
    const maxIndex = Math.max(0, totalSlides - numericPerView);
    if (swiper.activeIndex > maxIndex) {
      swiper.slideTo(maxIndex, 0);
    }

    updateEdgeStates(swiper);
  }, [validItems.length, slidesPerView]);

  const handlePrev = () => {
    if (swiperRef.current) {
      swiperRef.current.slidePrev();
    }
  };

  const handleNext = () => {
    if (swiperRef.current) {
      swiperRef.current.slideNext();
    }
  };

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth < 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 768);

  return (
    <div className={`link_G05 ${columnWidthClass || ''} ${isType2 && 'type2'}`} ref={widgetRef}>
      <div className="title-group">
        <div className="title">
          <p>{description}</p>
          <h2>{title}</h2>
        </div>
        {validItems.length > slidesPerView && (
          <div className="control-group">
            <button
              type="button"
              className={`btn-prev ${isAtBeginning ? 'disabled' : ''}`}
              onClick={handlePrev}
              aria-label="이전 슬라이드"
              disabled={isAtBeginning}
            >
              <i className="ri-arrow-left-line" aria-hidden="true"></i>
            </button>
            <button
              type="button"
              className={`btn-next ${isAtEnd ? 'disabled' : ''}`}
              onClick={handleNext}
              aria-label="다음 슬라이드"
              disabled={isAtEnd}
            >
              <i className="ri-arrow-right-line" aria-hidden="true"></i>
            </button>
          </div>
        )}
      </div>
      <div className="content-wrap">
        {validItems.length > 0 ? (
          <Swiper
            slidesPerView={slidesPerView}
            onSwiper={(swiper) => {
              swiperRef.current = swiper;
              updateEdgeStates(swiper);
            }}
            onSlideChange={updateEdgeStates}
          >
            {validItems.map((item, index) => (
              <SwiperSlide key={index}>
                <a href={item.link} className="link-wrap" {...(item.linkTarget === '_blank' && { target: item.linkTarget, title: '새 창 열기' })}>
                  <p className="img"><img src={item.src} alt="" /></p>
                  <p className="txt">{item.alt}</p>
                </a>
              </SwiperSlide>
            ))}
          </Swiper>
        ) : (
          <div className="no-data">등록된 바로가기가 없습니다.</div>
        )}
      </div>
    </div>
  );
}
