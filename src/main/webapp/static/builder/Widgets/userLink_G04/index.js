import React, { useRef, useEffect, useMemo, useState } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import { widgetsNoIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperWrapRef = useRef(null);
  const swiperRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(() => ({
    colorFirstBackround: convertColor(props.colorFirstBackround, { format: 'rgba' }),
    colorFirstText: convertColor(props.colorFirstText, { format: 'rgba' }),
    colorSecondBackround: convertColor(props.colorSecondBackround, { format: 'rgba' }),
    colorSecondText: convertColor(props.colorSecondText, { format: 'rgba' }),
    colorThirdBackround: convertColor(props.colorThirdBackround, { format: 'rgba' }),
    colorThirdText: convertColor(props.colorThirdText, { format: 'rgba' }),
  }), [props.colorFirstBackround, props.colorFirstText, props.colorSecondBackround, props.colorSecondText, props.colorThirdBackround, props.colorThirdText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorFirstBackround) {
        element.style.setProperty('--colorFirstBackround', colors.colorFirstBackround);
      }
      if (colors.colorFirstText) {
        element.style.setProperty('--colorFirstText', colors.colorFirstText);
      }
      if (colors.colorSecondBackround) {
        element.style.setProperty('--colorSecondBackround', colors.colorSecondBackround);
      }
      if (colors.colorSecondText) {
        element.style.setProperty('--colorSecondText', colors.colorSecondText);
      }
      if (colors.colorThirdBackround) {
        element.style.setProperty('--colorThirdBackround', colors.colorThirdBackround);
      }
      if (colors.colorThirdText) {
        element.style.setProperty('--colorThirdText', colors.colorThirdText);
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
    const userLinkData = widgetsNoIcons.find((item) => item.widget === 'userLink_G04')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        content: (tab.content || []).map((item) => ({
          alt: item.alt,
          link: item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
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
          link: item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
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
    (sectionWidth >= 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 1024 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768);

  useSwiperScroll(swiperWrapRef, swiperRef, sectionWidth, columnWidthClass, isTabRendered, tabData, isNoTab);

  return (
    <div
      className={`userLink_G04 ${columnWidthClass || ''} ${isTabRendered ? 'tab-mode' : ''}`}
      ref={widgetRef}
    >
      {isNoTab ? (
        <div className="no-data">선택된 탭이 없습니다.</div>
      ) : (
        <>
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
                {tabData.map((tab) => (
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
                ))}
              </div>
            </>
          ) : (
            // 탭 클릭 X 모드
            <>
              {tabData.map((tab) => (
                <dl key={tab.id} className={`tab-${tab.id}`}>
                  <dt>
                    <div className="dt-wrap">
                      {tab.id === 'group01' && (
                        <img src="/static/builder/Widgets/userLink_G04/image/icon_title_01.png" alt="" />
                      )}
                      {tab.id === 'group02' && (
                        <img src="/static/builder/Widgets/userLink_G04/image/icon_title_02.png" alt="" />
                      )}
                      {tab.id === 'group03' && (
                        <img src="/static/builder/Widgets/userLink_G04/image/icon_title_03.png" alt="" />
                      )}
                      <p className="span-wrap"><span>{tab.label}</span></p>
                    </div>
                  </dt>
                  <dd className='content-group'>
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
            </>
          )}
        </>
      )}
    </div>
  );
}