import React, { useRef, useEffect, useMemo, useState } from 'react';
import { Swiper, SwiperSlide } from 'swiper/react';
import { FreeMode } from 'swiper/modules';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { useSwiperScroll, handleTabClick } from '@/components/Builder/Utils/boardUtils';
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const contentRefs = useRef([]);
  const oneTypeContentRef = useRef(null);
  const [hasScroll, setHasScroll] = useState(false);
  const [hasOneTypeScroll, setHasOneTypeScroll] = useState(false);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const group03_Data = {
    label: props.group_title,
    content: [
      { title: props.title01, description: props.description01 },
      { title: props.title02, description: props.description02 },
      { title: props.title03, description: props.description03 },
    ],
  };
  const colors = useMemo(
    () => ({
      colorBackround: convertColor(props.colorBackround, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgba' }),
      colorActiveDl01: convertColor(props.colorActiveDl01, { format: 'rgba' }),
    }),
    [props.colorBackround, props.colorText, props.colorActiveDl01]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackround) {
        element.style.setProperty('--colorBackground', colors.colorBackround);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
      if (colors.colorActiveDl01) {
        element.style.setProperty('--colorActiveDl01', colors.colorActiveDl01);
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

  // URL 유효성 검증 함수
  const isValidUrl = (url) => {
    if (!url || url.trim() === '') return false;
    try {
      new URL(url);
      return true;
    } catch {
      // 상대 경로나 앵커 링크도 허용
      return url.startsWith('/') || url.startsWith('#') || url.startsWith('?');
    }
  };

  const tabData = useMemo(() => {
    let selectedTabs = [];
    const userLinkData = widgetsIcons.find((item) => item.widget === 'userLink_G12')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      try {
        const parsedTarget = JSON.parse(props.target);
        if (Array.isArray(parsedTarget)) {
          selectedTabs = parsedTarget.map((tab) => ({
            id: tab.id,
            label: tab.label,
            number: tab.number || 0,
            content: (tab.content || []).map((item) => ({
              src: item.src,
              alt: item.alt,
              link:
                item.link === 'custom'
                  ? item.customLink
                  : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
              linkTarget: item.linkTarget || '',
            })),
          }));
        } else {
          selectedTabs = userLinkData;
        }
      } catch (error) {
        selectedTabs = userLinkData;
      }
    } else {
      selectedTabs = userLinkData.map((tab, index) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || index + 1,
        content: (tab.content || []).map((item) => ({
          src: item.src,
          alt: item.alt,
          link:
            item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '',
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
            content: tab.content.filter((item) => item.src && item.alt) || [],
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
      if (!isActiveTabValid && tabData[0]) {
        setActiveTab(tabData[0].id);
      }
    }
  }, [tabData, activeTab]);

  const isOneType =
    (sectionWidth < 1480 && sectionWidth > 1280 && ['w-25', 'w-33', 'w-50', 'w-66'].includes(columnWidthClass)) ||
    (sectionWidth >= 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 1280 && sectionWidth > 1024 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    (sectionWidth <= 1024 && sectionWidth > 768 && ['w-25', 'w-33', 'w-66', 'w-75'].includes(columnWidthClass)) ||
    sectionWidth <= 768;

  useEffect(() => {
    const checkScroll = () => {
      const scrollStates = [false, false];
      contentRefs.current.forEach((content, index) => {
        if (content && index < 2) {
          const hasScroll = content.scrollHeight > content.clientHeight;
          scrollStates[index] = hasScroll;
        }
      });
      setHasScroll(scrollStates);

      if (oneTypeContentRef.current) {
        const hasOneTypeScroll = oneTypeContentRef.current.scrollHeight > oneTypeContentRef.current.clientHeight;
        setHasOneTypeScroll(hasOneTypeScroll);
      }
    };

    setTimeout(checkScroll, 100);

    const handleResize = () => {
      setTimeout(checkScroll, 100);
    };

    window.addEventListener('resize', handleResize);

    const observers = contentRefs.current
      .map((content) => {
        if (!content) return null;
        const observer = new MutationObserver(checkScroll);
        observer.observe(content, {
          childList: true,
          subtree: true,
        });
        return observer;
      })
      .filter(Boolean);

    if (oneTypeContentRef.current) {
      const oneTypeObserver = new MutationObserver(checkScroll);
      oneTypeObserver.observe(oneTypeContentRef.current, {
        childList: true,
        subtree: true,
      });
      observers.push(oneTypeObserver);
    }

    return () => {
      window.removeEventListener('resize', handleResize);
      observers.forEach((observer) => observer.disconnect());
    };
  }, [tabData, isOneType]);

  return (
    <div className={`userLink_G12 ${columnWidthClass || ''} ${isOneType ? 'isOneType' : ''}`} ref={widgetRef}>
      {isNoTab ? (
        <div className="no-data">선택된 탭이 없습니다.</div>
      ) : (
        <>
          {/* OneType */}
          {isOneType ? (
            <>
              <div className="oneType-title-group">
                <span>{tabData[1]?.label || tabData[0]?.label || group03_Data.label || ''}</span>
              </div>
              <div className={`content-group ${hasOneTypeScroll ? 'scroll' : ''}`} ref={oneTypeContentRef}>
                <div className="tab-content">
                  {tabData[0]?.content && tabData[0].content.length > 0 ? (
                    <ul className="item-group01">
                      {tabData[0].content.map((item, index) => (
                        <li key={`item-${index}`}>
                          <a
                            href={isValidUrl(item.link) ? item.link : '#'}
                            {...(item.linkTarget === '_blank' && {
                              target: '_blank',
                              rel: 'noopener noreferrer',
                              title: '새 창 열림',
                            })}
                          >
                            <div className="icon-wrap">
                              <p className="img">
                                <img src={item.src} alt={item.alt} />
                              </p>
                              <span>{item.alt}</span>
                            </div>
                            <i className="xi-check" aria-hidden="true"></i>
                          </a>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <div className="no-data">등록된 게시물이 없습니다.</div>
                  )}
                  {tabData[1]?.content && tabData[1].content.length > 0 ? (
                    <ul className="item-group02">
                      {tabData[1].content.map((item, index) => (
                        <li key={`item-${index}`}>
                          <a
                            href={isValidUrl(item.link) ? item.link : '#'}
                            {...(item.linkTarget === '_blank' && {
                              target: '_blank',
                              rel: 'noopener noreferrer',
                              title: '새 창 열림',
                            })}
                          >
                            <span>{item.alt}</span>
                          </a>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <div className="no-data">등록된 게시물이 없습니다.</div>
                  )}
                  {group03_Data.content.length > 0 && group03_Data.content.some((item) => item.title && item.title.trim() !== '') ? (
                    <ul className="item-group03">
                      {group03_Data.content.map((item, index) => (
                        <li key={`item-${index}`}>
                          <p>{item.title}</p>
                          <span>{item.description}</span>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <div className="no-data">등록된 게시물이 없습니다.</div>
                  )}
                </div>
              </div>
            </>
          ) : (
            //시안 형태
            <>
              {tabData.map((tab, index) => (
                <dl key={tab.id} className={`dl-${(index + 1).toString().padStart(2, 0)}`}>
                  <dt>
                    <span>{tab.label}</span>
                  </dt>
                  <dd
                    className={index <= 1 && hasScroll[index] ? 'scroll' : ''}
                    ref={(el) => {
                      if (index <= 1) {
                        contentRefs.current[index] = el;
                      }
                    }}
                  >
                    {tab.content.length > 0 ? (
                      <ul>
                        {tab.content.map((item, index) => (
                          <li key={`${tab.id}-${index}`} className={`item-${(index + 1).toString().padStart(2, 0)}`}>
                            <a
                              href={isValidUrl(item.link) ? item.link : '#'}
                              {...(item.linkTarget === '_blank' && {
                                target: '_blank',
                                rel: 'noopener noreferrer',
                                title: '새 창 열림',
                              })}
                            >
                              <div className="icon-wrap">
                                <p className="img">
                                  <img src={item.src} alt={item.alt} />
                                </p>
                                <span>{item.alt}</span>
                              </div>
                              {tab.id === 'group01' && <i className="xi-check" aria-hidden="true"></i>}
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
              {group03_Data.content.length > 0 ? (
                <dl className="dl-03">
                  <dt>
                    <div className="dt-wrap">
                      <p className="span-wrap">
                        <span>{group03_Data.label}</span>
                      </p>
                    </div>
                  </dt>
                  <dd>
                    {group03_Data.content.length > 0 && group03_Data.content.some((item) => item.title && item.title.trim() !== '') ? (
                      <ul>
                        {group03_Data.content.map((item, index) => (
                          <li key={`item-${index}`}>
                            <p>{item.title}</p>
                            <span>{item.description}</span>
                          </li>
                        ))}
                      </ul>
                    ) : (
                      <div className="no-data">등록된 바로가기가 없습니다.</div>
                    )}
                  </dd>
                </dl>
              ) : (
                <div className="no-data">등록된 게시물이 없습니다.</div>
              )}
            </>
          )}
        </>
      )}
    </div>
  );
}
