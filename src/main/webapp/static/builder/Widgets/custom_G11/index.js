import { useRef, useMemo, useEffect } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { convertColor } from '@/components/Builder/Utils/color';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { image, title, date, linkText } = props;

  // image가 객체인 경우 src를 추출, 문자열인 경우 그대로 사용
  const imageSrc = typeof image === 'object' && image !== null ? image.src : image;
  const imageAlt = typeof image === 'object' && image !== null ? image.alt : title;

  const colors = useMemo(
    () => ({
      colorLink: convertColor(props.colorLink, { format: 'rgb' }),
    }),
    [props.colorLink]
  );

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorLink) {
        element.style.setProperty('--colorLink', colors.colorLink);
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
      item.link === 'custom'
        ? item.customLink
        : widgetDataMenu.find((menu) => menu.id === item.link)?.link || item.link || '';
    return {
      link: link,
      linkTarget: item.linkTarget || '_self',
    };
  }, [props.target]);

  return (
    <div className={`custom_G11 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a href={linkData.link || ''} {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })} className="link-wrap">
        <div className="txt-wrap">
          <div className="top">
            <p className="title">{title}</p>
            <p className="date"><i className="ri-time-line" aria-hidden="true"></i><span>{date}</span></p>
          </div>
          <p className="bottom">
            <span>{linkText}</span><i className="ri-external-link-line" aria-hidden="true"></i>
          </p>
        </div>
        <div className="img-wrap">
          {imageSrc && imageSrc !== '' ? (
            <img src={imageSrc} alt={imageAlt} />
          ) : (
            <img src="/static/builder/Widgets/common/no_image.png" alt={title} className="no-image" />
          )}
        </div>
      </a>
    </div>
  );
}
