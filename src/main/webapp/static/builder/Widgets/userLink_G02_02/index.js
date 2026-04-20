import React, { useRef, useMemo, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { widgetsNoIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(() => ({
    colorActiveBackground: convertColor(props.colorActiveBackground, { format: 'rgba' }),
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
    const userLinkData = widgetsNoIcons.find((item) => item.widget === 'userLink_G02_02')?.icons || [];

    if (typeof props.target === 'string' && props.target.startsWith('[')) {
      selectedTabs = JSON.parse(props.target).map((tab) => ({
        id: tab.id,
        label: tab.label,
        number: tab.number || 0,
        src: tab.src,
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
        src: tab.src,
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
          src: tab.src,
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

  return (
    <div className={`userLink_G02_02 ${columnWidthClass || ''}`} ref={widgetRef} >
      {tabData.length > 0 ? (
        tabData.map((tab) => (
          <>
            <div className="tab-wrap">
              <div className="tab-title"><span>{tab.label}</span></div>
              <div className="tab-content">
                {tab.content.length > 0 ? (
                  <ul>
                    {tab.content.map((item, index) => (
                      <li key={index}>
                        <a href={item.link} target={item.linkTarget} title={item.linkTarget === '_blank' ? '새 창 열림' : undefined}>
                          <span>{item.alt}</span>
                          <i className="xi-arrow-right" aria-hidden="true"></i>
                        </a>
                      </li>
                    ))}
                  </ul>
                ) : (
                  <div className="no-data">데이터가 없습니다.</div>
                )}
              </div>
            </div>
          </>
        ))
      ) : (
        <div className="no-data">데이터가 없습니다.</div>
      )}
    </div>
  );
}