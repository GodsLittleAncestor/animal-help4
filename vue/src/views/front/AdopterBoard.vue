<template>
  <div class="adopter-board" ref="board">
    <!-- 轮播图 -->
    <div class="board-carousel">
      <el-carousel height="180px" indicator-position="none" arrow="never" :interval="2000">
        <el-carousel-item v-for="(img, i) in carouselImgs" :key="i">
          <div class="carousel-slide" :style="{ backgroundImage: 'url(' + img.img + ')' }">
            <div class="carousel-mask"></div>
            <p class="carousel-text">{{ img.text }}</p>
          </div>
        </el-carousel-item>
      </el-carousel>
    </div>

    <!-- 头部 -->
    <div class="board-header">
      <span class="heart-icon" ref="heartIcon">❤️</span>
      <span>领养者榜单</span>
    </div>

    <!-- 榜单 -->
    <div class="board-list">
      <div class="board-item" v-for="(item, i) in list" :key="i" :style="{ animationDelay: (0.3 + i * 0.08) + 's' }">
        <span class="rank" :class="'rank-' + (i + 1)">{{ i + 1 }}</span>
        <img :src="item.avatar" class="avatar" @error="e => e.target.style.display='none'">
        <div class="info">
          <div class="info-left">
            <span class="name">{{ item.name }} <span class="count">· {{ item.count }}只</span></span>
            <span class="loc">{{ item.location }}</span>
          </div>
          <span class="msg">{{ item.msg }}</span>
        </div>
      </div>
    </div>

    <!-- 底部 -->
    <div class="board-footer">
      <span class="more-link" @click="$router.push('/front/adopt')">查看更多</span>
    </div>

    <!-- 领养统计图 -->
    <div class="chart-wrap" ref="chartWrap"></div>

    <!-- 猫咪冷知识 -->
    <div class="cat-facts">
      <div class="fact-label">🐾 猫咪冷知识</div>
      <div class="fact-text" ref="factText">{{ currentFact }}</div>
    </div>

    <!-- 环绕标语 -->
    <div class="board-slogan">以爱领养，温柔相伴每一只小生命</div>
  </div>
</template>

<script>
import gsap from 'gsap'
import * as echarts from 'echarts'

export default {
  name: "AdopterBoard",
  data() {
    return {
      list: [
        { name: '张女士', count: 3, avatar: '', location: '合肥·蜀山区', msg: '"每只猫都是我的家人"' },
        { name: '李先生', count: 2, avatar: '', location: '合肥·包河区', msg: '"领养是最有爱的选择"' },
        { name: '王同学', count: 2, avatar: '', location: '合肥·庐阳区', msg: '"救助路上永不停歇"' },
        { name: '赵阿姨', count: 1, avatar: '', location: '合肥·瑶海区', msg: '"喂养小区8只流浪猫"' },
        { name: '陈小姐', count: 1, avatar: '', location: '合肥·经开区', msg: '"我的第一只小橘"' },
      ],
      currentFact: '',
      facts: [
        '猫每天要睡 16 个小时，一生中 70% 的时间在睡觉',
        '猫的呼噜声频率在 20-140Hz，能促进骨骼愈合',
        '一对未绝育的猫 7 年可繁衍超过 42 万只后代',
        '猫的鼻子纹路和人的指纹一样独一无二',
        '猫用脸颊蹭人是标记领地的亲密行为',
        '流浪猫平均寿命 2-3 年，家猫可达 15-20 年',
        'TNR 是国际公认最有效的流浪猫治理方式',
        '一只猫能记住超过 100 个人的面孔',
        '猫的耳朵可以 180 度独立旋转',
        '橘猫 80% 是公猫，三花猫几乎全是母猫',
      ],
      factTimer: null,
      carouselImgs: [
        { img: 'http://localhost:9091/file/cat01_cat.jpg', text: '每一个生命\n都值得被温柔以待' },
        { img: 'http://localhost:9091/file/cat05_cat.jpg', text: '给流浪猫一个家\n让爱不再流浪' },
        { img: 'http://localhost:9091/file/cat07_cat.jpg', text: '领养代替购买\n生命因你而改变' },
        { img: 'http://localhost:9091/file/cat09_cat.jpg', text: 'TNR 科学救助\n让社区更美好' },
      ]
    }
  },
  mounted() {
    this.$nextTick(() => this.animateIn())
    this.rotateFacts()
  },
  beforeDestroy() {
    if (this.factTimer) clearInterval(this.factTimer)
  },
  methods: {
    initChart() {
      if (!this.$refs.chartWrap) return
      const chart = echarts.init(this.$refs.chartWrap)
      chart.setOption({
        tooltip: { trigger: 'item' },
        legend: { bottom: 0, textStyle: { fontSize: 10, color: '#776E60' }, itemWidth: 8, itemHeight: 8 },
        series: [{
          type: 'pie',
          radius: ['55%', '78%'],
          center: ['50%', '45%'],
          avoidLabelOverlap: false,
          itemStyle: { borderColor: 'transparent', borderWidth: 2 },
          label: { show: false },
          emphasis: { scaleSize: 8 },
          data: [
            { value: 47, name: '已领养', itemStyle: { color: '#F2A65A' } },
            { value: 23, name: '待领养', itemStyle: { color: '#FFD166' } },
            { value: 15, name: '救助中', itemStyle: { color: '#68B984' } },
          ]
        }]
      })
    },
    rotateFacts() {
      let i = 0
      this.currentFact = this.facts[0]
      this.factTimer = setInterval(() => {
        i = (i + 1) % this.facts.length
        gsap.to(this.$refs.factText, { opacity: 0, duration: .3, onComplete: () => {
          this.currentFact = this.facts[i]
          gsap.to(this.$refs.factText, { opacity: 1, duration: .3 })
        }})
      }, 4000)
    },
    animateIn() {
      // 卡片整体入场
      gsap.from(this.$refs.board, { x: 40, opacity: 0, duration: .7, ease: 'power2.out', delay: .5 })

      // 环形图
      this.$nextTick(() => this.initChart())

      // 爱心呼吸
      if (this.$refs.heartIcon) {
        gsap.to(this.$refs.heartIcon, {
          scale: 1.25, duration: 1.5, ease: 'sine.inOut',
          yoyo: true, repeat: -1, repeatDelay: 0.5
        })
      }

      // 条目依次滑入
      gsap.from('.board-item', {
        x: 30, opacity: 0, duration: .4,
        stagger: .08, ease: 'power2.out', delay: .8
      })

    }
  }
}
</script>

<style scoped>
.adopter-board {
  position: fixed;
  right: 12px;
  top: 28px;
  width: 406px;
  max-height: calc(100vh - 52px);
  z-index: 5;
  padding: 20px 22px 16px;
  pointer-events: auto;
  display: flex;
  flex-direction: column;
  background: rgba(255, 253, 248, 0.01);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  border: 1px solid rgba(242, 166, 90, 0.12);
  border-radius: var(--radius-lg);
  box-shadow: 0 2px 18px rgba(220, 180, 130, 0.1);
  overflow-y: auto;
}

/* 轮播 */
.board-carousel {
  margin-bottom: 16px;
  border-radius: var(--radius-md);
  overflow: hidden;
}
.carousel-slide {
  width: 100%; height: 180px;
  background-size: cover; background-position: center;
  border-radius: var(--radius-md);
  position: relative;
  display: flex; align-items: flex-end; justify-content: flex-start;
  padding: 16px;
}
.carousel-mask {
  position: absolute; inset: 0;
  background: linear-gradient(to top, rgba(58,52,44,0.65) 0%, rgba(58,52,44,0.1) 60%);
  border-radius: var(--radius-md);
}
.carousel-text {
  position: relative; z-index: 1;
  font-size: 16px; font-weight: 700; color: #fff;
  line-height: 1.7; white-space: pre-line;
  letter-spacing: 1px; text-shadow: 0 1px 3px rgba(0,0,0,0.3);
}

/* 头部 */
.board-header {
  display: flex; align-items: center; gap: 6px;
  font-size: 16px; font-weight: 800; color: #2A2218;
  margin-bottom: 14px; padding-bottom: 10px;
  border-bottom: 1px solid rgba(200,160,120,0.25);
}
.heart-icon {
  display: inline-block; font-size: 14px;
}

/* 榜单条目 */
.board-item {
  display: flex; align-items: center; gap: 10px;
  padding: 6px 0;
  opacity: 0;
  animation: itemSlideIn .4s ease-out forwards;
  transition: transform .25s, background .25s;
  border-radius: 6px;
}
.board-item:hover {
  transform: translateX(6px);
  background: rgba(242,166,90,0.08);
}
.board-item:hover .avatar { transform: scale(1.15); }
.board-item:hover .heart-icon { animation: heartBump .4s ease-out; }
@keyframes itemSlideIn {
  from { opacity: 0; transform: translateX(30px); }
  to   { opacity: 1; transform: translateX(0); }
}
@keyframes heartBump {
  0%,100%{transform:scale(1)} 50%{transform:scale(1.4)}
}

/* 名次 */
.rank {
  width: 24px; height: 24px; border-radius: 50%;
  display: inline-flex; align-items: center; justify-content: center;
  font-size: 13px; font-weight: 800; flex-shrink: 0;
  background: #F0EBE0; color: #B0A898;
}
.rank-1 { background: #E88A38; color: #fff; }
.rank-2 { background: #E88A38; color: #fff; }
.rank-3 { background: #7EC8E3; color: #fff; }
.rank-4, .rank-5 { background: #E8E0D4; color: #8A7E6E; }

/* 头像 */
.avatar {
  width: 32px; height: 32px; border-radius: 50%;
  border: 1.5px solid rgba(242,166,90,0.25); flex-shrink: 0;
  object-fit: cover; transition: transform .3s;
  background: #F5EDE0;
}

/* 信息 */
.info { flex: 1; min-width: 0; display: flex; align-items: center; justify-content: space-between; }
.info-left { display: flex; flex-direction: column; gap: 1px; }
.name { font-size: 14px; font-weight: 700; color: #2A2218; }
.count { font-size: 12px; color: #D4752A; font-weight: 600; }
.loc { font-size: 11px; color: #6B5D4F; font-weight: 500; }
.msg { font-size: 11px; color: #6B5D4F; font-style: italic; text-align: right; max-width: 140px; line-height: 1.4; flex-shrink: 0; }

/* 底部 */
.board-footer { text-align: center; margin-top: 6px; }
.more-link {
  font-size: 13px; color: #6B5D4F; font-weight: 500; cursor: pointer;
  position: relative; padding-bottom: 2px; transition: color .25s;
}
.more-link:hover { color: var(--primary); }
.more-link::after {
  content: ''; position: absolute; bottom: 0; left: 50%; transform: translateX(-50%) scaleX(0);
  width: 100%; height: 1.5px; background: var(--primary); border-radius: 2px;
  transition: transform .3s;
}
.more-link:hover::after { transform: translateX(-50%) scaleX(1); }

/* 图表 */
.chart-wrap {
  width: 100%; height: 160px;
  margin: 12px 0;
}

/* 猫咪冷知识 */
.cat-facts {
  margin-top: 16px; padding-top: 12px;
  border-top: 1px solid rgba(230,200,160,0.15);
}
.fact-label {
  font-size: 13px; font-weight: 700; color: #6B5D4F;
  margin-bottom: 6px;
}
.fact-text {
  font-size: 13px; color: #5A4D40;
  line-height: 1.6; min-height: 40px;
  transition: opacity .3s;
}

/* 环绕标语 */
.board-slogan {
  margin-top: 10px; padding-top: 8px;
  border-top: 1px solid rgba(230,200,160,0.15);
  font-size: 12px; color: #6B5D4F;
  text-align: center; line-height: 1.5; letter-spacing: 1px;
}
</style>
