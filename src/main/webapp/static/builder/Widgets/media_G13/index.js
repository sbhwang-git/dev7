import React, { useRef } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { renderTextWithBreaks } from '@/components/Builder/Utils/textUtils';

export default function Widget(props) {
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { title, video, description } = props;

  return (
    <div className={`media_G13 ${columnWidthClass || ''}`} ref={widgetRef}>
      <h2>{title}</h2>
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
    </div>
  );
}
