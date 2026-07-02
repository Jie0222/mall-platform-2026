<template>
  <div class="divBox">
    <el-card class="box-card">
      <template #header><div class="clearfix mt5">
        <el-form inline>
          <el-form-item label="用户名称：">
            <el-input v-model="tableFrom.keywords" placeholder="请输入用户名称" class="selWidth"> </el-input>
            <el-button class="ml30" type="primary" @click="search">搜索</el-button>
          </el-form-item>
        </el-form>
      </div></template>
      <el-table v-loading="loading" :data="tableData.data" width="800px" size="small">
        <el-table-column label="" width="40">
          <template #default="scope">
            <el-radio
              v-model="templateRadio"
              :label="scope.row.uid"
              @change="getTemplateRow(scope.$index, scope.row)"
              >&nbsp;</el-radio
            >
          </template>
        </el-table-column>
        <el-table-column prop="uid" label="ID" min-width="60" />
        <el-table-column prop="nickname" label="用户名称" min-width="130" />
        <el-table-column label="用户头像" min-width="80">
          <template #default="scope">
            <div class="demo-image__preview">
              <el-image class="tabImage" :src="scope.row.avatar" :preview-src-list="[scope.row.avatar]" />
            </div>
          </template>
        </el-table-column>
        <el-table-column label="性别" min-width="80">
          <template #default="scope">
            <span>{{ saxFilter(scope.row.sex) }}</span>
          </template>
        </el-table-column>
        <el-table-column label="地区" min-width="130">
          <template #default="scope">
            <span>{{ scope.row.addres }}</span>
          </template>
        </el-table-column>
      </el-table>
      <div class="acea-row row-between">
        <el-pagination
          :page-sizes="[10, 20, 30, 40]"
          :page-size="tableFrom.limit"
          :current-page="tableFrom.page"
          layout=" sizes, prev, pager, next, jumper"
          :total="tableData.total"
          @size-change="handleSizeChange"
          @current-change="pageChange"
        />
        <div class="mt30">
          <el-button @click="closeDialog">取消</el-button>
          <el-button type="primary" @click="closeDialog">确定</el-button>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script>
import { userListApi } from '@/api/user';
export default {
  name: 'UserList',
  data() {
    return {
      templateRadio: 0,
      loading: false,
      tableData: {
        data: [],
        total: 0,
      },
      tableFrom: {
        page: 1,
        limit: 10,
        keywords: '',
      },
    };
  },
  mounted() {
    this.getList();
  },
  methods: {
    saxFilter(status) {
      const statusMap = {
        0: '未知',
        1: '男',
        2: '女',
      };
      return statusMap[status];
    },
    closeDialog() {
      this.$emit('closeDialog');
    },
    getTemplateRow(idx, row) {
      this.$emit('getTemplateRow', row);
    },
    // 列表
    getList() {
      this.loading = true;
      userListApi(this.tableFrom)
        .then((res) => {
          this.tableData.data = res.records || [];
          this.tableData.total = res.total || 0;
          this.loading = false;
        })
        .catch((res) => {
          this.tableData.data = [];
          this.loading = false;
        });
    },
    search() {
      this.loading = true;
      userListApi({ keywords: this.tableFrom.keywords })
        .then((res) => {
          this.tableData.data = res.records || [];
          this.tableData.total = res.total || 0;
          this.loading = false;
        })
        .catch((res) => {
          this.tableData.data = [];
          this.loading = false;
        });
    },
    pageChange(page) {
      this.tableFrom.page = page;
      this.getList();
    },
    handleSizeChange(val) {
      this.tableFrom.limit = val;
      this.getList();
    },
  },
};
</script>

<style lang="scss" scoped>
:deep().el-table .cell {
  padding-left: 20px !important;
}
.mt5 {
  margin-top: 5px;
}
:deep() .el-card__body {
  padding: 30px 24px !important;
}
:deep() .el-form-item {
  margin-bottom: 0px !important;
}
:deep() .el-card__body {
  padding: 20px 24px !important;
}
</style>
