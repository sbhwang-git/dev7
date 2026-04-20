import React, { useRef, useState, useEffect, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { handleTabClick } from '@/components/Builder/Utils/boardUtils';
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const swiperTabRef = useRef(null);
  const swiperContentRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const [activeTab, setActiveTab] = useState('group01');

  const { title } = props;

  const colors = useMemo(() => ({
    colorActiveBackground: convertColor(props.colorActiveBackground, { format: 'rgb' }),
    colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
  }), [props.colorActiveBackground, props.colorActiveText]);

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
    const userLinkData = widgetsIcons.find((item) => item.widget === 'userLink_G03_01')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        content: (tab.content || []).map((item) => ({
          src: item.src,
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
          src: item.src,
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

  useEffect(() => {
    if (tabData.length > 0) {
      const isActiveTabValid = tabData.some((tab) => tab.id === activeTab);
      if (!isActiveTabValid) {
        setActiveTab(tabData[0].id);
      }
    }
  }, [tabData, activeTab]);

  const isType2 =
    (sectionWidth > 1280 && ['w-25', 'w-33', 'w-50'].includes(columnWidthClass)) ||
    (sectionWidth <= 768);

  return (
    <div className={`userLink_G03_01 ${columnWidthClass || ''} ${isType2 ? 'type2' : 'type1'}`} ref={widgetRef}>
      <div className="title-group">
        <p className="title">{title}</p>
        <div className="tab-btn-wrap">
          <ul>
            {tabData.map((tab) => (
              <li key={tab.id} className={activeTab === tab.id ? 'active' : ''}>
                <button type="button" onClick={() => {
                  handleTabClick(tab.id, null, setActiveTab, swiperTabRef);
                  if (swiperContentRef.current) {
                    swiperContentRef.current.slideTo(0, 0);
                  }
                }}>
                  <span>{tab.label}</span>
                </button>
              </li>
            ))}
          </ul>
        </div>
      </div>
      <div className="tab-con-wrap">
        {(() => {
          const activeTabData = tabData.find((tab) => tab.id === activeTab) || tabData[0];

          return (
            <>
              {activeTabData.content.length > 0 ? (
                <ul>
                  {activeTabData.content.map((item, index) => (
                    <li key={index}>
                      <a
                        href={item.link}
                        className="link-wrap"
                        {...(item.linkTarget === '_blank' && { target: '_blank', rel: 'noopener noreferrer', title: '새 창 열림' })}
                      >
                        <p className="img"><img src={item.src} alt={item.alt} /></p>
                        <p className="txt">{item.alt}</p>
                      </a>
                    </li>
                  ))}
                </ul>
              ) : (
                <div className="no-data">데이터가 없습니다.</div>
              )}
            </>
          );
        })()}
      </div>
    </div>
  );
}