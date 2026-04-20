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
import dayjs from 'dayjs';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgba' }),
      colorActiveBackground: convertColor(props.colorActiveBackground, { format: 'rgba' }),
      colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorText, props.colorActiveBackground, props.colorActiveText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
      if (colors.colorActiveBackground) {
        element.style.setProperty('--colorActiveBackground', colors.colorActiveBackground);
      }
      if (colors.colorActiveText) {
        element.style.setProperty('--colorActiveText', colors.colorActiveText);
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
  }, [boardData, selectedTabs]);

  const isSwiperRendered =
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1479 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          <ul>
            {activeTabData.content.slice(0, 4).map((item, index) => (
              <li key={index}>
                <a href={item.link}>
                  <div className="top-wrap">
                    <p className="date">
                      <span className="day">{dayjs(item.date).format('DD')}</span>
                      <span className="yearMonth">{dayjs(item.date).format('YY.MM')}</span>
                    </p>
                    {isNewPost(item.date) && (
                      <strong className="new" aria-label="새 게시물">
                        N
                      </strong>
                    )}
                  </div>
                  <p className="title">
                    <span>{item.title}</span>
                  </p>
                  <p className="description">{item.description}</p>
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
    <div className={`board_T14_A1 ${columnWidthClass || ''} ${isSwiperRendered ? 'isSwiper' : ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          {isSwiperRendered ? (
            <div className="slider-btn-group">
              <div className="swiper-wrap" ref={swiperWrapRef}>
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
            <>
              <div className="tab-btn-group">
                <ul>
                  {tabData.map((tab) => (
                    <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button type="button" onClick={() => handleTabClick(tab.id, null, setActiveTab, swiperRef)}>
                        <span>{tab.label}</span>
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
              <a
                href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                className="btn-more ul-more"
                aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
              >
                <i className="ri-arrow-right-line" aria-hidden="true"></i>
              </a>
            </>
          )}
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
