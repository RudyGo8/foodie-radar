package com.sky.service;

import com.sky.vo.OrderReportVO;
import com.sky.vo.SalesTop10ReportVO;
import com.sky.vo.TurnoverReportVO;
import com.sky.vo.UserReportVO;
import org.springframework.stereotype.Service;

import javax.servlet.http.HttpServletResponse;
import java.time.LocalDate;


public interface ReportService {
    /*
    * @description: 营业额统计
    * @param begin
    * @param end
     */
    TurnoverReportVO getTurnoverStatistics(LocalDate begin, LocalDate end);

    /*
    * @description: 用户统计
    * @param begin
    * @param end
     */
    UserReportVO getUserStatistics(LocalDate begin, LocalDate end);

    /*
    * @description: 订单统计
    * @param begin
    * @param end
     */
    OrderReportVO getOrderStatistics(LocalDate begin, LocalDate end);

    /*
    * @description: 销量排名top10
    * @param begin
    * @param end
     */
    SalesTop10ReportVO getSalesTop10(LocalDate begin, LocalDate end);

    /**
     * 导出近30天的运营数据报表
     * @param response
     **/
    void exportBusinessData(HttpServletResponse response);
}
