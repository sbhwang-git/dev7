import { useState, useRef, useCallback, useEffect } from 'react';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { latestGallery } from '@/components/Builder/actions/server';

export default function Widget(props) {
  const [boardData, setBoardData] = useState([]);
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);

  const { titleMeal, descriptionMeal, titleGallery, descriptionGallery } = props;

  const fetchBoardData = useCallback(async () => {
    if (props.targetGallery) {
      const res = await latestGallery(props.targetGallery); // 게시물 최대 갯수
      if (res && res.recentList && res.recentList[props.targetGallery]) {
        const data = res.recentList[props.targetGallery];
        setBoardData({
          id: props.targetGallery,
          link: data.menuUrl || '',
        });
      }
    }
  }, [props.targetGallery]);

  useEffect(() => {
    fetchBoardData();
  }, [fetchBoardData]);

  const link = boardData.link || '';

  return (
    <div className={`link_T06_B1_02 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a
        href="" // 식단 링크
        className="item-wrap left"
      >
        <div className="img-wrap">
          <img src="/static/builder/Widgets/link_T06_B1_02/image/meal_01.png" alt="" aria-hidden="true" />
        </div>
        <div className="txt-wrap">
          <p className="title">{titleMeal}</p>
          <p className="description">{descriptionMeal}</p>
        </div>
      </a>
      <a href={link} className="item-wrap right">
        <div className="img-wrap">
          <img src="/static/builder/Widgets/link_T06_B1_02/image/meal_02.png" alt="" aria-hidden="true" />
        </div>
        <div className="txt-wrap">
          <p className="title">{titleGallery}</p>
          <p className="description">{descriptionGallery}</p>
        </div>
      </a>
    </div>
  );
}