/*

- 화면이 줄어들어도 탭 UI 유지 → 좌우 스크롤 활성화

*/

import React, { useState, useEffect, useRef, useMemo, useCallback } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode, Autoplay } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick, isNewPost } from '@/components/Builder/Utils/boardUtils';
import useFetchBoardData from '@/components/Builder/hooks/useFetchBoardData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const contentSwiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const [isPaused, setIsPaused] = useState(false);

  const { title } = props;

  const colors = useMemo(() => ({
    colorSelectedTabBackground: convertColor(props.colorSelectedTabBackground, { format: 'rgba' }),
    colorSelectedTabText: convertColor(props.colorSelectedTabText, { format: 'rgba' }),
  }), [props.colorSelectedTabBackground, props.colorSelectedTabText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorSelectedTabBackground) {
        element.style.setProperty('--colorSelectedTabBackground', colors.colorSelectedTabBackground);
      }
      if (colors.colorSelectedTabText) {
        element.style.setProperty('--colorSelectedTabText', colors.colorSelectedTabText);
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
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280);

  const isNoTab = tabData[0]?.id === 'no-tab';

  const isSmall =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass));

  const getSlidesPerView = useCallback(() => {
    if (sectionWidth > 1280) {
      switch (columnWidthClass) {
        case 'w-75':
          return 3;
        case 'w-66':
        case 'w-50':
          return 2;
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 4;
      }
    } else if (sectionWidth <= 1280 && sectionWidth > 1024) {
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 3;
      }
    } else if (sectionWidth <= 1024 && sectionWidth > 768) {
      switch (columnWidthClass) {
        case 'w-75':
        case 'w-66':
        case 'w-33':
        case 'w-25':
          return 1;
        default:
          return 2;
      }
    } else if (sectionWidth <= 768 && sectionWidth > 580) {
      return 2;
    }
    return 1;
  }, [sectionWidth, columnWidthClass]);

  const slidesPerView = getSlidesPerView();

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];
    const contentItems = activeTabData?.content.slice(0, 8) || [];
    const hasEnoughItems = contentItems.length > slidesPerView;
    const shouldAutoplay = !isPaused && hasEnoughItems;

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          <Swiper
            slidesPerView={slidesPerView}
            loop={hasEnoughItems}
            autoplay={shouldAutoplay ? {
              delay: 3000,
              disableOnInteraction: false,
            } : false}
            modules={[Autoplay]}
            onSwiper={(swiper) => (contentSwiperRef.current = swiper)}
          >
            {contentItems.map((item, index) => (
              <SwiperSlide key={index}>
                <a href={item.link} className="link-wrap">
                  <span className="date">{item.date}</span>
                  <p className="title">
                    <span>
                      {isNewPost(item.date) && (
                        <strong className="new" aria-label="새 게시물">
                          N
                        </strong>
                      )}
                      {item.title}
                    </span>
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
    <div className={`board_G03 ${columnWidthClass || ''} ${isSmall ? 'small' : ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          <div className="tab-title">
            <h2>{title}</h2>
            {isSwiperRendered ? (
              <div className="tab-btn-group" ref={swiperWrapRef}>
                <Swiper
                  slidesPerView={'auto'}
                  freeMode={true}
                  modules={[FreeMode]}
                  onSwiper={(swiper) => (swiperRef.current = swiper)}
                >
                  {tabData.map((tab, index) => (
                    <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button type="button" onClick={() => handleTabClick(tab.id, null, setActiveTab, swiperRef)}>
                        <span>{tab.label}</span>
                      </button>
                    </SwiperSlide>
                  ))}
                </Swiper>
              </div>
            ) : (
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
            )}
            {(() => {
              const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];
              const contentItems = activeTabData?.content.slice(0, 8) || [];
              const hasEnoughItems = contentItems.length > slidesPerView;

              return hasEnoughItems ? (
                <ul className="util-btn-group">
                  <li>
                    <button
                      type="button"
                      className="btn-prev"
                      aria-label="이전 슬라이드"
                      onClick={() => contentSwiperRef.current?.slidePrev()}
                    >
                      <i className="xi-long-arrow-left" aria-hidden="true"></i>
                    </button>
                  </li>
                  <li>
                    <button
                      type="button"
                      className="btn-pause-play"
                      aria-label={isPaused ? "재생" : "일시정지"}
                      onClick={() => {
                        setIsPaused(!isPaused);
                        if (isPaused) {
                          contentSwiperRef.current?.autoplay.start();
                        } else {
                          contentSwiperRef.current?.autoplay.stop();
                        }
                      }}
                    >
                      <i className={isPaused ? "xi-play" : "xi-pause"} aria-hidden="true"></i>
                    </button>
                  </li>
                  <li>
                    <button
                      type="button"
                      className="btn-next"
                      aria-label="다음 슬라이드"
                      onClick={() => contentSwiperRef.current?.slideNext()}
                    >
                      <i className="xi-long-arrow-right" aria-hidden="true"></i>
                    </button>
                  </li>
                  <li>
                    <a
                      href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                      className="btn-more"
                      aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
                    >
                      <i className="xi-plus" aria-hidden="true"></i>
                    </a>
                  </li>
                </ul>
              ) : null;
            })()}
          </div>
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
