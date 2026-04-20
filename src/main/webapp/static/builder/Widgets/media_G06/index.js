import React, { useRef, useMemo, useEffect } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { convertColor } from '@/components/Builder/Utils/color';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, description, goto, video } = props;

  const colors = useMemo(() => ({
    colorMoreBackground: convertColor(props.colorMoreBackground, { format: 'rgba' }),
    colorMoreText: convertColor(props.colorMoreText, { format: 'rgba' }),
  }), [props.colorMoreBackground, props.colorMoreText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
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
    <div className={`media_G06 ${columnWidthClass || ''}`} ref={widgetRef}>
      <h2 className="hid">동영상 위젯</h2>
      <div className="content-group">
        <div className="video-wrap">
          <video
            src={video?.src || ''}
            controls
            aria-describedby="video-description"
            preload="metadata"
          >
            해당 브라우저가 동영상 재생을 지원하지 않습니다.
          </video>
        </div>
        <p id="video-description" className="hid">{renderTextWithBreaks(description)}</p>
        <p className="title">{title}</p>
      </div>
      {(linkData.link && goto) && (
        <a
          href={linkData.link || ''}
          {...(linkData.linkTarget === '_blank' && { target: linkData.linkTarget })}
          className="btn-link"
        >
          <span>{goto}</span>
          <i className="ri-arrow-right-s-line" aria-hidden="true"></i>
        </a>
      )}
    </div>
  );
}
