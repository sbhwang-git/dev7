import { useRef, useEffect, useMemo } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, subTitle } = props;

  const colors = useMemo(
    () => ({
      colorBackground: convertColor(props.colorBackground, { format: 'rgb' }),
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
    <div className={`custom_T11_B1_03 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a href={linkData.link || ''} {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })} className="box-wrap">
        <div className="txt-group">
          <div className="top">
            <p className="title">{title}</p>
            <p className="subTitle">{subTitle}</p>
          </div>
          <p className="more" aria-hidden="true">
            <i className="ri-arrow-right-line" aria-hidden="true"></i>
          </p>
        </div>
        <div className="img" aria-hidden="true">
          <img src="/static/builder/Widgets/custom_T11_B1_03/image/icon.png" alt="" />
        </div>
      </a>
    </div>
  );
}
