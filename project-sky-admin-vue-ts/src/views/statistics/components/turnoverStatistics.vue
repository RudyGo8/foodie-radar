<template>
  <div class="container">
    <h2 class="homeTitle">营业额统计</h2>
    <div class="charBox">
      <div id="main" style="width: 100%; height: 320px"></div>
      <ul class="orderListLine turnover">
        <li>营业额(元)</li>
      </ul>
    </div>
  </div>
</template>

<script lang="ts">
import { Component, Vue, Prop, Watch } from 'vue-property-decorator'
import * as echarts from 'echarts'
@Component({
  name: 'TurnoverStatistics',
})
export default class extends Vue {
  @Prop() private turnoverdata!: any
  @Watch('turnoverdata')
  getData() {
    this.$nextTick(() => {
      this.initChart()
    })
  }
  initChart() {
    type EChartsOption = echarts.EChartsOption
    const chartDom = document.getElementById('main') as any
    const myChart = echarts.init(chartDom)

    var option: any
    option = {
      // title: {
      //   text: '营业额(元)',
      //   top: 'bottom',
      //   left: 'center',
      //   textAlign: 'center',
      //   textStyle: {
      //     fontSize: 12,
      //     fontWeight: 'normal',
      //   },
      // },
      tooltip: {
        trigger: 'axis',
      },
      grid: {
        top: '5%',
        left: '10',
        right: '50',
        bottom: '12%',
        containLabel: true,
      },
// 修改后的 xAxis 配置
xAxis: {
  type: 'category',
  boundaryGap: false,
  axisLabel: {
    textStyle: {
      color: '#999', // 改为浅灰色坐标标签
      fontSize: '12px',
    },
  },
  axisLine: {
    lineStyle: {
      color: '#E0E3E8', // 改为更浅的轴线颜色
      width: 1,
    },
  },
  axisTick: { // 新增坐标刻度线配色
    lineStyle: {
      color: '#E0E3E8',
    }
  },
  data: this.turnoverdata.dateList,
},

// 修改后的 yAxis 配置
yAxis: [
  {
    type: 'value',
    min: 0,
    axisLabel: {
      textStyle: {
        color: '#999', // 与x轴标签统一颜色
        fontSize: '12px',
      }
    },
    axisLine: { // 新增y轴线显示
      show: true,
      lineStyle: {
        color: '#E0E3E8',
        width: 1,
      }
    },
    axisTick: {
      lineStyle: {
        color: '#E0E3E8',
      }
    },
    splitLine: { // 网格线配色优化
      lineStyle: {
        color: '#F0F2F5', // 更浅的网格线
        type: 'dashed'
      }
    }
  }
],

series: [
  {
    name: '营业额',
    type: 'line',
    smooth: true,
    showSymbol: false,
    symbolSize: 10,
    itemStyle: {
      normal: {
        color: '#4CAF50', // 🔄 主色改为清爽的绿色（原#F29C1B）
        lineStyle: {
          color: '#4CAF50', // 🔄 折线颜色与主色统一
          width: 2,         // 适当增加线宽
        }
      },
      emphasis: {          // 高亮状态优化
        color: '#FFFFFF',  // 圆点填充色保持白色
        borderWidth: 3,    // 减少边框宽度
        borderColor: '#4CAF50' // 🔄 边框色与主色一致
      }
    },
    areaStyle: {           // 新增面积渐变效果（可选）
      color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
        { offset: 0, color: '#4CAF5066' }, // 60%透明度
        { offset: 1, color: '#4CAF5000' }  // 完全透明
      ])
    },
    data: this.turnoverdata.turnoverList,
  }
]

    }
    option && myChart.setOption(option)
  }
}
</script>
