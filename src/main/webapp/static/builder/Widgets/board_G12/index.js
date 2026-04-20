/*

- 화면이 줄어들어도 탭 UI 유지 → 좌우 스크롤 활성화

*/

import React, { useState, useEffect, useRef, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick, isNewPost } from '@/components/Builder/Utils/boardUtils';
import useFetchBoardData from '@/components/Builder/hooks/useFetchBoardData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { titlePoint, titleNormal } = props;

  const colors = useMemo(
    () => ({
      colorBadge: convertColor(props.colorBadge, { format: 'rgba' }),
      colorNew: convertColor(props.colorNew, { format: 'rgba' }),
      colorBorder: convertColor(props.colorBorder, { format: 'rgba' }),
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgb' }),
    }),
    [props.colorBadge, props.colorNew, props.colorBorder, props.colorBackground, props.colorText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBadge) {
        element.style.setProperty('--colorBadge', colors.colorBadge);
      }
      if (colors.colorNew) {
        element.style.setProperty('--colorNew', colors.colorNew);
      }
      if (colors.colorBorder) {
        element.style.setProperty('--colorBorder', colors.colorBorder);
      }
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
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
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  const isTypeList = sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass);

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          isTypeList ? (
            <ul className="item-list">
              {activeTabData.content.slice(0, 2).map((item, index) => (
                <li key={index}>
                  <a href={item.link}>
                    <p className="date-wrap">
                      {isNewPost(item.date) && (
                        <strong className="new" aria-label="새 게시물">
                          새소식
                        </strong>
                      )}
                      <span className="date">{item.date.replace(/-/g, '.')}</span>
                    </p>
                    <span className="title">{item.title}</span>
                  </a>
                </li>
              ))}
            </ul>
          ) : (
            <>
              <a href={activeTabData.content[0].link} className="first-item">
                <div className="title-wrap">
                  <p className="img">
                    <img src="/static/builder/Widgets/board_G12/image/icon.png" alt="" aria-hidden="true" />
                  </p>
                  <div className="title">
                    {isNewPost(activeTabData.content[0].date) && (
                      <strong className="new" aria-label="새 게시물">
                        새소식
                      </strong>
                    )}
                    {activeTabData.content[0].title}
                  </div>
                </div>
                <div className="text-wrap">
                  <p className="description">{activeTabData.content[0].description}</p>
                  <p className="date">{activeTabData.content[0].date.replace(/-/g, '.')}</p>
                </div>
              </a>
              {activeTabData.content.length > 1 && (
                <ul className="item-list">
                  {activeTabData.content.slice(1, 3).map((item, index) => (
                    <li key={index}>
                      <a href={item.link}>
                        <p className="date-wrap">
                          {isNewPost(item.date) && (
                            <strong className="new" aria-label="새 게시물">
                              새소식
                            </strong>
                          )}
                          <span className="date">{item.date.replace(/-/g, '.')}</span>
                        </p>
                        <span className="title">{item.title}</span>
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
    <div className={`board_G12 ${columnWidthClass || ''} ${isTypeList ? 'isTypeList' : ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          <div className="top-group">
            <h2>
              {titleNormal}
              <span>{titlePoint}</span>
            </h2>
            {isSwiperRendered ? (
              <div className="tab-btn-group">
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
                          <i className="ri-verified-badge-fill" aria-hidden="true"></i>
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
                  <span>더보기</span>
                  <i className="ri-check-fill" aria-hidden="true"></i>
                </a>
              </div>
            ) : (
              <div className="tab-btn-group">
                <ul>
                  {tabData.map((tab) => (
                    <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button type="button" onClick={() => handleTabClick(tab.id, null, setActiveTab, swiperRef)}>
                        <i className="ri-verified-badge-fill" aria-hidden="true"></i>
                        <span>{tab.label}</span>
                      </button>
                    </li>
                  ))}
                </ul>
                <a
                  href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
                  className="btn-more"
                  aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
                >
                  <span>더보기</span>
                  <i className="ri-check-fill" aria-hidden="true"></i>
                </a>
              </div>
            )}
          </div>
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
