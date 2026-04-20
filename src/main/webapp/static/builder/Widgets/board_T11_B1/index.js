/*

- 화면이 줄어들어도 탭 UI 유지 → 좌우 스크롤 활성화

*/

import React, { useState, useEffect, useRef, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick, isNewPost } from '@/components/Builder/Utils/boardUtils';
import useFetchBoardData from '@/components/Builder/hooks/useFetchBoardData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const title = props.title;

  const colors = useMemo(
    () => ({
      colorTabBackground: convertColor(props.colorTabBackground, { format: 'rgba' }),
      colorTabActiveBackground: convertColor(props.colorTabActiveBackground, { format: 'rgb' }),
      colorDot: convertColor(props.colorDot, { format: 'rgba' }),
      colorListBackground: convertColor(props.colorListBackground, { format: 'rgba' }),
      colorMoreBackground: convertColor(props.colorMoreBackground, { format: 'rgba' }),
      colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
    }),
    [
      props.colorTabBackground,
      props.colorTabActiveBackground,
      props.colorDot,
      props.colorListBackground,
      props.colorMoreBackground,
      props.colorMoreText,
    ]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTabBackground) {
        element.style.setProperty('--colorTabBackground', colors.colorTabBackground);
      }
      if (colors.colorTabActiveBackground) {
        element.style.setProperty('--colorTabActiveBackground', colors.colorTabActiveBackground);
      }
      if (colors.colorDot) {
        element.style.setProperty('--colorDot', colors.colorDot);
      }
      if (colors.colorListBackground) {
        element.style.setProperty('--colorListBackground', colors.colorListBackground);
      }
      if (colors.colorMoreBackground) {
        element.style.setProperty('--colorMoreBackground', colors.colorMoreBackground);
      }
      if (colors.colorMoreText) {
        element.style.setProperty('--colorMoreText', colors.colorMoreText);
      }
    }
  }, [colors]);

  const targetData = props.target && typeof props.target === 'object' && !Array.isArray(props.target) && props.target.boards
    ? props.target
    : null;

  const boardsArray = targetData
    ? (Array.isArray(targetData.boards) ? targetData.boards : [])
    : Array.isArray(props.target)
      ? props.target
      : typeof props.target === 'string' && props.target
        ? props.target.split(',')
        : null;

  const customLabels = targetData?.customLabels || [];

  const boardData = useFetchBoardData(boardsArray);

  const selectedTabs = boardsArray || ['menu1', 'menu2', 'menu3'];

  const tabData = useMemo(() => {
    return selectedTabs.length > 0
      ? selectedTabs.map((tabId, index) => {
        const tab = boardData.find((tab) => tab.id === tabId);
        if (!tab) return null;

        const customLabel = customLabels[index];
        return {
          ...tab,
          label: customLabel && customLabel.trim() ? customLabel : tab.label
        };
      }).filter((tab) => tab)
      : [
        {
          id: 'no-tab',
          label: '탭을 선택해주세요.',
          link: '',
          content: [],
        },
      ];
  }, [boardData, selectedTabs, customLabels]);

  const [activeTab, setActiveTab] = useState(tabData[0]?.id || 'no-tab');

  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some((tab) => tab.id === activeTab);
      if (!isActiveTabValid) {
        setActiveTab(tabData[0].id);
      }
    }
  }, [tabData, activeTab]);

  const isSwiperRendered =
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          <ul>
            {activeTabData.content.slice(0, 5).map((item, index) => (
              <li key={index}>
                <a href={item.link}>
                  <p className="title">
                    {isNewPost(item.date) && (
                      <strong className="new" aria-label="새 게시물">
                        N
                      </strong>
                    )}
                    <span>{item.title}</span>
                  </p>
                  <p className="date">{item.date.replace(/-/g, '.')}</p>
                </a>
              </li>
            ))}
          </ul>
        ) : (
          <div className="no-data">등록된 게시물이 없습니다.</div>
        )}
      </>
    );
  };

  return (
    <div className={`board_T11_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          {isSwiperRendered ? (
            <div className="tab-btn-group type-slider">
              <div className="tab-btn-wrap" ref={swiperWrapRef}>
                <Swiper
                  slidesPerView={'auto'}
                  freeMode={true}
                  modules={[FreeMode]}
                  onSwiper={(swiper) => (swiperRef.current = swiper)}
                >
                  {tabData.map((tab, index) => (
                    <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button type="button" onClick={() => handleTabClick(tab.id, index, setActiveTab, swiperRef)}>
                        <span>{tab.label}</span>
                        <span className="img">
                          <img src="/static/builder/Widgets/board_T11_B1/image/icn_tab.png" alt="" />
                        </span>
                      </button>
                    </SwiperSlide>
                  ))}
                </Swiper>
              </div>
              <a
                href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                className="btn-more"
                aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
              >
                <i className="ri-arrow-right-line" aria-hidden="true"></i>
              </a>
            </div>
          ) : (
            <div className="tab-btn-group">
              <h2>
                <img src="/static/builder/Widgets/board_T11_B1/image/icn_title.png" alt="" />
                <span>{title}</span>
              </h2>
              <div className="tab-btn-wrap">
                <ul>
                  {tabData.map((tab) => (
                    <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button type="button" onClick={() => handleTabClick(tab.id, null, setActiveTab, swiperRef)}>
                        <span className="txt">{tab.label}</span>
                        <span className="img">
                          <img src="/static/builder/Widgets/board_T11_B1/image/icn_tab.png" alt="" />
                        </span>
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
              <a
                href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                className="btn-more"
                aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
              >
                <i className="ri-arrow-right-line" aria-hidden="true"></i>
              </a>
            </div>
          )}
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
