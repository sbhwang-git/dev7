import React, { useRef, useMemo, useEffect } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { convertColor } from '@/components/Builder/Utils/color';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, subTitle, video, description } = props;

  const colors = useMemo(() => ({
    colorTextBackground: convertColor(props.colorTextBackground, { format: 'rgba' }),
    colorText: convertColor(props.colorText, { format: 'rgba' }),
  }), [props.colorTextBackground, props.colorText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorTextBackground) {
        element.style.setProperty('--colorTextBackground', colors.colorTextBackground);
      }
      if (colors.colorText) {
        element.style.setProperty('--colorText', colors.colorText);
      }
    }
  }, [colors]);

  return (
    <div className={`media_G09 ${columnWidthClass || ''}`} ref={widgetRef}>
      <h2 className="hid">동영상 위젯</h2>
      <div className="video-wrap">
        <video
          src={video?.src || ''}
          controls
          aria-describedby="video-description"
          preload="metadata"
        >
          해당 브라우저가 동영상 재생을 지원하지 않습니다.
        </video>
        <p id="video-description" className="hid">{renderTextWithBreaks(description)}</p>
      </div>
      <div className="content-group">
        <div className="text-group">
          <p className="subTitle">{subTitle}</p>
          <p className="title">{title}</p>
        </div>
        <img src="/static/builder/Widgets/media_G09/image/icon.png" alt="" aria-hidden="true" />
      </div>
    </div>
  );
}
