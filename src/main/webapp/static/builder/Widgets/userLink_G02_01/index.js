import React, { useRef, useState, useEffect, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll } from '@/components/Builder/Utils/boardUtils';
import { widgetsNoIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [activeTab, setActiveTab] = useState('group01');

  const colors = useMemo(() => ({
    colorTabBackground: convertColor(props.colorTabBackground, { format: 'rgba' }),
    colorTabText: convertColor(props.colorTabText, { format: 'rgba' }),
    colorActiveTabBackground: convertColor(props.colorActiveTabBackground, { format: 'rgba' }),
    colorActiveTabText: convertColor(props.colorActiveTabText, { format: 'rgba' }),
    colorIconBackground: convertColor(props.colorIconBackground, { format: 'rgba' }),
  }), [props.colorTabBackground, props.colorTabText, props.colorActiveTabBackground, props.colorActiveTabText, props.colorIconBackground]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTabBackground) {
        element.style.setProperty('--colorTabBackground', colors.colorTabBackground);
      }
      if (colors.colorTabText) {
        element.style.setProperty('--colorTabText', colors.colorTabText);
      }
      if (colors.colorActiveTabBackground) {
        element.style.setProperty('--colorActiveTabBackground', colors.colorActiveTabBackground);
      }
      if (colors.colorActiveTabText) {
        element.style.setProperty('--colorActiveTabText', colors.colorActiveTabText);
      }
      if (colors.colorIconBackground) {
        element.style.setProperty('--colorIconBackground', colors.colorIconBackground);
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
    const userLinkData = widgetsNoIcons.find((item) => item.widget === 'userLink_G02_01')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        src: tab.src,
        content: (tab.content || []).map((item) => ({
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
        src: tab.src,
        content: (tab.content || []).map((item) => ({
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
          src: tab.src,
          content: tab.content.filter((item) => item.alt) || [],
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

  const isSwiperRendered =
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 480);

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        <div className="img-box">
          <p className="img">
            <img
              src={
                tabData.findIndex(tab => tab.id === activeTabData.id) === 0
                  ? '/static/builder/Widgets/userLink_G02_01/image/imgTab01.png'
                  : tabData.findIndex(tab => tab.id === activeTabData.id) === 1
                    ? '/static/builder/Widgets/userLink_G02_01/image/imgTab02.png'
                    : tabData.findIndex(tab => tab.id === activeTabData.id) === 2
                      ? '/static/builder/Widgets/userLink_G02_01/image/imgTab03.png'
                      : activeTabData.src
              }
              alt={`${activeTabData.label} 이미지`}
            />
          </p>
          <p className="txt">{activeTabData.label}</p>
        </div>
        {activeTabData.content.length > 0 ? (
          <ul className="item-list">
            {activeTabData.content.map((item, index) => (
              <li key={index}>
                <a
                  href={item.link}
                  className="link-wrap"
                  target={item.linkTarget || '_self'}
                  rel={item.linkTarget === '_blank' ? 'noopener noreferrer' : ''}
                  title={item.linkTarget === '_blank' ? '새 창 열림' : undefined}
                >
                  {item.alt}
                </a>
              </li>
            ))}
          </ul>
        ) : (
          <div className="no-data">데이터가 없습니다.</div>
        )}
      </>
    );
  };

  return (
    <div className={`userLink_G02_01 ${columnWidthClass || ''} ${isSwiperRendered && 'isSwiper'}`} ref={widgetRef} >
      <div className="tab-btn-wrap">
        <>
          {isSwiperRendered ? (
            <div className="swiper-wrap" ref={swiperWrapRef}>
              <Swiper
                slidesPerView={'auto'}
                freeMode={true}
                modules={[FreeMode]}
                onSwiper={(swiper) => (swiperRef.current = swiper)}
              >
                {tabData.map((tab, index) => (
                  <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                    <button type="button" onClick={() => setActiveTab(tab.id)}>
                      <span>{tab.label}</span>
                      <i
                        className={
                          activeTab === tab.id
                            ? 'xi-caret-down-circle'
                            : 'xi-caret-down-circle-o'
                        }
                        aria-hidden="true"
                      ></i>
                    </button>
                  </SwiperSlide>
                ))}
              </Swiper>
            </div>
          ) : (
            <ul>
              {tabData.map((tab) => (
                <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                  <button type="button" onClick={() => setActiveTab(tab.id)}>
                    <span>{tab.label}</span>
                    <i
                      className={
                        activeTab === tab.id
                          ? 'xi-caret-down-circle'
                          : 'xi-caret-down-circle-o'
                      }
                      aria-hidden="true"
                    ></i>
                  </button>
                </li>
              ))}
            </ul>
          )}
        </>
      </div>
      <div className="tab-con-wrap">
        {renderTabContent()}
      </div>
    </div>
  );
}