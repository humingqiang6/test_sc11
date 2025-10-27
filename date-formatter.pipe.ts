import { Pipe, PipeTransform } from '@angular/core';

/**
 * 自定义日期格式化管道
 * 使用示例: {{ dateValue | dateFormatter:'yyyy-MM-dd' }}
 */
@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  transform(value: any, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    // 验证日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式化字符串处理日期
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();

    // 替换格式化字符串中的占位符
    let formattedDate = format;
    
    // 年份替换
    formattedDate = formattedDate.replace(/yyyy/g, year.toString());
    formattedDate = formattedDate.replace(/yy/g, year.toString().slice(-2));
    
    // 月份替换
    formattedDate = formattedDate.replace(/MM/g, month.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/M/g, month.toString());
    
    // 日期替换
    formattedDate = formattedDate.replace(/dd/g, day.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/d/g, day.toString());
    
    // 小时替换
    formattedDate = formattedDate.replace(/HH/g, hours.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/H/g, hours.toString());
    
    // 分钟替换
    formattedDate = formattedDate.replace(/mm/g, minutes.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/m/g, minutes.toString());
    
    // 秒替换
    formattedDate = formattedDate.replace(/ss/g, seconds.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/s/g, seconds.toString());

    return formattedDate;
  }
}