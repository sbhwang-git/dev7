import React, { useRef, useState, useEffect, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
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
  const [progressbarProgress, setProgressbarProgress] = useState(0);

  const { title, titleEmphasize } = props;

  const colors = useMemo(() => ({
    colorEmphasize: convertColor(props.colorEmphasize, { format: 'rgb' }),
  }), [props.colorEmphasize]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorEmphasize) {
        element.style.setProperty('--colorEmphasize', colors.colorEmphasize);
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
  ];

  const tabData = useMemo(() => {
    let selectedTabs = [];
    const userLinkData = widgetsIcons.find((item) => item.widget === 'userLink_G03_02')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        content: (tab.content || []).map((item) => ({
          src: item.src,
          alt: item.alt,
          link: item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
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
          link: item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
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

  const isType2 =
    (sectionWidth >= 1480 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50', 'w-66'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 1024 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024);

  const slidesPerView = useMemo(() => {
    if (sectionWidth >= 1480) {
      if (columnWidthClass === 'w-25') return 3;
      if (columnWidthClass === 'w-33') return 4;
      if (columnWidthClass === 'w-50') return 6;
      if (columnWidthClass === 'w-66') return 5;
      if (columnWidthClass === 'w-75') return 6;
      return 8;
    }
    if (sectionWidth < 1480 && sectionWidth > 1280) {
      if (columnWidthClass === 'w-25') return 2;
      if (columnWidthClass === 'w-33') return 3;
      if (columnWidthClass === 'w-50') return 5;
      if (columnWidthClass === 'w-66') return 6;
      if (columnWidthClass === 'w-75') return 6;
      return 8;
    }
    if (sectionWidth <= 1280 && sectionWidth > 1024) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75') return 4;
      return 6;
    }
    if (sectionWidth <= 1024 && sectionWidth > 768) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75') return 3;
      return 6;
    }
    if (sectionWidth <= 768 && sectionWidth > 680) {
      return 6;
    }
    if (sectionWidth <= 680 && sectionWidth > 580) {
      return 5;
    }
    if (sectionWidth <= 580 && sectionWidth > 480) {
      return 4;
    }
    if (sectionWidth <= 480 && sectionWidth > 380) {
      return 3;
    }
    if (sectionWidth <= 380) {
      return 2;
    }
    return 8;
  }, [sectionWidth, columnWidthClass]);

  useSwiperScroll(swiperTabWrapRef, swiperTabRef, sectionWidth, columnWidthClass, isType2, tabData, isNoTab);

  useEffect(() => {
    if (swiperContentRef.current && swiperContentRef.current.slides) {
      const swiper = swiperContentRef.current;
      const progress = ((swiper.activeIndex + 1) / (swiper.slides.length - slidesPerView + 1)) * 100;
      setProgressbarProgress(progress);
    }
  }, [slidesPerView]);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData.content.length > 0 ? (
          <>
            <div className="tab-con">
              <Swiper
                slidesPerView={slidesPerView}
                onSwiper={(swiper) => (swiperContentRef.current = swiper)}
                onSlideChange={(swiper) => {
                  const progress = ((swiper.activeIndex + 1) / (swiper.slides.length - slidesPerView + 1)) * 100;
                  setProgressbarProgress(progress);
                }}
              >
                {activeTabData.content.map((item, index) => (
                  <SwiperSlide key={index}>
                    <a
                      href={item.link}
                      className="link-wrap"
                      {...(item.linkTarget === '_blank' && { target: '_blank', rel: 'noopener noreferrer', title: '새 창 열림' })}
                    >
                      <p className="img"><img src={item.src} alt={item.alt} /></p>
                      <p className="txt"><span>{item.alt}</span></p>
                    </a>
                  </SwiperSlide>
                ))}
              </Swiper>
            </div>
            <div className="progressbar">
              <div
                className="progressbar-fill"
                style={{ width: `${progressbarProgress}%` }}
              ></div>
            </div>
          </>
        ) : (
          <div className="no-data">데이터가 없습니다.</div>
        )
        }
      </>
    );
  };

  return (
    <div className={`userLink_G03_02 ${columnWidthClass || ''} ${isType2 ? 'type2' : 'type1'}`} ref={widgetRef}>
      <div className="tab-btn-wrap">
        <h2><span>{titleEmphasize}</span> {title}</h2>
        {isType2 ? (
          <div className="swiper-tab-wrap" ref={swiperTabWrapRef}>
            <Swiper
              slidesPerView={'auto'}
              freeMode={true}
              modules={[FreeMode]}
              onSwiper={(swiper) => (swiperTabRef.current = swiper)}
            >
              {tabData.map((tab) => (
                <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                  <button type="button" onClick={() => {
                    handleTabClick(tab.id, null, setActiveTab, swiperTabRef);
                    if (swiperContentRef.current && swiperContentRef.current.slides) {
                      swiperContentRef.current.slideTo(0, 0);
                      const progress = (1 / (swiperContentRef.current.slides.length - slidesPerView + 1)) * 100;
                      setProgressbarProgress(progress);
                    }
                  }}>
                    <span>{tab.label}</span>
                  </button>
                </SwiperSlide>
              ))}
            </Swiper>
          </div>
        ) : (
          <ul>
            {tabData.map((tab) => (
              <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                <button type="button" onClick={() => {
                  handleTabClick(tab.id, null, setActiveTab, swiperTabRef);
                  if (swiperContentRef.current && swiperContentRef.current.slides) {
                    swiperContentRef.current.slideTo(0, 0);
                    const progress = (1 / (swiperContentRef.current.slides.length - slidesPerView + 1)) * 100;
                    setProgressbarProgress(progress);
                  }
                }}>
                  <span>{tab.label}</span>
                </button>
              </li>
            ))}
          </ul>
        )}
      </div>
      <div className="tab-con-wrap">
        {renderTabContent()}
      </div>
    </div>
  );
}