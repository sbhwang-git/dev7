import React, { useState, useEffect, useRef, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';
import { dayjs } from '@/lib/utils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { title } = props;
  const boardData = useFetchGalleryData(props.target);
  const cateOptions = useMemo(() => {
    if (Array.isArray(props.cateName)) return props.cateName;
    if (typeof props.cateName === 'string') {
      return props.cateName
        .split('\n')
        .map((item) => item.trim())
        .filter(Boolean);
    }
    return [];
  }, [props.cateName]);

  const colors = useMemo(() => ({
    colorActive: convertColor(props.colorActive, { format: 'rgba' }),
  }), [props.colorActive]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element && colors.colorActive) {
      element.style.setProperty('--colorActive', colors.colorActive);
    }
  }, [colors]);

  const selectedTabs = Array.isArray(props.target)
    ? props.target
    : typeof props.target === 'string' && props.target
      ? props.target.split(',')
      : ['menu1', 'menu2', 'menu3'];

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
    const tabs = selectedTabs.map((tabId) => boardData.find((tab) => tab.id === tabId)).filter((tab) => tab);

    // '전체' 탭 생성: 모든 탭의 게시물을 합쳐서 날짜순으로 정렬
    const allContent = tabs.reduce((acc, tab, tabIndex) => {
      if (tab && tab.content && Array.isArray(tab.content)) {
        // 각 게시물에 원래 게시판 id와 카테고리 라벨 추가
        const cateLabel = cateOptions[tabIndex] || '';
        const contentWithBoardId = tab.content.map((item) => ({
          ...item,
          boardId: tab.id,
          cateLabel: cateLabel,
        }));
        return [...acc, ...contentWithBoardId];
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
  }, [boardData, selectedTabs, cateOptions]);

  const [activeTab, setActiveTab] = useState(tabData[0]?.id || 'no-tab');

  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some((tab) => tab.id === activeTab);
      if (!isActiveTabValid) setActiveTab(tabData[0].id);
    }
  }, [tabData, activeTab]);

  const isSwiperRendered =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 768;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
    const activeTabIndex = tabData.findIndex((tab) => tab.id === activeTab);
    // '전체' 탭일 때는 빈 문자열, 일반 탭일 때는 인덱스에서 1을 빼서 계산 (전체 탭이 첫 번째이므로)
    const cateLabel = activeTab === 'all' ? '' : (cateOptions[activeTabIndex - 1] || '');

    const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

    if (activeTabData?.noAuthAll) {
      return (
        <div className="no-auth">
          <p className="title">
            <i className="xi-user-o" aria-hidden="true"></i>
            <span>회원서비스</span>
          </p>
          <p className="content">
            게시글 <strong>열람 권한이 없습니다.</strong> 로그인 후 홈페이지를 이용해 주세요.
          </p>
        </div>
      );
    }

    if (activeTabData?.content.length > 0) {
      return (
        <>
          {activeTabData.content.slice(0, 6).map((item, index) => {
            // '전체' 탭일 때는 게시물이 속한 메뉴의 인덱스를 찾아서 사용
            const menuIndex = activeTab === 'all'
              ? tabData.findIndex((tab) => tab.id === item.boardId)
              : activeTabIndex;

            return item.noAuth ? (
              <div key={index} className="item-wrap no-auth">
                <p className="title">
                  <i className="xi-user-o" aria-hidden="true"></i>
                  <span>회원서비스</span>
                </p>
                <p className="content">
                  게시글 <strong>열람 권한이 없습니다.</strong>
                  <br /> 로그인 후 홈페이지를 이용해 주세요.
                </p>
              </div>
            ) : (
              <a key={index} href={item.link} className={`item-wrap menu${menuIndex + 1}`}>
                <p className="img">
                  <span className="cate">{activeTab === 'all' ? (item.cateLabel || '') : cateLabel}</span>
                  <img src={item.src} alt={item.title} />
                </p>
                <div className="txt">
                  <span className="cate">{activeTab === 'all' ? (item.cateLabel || '') : cateLabel}</span>
                  <p>{item.title}</p>
                  <span className="date">{item.date.replace(/-/g, '.')}</span>
                </div>
              </a>
            );
          })}
        </>
      );
    }

    return <div className="no-data">등록된 게시물이 없습니다.</div>;
  };

  return (
    <div className={`gallery_G04_ghedu ${columnWidthClass || ''} ${isSwiperRendered && 'isSwiper'}`} ref={widgetRef}>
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
                    <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''} style={{ width: 'auto' }}>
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
                <i className="ri-add-line" aria-hidden="true"></i>
              </a>
            </div>
          ) : (
            <div className="tab-btn-group">
              <h2>{title}</h2>
              <div className="tab-btn-wrap">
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
                className="btn-more"
                aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
              >
                <i className="ri-add-line" aria-hidden="true"></i>
              </a>
            </div>
          )}
          <div className="content-group">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
