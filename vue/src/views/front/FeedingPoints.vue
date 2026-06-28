<template>
  <div class="feeding-page">
    <div class="page-header">
      <h2 class="page-title"><i class="el-icon-location-outline"></i> 规范投喂点查询</h2>
      <p class="page-desc">查看社区认证的流浪猫投喂点位置、负责人及投喂规范</p>
    </div>

    <div class="feeding-content">
      <!-- 地图 -->
      <div class="map-section">
        <div id="amap-container" ref="mapContainer"></div>
      </div>

      <!-- 列表 -->
      <div class="list-section">
        <div class="feed-card" v-for="item in points" :key="item.id" @click="focusPoint(item)">
          <div class="feed-status" :class="item.status === 'active' ? 'active' : 'inactive'"></div>
          <div class="feed-info">
            <h4>{{ item.name }}</h4>
            <p class="feed-loc"><i class="el-icon-location-outline"></i> {{ item.location }}</p>
            <p class="feed-desc">{{ item.description }}</p>
            <div class="feed-meta">
              <span>👤 {{ item.manager }}</span>
              <span>🕐 {{ item.feedingTime }}</span>
              <span>🐱 ~{{ item.catCount }}只</span>
            </div>
          </div>
          <div class="feed-actions">
            <el-tag :type="item.status === 'active' ? 'success' : 'info'" size="mini">{{ item.status === 'active' ? '运营中' : '暂停' }}</el-tag>
          </div>
        </div>
      </div>
    </div>

    <!-- 投喂规范 -->
    <el-card shadow="never" style="margin-top: 20px;">
      <div slot="header"><i class="el-icon-warning-outline"></i> 投喂规范须知</div>
      <div class="rule-grid">
        <div class="rule-item">
          <span class="rule-num">01</span>
          <div><strong>定点投喂</strong><p>请在指定投喂点投喂，避免影响社区环境卫生</p></div>
        </div>
        <div class="rule-item">
          <span class="rule-num">02</span>
          <div><strong>专用猫粮</strong><p>使用猫粮而非人类食物，保证猫咪营养健康</p></div>
        </div>
        <div class="rule-item">
          <span class="rule-num">03</span>
          <div><strong>保持整洁</strong><p>投喂后清理残留食物和包装，保持投喂点整洁</p></div>
        </div>
        <div class="rule-item">
          <span class="rule-num">04</span>
          <div><strong>及时上报</strong><p>发现猫咪伤病，请及时联系救助站或通过本平台上报</p></div>
        </div>
        <div class="rule-item">
          <span class="rule-num">05</span>
          <div><strong>TNR 配合</strong><p>配合抓捕-绝育-放归计划，从源头控制流浪猫数量</p></div>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script>
export default {
  name: "FeedingPoints",
  data() {
    return {
      map: null,
      markers: [],
      points: [
        { id: 1, name: '南湖公园东门投喂点', location: '南湖公园东门左侧花坛旁', description: '有遮蔽棚，每日志愿者巡查', manager: '李阿姨', feedingTime: '每日 7:00 / 17:00', status: 'active', catCount: 8, lng: 117.2827, lat: 31.8214 },
        { id: 2, name: '幸福小区中心花园', location: '幸福小区3号楼后花园凉亭', description: '社区居委会认证点位', manager: '王女士', feedingTime: '每日 6:30 / 18:30', status: 'active', catCount: 5, lng: 117.2950, lat: 31.8260 },
        { id: 3, name: '中山路万家超市门口', location: '中山路120号万家超市左侧', description: '爱心商户设置，有固定猫粮供应', manager: '超市员工', feedingTime: '每日 8:00 / 19:00', status: 'active', catCount: 3, lng: 117.3100, lat: 31.8310 },
        { id: 4, name: '建设路街角公园', location: '建设路与和平路交叉口', description: '简易投喂点，需志愿者续粮', manager: '张先生', feedingTime: '每日 7:30 / 17:30', status: 'active', catCount: 4, lng: 117.2750, lat: 31.8350 }
      ]
    }
  },
  mounted() {
    this.$nextTick(() => {
      this.initMap()
    })
  },
  methods: {
    initMap() {
      if (!window.AMap) {
        this.$message.warning('地图加载中，请稍候...')
        setTimeout(() => this.initMap(), 2000)
        return
      }

      // 创建地图（以合肥为默认中心，投喂点围绕周边）
      const center = [117.2910, 31.8280]  // 平均坐标
      this.map = new AMap.Map('amap-container', {
        zoom: 14,
        center: center,
        mapStyle: 'amap://styles/whitesmoke',
        resizeEnable: true
      })

      // 添加投喂点标记
      this.points.forEach((point, index) => {
        const marker = new AMap.Marker({
          position: [point.lng, point.lat],
          title: point.name,
          icon: new AMap.Icon({
            size: new AMap.Size(32, 42),
            image: 'https://webapi.amap.com/theme/v1.3/markers/n/mark_r.png',
            imageSize: new AMap.Size(32, 42)
          }),
          label: {
            content: `<span style="background:#E8734A;color:#fff;padding:2px 8px;border-radius:10px;font-size:12px;white-space:nowrap;">${point.name}</span>`,
            direction: 'top',
            offset: new AMap.Pixel(0, -44)
          },
          offset: new AMap.Pixel(-16, -42)
        })
        marker.setMap(this.map)

        // 点击弹窗
        marker.on('click', () => {
          this.showInfoWindow(point, marker)
        })

        this.markers.push(marker)
      })

      // 自动适配视野
      if (this.markers.length > 0) {
        this.map.setFitView(this.markers)
      }
    },

    showInfoWindow(point, marker) {
      const content = `
        <div style="padding:8px;min-width:200px;">
          <h4 style="margin:0 0 8px;color:#1A3C34;">${point.name}</h4>
          <p style="margin:4px 0;font-size:12px;color:#888;">📍 ${point.location}</p>
          <p style="margin:4px 0;font-size:12px;color:#888;">👤 负责人：${point.manager}</p>
          <p style="margin:4px 0;font-size:12px;color:#888;">🕐 ${point.feedingTime}</p>
          <p style="margin:4px 0;font-size:12px;color:#888;">🐱 常驻约${point.catCount}只 | ${point.description}</p>
        </div>
      `
      const infoWindow = new AMap.InfoWindow({
        content: content,
        offset: new AMap.Pixel(0, -50)
      })
      infoWindow.open(this.map, marker.getPosition())
    },

    focusPoint(point) {
      if (this.map) {
        this.map.setZoomAndCenter(16, [point.lng, point.lat])
        const marker = this.markers.find(m => m.getPosition().lng === point.lng && m.getPosition().lat === point.lat)
        if (marker) {
          this.showInfoWindow(point, marker)
        }
      }
    }
  }
}
</script>

<style scoped>
.feeding-page { max-width: 1100px; }
.page-header { margin-bottom: 20px; }
.page-title { font-size: 22px; color: #1A3C34; font-weight: 700; margin: 0 0 8px; }
.page-title i { color: #E8734A; margin-right: 6px; }
.page-desc { color: #999; font-size: 14px; margin: 0; }

.feeding-content {
  display: grid;
  grid-template-columns: 1fr 360px;
  gap: 16px;
}

.map-section {
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(26,60,52,0.06);
  min-height: 480px;
}
#amap-container { width: 100%; height: 480px; }

/* 投喂点列表 */
.list-section { max-height: 540px; overflow-y: auto; }

.feed-card {
  display: flex;
  align-items: flex-start;
  padding: 14px 16px;
  background: #fff;
  border-radius: 12px;
  margin-bottom: 10px;
  cursor: pointer;
  box-shadow: 0 1px 6px rgba(26,60,52,0.04);
  transition: all 0.2s;
  gap: 12px;
}
.feed-card:hover { transform: translateX(4px); box-shadow: 0 4px 16px rgba(26,60,52,0.1); }

.feed-status {
  width: 8px; height: 8px;
  border-radius: 50%;
  margin-top: 6px;
  flex-shrink: 0;
}
.feed-status.active { background: #06D6A0; box-shadow: 0 0 8px rgba(6,214,160,0.4); }
.feed-status.inactive { background: #ccc; }

.feed-info { flex: 1; }
.feed-info h4 { font-size: 14px; color: #1A3C34; margin: 0 0 4px; }
.feed-loc { font-size: 12px; color: #888; margin: 0 0 4px; }
.feed-loc i { color: #E8734A; margin-right: 4px; }
.feed-desc { font-size: 12px; color: #666; margin: 0 0 6px; }
.feed-meta { font-size: 11px; color: #aaa; display: flex; gap: 12px; flex-wrap: wrap; }

.feed-actions { text-align: right; flex-shrink: 0; }

/* 规则 */
.rule-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 16px; }
.rule-item { display: flex; gap: 14px; align-items: flex-start; }
.rule-num {
  display: inline-flex; align-items: center; justify-content: center;
  min-width: 32px; height: 32px;
  background: linear-gradient(135deg, #E8734A, #FFD166);
  border-radius: 8px; color: #fff; font-weight: 700; font-size: 14px; flex-shrink: 0;
}
.rule-item strong { display: block; font-size: 14px; color: #1A3C34; margin-bottom: 2px; }
.rule-item p { margin: 0; font-size: 12px; color: #888; line-height: 1.5; }

@media (max-width: 768px) {
  .feeding-content { grid-template-columns: 1fr; }
  #amap-container { height: 360px; }
}
</style>
