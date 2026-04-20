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

  const colors = useMemo(() => ({
    colorTabSelected: convertColor(props.colorTabSelected, { format: 'rgba' }),
    colorItemActiveBackground: convertColor(props.colorItemActiveBackground, { format: 'rgba' }),
    colorItemActiveText: convertColor(props.colorItemActiveText, { format: 'rgba' }),
  }), [props.colorTabSelected, props.colorItemActiveBackground, props.colorItemActiveText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTabSelected) {
        element.style.setProperty('--colorTabSelected', colors.colorTabSelected);
      }
      if (colors.colorItemActiveBackground) {
        element.style.setProperty('--colorItemActiveBackground', colors.colorItemActiveBackground);
      }
      if (colors.colorItemActiveText) {
        element.style.setProperty('--colorItemActiveText', colors.colorItemActiveText);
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
  const [activeItemIndex, setActiveItemIndex] = useState(0);

  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some((tab) => tab.id === activeTab);
      if (!isActiveTabValid) {
        setActiveTab(tabData[0].id);
        setActiveItemIndex(0);
      }
    }
  }, [tabData, activeTab]);

  const isSwiperRendered =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const handleItemHoverOrFocus = (index) => {
    setActiveItemIndex(index);
  };

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          <ul>
            {activeTabData.content.slice(0, 4).map((item, index) => (
              <li
                key={index}
                className={index === activeItemIndex ? 'active' : ''}
                onMouseEnter={() => handleItemHoverOrFocus(index)}
                onFocus={() => handleItemHoverOrFocus(index)}
              >
                <a href={item.link}>
                  <p className="title">
                    {isNewPost(item.date) && (
                      <strong className="new" aria-label="새 게시물">
                        N
                      </strong>
                    )}
                    <span>{item.title}</span>
                  </p>
                  <p className="description">{item.description}</p>
                  <p className="date">{item.date.replace(/-/g, '/')}</p>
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
    <div className={`board_T08_C1 ${columnWidthClass || ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          {isSwiperRendered ? (
            <div className="tab-btn-group type-slider">
              <h2>{title}</h2>
              <div className="tab-btn-wrap" ref={swiperWrapRef}>
                <Swiper
                  slidesPerView={'auto'}
                  freeMode={true}
                  modules={[FreeMode]}
                  onSwiper={(swiper) => (swiperRef.current = swiper)}
                >
                  {tabData.map((tab, index) => (
                    <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button
                        type="button"
                        onClick={() => {
                          handleTabClick(tab.id, null, setActiveTab, swiperRef);
                          if (activeTab !== tab.id) {
                            setActiveItemIndex(0);
                          }
                        }}
                      >
                        <span>{tab.label}</span>
                        <i className="xi-caret-down-circle-o" aria-hidden="true"></i>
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
                <i className="xi-plus" aria-hidden="true"></i>
              </a>
            </div>
          ) : (
            <div className="tab-btn-group">
              <h2>{title}</h2>
              <div className="tab-btn-wrap">
                <ul>
                  {tabData.map((tab) => (
                    <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button
                        type="button"
                        onClick={() => {
                          handleTabClick(tab.id, null, setActiveTab, swiperRef);
                          if (activeTab !== tab.id) {
                            setActiveItemIndex(0);
                          }
                        }}
                      >
                        <span>{tab.label}</span>
                        <i className="xi-caret-down-circle-o" aria-hidden="true"></i>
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
                <span>View more</span>
                <i className="xi-plus-min" aria-hidden="true"></i>
              </a>
            </div>
          )}
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
