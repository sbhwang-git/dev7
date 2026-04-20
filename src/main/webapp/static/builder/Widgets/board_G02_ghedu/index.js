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
import { dayjs } from '@/lib/utils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(() => ({
    colorTabActiveBackground: convertColor(props.colorTabActiveBackground, { format: 'rgba' }),
    colorTabActiveText: convertColor(props.colorTabActiveText, { format: 'rgba' }),
  }), [props.colorTabActiveBackground, props.colorTabActiveText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTabActiveBackground) {
        element.style.setProperty('--colorTabActiveBackground', colors.colorTabActiveBackground);
      }
      if (colors.colorTabActiveText) {
        element.style.setProperty('--colorTabActiveText', colors.colorTabActiveText);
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
    if (selectedTabs.length === 0) {
      return [
        {
          id: 'no-tab',
          label: '탭을 선택해주세요.',
          link: '',
          content: [],
        },
      ];
    }

    // selectedTabs에 해당하는 탭 데이터 생성
    const tabs = selectedTabs.map((tabId, index) => {
      const tab = boardData.find((tab) => tab.id === tabId);
      if (!tab) return null;

      const customLabel = customLabels[index];
      return {
        ...tab,
        label: customLabel && customLabel.trim() ? customLabel : tab.label
      };
    }).filter((tab) => tab);

    // '전체' 탭 생성: 모든 탭의 게시물을 합쳐서 날짜순으로 정렬
    const allContent = tabs.reduce((acc, tab) => {
      if (tab && tab.content && Array.isArray(tab.content)) {
        return [...acc, ...tab.content];
      }
      return acc;
    }, []);

    // 날짜순으로 정렬 (최신순)
    const sortedAllContent = allContent.sort((a, b) => {
      const dateA = dayjs(a.date);
      const dateB = dayjs(b.date);
      return dateB.isAfter(dateA) ? 1 : dateB.isBefore(dateA) ? -1 : 0;
    });

    // '전체' 탭을 첫 번째로 추가
    const allTab = {
      id: 'all',
      label: '전체',
      link: '',
      content: sortedAllContent,
    };

    return [allTab, ...tabs];
  }, [boardData, selectedTabs, customLabels]);

  const [activeTab, setActiveTab] = useState(tabData[0]?.id || 'no-tab');

  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some(tab => tab.id === activeTab);
      if (!isActiveTabValid) {
        setActiveTab(tabData[0].id);
      }
    }
  }, [tabData, activeTab]);

  const isSwiperRendered =
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 768);

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    return (
      <>
        {activeTabData?.content.length > 0 ? (
          <ul>
            {activeTabData.content.map((item, index) => (
              <li key={index}>
                <a href={item.link} className="link-wrap">
                  <p className="title">
                    {isNewPost(item.date) && (
                      <strong className="new" aria-label="새 게시물">N</strong>
                    )}
                    <span>{item.title}</span>
                  </p>
                  <p className="date"><span>{item.date}</span></p>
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
    <div className={`board_G02_ghedu ${columnWidthClass || ''} ${isSwiperRendered && 'isSwiper'}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          <div className="tab-btn-group">
            {isSwiperRendered ? (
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
                        <span><i className="ri-checkbox-circle-fill" aria-hidden="true"></i>{tab.label}</span>
                      </button>
                    </SwiperSlide>
                  ))}
                </Swiper>
              </div>
            ) : (
              <div className="tab-btn-wrap">
                <ul>
                  {tabData.map((tab) => (
                    <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                      <button type="button" onClick={() => handleTabClick(tab.id, null, setActiveTab, swiperRef)}>
                        <span><i className="ri-checkbox-circle-fill" aria-hidden="true"></i>{tab.label}</span>
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
            )}
            <a
              href={tabData.find(tab => tab.id === activeTab)?.link || ''}
              className="btn-more"
              aria-label={`${tabData.find(tab => tab.id === activeTab)?.label} 더보기`}
            ><i className="xi-plus" aria-hidden="true"></i></a>
          </div>
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}