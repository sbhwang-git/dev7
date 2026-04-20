/*

- 화면이 줄어들어도 탭 UI 유지 → 좌우 스크롤 활성화

*/

import React, { useState, useEffect, useRef, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { titlePoint, titleNormal } = props;
  const boardData = useFetchGalleryData(props.target);

  const colors = useMemo(
    () => ({
      colorPoint: convertColor(props.colorPoint, { format: 'rgba' }),
    }),
    [props.colorPoint]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorPoint) {
        element.style.setProperty('--colorPoint', colors.colorPoint);
      }
    }
  }, [colors]);

  const selectedTabs = Array.isArray(props.target)
    ? props.target
    : typeof props.target === 'string' && props.target
      ? props.target.split(',')
      : ['menu1', 'menu2', 'menu3'];

  const tabData = useMemo(() => {
    return selectedTabs.length > 0
      ? selectedTabs.map((tabId) => boardData.find((tab) => tab.id === tabId)).filter((tab) => tab)
      : [
        {
          id: 'no-tab',
          label: '탭을 선택해주세요.',
          link: '',
          content: [],
        },
      ];
  }, [boardData, selectedTabs]);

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
    (sectionWidth <= 1280 && sectionWidth > 1024 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 580;

  const isNoTab = tabData[0]?.id === 'no-tab';

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isSwiperRendered, tabData, isNoTab);

  const renderTabContent = () => {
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
          {activeTabData.content.slice(0, 4).map((item, index) =>
            item.noAuth ? (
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
              <a key={index} href={item.link} className="item-wrap">
                <p className="img">
                  <img src={item.src} alt={item.title} />
                </p>
                <div className="txt">
                  <p className="top">
                    <span className="label">{activeTabData.label}</span>
                    <span className="title">{item.title}</span>
                  </p>
                  <p className="bottom">
                    <span className="date">{item.date}</span>
                  </p>
                </div>
              </a>
            )
          )}
        </>
      );
    }

    return <div className="no-data">등록된 게시물이 없습니다.</div>;
  };

  return (
    <div className={`gallery_G12 ${columnWidthClass || ''} ${isSwiperRendered && 'isSwiper'}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          <div className="top-group">
            <div className="tab-btn-group">
              <h2>
                {titleNormal}
                <span>{titlePoint}</span>
              </h2>
              {isSwiperRendered ? (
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
              ) : (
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
              )}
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
          <div className="content-group">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
