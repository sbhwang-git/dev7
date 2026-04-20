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
import { widgetsIcons } from '@/components/Builder/config';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { subTitle1, subTitle2, subTitle3, subTitle4 } = props;

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgb' }),
      colorActiveBackground: convertColor(props.colorActiveBackground, { format: 'rgb' }),
      colorActiveText: convertColor(props.colorActiveText, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorText, props.colorActiveBackground, props.colorActiveText]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorBackground) {
        element.style.setProperty('--colorBackground', colors.colorBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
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

  const widgetDataItem = useMemo(() => {
    let items = [];
    if (!props.target || !Array.isArray(props.target)) {
      let widgetType = 'link_T10_B1_02';

      switch (props.theme) {
        case 'theme-01':
        case 'theme-02':
        case 'theme-03':
        case 'theme-04':
          widgetType = 'link_T10_B1_02';
          break;
        case 'theme-05':
        case 'theme-06':
        case 'theme-07':
        case 'theme-08':
          widgetType = 'link_T10_C1_02';
          break;
        default:
          widgetType = 'link_T10_B1_02';
          break;
      }

      items = widgetsIcons.find((item) => item.widget === widgetType)?.icons || [];
    } else {
      items = props.target.map((item) => {
        const link =
          item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
        return {
          src: item.src || '',
          alt: item.alt || '',
          link: link,
          linkTarget: item.linkTarget || '',
        };
      });
    }
    return items.filter((item) => item.src && item.alt);
  }, [props.target, props.theme]);

  const validItems = widgetDataItem.filter((item) => item.src && item.alt);

  const isType2 = (sectionWidth > 1280 && ['w-25', 'w-33'].includes(columnWidthClass)) || sectionWidth <= 480;

  return (
    <div className={`link_T10_B1_02 ${columnWidthClass || ''} ${isType2 ? 'type2' : ''}`} ref={widgetRef}>
      <h2 className="hid">바로가기</h2>
      {validItems.length > 0 ? (
        <ul>
          {validItems.map((item, index) => (
            <li key={index}>
              <a href={item.link} className="link-wrap" {...(item.linkTarget === '_blank' && { target: item.linkTarget, title: '새 창 열기' })}>
                <p className="txt">
                  <span className="title">{item.alt}</span>
                  {index === 0 && subTitle1 && <span className="subTitle">{subTitle1}</span>}
                  {index === 1 && subTitle2 && <span className="subTitle">{subTitle2}</span>}
                  {index === 2 && subTitle3 && <span className="subTitle">{subTitle3}</span>}
                  {index === 3 && subTitle4 && <span className="subTitle">{subTitle4}</span>}
                </p>
                <p className="img">
                  <img src={item.src} alt="" />
                </p>
              </a>
            </li>
          ))}
        </ul>
      ) : (
        <div className="no-data">등록된 바로가기가 없습니다.</div>
      )}
    </div>
  );
}
