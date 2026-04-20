import React, { useRef, useState, useEffect, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode, Grid } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperTabWrapRef = useRef(null);
  const swiperTabRef = useRef(null);
  const swiperContentRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [activeTab, setActiveTab] = useState('group01');

  const { title, description } = props;

  const colors = useMemo(
    () => ({
      colorLeftBackground: convertColor(props.colorLeftBackground, { format: 'rgba' }),
      colorLeftText: convertColor(props.colorLeftText, { format: 'rgba' }),
      colorRightBackground: convertColor(props.colorRightBackground, { format: 'rgba' }),
      colorRightArrow: convertColor(props.colorRightArrow, { format: 'rgba' }),
      colorRightActive: convertColor(props.colorRightActive, { format: 'rgba' }),
    }),
    [props.colorLeftBackground, props.colorLeftText, props.colorRightBackground, props.colorRightArrow, props.colorRightActive]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorLeftBackground) {
        element.style.setProperty('--colorLeftBackground', colors.colorLeftBackground);
      }
      if (colors.colorLeftText) {
        element.style.setProperty('--colorLeftText', colors.colorLeftText);
      }
      if (colors.colorRightBackground) {
        element.style.setProperty('--colorRightBackground', colors.colorRightBackground);
      }
      if (colors.colorRightArrow) {
        element.style.setProperty('--colorRightArrow', colors.colorRightArrow);
      }
      if (colors.colorRightActive) {
        element.style.setProperty('--colorRightActive', colors.colorRightActive);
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
  ];

  const tabData = useMemo(() => {
    let selectedTabs = [];
    const userLinkData = widgetsIcons.find((item) => item.widget === 'userLink_G01')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        content: (tab.content || []).map((item) => ({
          src: item.src,
          alt: item.alt,
          link:
            item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
          linkTarget: item.linkTarget || '',
        })),
      }));
    } else {
      selectedTabs = userLinkData.map((tab, index) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || index + 1,
        content: (tab.content || []).map((item) => ({
          src: item.src,
          alt: item.alt,
          link:
            item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
          linkTarget: item.linkTarget || '',
        })),
      }));
    }

    return selectedTabs.length > 0
      ? selectedTabs
          .sort((a, b) => a.number - b.number)
          .map((tab) => ({
            id: tab.id,
            label: tab.label,
            content: tab.content.filter((item) => item.src && item.alt) || [],
          }))
      : [
          {
            id: 'no-tab',
            label: '탭을 선택해주세요.',
            content: [],
          },
        ];
  }, [props.target]);

  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some((tab) => tab.id === activeTab);
      if (!isActiveTabValid) {
        setActiveTab(tabData[0].id);
      }
    }
  }, [tabData, activeTab]);

  const isNoTab = tabData[0].id === 'no-tab';

  const isType2 = (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) || sectionWidth <= 1280;

  const slidesPerView = useMemo(() => {
    if (sectionWidth >= 1480) {
      if (columnWidthClass === 'w-25') return 1;
      if (columnWidthClass === 'w-33' || columnWidthClass === 'w-66') return 2;
      if (columnWidthClass === 'w-50' || columnWidthClass === 'w-75') return 3;
      return 5;
    }
    if (sectionWidth < 1480 && sectionWidth > 1280) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66') return 1;
      if (columnWidthClass === 'w-50') return 3;
      if (columnWidthClass === 'w-75') return 2;
      return 4;
    }
    if (sectionWidth <= 1280 && sectionWidth > 1024) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75')
        return 2;
      return 5;
    }
    if (sectionWidth <= 1024 && sectionWidth > 768) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75')
        return 1;
      return 4;
    }
    if (sectionWidth <= 768 && sectionWidth > 680) {
      return 4;
    }
    if (sectionWidth <= 680 && sectionWidth > 580) {
      return 3;
    }
    if (sectionWidth <= 580 && sectionWidth > 380) {
      return 2;
    }
    if (sectionWidth <= 380) {
      return 1;
    }
  }, [sectionWidth, columnWidthClass]);

  const gridRows = useMemo(() => {
    if (sectionWidth <= 768) {
      return 2;
    }
    return 1;
  }, [sectionWidth, columnWidthClass]);

  useEffect(() => {
    if (swiperContentRef.current && slidesPerView) {
      swiperContentRef.current.params.slidesPerView = slidesPerView;
      swiperContentRef.current.update();
    }
  }, [slidesPerView]);

  useSwiperScroll(swiperTabWrapRef, swiperTabRef, sectionWidth, columnWidthClass, isType2, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];
    const isLoopEnabled = activeTabData.content.length > slidesPerView;

    return (
      <>
        {activeTabData.content.length > 0 ? (
          <>
            {isLoopEnabled && (
              <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                <i className="ri-arrow-left-s-line" aria-hidden="true"></i>
              </button>
            )}
            <Swiper
              slidesPerView={slidesPerView}
              grid={{ rows: gridRows }}
              modules={[Grid]}
              onSwiper={(swiper) => (swiperContentRef.current = swiper)}
            >
              {activeTabData.content.map((item, index) => (
                <SwiperSlide key={index}>
                  <a
                    href={item.link}
                    className="link-wrap"
                    {...(item.linkTarget === '_blank' && { target: '_blank', rel: 'noopener noreferrer', title: '새 창 열림' })}
                  >
                    <p className="img">
                      <img src={item.src} alt={item.alt} />
                    </p>
                    <p className="txt">
                      <span>{item.alt}</span>
                    </p>
                  </a>
                </SwiperSlide>
              ))}
            </Swiper>
            {isLoopEnabled && (
              <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
              </button>
            )}
          </>
        ) : (
          <div className="no-data">데이터가 없습니다.</div>
        )}
      </>
    );
  };

  const handlePrev = () => {
    if (swiperContentRef.current) {
      swiperContentRef.current.slidePrev();
    }
  };

  const handleNext = () => {
    if (swiperContentRef.current) {
      swiperContentRef.current.slideNext();
    }
  };

  return (
    <div className={`userLink_G01 ${columnWidthClass || ''} ${isType2 ? 'isType2' : 'isType1'}`} ref={widgetRef}>
      <div className="title-wrap">
        <p className="title">{title}</p>
        <p className="description">{description}</p>
      </div>
      <div className="tab-btn-wrap">
        {isType2 ? (
          <div className="swiper-tab-wrap" ref={swiperTabWrapRef}>
            <Swiper slidesPerView={'auto'} freeMode={true} modules={[FreeMode]} onSwiper={(swiper) => (swiperTabRef.current = swiper)}>
              {tabData.map((tab) => (
                <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                  <button
                    type="button"
                    onClick={() => {
                      handleTabClick(tab.id, null, setActiveTab, swiperTabRef);
                      if (swiperContentRef.current) {
                        swiperContentRef.current.slideTo(0, 0);
                      }
                    }}
                  >
                    <span>
                      <i className="ri-check-double-line" aria-hidden="true"></i>
                      {tab.label}
                    </span>
                  </button>
                </SwiperSlide>
              ))}
            </Swiper>
          </div>
        ) : (
          <ul>
            {tabData.map((tab) => (
              <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                <button
                  type="button"
                  onClick={() => {
                    handleTabClick(tab.id, null, setActiveTab, swiperTabRef);
                    if (swiperContentRef.current) {
                      swiperContentRef.current.slideTo(0, 0);
                    }
                  }}
                >
                  <i className="ri-check-double-line" aria-hidden="true"></i>
                  <span>{tab.label}</span>
                </button>
              </li>
            ))}
          </ul>
        )}
      </div>
      <div className="tab-con-wrap">
        <div className="tab-con">{renderTabContent()}</div>
      </div>
    </div>
  );
}
