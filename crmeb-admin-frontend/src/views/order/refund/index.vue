<template>
  <div class="divBox">
    <el-card class="box-card">
      <div class="header_title">退款订单</div>
      <el-table v-loading="loading" :data="tableData" style="width: 100%" size="small">
        <el-table-column prop="id" label="订单ID" width="80" />
        <el-table-column prop="orderNo" label="订单号" width="180" show-overflow-tooltip />
        <el-table-column prop="realName" label="收货人" width="100" />
        <el-table-column prop="userPhone" label="手机号" width="120" />
        <el-table-column prop="totalPrice" label="订单金额" width="100">
          <template #default="scope">￥{{ scope.row.totalPrice }}</template>
        </el-table-column>
        <el-table-
        column prop="payPrice" label="实际支付" width="100">
          <template #default="scope">￥{{ scope.row.payPrice }}</template>
        </el-table-column>
        <el-table-column label="退款状态" width="100">
          <template #default="scope">
            <el-tag type="warning">退款中</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createTime" label="创建时间" width="170" />
        <el-table-column label="操作" width="180" fixed="right">
          <template #default="scope">
            <el-button type="text" @click="onRefund(scope.row.id)">同意退款</el-button>
            <el-button type="text" style="color: #f56c6c" @click="onRefuse(scope.row.id)">拒绝退款</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        style="margin-top: 15px; text-align: right"
        :current-page="tableFrom.page"
        :page-size="tableFrom.limit"
        :page-sizes="[10, 20, 30, 50]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
      />
    </el-card>
  </div>
</template>

<script>
import { orderListApi, orderRefundApi, orderRefuseApi } from '@/api/order';

export default {
  name: 'OrderRefund',
  data() {
    return {
      loading: false,
      tableData: [],
      total: 0,
      tableFrom: {
        page: 1,
        limit: 10,
        status: '',
        refundStatus: '1',
      },
    };
  },
  mounted() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      orderListApi(this.tableFrom)
        .then((res) => {
          this.tableData = res.records || [];
          this.total = res.total || 0;
        })
        .finally(() => {
          this.loading = false;
        });
    },
    onRefund(id) {
      this.$confirm('确定同意该订单退款吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning',
      })
        .then(() => {
          orderRefundApi({ id }).then(() => {
            this.$message.success('退款成功');
            this.getList();
          });
        })
        .catch(() => {});
    },
    onRefuse(id) {
      this.$confirm('确定拒绝该订单退款吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning',
      })
        .then(() => {
          orderRefuseApi({ id }).then(() => {
            this.$message.success('已拒绝退款');
            this.getList();
          });
        })
        .catch(() => {});
    },
    handleSizeChange(val) {
      this.tableFrom.limit = val;
      this.getList();
    },
    handleCurrentChange(val) {
      this.tableFrom.page = val;
      this.getList();
    },
  },
};
</script>

<style scoped>
.header_title {
  font-size: 16px;
  font-weight: 600;
  color: #000;
  padding-left: 8px;
  margin-bottom: 15px;
  position: relative;
}
.header_title::before {
  content: '';
  position: absolute;
  width: 2px;
  height: 18px;
  background: #1890ff;
  top: 0;
  left: 0;
}
</style>
