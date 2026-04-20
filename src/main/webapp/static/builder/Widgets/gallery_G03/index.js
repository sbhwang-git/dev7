/*

- 화면이 줄어들어도 탭 UI 유지 → 좌우 스크롤 활성화

*/

import React, { useState, useEffect, useRef, useMemo } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const title = props.title;
  const boardData = useFetchGalleryData(props.target);

  const colors = useMemo(() => ({
    colorStarBackground: convertColor(props.colorStarBackground, { format: 'rgba' }),
    colorActiveBackground: convertColor(props.colorActiveBackground, { format: 'rgba' }),
    colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
  }), [props.colorStarBackground, props.colorActiveBackground, props.colorActiveText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorStarBackground) {
        element.style.setProperty('--colorStarBackground', colors.colorStarBackground);
      }
      if (colors.colorActiveBackground) {
        element.style.setProperty('--colorActiveBackground', colors.colorActiveBackground);
      }
      if (colors.colorActiveText) {
        element.style.setProperty('--colorActiveText', colors.colorActiveText);
      }
    }
  }, [colors]);

  const StarIcon = ({ ...props }) => (
    <svg width="20" height="20" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg" {...props}>
      <path d="M0 0L2.38078 6.99534C3.04393 8.94385 3.04393 11.0568 2.38078 13.0053L0 20.0007L6.99534 17.6199C8.94385 16.9567 11.0568 16.9567 13.0053 17.6199L20 20L17.6192 13.0047C16.9561 11.0561 16.9561 8.94318 17.6192 6.99466L20 0L13.0047 2.38078C11.0561 3.04393 8.94318 3.04393 6.99466 2.38078L0 0Z" fill={colors.colorStarBackground} />
    </svg>
  );

  const HalfCircleIcon = ({ ...props }) => (
    <svg width="40" height="20" viewBox="0 0 40 20" xmlns="http://www.w3.org/2000/svg" {...props}>
      <path d="M40.002 20C40.002 8.95425 31.0475 0 20.0015 0C8.95547 0 0.00101471 8.95425 0.00101471 20H40.002Z" fill={colors.colorActiveBackground} />
    </svg>
  );

  const FlowerIcon = ({ ...props }) => (
    <svg width="49" height="49" viewBox="0 0 49 49" xmlns="http://www.w3.org/2000/svg" {...props}>
      <path d="M43.9681 43.861C49.338 38.4911 49.7317 30.0311 45.1494 24.2076C49.7304 18.3841 49.338 9.9228 43.9681 4.55421C38.5982 -0.815648 30.1382 -1.20813 24.3147 3.37295C18.4912 -1.2094 10.0299 -0.815648 4.66005 4.55294C-0.709816 9.9228 -1.10357 18.3828 3.47878 24.2063C-1.1023 30.0298 -0.709816 38.4911 4.66005 43.8597C10.0299 49.2283 18.4899 49.6221 24.3134 45.041C30.1382 49.6246 38.5982 49.2309 43.9681 43.861Z" fill={colors.colorActiveBackground} />
    </svg>
  );

  const selectedTabs = Array.isArray(props.target)
    ? props.target
    : typeof props.target === 'string' && props.target
      ? props.target.split(',')
      : ['menu6', 'menu5', 'menu4'];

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
    (sectionWidth > 1480 || sectionWidth <= 1480);

  const getIsType = () => {
    if (
      (sectionWidth >= 1480 && ['w-50', 'w-66', 'w-75'].includes(columnWidthClass)) ||
      (sectionWidth < 1480 && sectionWidth > 1280 && ['w-66', 'w-75', 'w-100'].includes(columnWidthClass)) ||
      (sectionWidth <= 1280 && sectionWidth > 768 && ['w-50', 'w-100'].includes(columnWidthClass))
    ) {
      return 'type2';
    }
    else if (
      (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
      (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
      (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
      (sectionWidth <= 768)
    ) {
      return 'type3';
    }
    return 'type1';
  };

  const isType = getIsType();

  const isNoTab = tabData[0]?.id === 'no-tab';

  const formatDate = (dateString) => {
    if (!dateString) return '';
    return dateString.replace(/-/g, '.');
  };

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
          <div className="left-group">
            <div className="deco-group" aria-hidden="true">
              <FlowerIcon className="flower-icon" />
              <StarIcon className="star-icon" />
              <HalfCircleIcon className="half-circle-icon" />
            </div>
            {activeTabData.content[0] && (
              activeTabData.content[0].noAuth ? (
                <div className="item-wrap no-auth">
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
                <a href={activeTabData.content[0].link} className="item-wrap">
                  <div className="img"><img src={activeTabData.content[0].src} alt={activeTabData.content[0].title} /></div>
                  <div className="txt">
                    <p>{activeTabData.content[0].title}</p>
                    <span>{formatDate(activeTabData.content[0].date)}</span>
                  </div>
                </a>
              )
            )}
          </div>
          <div className="right-group">
            {activeTabData.content.slice(1, 4).map((item, index) =>
              item.noAuth ? (
                <div key={index + 1} className="item-wrap no-auth">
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
                <a href={item.link} key={index + 1} className="item-wrap">
                  <div className="img"><img src={item.src} alt={item.title} /></div>
                  <div className="txt">
                    <p>{item.title}</p>
                    <span>{formatDate(item.date)}</span>
                  </div>
                </a>
              )
            )}
          </div>
        </>
      );
    }

    return <div className="no-data">등록된 게시물이 없습니다.</div>;
  };

  return (
    <div className={`gallery_G03 ${columnWidthClass || ''} ${isType}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          <div className="tab-btn-group">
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
                    <button type="button" onClick={() => handleTabClick(tab.id, index, setActiveTab, swiperRef)}>{tab.label}</button>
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
          <div className="tab-con-group">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}