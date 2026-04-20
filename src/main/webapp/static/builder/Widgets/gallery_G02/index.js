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
  const boardData = useFetchGalleryData(props.target);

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
    (sectionWidth >= 1480 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 768);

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
          {activeTabData.content.map((item, index) =>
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
                <p className="img-wrap">
                  <img src={item.src} alt={item.title} />
                </p>
                <div className="txt-wrap">
                  <p className="title">{item.title}</p>
                  <p className="date">{item.date}</p>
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
    <div className={`gallery_G02 ${columnWidthClass || ''} ${isSwiperRendered && 'isSwiper'}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 게시판이 없습니다.</div>
      ) : (
        <>
          <h2 className="hid">갤러리</h2>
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
                    <SwiperSlide key={tab.id} className={activeTab === tab.id ? 'active' : ''} style={{ width: 'auto' }}>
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
              href={tabData.find((tab) => tab.id === activeTab)?.link || ''}
              className="btn-more"
              aria-label={`${tabData.find((tab) => tab.id === activeTab)?.label} 더보기`}
            ><i className="xi-plus" aria-hidden="true"></i></a>
          </div>
          <div className="tab-con">{renderTabContent()}</div>
        </>
      )}
    </div>
  );
}
