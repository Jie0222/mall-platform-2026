<template>
  <div class="divBox relative">
    <el-card :bordered="false" shadow="never" class="ivu-mt" :body-style="{ padding: 0 }">
      <div class="padding-add">
        <el-form inline size="small" label-width="75px">
          <el-form-item label="订单类型：">
            <el-select v-model="tableFrom.type" placeholder="状态" class="selWidth" @change="seachList">
              <el-option v-for="(item, i) in options" :key="i" :label="item.label" :value="item.value"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="时间选择：">
            <el-date-picker
              v-model="timeVal"
              value-format="YYYY-MM-DD"
              format="YYYY-MM-DD"
              size="small"
              type="daterange"
              placement="bottom-end"
              placeholder="自定义时间"
              class="selWidth"
              @change="onchangeTime"
              start-placeholder="开始时间"
              end-placeholder="结束时间"
            />
          </el-form-item>
          <el-form-item label="订单号码：">
            <el-input v-model="tableFrom.orderNo" placeholder="请输入订单号" class="selWidth" size="small" clearable>
            </el-input>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" size="small" @click="seachList">搜索</el-button>
            <el-button size="small" @click="handleReset">重置</el-button>
          </el-form-item>
        </el-form>
      </div>
    </el-card>
    <el-card class="box-card mt14">
      <template #header><div class="clearfix">
        <el-tabs
          v-model="tableFrom.status"
          @tab-click="seachList"
          v-if="checkPermi(['admin:order:status:num']) && isNumber(orderChartType.all)"
        >
          <el-tab-pane name="all" :label="`全部(${orderChartType.all ? orderChartType.all : 0})`" />
          <el-tab-pane name="unPaid" :label="`未支付(${orderChartType.unPaid ? orderChartType.unPaid : 0})`" />
          <el-tab-pane
            name="notShipped"
            :label="`未发货(${orderChartType.notShipped ? orderChartType.notShipped : 0})`"
          />
          <el-tab-pane name="spike" :label="`待收货(${orderChartType.spike ? orderChartType.spike : 0})`" />
          <el-tab-pane name="bargain" :label="`待评价(${orderChartType.bargain ? orderChartType.bargain : 0})`" />
          <el-tab-pane name="complete" :label="`交易完成(${orderChartType.complete ? orderChartType.complete : 0})`" />
          <el-tab-pane
            name="toBeWrittenOff"
            :label="`待核销(${orderChartType.toBeWrittenOff ? orderChartType.toBeWrittenOff : 0})`"
          />
          <el-tab-pane name="refunding" :label="`退款中(${orderChartType.refunding ? orderChartType.refunding : 0})`" />
          <el-tab-pane name="refunded" :label="`已退款(${orderChartType.refunded ? orderChartType.refunded : 0})`" />
          <el-tab-pane name="deleted" :label="`已删除(${orderChartType.deleted ? orderChartType.deleted : 0})`" />
        </el-tabs>
        <el-button @click="exports" v-hasPermi="['admin:export:excel:order']">导出</el-button>
      </div></template>
      <el-table
        v-loading="listLoading"
        :data="tableData.data"
        size="small"
        class="table"
        highlight-current-row
        :row-key="
          (row) => {
            return row.orderId;
          }
        "
      >
        <!-- @selection-change="handleSelectionChange" -->
        <!-- <el-table-column
          type="selection"
          :reserve-selection="true"
          width="55"
        /> -->
        <el-table-column label="订单号" min-width="210" v-if="checkedCities.includes('订单号')">
          <template #default="scope">
            <span style="display: block" v-text="scope.row.orderId" />
            <span v-show="scope.row.isDel" style="color: #ed4014; display: block">用户已删除</span>
          </template>
        </el-table-column>
        <el-table-column prop="orderType" label="订单类型" min-width="110" v-if="checkedCities.includes('订单类型')" />
        <el-table-column prop="realName" label="收货人" min-width="100" v-if="checkedCities.includes('收货人')" />
        <el-table-column
          :show-overflow-tooltip="true"
          label="商品信息"
          min-width="400"
          v-if="checkedCities.includes('商品信息')"
        >
          <template #default="scope">
            <div v-if="scope.row.productList && scope.row.productList.length">
              <div
                v-for="(val, i) in scope.row.productList"
                :key="i"
                class="tabBox acea-row row-middle"
                style="flex-wrap: inherit"
              >
                <div class="demo-image__preview mr10">
                  <el-image :src="val.info.image" :preview-src-list="[val.info.image]" />
                </div>
                <div class="text_overflow">
                  <span class="tabBox_tit mr10"
                    >{{ val.info.productName + ' | ' }}{{ val.info.sku ? val.info.sku : '-' }}</span
                  >
                  <span class="tabBox_pice">{{
                    '￥' + val.info.price ? val.info.price + ' x ' + val.info.payNum : '-'
                  }}</span>
                </div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="payPrice" label="实际支付" min-width="80" v-if="checkedCities.includes('实际支付')" />
        <el-table-column label="支付方式" min-width="80" v-if="checkedCities.includes('支付方式')">
          <template #default="scope">
            <span>{{ scope.row.payTypeStr }}</span>
          </template>
        </el-table-column>
        <el-table-column label="订单状态" min-width="100" v-if="checkedCities.includes('订单状态')">
          <template #default="scope">
            <div>
              <div v-if="scope.row.refundStatus === 1 || scope.row.refundStatus === 2" class="refunding">
                <template>
                  <el-popover trigger="hover" placement="left" :open-delay="500">
                    <template #reference><b style="color: #f124c7; cursor: pointer">{{ (scope.row.statusStr && scope.row.statusStr.value) || scope.row.statusStr || '' }}</b></template>
                    <div class="pup_card flex-column">
                      <span>退款原因：{{ scope.row.refundReasonWap }}</span>
                      <span>备注说明：{{ scope.row.refundReasonWapExplain }}</span>
                      <span>退款时间：{{ scope.row.refundReasonTime }}</span>
                      <span class="acea-row">
                        退款凭证：
                        <template v-if="scope.row.refundReasonWapImg">
                          <div
                            v-for="(item, index) in scope.row.refundReasonWapImg.split(',')"
                            :key="index"
                            class="demo-image__preview"
                            style="width: 35px; height: auto; display: inline-block"
                          >
                            <el-image :src="item" :preview-src-list="[item]" />
                          </div>
                        </template>
                        <span v-else style="display: inline-block">无</span>
                      </span>
                    </div>
                  </el-popover>
                </template>
              </div>
              <span v-else>{{ (scope.row.statusStr && scope.row.statusStr.value) || scope.row.statusStr || '' }}</span>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="createTime" label="下单时间" min-width="150" v-if="checkedCities.includes('下单时间')" />
        <el-table-column label="操作" width="200" fixed="right" >
          <template #default="scope">
            <template>
              <a @click="onOrderDetails(scope.row.orderId)" v-if="checkPermi(['admin:order:info'])">详情</a>
              <el-divider direction="vertical"></el-divider>
            </template>
            <template
              v-if="scope.row.paid === false && !scope.row.isAlterPrice && checkPermi(['admin:order:update:price'])"
            >
              <a @click="edit(scope.row)">编辑</a>
              <el-divider direction="vertical"></el-divider>
            </template>
            <template
              v-if="
                scope.row.statusStr && scope.row.statusStr.key === 'notShipped' &&
                scope.row.refundStatus === 0 &&
                checkPermi(['admin:order:send'])
              "
            >
              <a @click="sendOrder(scope.row)">发送货</a>
              <el-divider direction="vertical"></el-divider>
            </template>

            <!--不可修改-->
            <template
              v-if="
                scope.row.statusStr && scope.row.statusStr.key === 'spike' &&
                scope.row.type === 0 &&
                checkPermi(['admin:order:tracking:number:update']) &&
                !scope.row.shipmentTaskId
              "
            >
              <a @click="handleUpdateNumber(scope.row)">修改快递单号</a>
              <el-divider direction="vertical"></el-divider>
            </template>
            <template
              v-if="
                scope.row.statusStr && scope.row.statusStr.key === 'toBeWrittenOff' &&
                scope.row.paid == true &&
                scope.row.refundStatus === 0 &&
                checkPermi(['admin:order:write:update'])
              "
            >
              <a @click="onWriteOff(scope.row)">立即核销</a>
              <el-divider direction="vertical"></el-divider>
            </template>
            <el-dropdown trigger="click">
              <span class="el-dropdown-link"> 更多<el-icon><Right /></el-icon> </span>
              <template #dropdown><el-dropdown-menu>
                <el-dropdown-item
                  @click="onOrderLog(scope.row.id)"
                  v-if="checkPermi(['admin:order:status:list'])"
                  >订单记录</el-dropdown-item
                >
                <el-dropdown-item @click="onOrderMark(scope.row)" v-if="checkPermi(['admin:order:mark'])"
                  >订单备注</el-dropdown-item
                >
                <el-dropdown-item
                  v-if="scope.row.refundStatus === 1 && checkPermi(['admin:order:refund:refuse'])"
                  @click="onOrderRefuse(scope.row)"
                  >拒绝退款</el-dropdown-item
                >
                <!--v-show="((scope.row.statusStr.key !== 'refunded' && scope.row.statusStr.key !== 'unPaid') && (parseFloat(scope.row.payPrice) >= parseFloat(scope.row.refundPrice))) || (scope.row.payPrice == 0 && [0,1].indexOf(scope.row.refundStatus) !== -1)"-->
                <el-dropdown-item
                  v-if="scope.row.refundStatus === 1 && checkPermi(['admin:order:refund'])"
                  @click="onOrderRefund(scope.row)"
                  >立即退款</el-dropdown-item
                >
                <el-dropdown-item
                  v-if="scope.row.statusStr && scope.row.statusStr.key === 'deleted' && checkPermi(['admin:order:delete'])"
                  @click="handleDelete(scope.row, scope.$index)"
                  >删除订单</el-dropdown-item
                >
                <el-dropdown-item v-if="scope.row.statusStr && scope.row.statusStr.key !== 'unPaid'" @click="onOrderPrint(scope.row)"
                  >打印小票</el-dropdown-item
                >
              </el-dropdown-menu></template>
            </el-dropdown>
          </template>
        </el-table-column>
      </el-table>
      <div class="block">
        <el-pagination
          :page-sizes="[20, 40, 60, 80]"
          :page-size="tableFrom.limit"
          :current-page="tableFrom.page"
          layout="total, sizes, prev, pager, next, jumper"
          :total="tableData.total"
          @size-change="handleSizeChange"
          @current-change="pageChange"
          background
        />
      </div>
    </el-card>
    <!--编辑-->
    <el-dialog title="编辑订单" v-model="dialogVisible" width="500px" :before-close="handleClose">
      <el-form v-if="dialogVisible && editData" :model="editData" label-width="110px">
        <el-form-item label="订单号：">
          <span>{{ editData.orderId }}</span>
        </el-form-item>
        <el-form-item label="商品总价：">
          <span>￥{{ editData.proTotalPrice }}</span>
        </el-form-item>
        <el-form-item label="原支付金额：">
          <span>￥{{ editData.beforePayPrice }}</span>
        </el-form-item>
        <el-form-item label="实际支付金额：">
          <el-input-number v-model="editData.payPrice" :min="0" :precision="2" :step="0.01" controls-position="right" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="handlerSubmit(editData)">确 定</el-button>
      </template>
    </el-dialog>

    <!--记录-->
    <el-dialog title="操作记录" v-model="dialogVisibleJI" width="700px">
      <el-table v-loading="LogLoading" border :data="tableDataLog.data" style="width: 100%">
        <el-table-column prop="oid" label="ID" min-width="80" />
        <el-table-column prop="changeMessage" label="操作记录" min-width="280" />
        <el-table-column prop="createTime" label="操作时间" min-width="280" />
      </el-table>
      <div class="block">
        <el-pagination
          :page-sizes="[10, 20, 30, 40]"
          :page-size="tableFromLog.limit"
          :current-page="tableFromLog.page"
          layout="total, sizes, prev, pager, next, jumper"
          :total="tableDataLog.total"
          @size-change="handleSizeChangeLog"
          @current-change="pageChangeLog"
        />
      </div>
    </el-dialog>

    <!--详情-->
    <details-from ref="orderDetail" :orderId="orderId" />

    <!-- 发送货 -->
    <order-send
      ref="send"
      :orderId="orderId"
      @submitFail="getList"
      :expressListNormal="expressListNormal"
      :expressListElec="expressListElec"
      :orderDetail="orderDetail"
    ></order-send>

    <!--拒绝退款-->
    <el-dialog
      title="拒绝退款原因"
      v-if="RefuseVisible"
      v-model="RefuseVisible"
      width="500px"
      :before-close="RefusehandleClose"
    >
      <zb-parser
        :form-id="106"
        :is-create="1"
        :edit-data="RefuseData"
        @submit="RefusehandlerSubmit"
        @resetForm="resetFormRefusehand"
        @closeDialog="RefuseVisible = false"
      />
    </el-dialog>

    <!--立即退款-->
    <el-dialog title="退款处理" v-model="refundVisible" width="500px" :before-close="refundhandleClose">
      <zb-parser
        :form-id="107"
        :is-create="1"
        :edit-data="refundData"
        @submit="refundhandlerSubmit"
        v-if="refundVisible"
        @resetForm="resetFormRefundhandler"
        @closeDialog="refundVisible = false"
      />
    </el-dialog>
  </div>
</template>

<script>
import {
  orderListDataApi,
  orderStatusNumApi,
  writeUpdateApi,
  orderListApi,
  updatePriceApi,
  orderLogApi,
  orderMarkApi,
  orderDeleteApi,
  orderRefuseApi,
  orderRefundApi,
  orderDetailApi,
} from '@/api/order';
import zbParser from '@/components/FormGenerator/components/parser/ZBParser';
import detailsFrom from './orderDetail';
import orderSend from './orderSend';
import { storeStaffListApi } from '@/api/storePoint';
import Cookies from 'js-cookie';
import { isWriteOff } from '@/utils';
import { orderExcelApi } from '@/api/store';
import { checkPermi } from '@/utils/permission'; // 权限判断函数
export default {
  name: 'orderlistDetails',
  components: {
    zbParser,
    detailsFrom,
    orderSend,
  },
  data() {
    return {
      options: [
        {
          value: 2,
          label: '全部',
        },
        {
          value: 0,
          label: '普通订单',
        },
      ],
      RefuseVisible: false,
      RefuseData: {},
      orderId: '',
      refundVisible: false,
      refundData: {},
      dialogVisibleJI: false,
      tableDataLog: {
        data: [],
        total: 0,
      },
      tableFromLog: {
        page: 1,
        limit: 10,
        orderNo: 0,
      },
      LogLoading: false,
      isCreate: 1,
      editData: null,
      dialogVisible: false,
      tableData: {
        data: [],
        total: 0,
      },
      listLoading: true,
      //订单状态（all 总数； 未支付 unPaid； 未发货 notShipped；待收货 spike；待评价 bargain；已完成 complete；
      // 待核销 toBeWrittenOff；退款中:refunding；已退款:refunded；已删除:deleted
      tableFrom: {
        status: 'all',
        dateLimit: '',
        orderNo: '',
        page: 1,
        limit: 20,
        type: 2,
      },
      orderChartType: {},
      timeVal: [],
      fromList: this.$constants.fromList,
      fromType: [
        { value: 'all', text: '全部' },
        { value: 'info', text: '普通' },
        { value: 'pintuan', text: '拼团' },
        { value: 'bragin', text: '砍价' },
        { value: 'miaosha', text: '秒杀' },
      ],
      selectionList: [],
      ids: '',
      orderids: '',
      cardLists: [],
      isWriteOff: isWriteOff(),
      proType: 0,
      active: false,
      card_select_show: false,
      checkAll: false,
      checkedCities: ['订单号', '订单类型', '收货人', '商品信息', '实际支付', '支付方式', '订单状态', '下单时间'],
      columnData: ['订单号', '订单类型', '收货人', '商品信息', '实际支付', '支付方式', '订单状态', '下单时间'],
      isIndeterminate: true,
      expressListNormal: [], //全部物流公司 normal
      expressListElec: [], //全部物流公司 elec
      orderDetail: null, //订单详情
    };
  },
  mounted() {
    this.getList();
    this.getOrderStatusNum();
    // this.getOrderListData();
  },
  methods: {
    checkPermi,
    //重置
    handleReset() {
      this.tableFrom.type = 2;
      this.tableFrom.dateLimit = '';
      this.tableFrom.orderNo = '';
      this.timeVal = [];
      this.getList();
      this.getOrderStatusNum();
    },
    isNumber(val) {
      return typeof val === 'number' && !Number.isNaN(val);
    },
    resetFormRefundhandler() {
      this.refundVisible = false;
    },
    resetFormRefusehand() {
      this.RefuseVisible = false;
    },
    resetForm(formValue) {
      this.dialogVisible = false;
    },
    // 核销订单
    onWriteOff(row) {
      this.$modalSure('核销订单吗').then(() => {
        writeUpdateApi(row.verifyCode).then(() => {
          this.$ElMessage.success('核销成功');
          this.tableFrom.page = 1;
          this.getList();
        });
      });
    },
    seachList() {
      this.tableFrom.page = 1;
      this.getList();
      this.getOrderStatusNum();
    },
    // 拒绝退款
    RefusehandleClose() {
      this.RefuseVisible = false;
    },
    onOrderRefuse(row) {
      this.orderids = row.orderId;
      this.RefuseData = {
        orderId: row.orderId,
        reason: '',
      };
      this.RefuseVisible = true;
    },
    RefusehandlerSubmit(formValue) {
      orderRefuseApi({ orderNo: this.orderids, reason: formValue.reason }).then((data) => {
        this.$ElMessage.success('操作成功');
        this.RefuseVisible = false;
        this.getList();
      });
    },
    // 立即退款
    refundhandleClose() {
      this.refundVisible = false;
    },
    onOrderRefund(row) {
      this.refundData = {
        orderId: row.orderId,
        amount: row.payPrice,
        type: '',
      };
      this.orderids = row.orderId;
      this.refundVisible = true;
    },
    refundhandlerSubmit(formValue) {
      orderRefundApi({ amount: formValue.amount, orderNo: this.orderids }).then((data) => {
        this.$ElMessage.success('操作成功');
        this.refundVisible = false;
        this.getList();
      });
    },
    // 详情接口
    getDetail(id) {
      orderDetailApi({ orderNo: id })
        .then((res) => {
          this.orderDetail = res;
          this.editData = {
            orderId: id,
            totalPrice: this.orderDetail.proTotalPrice,
            totalPostage: this.orderDetail.payPostage,
            payPrice: this.orderDetail.payPrice,
            payPostage: this.orderDetail.payPostage,
          };
          this.loading = true;
        })
        .catch(() => {
          this.orderDetail = null;
          this.loading = false;
        });
    },
    //修改快递单号
    handleUpdateNumber(row) {
      this.orderId = row.orderId;
      this.$refs.send.modals = true;
      this.$refs.send.loading = true;
      //默认加载Normal物流公司
      this.$refs.send.express = this.expressListNormal;
      this.getDetail(row.orderId);
    },
    // 发送
    sendOrder(row) {
      this.orderDetail = null;
      this.$refs.send.modals = true;
      this.$refs.send.express = this.expressListNormal;
      this.$refs.send.sheetInfo();
      this.orderId = row.orderId;
    },
    // 订单删除
    handleDelete(row, idx) {
      if (row.isDel) {
        this.$modalSure().then(() => {
          orderDeleteApi({ orderNo: row.orderId }).then(() => {
            this.$ElMessage.success('删除成功');
            if (this.tableData.data.length === 1 && this.tableFrom.page > 1)
              this.tableFrom.page = this.tableFrom.page - 1;
            this.getList();
          });
        });
      } else {
        this.$confirm('您选择的的订单存在用户未删除的订单，无法删除用户未删除的订单！', '提示', {
          confirmButtonText: '确定',
          type: 'error',
        });
      }
    },
    // 详情
    onOrderDetails(id) {
      this.orderId = id;
      this.$refs.orderDetail.getDetail(id);
      this.$refs.orderDetail.dialogVisible = true;
    },
    // 订单记录
    onOrderLog(id) {
      this.tableFromLog.limit = 10;
      this.orderId = id;
      this.dialogVisibleJI = true;
      this.getOrderStatusList(id);
    },
    //订单记录请求列表
    getOrderStatusList(id) {
      this.LogLoading = true;
      this.tableFromLog.id = id;
      orderLogApi(this.tableFromLog)
        .then((res) => {
          this.tableDataLog.data = res.records;
          this.tableDataLog.total = res.total;
          this.LogLoading = false;
        })
        .catch(() => {
          this.LogLoading = false;
        });
    },
    pageChangeLog(page) {
      this.tableFromLog.page = page;
      this.getOrderStatusList(this.orderId);
    },
    handleSizeChangeLog(val) {
      this.tableFromLog.limit = val;
      this.getOrderStatusList(this.orderId);
    },
    handleClose() {
      this.dialogVisible = false;
    },
    // 备注
    onOrderMark(row) {
      this.$modalPrompt('textarea', '订单备注', null, '订单备注').then((V) => {
        orderMarkApi({ mark: V, id: row.id }).then(() => {
          this.$ElMessage.success('操作成功');
          this.getList();
        });
      });
    },
    handleSelectionChange(val) {
      this.selectionList = val;
      const data = [];
      this.selectionList.map((item) => {
        data.push(item.orderId);
      });
      this.ids = data.join(',');
    },
    // 选择时间
    selectChange(tab) {
      this.timeVal = [];
      this.tableFrom.page = 1;
      this.getList();
      this.getOrderStatusNum();
      // this.getOrderListData();
    },
    // 具体日期
    onchangeTime(e) {
      this.timeVal = e;
      this.tableFrom.dateLimit = e ? this.timeVal.join(',') : '';
      this.tableFrom.page = 1;
      this.getList();
      this.getOrderStatusNum();
      // this.getOrderListData();
    },
    // 编辑
    edit(row) {
      //this.getDetail(row.orderId);
      this.orderId = row.orderId;

      this.editData = {
        id: row.id,
        orderId: row.orderId,
        proTotalPrice: row.proTotalPrice,
        beforePayPrice: row.beforePayPrice ? row.beforePayPrice : row.payPrice,
        payPrice: row.payPrice,
      };
      this.dialogVisible = true;
    },
    handlerSubmit(formValue) {
      let data = {
        id: formValue.id || formValue.orderId,
        payPrice: formValue.payPrice,
      };
      updatePriceApi(data).then((data) => {
        this.$ElMessage.success('编辑成功');
        this.dialogVisible = false;
        this.getList();
      });
    },
    // 列表
    getList() {
      this.listLoading = true;
      orderListApi(this.tableFrom)
        .then((res) => {
          this.tableData.data = res.records || [];
          this.tableData.total = res.total;
          this.listLoading = false;
          this.checkedCities = this.$cache.local.has('order_stroge')
            ? this.$cache.local.getJSON('order_stroge')
            : this.checkedCities;
        })
        .catch(() => {
          this.listLoading = false;
        });
    },
    // 数据统计
    getOrderListData() {
      orderListDataApi({ dateLimit: this.tableFrom.dateLimit }).then((res) => {
        this.cardLists = [
          { name: '订单数量', count: res.count, color: '#1890FF', class: 'one', icon: 'icondingdan' },
          { name: '订单金额', count: res.amount, color: '#A277FF', class: 'two', icon: 'icondingdanjine' },
          { name: '余额支付金额', count: res.yueAmount, color: '#1BBE6B', class: 'three', icon: 'iconyuezhifujine2' },
        ];
      });
    },
    // 获取各状态数量
    getOrderStatusNum() {
      orderStatusNumApi({
        dateLimit: this.tableFrom.dateLimit,
        type: this.tableFrom.type,
        orderId: this.tableFrom.orderNo,
      })
        .then((res) => {
          this.orderChartType = res;
        })
        .catch(() => {});
    },
    pageChange(page) {
      this.tableFrom.page = page;
      this.getList();
    },
    handleSizeChange(val) {
      this.tableFrom.limit = val;
      this.getList();
    },
    exports() {
      let data = {
        dateLimit: this.tableFrom.dateLimit,
        orderNo: this.tableFrom.orderNo,
        status: this.tableFrom.status,
        type: this.tableFrom.type,
      };
      orderExcelApi(data).then((res) => {
        window.open(res.fileName);
      });
    },
    handleCheckAllChange(val) {
      this.checkedCities = val ? this.columnData : [];
      this.isIndeterminate = false;
    },
    handleCheckedCitiesChange(value) {
      let checkedCount = value.length;
      this.checkAll = checkedCount === this.columnData.length;
      this.isIndeterminate = checkedCount > 0 && checkedCount < this.columnData.length;
    },
    checkSave() {
      this.card_select_show = false;
      this.$modal.loading('正在保存到本地，请稍候...');
      this.$cache.local.setJSON('order_stroge', this.checkedCities);
      setTimeout(this.$modal.closeLoading(), 1000);
    },
  },
};
</script>
<style lang="scss" scoped>
.el-table__body {
  width: 100%;
  table-layout: fixed !important;
}

.demo-table-expand {
  :deep(label) {
    width: 83px !important;
  }
}

.refunding {
  span {
    display: block;
  }
}

.el-dropdown-link {
  cursor: pointer;
  color: #409eff;
  font-size: 12px;
}

.el-icon-arrow-down {
  font-size: 12px;
}

.tabBox_tit {
  font-size: 12px !important;
  /*margin: 0 2px 0 10px;*/
  letter-spacing: 1px;
  /*padding: 5px 0;*/
  box-sizing: border-box;
}

.text_overflow {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  max-width: 400px;
}

.pup_card {
  width: 200px;
  border-radius: 5px;
  padding: 5px;
  box-sizing: border-box;
  font-size: 12px;
  line-height: 16px;
}

.flex-column {
  display: flex;
  flex-direction: column;
}

.mt20 {
  margin-top: 20px;
}

.relative {
  position: relative;
}

.card_abs {
  position: absolute;
  padding-bottom: 15px;
  top: 520px;
  right: 40px;
  width: 200px;
  background: #fff;
  z-index: 99999;
  box-shadow: 0px 0px 14px 0px rgba(0, 0, 0, 0.1);
}

.cell_ht {
  height: 50px;
  padding: 15px 20px;
  box-sizing: border-box;
  border-bottom: 1px solid #eeeeee;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.check_cell {
  width: 100%;
  padding: 15px 20px 0;
}

:deep() .el-checkbox__input.is-checked + .el-checkbox__label {
  color: #606266;
}
.block {
  margin-bottom: 20px;
}
</style>
