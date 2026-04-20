import { useState, useRef, useMemo, useCallback, useEffect } from 'react';
import { convertColor } from '@/components/Builder/Utils/color';
import { useWidth } from '@/components/Builder/Utils/useWidth';
import { todayMeal } from '@/components/Builder/actions/server';
import useFetchGalleryData from '@/components/Builder/hooks/useFetchGalleryData';

export default function Widget(props) {
  const [mealLink, setMealLink] = useState('');
  const widgetRef = useRef(null);
  const { columnWidthClass, sectionWidth } = useWidth(widgetRef);
  const { titleMeal, descriptionMeal, titleGallery, descriptionGallery } = props;
  let boardData = useFetchGalleryData(props.targetGallery);
  if (!props.targetGallery) {
    boardData = [{
      ...boardData.find((menu) => menu.id === 'menu1'),
      content: boardData.find((menu) => menu.id === 'menu1')?.content
    }];
  }
  const boardLink = boardData[0]?.link || '';

  const colors = useMemo(() => ({
    colorLeftBackground: convertColor(props.colorLeftBackground, { format: 'rgba' }),
    colorLeftText: convertColor(props.colorLeftText, { format: 'rgba' }),
    colorRightBackground: convertColor(props.colorRightBackground, { format: 'rgba' }),
    colorRightText: convertColor(props.colorRightText, { format: 'rgba' }),
  }), [props.colorLeftBackground, props.colorLeftText, props.colorRightBackground, props.colorRightText]);

  useEffect(() => {
    const element = widgetRef.current;
    if (element) {
      if (colors.colorLeftBackground) {
        element.style.setProperty('--colorLeftBackground', colors.colorLeftBackground);
      }
      if (colors.colorLeftText) {
        element.style.setProperty('--colorLeftText', colors.colorLeftText);
      }
      if (colors.colorRightBackground) {
        element.style.setProperty('--colorRightBackground', colors.colorRightBackground);
      }
      if (colors.colorRightText) {
        element.style.setProperty('--colorRightText', colors.colorRightText);
      }
    }
  }, [colors]);

  const fetchMealData = useCallback(async () => {
    if (props.sysId) {
      const resMeal = await todayMeal(props.sysId);
      if (resMeal) {
        setMealLink(resMeal.menuUrl);
      }
    } else {
      setMealLink('');
    }
  }, [props.sysId]);

  useEffect(() => {
    fetchMealData();
  }, [fetchMealData]);

  return (
    <div className={`custom_T06_B1 ${columnWidthClass || ''}`} ref={widgetRef}>
      <a
        href={mealLink} // 식단 링크
        className="item-wrap left"
      >
        <div className="img-wrap"></div>
        <div className="txt-wrap">
          <p className="title">{titleMeal}</p>
          <p className="description">{descriptionMeal}</p>
        </div>
      </a>
      <a href={boardLink} className="item-wrap right">
        <div className="img-wrap"></div>
        <div className="txt-wrap">
          <p className="title">{titleGallery}</p>
          <p className="description">{descriptionGallery}</p>
        </div>
      </a>
    </div>
  );
}