/*

- 화면이 줄어들어도 탭 UI 유지 → 좌우 스크롤 활성화

*/

import React, { useState, useEffect, useRef, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick, isNewPost } from '@/components/Builder/Utils/boardUtils';
import useFetchBoardData from '@/components/Builder/hooks/useFetchBoardData';
import dayjs from 'dayjs';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const swiperContentRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(
    () => ({
      colorActive: convertColor(props.colorActive, { format: 'rgba' }),
      colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
    }),
    [props.colorActive, props.colorActiveText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorActive) {
        element.style.setProperty('--colorActive', colors.colorActive);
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
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1479 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const handleItemHoverOrFocus = (index) => {
    setActiveItemIndex(index);
  };

  const slidesPerView = useMemo(() => {
    if (sectionWidth >= 1480) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33') return 1;
      if (columnWidthClass === 'w-50') return 2;
      if (columnWidthClass === 'w-66' || columnWidthClass === 'w-75') return 3;
    } else if (sectionWidth < 1480 && sectionWidth > 1280) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33') return 1;
      if (columnWidthClass === 'w-50' || columnWidthClass === 'w-66') return 2;
      if (columnWidthClass === 'w-75') return 3;
    } else if (sectionWidth <= 1280 && sectionWidth > 1024) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75')
        return 2;
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      if (columnWidthClass === 'w-25' || columnWidthClass === 'w-33' || columnWidthClass === 'w-66' || columnWidthClass === 'w-75')
        return 1;
      if (columnWidthClass === 'w-50' || columnWidthClass === 'w-100') return 3;
    } else if (sectionWidth <= 680 && sectionWidth > 580) {
      return 3;
    } else if (sectionWidth <= 580 && sectionWidth > 380) {
      return 2;
    } else if (sectionWidth <= 380) {
      return 1;
    }
    return 4;
  }, [sectionWidth, columnWidthClass]);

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

  const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

  const renderTabContent = () => {
    return (
      <>
        {activeTabData?.content.length > 0 ? (
          <Swiper slidesPerView={slidesPerView} onSwiper={(swiper) => (swiperContentRef.current = swiper)}>
            {activeTabData.content.slice(0, 6).map((item, index) => (
              <SwiperSlide key={index}>
                <a
                  href={item.link}
                  className={index === activeItemIndex ? 'active' : ''}
                  onMouseEnter={() => handleItemHoverOrFocus(index)}
                  onFocus={() => handleItemHoverOrFocus(index)}
                >
                  <div className="top-wrap">
                    <p className="date">
                      <span className="yearMonth">{dayjs(item.date).format('YY.MM')}</span>
                      <span className="day">{dayjs(item.date).format('DD')}</span>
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
              </SwiperSlide>
            ))}
          </Swiper>
        ) : (
          <div className="no-data">등록된 게시물이 없습니다.</div>
        )}
      </>
    );
  };

  return (
    <div className={`board_G10 ${columnWidthClass || ''} ${isSwiperRendered ? 'isSwiper' : ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          {isSwiperRendered ? (
            <div className="slider-btn-group">
              <div className="swiper-wrap" ref={swiperWrapRef}>
                <Swiper
                  slidesPerView={'auto'}
                  slidesPerGroup={1}
                  centeredSlides={false}
                  roundLengths={false}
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
              <div className="control-wrap">
                {activeTabData?.content.length > slidesPerView && (
                  <div className="control-group">
                    <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                      <i className="xi-angle-left-min" aria-hidden="true"></i>
                    </button>
                    <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                      <i className="xi-angle-right-min" aria-hidden="true"></i>
                    </button>
                  </div>
                )}
                <a
                  href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                  className="btn-more"
                  aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
                >
                  <i className="ri-add-fill" aria-hidden="true"></i>
                </a>
              </div>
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
                <div className="control-wrap">
                  {activeTabData?.content.length > slidesPerView && (
                    <div className="control-group">
                      <button type="button" className="btn-prev" onClick={handlePrev} aria-label="이전 슬라이드">
                        <i className="xi-angle-left-min" aria-hidden="true"></i>
                      </button>
                      <button type="button" className="btn-next" onClick={handleNext} aria-label="다음 슬라이드">
                        <i className="xi-angle-right-min" aria-hidden="true"></i>
                      </button>
                    </div>
                  )}
                  <a
                    href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                    className="btn-more"
                    aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
                  >
                    <i className="ri-add-fill" aria-hidden="true"></i>
                  </a>
                </div>
              </div>
            </>
          )}
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
