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

import { useRef, useEffect, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorActive: convertColor(props.colorActive, { format: 'rgb' }),
      colorText: convertColor(props.colorText, { format: 'rgb' }),
    }),
    [props.colorBackground, props.colorActive, props.colorText]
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
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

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
    {
      id: 'menu6',
      label: '메뉴6',
      link: '',
    },
    {
      id: 'menu7',
      label: '메뉴7',
      link: '',
    },
    {
      id: 'menu8',
      label: '메뉴8',
      link: '',
    },
  ];

  const widgetDataItem = useMemo(() => {
    let items = [];
    if (!props.target || !Array.isArray(props.target)) {
      let widgetType = 'link_T14_A1';

      switch (props.theme) {
        case 'theme-01':
        case 'theme-02':
        case 'theme-03':
        case 'theme-04':
          widgetType = 'link_T14_A1';
          break;
        case 'theme-05':
          widgetType = 'link_T14_C1';
          break;
        case 'theme-06':
          widgetType = 'link_T14_C2';
          break;
        case 'theme-07':
          widgetType = 'link_T14_D1';
          break;
        case 'theme-08':
          widgetType = 'link_T14_D2';
          break;
        default:
          widgetType = 'link_T14_A1';
          break;
      }

      items = widgetsIcons.find((item) => item.widget === widgetType)?.icons || [];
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
  }, [props.target, props.theme]);

  const validItems = widgetDataItem.filter((item) => item.src && item.alt);

  const isSwiperEnabled =
    (sectionWidth >= 1480 && ['w-25', 'w-33', 'w-50', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 1024 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-50', 'w-66', 'w-75', 'w-100'].includes(columnWidthClass));

  const slidesPerView = useMemo(() => {
    if (sectionWidth >= 1480) {
      if (columnWidthClass === 'w-25') return 1;
      if (columnWidthClass === 'w-33') return 2;
      if (columnWidthClass === 'w-50') return 3;
      if (columnWidthClass === 'w-66') return 5;
      if (columnWidthClass === 'w-75') return 6;
    } else if (sectionWidth < 1480 && sectionWidth > 1280) {
      if (columnWidthClass === 'w-25') return 1;
      if (columnWidthClass === 'w-33') return 2;
      if (columnWidthClass === 'w-50') return 3;
      if (columnWidthClass === 'w-66') return 4;
      if (columnWidthClass === 'w-75') return 5;
    } else if (sectionWidth <= 1280 && sectionWidth > 1024) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75')
        return 4;
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75')
        return 3;
      return 6;
    }
  }, [sectionWidth, columnWidthClass]);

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

  return (
    <div className={`link_T14_A1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <div className="title-group">
        <h2 className="hid">바로가기</h2>
        {validItems.length > 0 && isSwiperEnabled && (
          <div className="control-group">
            <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
              <i className="xi-angle-left-min" aria-hidden="true"></i>
            </button>
            <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
              <i className="xi-angle-right-min" aria-hidden="true"></i>
            </button>
          </div>
        )}
      </div>
      <div className="content-wrap">
        {validItems.length > 0 ? (
          isSwiperEnabled ? (
            <Swiper slidesPerView={slidesPerView} onSwiper={(swiper) => (swiperRef.current = swiper)}>
              {validItems.map((item, index) => (
                <SwiperSlide key={index}>
                  <a href={item.link} className="link-wrap" {...(item.linkTarget === '_blank' && { target: item.linkTarget, title: '새 창 열기' })}>
                    <p className="img">
                      <img src={item.src} alt="" />
                    </p>
                    <p className="txt">
                      <span>{item.alt}</span>
                    </p>
                  </a>
                </SwiperSlide>
              ))}
            </Swiper>
          ) : (
            <ul>
              {validItems.map((item, index) => (
                <li key={index}>
                  <a href={item.link} className="link-wrap" {...(item.linkTarget === '_blank' && { target: item.linkTarget, title: '새 창 열기' })}>
                    <p className="img">
                      <img src={item.src} alt="" />
                    </p>
                    <p className="txt">
                      <span>{item.alt}</span>
                    </p>
                  </a>
                </li>
              ))}
            </ul>
          )
        ) : (
          <div className="no-data">등록된 바로가기가 없습니다.</div>
        )}
      </div>
    </div>
  );
}
