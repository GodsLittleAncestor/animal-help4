<template>
  <div class="donation-board-page">
    <div class="page-header">
      <h2 class="page-title"><i class="el-icon-data-line"></i> 爱心公示</h2>
      <p class="page-desc">每一笔捐赠、每一分支出都公开透明——感谢每一个愿意帮助流浪猫的你</p>
    </div>

    <!-- 数据概览 -->
    <div class="stats-row">
      <div class="stat-card">
        <div class="stat-value">¥{{ summary.totalDonation }}</div>
        <div class="stat-label">累计捐款（元）</div>
      </div>
      <div class="stat-card">
        <div class="stat-value">{{ summary.totalGoods }}</div>
        <div class="stat-label">累计物资（件）</div>
      </div>
      <div class="stat-card">
        <div class="stat-value">{{ summary.catCount }}</div>
        <div class="stat-label">受益猫咪（只）</div>
      </div>
      <div class="stat-card">
        <div class="stat-value">{{ summary.merchantCount }}</div>
        <div class="stat-label">合作商户（家）</div>
      </div>
    </div>

    <!-- 收支明细 -->
    <el-card shadow="never" style="margin-top: 20px;">
      <div slot="header">
        <span style="font-weight: 600; color: #1A3C34;">资金收支明细</span>
        <el-radio-group v-model="tab" size="mini" style="float: right;">
          <el-radio-button label="income">捐赠收入</el-radio-button>
          <el-radio-button label="expense">救助支出</el-radio-button>
        </el-radio-group>
      </div>

      <el-table :data="tableData" style="width: 100%">
        <el-table-column prop="date" label="日期" width="140"></el-table-column>
        <el-table-column prop="item" label="项目"></el-table-column>
        <el-table-column prop="amount" label="金额（元）" width="140">
          <template slot-scope="scope">
            <span :class="scope.row.type === 'income' ? 'text-green' : 'text-red'">
              {{ scope.row.type === 'income' ? '+' : '-' }}{{ scope.row.amount }}
            </span>
          </template>
        </el-table-column>
        <el-table-column prop="donor" label="来源/去向" width="160"></el-table-column>
        <el-table-column prop="note" label="备注"></el-table-column>
      </el-table>

      <div style="text-align: center; margin-top: 16px;">
        <el-pagination background layout="prev, pager, next" :total="50" :page-size="10" small />
      </div>
    </el-card>

    <!-- 物资公示 -->
    <el-card shadow="never" style="margin-top: 20px;">
      <div slot="header" style="font-weight: 600; color: #1A3C34;">物资捐赠公示</div>
      <el-table :data="goodsList" style="width: 100%">
        <el-table-column prop="date" label="日期" width="140"></el-table-column>
        <el-table-column prop="donor" label="捐赠人/机构" width="180"></el-table-column>
        <el-table-column prop="item" label="物品" width="200"></el-table-column>
        <el-table-column prop="quantity" label="数量"></el-table-column>
        <el-table-column prop="recipient" label="接收方"></el-table-column>
        <el-table-column prop="status" label="状态">
          <template slot-scope="scope">
            <el-tag :type="scope.row.status === '已发放' ? 'success' : 'warning'" size="small">{{ scope.row.status }}</el-tag>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 捐赠入口 -->
    <div class="donate-banner" style="margin-top: 20px;">
      <div class="donate-text">
        <h3>想为流浪猫献一份爱心？</h3>
        <p>您的每一份支持都会公示在此，接受全社会监督</p>
      </div>
      <el-button type="warning" round size="large" @click="$router.push('/front/donate')">我要捐赠</el-button>
    </div>
  </div>
</template>

<script>
export default {
  name: "DonationBoard",
  data() {
    return {
      tab: 'income',
      summary: { totalDonation: '12,860', totalGoods: 358, catCount: 47, merchantCount: 12 },
      tableData: [
        { date: '2024-06-15', item: '爱心人士捐款', type: 'income', amount: 500, donor: '匿名用户', note: '用于流浪猫绝育' },
        { date: '2024-06-14', item: '乐乐宠物医院手术费', type: 'expense', amount: 800, donor: '乐乐宠物医院', note: '3只猫咪绝育手术' },
        { date: '2024-06-12', item: '猫粮采购', type: 'expense', amount: 320, donor: '喵星球宠物店', note: '皇家猫粮10kg' },
        { date: '2024-06-10', item: '商户月捐', type: 'income', amount: 200, donor: '万家超市', note: '6月份月捐' },
        { date: '2024-06-08', item: '疫苗费用', type: 'expense', amount: 450, donor: '安心宠物诊所', note: '5只猫咪三联疫苗' },
      ],
      goodsList: [
        { date: '2024-06-15', donor: '李女士', item: '皇家猫粮（2kg装）', quantity: '5袋', recipient: '南湖投喂点', status: '已发放' },
        { date: '2024-06-13', donor: '喵星球宠物生活馆', item: '猫砂（10L装）', quantity: '10袋', recipient: '救助站', status: '已发放' },
        { date: '2024-06-10', donor: '张先生', item: '猫罐头', quantity: '24罐', recipient: '幸福小区投喂点', status: '已发放' },
        { date: '2024-06-08', donor: '万家超市', item: '猫粮（500g试用装）', quantity: '30袋', recipient: '各投喂点', status: '发放中' },
      ]
    }
  }
}
</script>

<style scoped>
.donation-board-page { max-width: 1100px; }
.page-header { margin-bottom: 20px; }
.page-title { font-size: 22px; color: #1A3C34; font-weight: 700; margin: 0 0 8px; }
.page-title i { color: #E8734A; margin-right: 6px; }
.page-desc { color: #999; font-size: 14px; margin: 0; }

.stats-row {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
}
.stat-card {
  background: #fff;
  border-radius: 14px;
  padding: 22px 20px;
  text-align: center;
  box-shadow: 0 2px 12px rgba(26,60,52,0.05);
}
.stat-value { font-size: 28px; font-weight: 800; color: #1A3C34; }
.stat-label { font-size: 13px; color: #aaa; margin-top: 4px; }

.text-green { color: #06D6A0; font-weight: 600; }
.text-red { color: #E8734A; font-weight: 600; }

.donate-banner {
  padding: 28px 32px;
  background: linear-gradient(135deg, #E8734A, #FFD166);
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  color: #fff;
}
.donate-text h3 { margin: 0 0 6px; font-size: 18px; }
.donate-text p { margin: 0; font-size: 13px; opacity: 0.9; }

@media (max-width: 768px) {
  .stats-row { grid-template-columns: repeat(2, 1fr); }
}
</style>
