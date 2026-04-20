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

  const colors = useMemo(
    () => ({
      colorActive: convertColor(props.colorActive, { format: 'rgba' }),
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorTextBackground: convertColor(props.colorTextBackground, { format: 'rgb' }),
    }),
    [props.colorActive, props.colorBackground, props.colorTextBackground]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorActive) {
        element.style.setProperty('--colorActive', colors.colorActive);
      }
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorTextBackground) {
        element.style.setProperty('--colorTextBackground', colors.colorTextBackground);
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
    (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 480;

  const isTypeList = sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass);

  const isTypeColumn =
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) || sectionWidth <= 768;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          isTypeList ? (
            <ul className="item-list">
              {activeTabData.content.slice(0, 4).map((item, index) => (
                <li key={index}>
                  <a href={item.link}>
                    <p className="title">
                      {isNewPost(item.date) && (
                        <strong className="new" aria-label="새 게시물">
                          N
                        </strong>
                      )}
                      {item.title}
                    </p>
                    <p className="description">{item.description}</p>
                    <span className="date">{item.date.replace(/-/g, '. ')}</span>
                  </a>
                </li>
              ))}
            </ul>
          ) : (
            <>
              <a href={activeTabData.content[0].link} className="first-item">
                <div className="top-wrap">
                  <p className="tag">
                    <span>{activeTabData.label}</span>
                  </p>
                  <span className="date">{activeTabData.content[0].date.replace(/-/g, '. ')}</span>
                </div>
                <div className="text-wrap">
                  <p className="title">
                    {isNewPost(activeTabData.content[0].date) && (
                      <strong className="new" aria-label="새 게시물">
                        N
                      </strong>
                    )}
                    {activeTabData.content[0].title}
                  </p>
                  <p className="description">{activeTabData.content[0].description}</p>
                </div>
              </a>
              {activeTabData.content.length > 1 && (
                <ul className="item-list">
                  {activeTabData.content.slice(1, 5).map((item, index) => (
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
                        <span className="date">{item.date.replace(/-/g, '. ')}</span>
                      </a>
                    </li>
                  ))}
                </ul>
              )}
            </>
          )
        ) : (
          <div className="no-data">등록된 게시물이 없습니다.</div>
        )}
      </>
    );
  };

  return (
    <div
      className={`board_G14 ${columnWidthClass || ''} ${isTypeList ? 'isTypeList' : ''} ${isTypeColumn ? 'isTypeColumn' : ''}`}
      ref={widgetRef}
    >
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          {isSwiperRendered ? (
            <div className="tab-btn-group">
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
                        <i className="ri-checkbox-circle-fill" aria-hidden="true"></i>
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
                <i className="ri-add-line" aria-hidden="true"></i>
              </a>
            </div>
          ) : (
            <div className="tab-btn-group">
              <ul>
                {tabData.map((tab) => (
                  <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                    <button type="button" onClick={() => handleTabClick(tab.id, null, setActiveTab, swiperRef)}>
                      <span>{tab.label}</span>
                      <i className="ri-checkbox-circle-fill" aria-hidden="true"></i>
                    </button>
                  </li>
                ))}
              </ul>
              <a
                href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                className="btn-more"
                aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
              >
                <i className="ri-add-line" aria-hidden="true"></i>
              </a>
            </div>
          )}
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
