import React, { useRef, useEffect, useMemo, useState } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import { widgetsNoIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { titlePoint, titleNormal } = props;

  const colors = useMemo(
    () => ({
      colorActiveBackground: convertColor(props.colorActiveBackground, { format: 'rgba' }),
      colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
    }),
    [props.colorActiveBackground, props.colorActiveText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorActiveBackground) {
        element.style.setProperty('--colorActiveBackground', colors.colorActiveBackground);
      }
      if (colors.colorActiveText) {
        element.style.setProperty('--colorActiveText', colors.colorActiveText);
      }
    }
  }, [colors]);

  const widgetDataMenu = [
    {
      id: 'menu1',
      label: '메뉴1',
      link: '',
    },
    {
      id: 'menu2',
      label: '메뉴2',
      link: '',
    },
    {
      id: 'menu3',
      label: '메뉴3',
      link: '',
    },
    {
      id: 'menu4',
      label: '메뉴4',
      link: '',
    },
    {
      id: 'menu5',
      label: '메뉴5',
      link: '',
    },
    {
      id: 'menu6',
      label: '메뉴6',
      link: '',
    },
  ];

  const tabData = useMemo(() => {
    let selectedTabs = [];
    const userLinkData = widgetsNoIcons.find((item) => item.widget === 'userLink_G16_01')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        content: (tab.content || []).map((item) => ({
          alt: item.alt,
          link:
            item.link === 'custom'
              ? item.customLink
              : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
          linkTarget: item.linkTarget || '',
        })),
      }));
    } else {
      selectedTabs = userLinkData.map((tab, index) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || index + 1,
        content: (tab.content || []).map((item) => ({
          alt: item.alt,
          link:
            item.link === 'custom'
              ? item.customLink
              : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
          linkTarget: item.linkTarget || '',
        })),
      }));
    }

    return selectedTabs.length > 0
      ? selectedTabs
          .sort((a, b) => a.number - b.number)
          .map((tab) => ({
            id: tab.id,
            label: tab.label,
            content: tab.content.filter((item) => item.alt) || [],
          }))
      : [
          {
            id: 'no-tab',
            label: '탭을 선택해주세요.',
            content: [],
          },
        ];
  }, [props.target]);

  const isNoTab = tabData[0].id === 'no-tab';

  const [activeTab, setActiveTab] = useState(tabData[0]?.id || 'no-tab');
  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some((tab) => tab.id === activeTab);
      if (!isActiveTabValid) setActiveTab(tabData[0].id);
    }
  }, [tabData, activeTab]);

  const isTabRendered =
    (sectionWidth >= 1480 && ['w-25'].includes(columnWidthClass)) ||
    (sectionWidth < 1480 && sectionWidth >= 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 380;

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isTabRendered, tabData, isNoTab);

  return (
    <div className={`userLink_G16_01 ${columnWidthClass || ''} ${isTabRendered ? 'tab-mode' : ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 탭이 없습니다.</div>
      ) : (
        <>
          <div className="title-group">
            <h2>
              <span>{titlePoint}</span>
              {titleNormal}
            </h2>
          </div>
          {isTabRendered ? (
            <>
              {/* 탭 버튼 그룹 */}
              <div className="tab-btn-group">
                <div className="swiper-wrap" ref={swiperWrapRef}>
                  <Swiper
                    slidesPerView={'auto'}
                    freeMode={true}
                    modules={[FreeMode]}
                    onSwiper={(swiper) => (swiperRef.current = swiper)}
                  >
                    {tabData.map((tab, index) => (
                      <SwiperSlide key={tab.id} className={`${tab.id} ${activeTab === tab.id ? 'active' : ''}`}>
                        <button type="button" onClick={() => handleTabClick(tab.id, index, setActiveTab, swiperRef)}>
                          <span>{tab.label}</span>
                        </button>
                      </SwiperSlide>
                    ))}
                  </Swiper>
                </div>
              </div>

              {/* 탭 콘텐츠 그룹 */}
              <div className="content-group">
                {tabData.map(
                  (tab) =>
                    activeTab === tab.id && (
                      <div key={tab.id} className={`tab-content ${tab.id} active`}>
                        {tab.content.length > 0 ? (
                          <ul className={`tab-${tab.id}`}>
                            {tab.content.map((item, index) => (
                              <li key={`${tab.id}-${index}`}>
                                <a
                                  href={item.link || ''}
                                  {...(item.linkTarget === '_blank' && {
                                    target: '_blank',
                                    rel: 'noopener noreferrer',
                                    title: '새 창 열림',
                                  })}
                                >
                                  {item.alt}
                                </a>
                              </li>
                            ))}
                          </ul>
                        ) : (
                          <div className="no-data">등록된 게시물이 없습니다.</div>
                        )}
                      </div>
                    )
                )}
              </div>
            </>
          ) : (
            // 탭 클릭 X 모드
            <div className="content-wrap">
              {tabData.map((tab) => (
                <dl key={tab.id} className={`tab-${tab.id}`}>
                  <dt>
                    <p className="span-wrap">{tab.label}</p>
                  </dt>
                  <dd className="content-group">
                    {tab.content.length > 0 ? (
                      <ul className={`tab-${tab.id}`}>
                        {tab.content.map((item, index) => (
                          <li key={`${tab.id}-${index}`}>
                            <a
                              href={item.link || ''}
                              {...(item.linkTarget === '_blank' && {
                                target: '_blank',
                                rel: 'noopener noreferrer',
                                title: '새 창 열림',
                              })}
                            >
                              {item.alt}
                            </a>
                          </li>
                        ))}
                      </ul>
                    ) : (
                      <div className="no-data">등록된 바로가기가 없습니다.</div>
                    )}
                  </dd>
                </dl>
              ))}
            </div>
          )}
        </>
      )}
    </div>
  );
}
