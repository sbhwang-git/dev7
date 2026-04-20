import { useRef, useMemo, useEffect } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { convertColor } from '@/components/Builder/Utils/color';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { subTitle, title, linkText } = props;

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgba' }),
      colorText: convertColor(props.colorText, { format: 'rgb' }),
      colorMoreBackground: convertColor(props.colorMoreBackground, { format: 'rgba' }),
      colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
    }),
    [props.colorBackground, props.colorText, props.colorMoreBackground, props.colorMoreText]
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
      if (colors.colorMoreBackground) {
        element.style.setProperty('--colorMoreBackground', colors.colorMoreBackground);
      }
      if (colors.colorMoreText) {
        element.style.setProperty('--colorMoreText', colors.colorMoreText);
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

  const linkData = useMemo(() => {
    const item = props.target || {};
    const link =
      item.link === 'custom' ? item.customLink : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
    return {
      link: link,
      linkTarget: item.linkTarget || '_self',
    };
  }, [props.target]);

  return (
    <div className={`custom_T11_B1_01 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a href={linkData.link || ''} {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })} className="box-wrap">
        <div className="txt-group">
          <div className="top">
            <p className="subTitle">{subTitle}</p>
            <p className="title">{title}</p>
          </div>
          <p className="linkText">
            <span className="text">{linkText}</span>
            <span className="arrow" aria-hidden="true">
              <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
            </span>
          </p>
        </div>
        <img src="/static/builder/Widgets/custom_T11_B1_01/image/icon.png" alt="" aria-hidden="true" />
      </a>
    </div>
  );
}
