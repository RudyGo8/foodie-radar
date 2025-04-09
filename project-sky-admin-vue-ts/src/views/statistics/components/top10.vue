<template>
  <div class="container top10">
    <h2 class="homeTitle">销量排名TOP10</h2>
    <div class="charBox">
      <div id="top" style="width: 100%; height: 380px"></div>
    </div>
  </div>
</template>

<script lang="ts">
import { Component, Vue, Prop, Watch } from 'vue-property-decorator'
import * as echarts from 'echarts'
@Component({
  name: 'Top',
})
export default class extends Vue {
  @Prop() private top10data!: any
  @Watch('top10data')
  getData() {
    this.$nextTick(() => {
      this.initChart()
    })
  }
  initChart() {
    type EChartsOption = echarts.EChartsOption
    const chartDom = document.getElementById('top') as any
    const myChart = echarts.init(chartDom)
    var option: any
    option = {
      tooltip: {
        trigger: 'axis',
        backgroundColor: '#fff', //背景颜色（此时为默认色）
        borderRadius: 2, //边框圆角
        textStyle: {
          color: '#333', //字体颜色
          fontSize: 12, //字体大小
          fontWeight: 300,
        },
      },
      grid: {
        top: '-10px',
        left: '0',
        right: '0',
        bottom: '0',
        containLabel: true,
      },
      xAxis: {
        show: false,
      },
      yAxis: {
        //   隐藏y轴坐标轴
        axisLine: {
          show: false,
        },
        // 隐藏y轴刻度线
        axisTick: {
          show: false,
          alignWithLabel: true,
        },
        type: 'category',
        // interval: 100,
        axisLabel: {
          textStyle: {
            color: '#666',
            fontSize: '12px',
          },
          // formatter: "{value} ml",//单位
        },
        data: this.top10data.nameList,
      },
      series: [{
  data: this.top10data.numberList,
  type: 'bar',
  showBackground: true,
  backgroundStyle: {
    color: '#F3F4F7',
  },
  barWidth: 20,
  barGap: '80%',
  barCategoryGap: '80%',
  itemStyle: {
    emphasis: {
      barBorderRadius: 30,
    },
    normal: {
      barBorderRadius: [0, 10, 10, 0],
      color: new echarts.graphic.LinearGradient( // 新渐变色
        1, 0, 0, 0,
        [
          { offset: 0, color: '#3B82F6' },  // 起始色：深海蓝
          { offset: 1, color: '#60A5FA' }   // 终止色：天空蓝
        ]
      ),
      label: {
        show: true,
        formatter: '{@score}',
        color: '#FFF',  // 标签改为白色提升对比度
        position: ['8', '5'],
        fontSize: 12    // 增加字号定义
      }
    }
  }
}]

    }
    option && myChart.setOption(option)
  }
}
</script>
