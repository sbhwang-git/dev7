/*


- 폴더에 아이콘 넣을 때, 아이콘들의 사이즈들을 150px으로 통일


- 아이콘 추가 기능 고려해서 hover, focus 시 아이콘 변화 주지 X

  : 아이콘 감싸고 있는 박스에 변화를 주는 방식으로 hover, focus 효과 삽입

  : 디자인이 그러할 경우, 디자이너에게 수정 요청


- 25~100% 단 내에서 디자인이

  : 깨지지 않으면 : 디자인 그대로 유지 (텍스트 2줄도 필수 체크)

  : 깨지면
  
    1) 텍스트로 출력 (모바일 화면에서의 레이아웃01 바로가기 위젯 참고)
    
    2) 슬라이더로 출력 (레이아웃02 바로가기 위젯 참고)

    3) 모두 해당 안 되면 디자이너에게 디자인 요구


*/

import React, { useRef, useEffect, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { widgetsNoIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const colors = useMemo(
    () => ({
      colorArrow: convertColor(props.colorArrow, { format: 'rgba' }),
      colorArrowBg: convertColor(props.colorArrowBg, { format: 'rgba' }),    
    }),
    [props.colorArrow, props.colorArrowBg]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorArrow) {
        element.style.setProperty('--colorArrow', colors.colorArrow);
      }
      if (colors.colorArrowBg) {
        element.style.setProperty('--colorArrowBg', colors.colorArrowBg);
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
     {
      id: 'menu7',
      label: '메뉴7',
      link: '',
    },
    {
      id: 'menu8',
      label: '메뉴8',
      link: '',
    },
    {
      id: 'menu9',
      label: '메뉴9',
      link: '',
    },
    {
      id: 'menu10',
      label: '메뉴10',
      link: '',
    },
  ];

  const widgetDataItem = useMemo(() => {
    let items = [];
    if (!props.target || !Array.isArray(props.target)) {
      items = widgetsNoIcons.find((item) => item.widget === 'link_G02_03')?.icons || [];
    } else {
      items = props.target.map((item) => {
        const link =
          item.link === 'custom'
            ? item.customLink
            : widgetDataMenu.find((menu) => menu.id === item.link)?.link ||
              item.link ||
              '';
        return {
          alt: item.alt || '',
          link: link,
          linkTarget: item.linkTarget || '',
        };
      }).filter((item) => item.alt);
    }
    return items;
  }, [props.target]);

  const validItems = Array.isArray(props.target) ? widgetDataItem : widgetDataItem;

  const isTypeText = sectionWidth > 1280 && ['w-25'].includes(columnWidthClass);
  const isTypeIcon = sectionWidth <= 1280 && sectionWidth > 768 && ['w-50', 'w-100'].includes(columnWidthClass);

  return (
    <div
      className={`link_G02_03 ${columnWidthClass || ''} ${isTypeText ? 'isTypeText' : ''} ${isTypeIcon ? 'isTypeIcon' : ''}`}
      ref={widgetRef}
    >
      {validItems && validItems.length > 0 ? (
        Array.isArray(props.target) ? (
          <ul>
            {validItems.map((item, index) => (
              <li key={index}>
                <a
                  href={item.link}
                  className="link-wrap"
                  {...(item.linkTarget === '_blank' && { target: item.linkTarget })}
                >
                  <p className="txt">
                    <span>{item.alt}</span>
                  </p>
                  <span className="ico">
                    <i className="ri-arrow-right-line" aria-hidden="true"></i>
                  </span>
                </a>
              </li>
            ))}
          </ul>
        ) : (
          validItems.map((group, groupIndex) => (
            <div key={groupIndex} className="link-group">
              {group.label && <span className="group-title">{group.label}</span>}
              <ul>
                {group.content
                  .filter((item) => item.alt)
                  .map((item, index) => (
                    <li key={index}>
                      <a
                        href={item.link}
                        className="link-wrap"
                        {...(item.linkTarget === '_blank' && { target: item.linkTarget })}
                      >
                        <p className="txt">
                          <span>{item.alt}</span>
                        </p>
                        <span className="ico">
                          <i className="ri-arrow-right-line" aria-hidden="true"></i>
                        </span>
                      </a>
                    </li>
                  ))}
              </ul>
            </div>
          ))
        )
      ) : (
        <div className="no-data">등록된 바로가기가 없습니다.</div>
      )}
    </div>
  );
}
