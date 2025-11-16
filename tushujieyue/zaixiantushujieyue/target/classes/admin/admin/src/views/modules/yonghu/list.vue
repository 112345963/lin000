<template>
  <div
    class="main-content"
    :style="{
      width: 'calc(100% - 40px)',
      padding: '20px 30px',
      margin: '20px 0 0 auto',
      fontSize: '15px',
      borderRadius: '10px',
      background: '#fff',
    }"
  >
    <!-- 列表页 -->
    <template v-if="showFlag">
      <el-form
        class="center-form-pv"
        :style="{ margin: '0 10px 20px' }"
        :inline="true"
        :model="searchForm"
      >
        <el-row
          :style="{
            padding: '10px',
            flexWrap: 'wrap',
            background: '#fff',
            display: 'flex',
          }"
        >
          <div
            :style="{
              alignItems: 'center',
              margin: '-2px 10px 10px 0',
              display: 'flex',
            }"
          >
            <label
              :style="{
                margin: '0 10px 0 0',
                whiteSpace: 'nowrap',
                color: '#666',
                display: 'inline-block',
                lineHeight: '40px',
                fontSize: 'inherit',
                fontWeight: '500',
                height: '40px',
              }"
              class="item-label"
              >用户账号</label
            >
            <el-input
              v-model="searchForm.yonghuzhanghao"
              placeholder="用户账号"
              @keydown.enter.native="search()"
              clearable
            ></el-input>
          </div>

          <el-button
            class="search"
            type="success"
            @click="search()"
            :style="{
              border: '0',
              cursor: 'pointer',
              borderRadius: '8px',
              padding: '0 24px',
              background: 'linear-gradient(135deg, #409eff 0%, #3a8eea 100%)',
              fontSize: '15px',
              fontWeight: '600',
              height: '42px',
              boxShadow: '0 3px 10px rgba(64,158,255,0.3)',
              transition: 'all 0.3s ease',
            }"
          >
            <span
              class="icon iconfont icon-fangdajing07"
              :style="{
                margin: '0 6px 0 0',
                fontSize: '16px',
                color: '#fff',
                verticalAlign: 'middle',
              }"
            ></span>
            查询
          </el-button>
        </el-row>

        <el-row
          class="actions"
          :style="{
            padding: '15px',
            margin: '20px 0',
            flexWrap: 'wrap',
            background: 'linear-gradient(135deg, #fff 0%, #fafafa 100%)',
            display: 'flex',
            borderRadius: '10px',
            boxShadow: '0 2px 12px rgba(0,0,0,0.06)',
          }"
        >
          <el-button
            class="add"
            v-if="isAuth('yonghu', '新增')"
            type="success"
            @click="addOrUpdateHandler()"
            :style="{
              border: '0',
              cursor: 'pointer',
              borderRadius: '8px',
              padding: '0 24px',
              margin: '4px 10px 4px 0',
              background: 'linear-gradient(135deg, #67c23a 0%, #5daf34 100%)',
              fontSize: '15px',
              fontWeight: '600',
              height: '40px',
              boxShadow: '0 3px 10px rgba(103,194,58,0.3)',
              transition: 'all 0.3s ease',
            }"
          >
            <span
              class="icon iconfont icon-tianjia16"
              :style="{
                margin: '0 6px 0 0',
                fontSize: '15px',
                color: '#fff',
                verticalAlign: 'middle',
              }"
            ></span>
            添加
          </el-button>
          <el-button
            class="del"
            v-if="isAuth('yonghu', '删除')"
            :disabled="dataListSelections.length ? false : true"
            type="danger"
            @click="deleteHandler()"
            :style="{
              border: '0',
              cursor: dataListSelections.length ? 'pointer' : 'not-allowed',
              borderRadius: '8px',
              padding: '0 24px',
              margin: '4px 10px 4px 0',
              background: dataListSelections.length
                ? 'linear-gradient(135deg, #f56c6c 0%, #f25555 100%)'
                : 'linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%)',
              color: dataListSelections.length ? '#fff' : '#c0c4cc',
              fontSize: '15px',
              fontWeight: '600',
              height: '40px',
              boxShadow: dataListSelections.length
                ? '0 3px 10px rgba(245,108,108,0.3)'
                : 'none',
              opacity: dataListSelections.length ? 1 : 0.7,
              transition: 'all 0.3s ease',
            }"
          >
            <span
              class="icon iconfont icon-shanchu1"
              :style="{
                margin: '0 6px 0 0',
                fontSize: '15px',
                color: dataListSelections.length ? '#fff' : '#c0c4cc',
                verticalAlign: 'middle',
              }"
            ></span>
            删除
          </el-button>
        </el-row>
      </el-form>
      <div
        :style="{
          width: '100%',
          padding: '0 10px',
          fontSize: '14px',
          color: '#000',
        }"
      >
        <el-table
          class="tables"
          :stripe="false"
          :style="{
            padding: '10px 0',
            borderColor: '#eee',
            borderRadius: '20px 20px 0 0',
            borderWidth: '0',
            background: '#fff',
            width: '100%',
            fontSize: 'inherit',
            borderStyle: 'solid',
          }"
          :border="false"
          v-if="isAuth('yonghu', '查看')"
          :data="dataList"
          v-loading="dataListLoading"
          @selection-change="selectionChangeHandler"
        >
          <el-table-column
            :resizable="true"
            type="selection"
            align="center"
            width="50"
          ></el-table-column>
          <el-table-column
            :resizable="true"
            :sortable="true"
            label="序号"
            type="index"
            width="50"
          />
          <el-table-column
            :resizable="true"
            :sortable="true"
            prop="yonghuzhanghao"
            label="用户账号"
          >
            <template slot-scope="scope">
              {{ scope.row.yonghuzhanghao }}
            </template>
          </el-table-column>
          <el-table-column
            :resizable="true"
            :sortable="true"
            prop="yonghuxingming"
            label="用户姓名"
          >
            <template slot-scope="scope">
              {{ scope.row.yonghuxingming }}
            </template>
          </el-table-column>
          <el-table-column
            :resizable="true"
            prop="touxiang"
            width="200"
            label="头像"
          >
            <template slot-scope="scope">
              <div v-if="scope.row.touxiang">
                <img
                  v-if="
                    scope.row.touxiang.substring(0, 4) == 'http' &&
                    scope.row.touxiang.split(',w').length > 1
                  "
                  :src="scope.row.touxiang"
                  width="100"
                  height="100"
                  style="object-fit: cover"
                  @click="imgPreView(scope.row.touxiang)"
                />
                <img
                  v-else-if="scope.row.touxiang.substring(0, 4) == 'http'"
                  :src="scope.row.touxiang.split(',')[0]"
                  width="100"
                  height="100"
                  style="object-fit: cover"
                  @click="imgPreView(scope.row.touxiang.split(',')[0])"
                />
                <img
                  v-else
                  :src="$base.url + scope.row.touxiang.split(',')[0]"
                  width="100"
                  height="100"
                  style="object-fit: cover"
                  @click="
                    imgPreView($base.url + scope.row.touxiang.split(',')[0])
                  "
                />
              </div>
              <div v-else>无图片</div>
            </template>
          </el-table-column>
          <el-table-column
            :resizable="true"
            :sortable="true"
            prop="xingbie"
            label="性别"
          >
            <template slot-scope="scope">
              {{ scope.row.xingbie }}
            </template>
          </el-table-column>
          <el-table-column
            :resizable="true"
            :sortable="true"
            prop="shoujihaoma"
            label="手机号码"
          >
            <template slot-scope="scope">
              {{ scope.row.shoujihaoma }}
            </template>
          </el-table-column>
          <el-table-column width="300" label="操作">
            <template slot-scope="scope">
              <el-button
                class="view"
                v-if="isAuth('yonghu', '查看')"
                type="success"
                @click="addOrUpdateHandler(scope.row.id, 'info')"
              >
                <span
                  class="icon iconfont icon-xihuan"
                  :style="{
                    margin: '0 2px',
                    fontSize: '14px',
                    color: '#fff',
                    display: 'none',
                    height: '40px',
                  }"
                ></span>
                查看
              </el-button>
              <el-button
                class="edit"
                v-if="isAuth('yonghu', '修改')"
                type="success"
                @click="addOrUpdateHandler(scope.row.id)"
              >
                <span
                  class="icon iconfont icon-xihuan"
                  :style="{
                    margin: '0 2px',
                    fontSize: '14px',
                    color: '#fff',
                    display: 'none',
                    height: '40px',
                  }"
                ></span>
                修改
              </el-button>

              <el-button
                class="del"
                v-if="isAuth('yonghu', '删除')"
                type="primary"
                @click="deleteHandler(scope.row.id)"
              >
                <span
                  class="icon iconfont icon-xihuan"
                  :style="{
                    margin: '0 2px',
                    fontSize: '14px',
                    color: '#fff',
                    display: 'none',
                    height: '40px',
                  }"
                ></span>
                删除
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>
      <el-pagination
        @size-change="sizeChangeHandle"
        @current-change="currentChangeHandle"
        :current-page="pageIndex"
        background
        :page-sizes="[10, 50, 100, 200]"
        :page-size="pageSize"
        :layout="layouts.join()"
        :total="totalPage"
        prev-text="上一页 "
        next-text="下一页 "
        :hide-on-single-page="false"
        :style="{
          padding: '0',
          boxShadow: 'inset 0px 3px 6px 0px #ccc',
          margin: '20px auto 0',
          whiteSpace: 'nowrap',
          color: '#333',
          textAlign: 'center',
          background: '#fff',
          width: '60%',
          fontSize: 'inherit',
          fontWeight: '500',
        }"
      ></el-pagination>
    </template>

    <!-- 添加/修改页面  将父组件的search方法传递给子组件-->
    <add-or-update
      v-if="addOrUpdateFlag"
      :parent="this"
      ref="addOrUpdate"
    ></add-or-update>

    <el-dialog title="预览图" :visible.sync="previewVisible" width="50%">
      <img :src="previewImg" alt="" style="width: 100%" />
    </el-dialog>
  </div>
</template>

<script>
import axios from "axios";
import AddOrUpdate from "./add-or-update";
import { Loading } from "element-ui";
export default {
  data() {
    return {
      indexQueryCondition: "",
      searchForm: {
        key: "",
      },
      form: {},
      dataList: [],
      pageIndex: 1,
      pageSize: 10,
      totalPage: 0,
      dataListLoading: false,
      dataListSelections: [],
      showFlag: true,
      addOrUpdateFlag: false,
      layouts: ["total", "prev", "pager", "next", "sizes", "jumper"],
      previewImg: "",
      previewVisible: false,
    };
  },
  created() {
    this.init();
    this.getDataList();
    this.contentStyleChange();
  },
  mounted() {},
  filters: {
    htmlfilter: function (val) {
      return val.replace(/<[^>]*>/g).replace(/undefined/g, "");
    },
  },
  computed: {
    tablename() {
      return this.$storage.get("sessionTable");
    },
  },
  components: {
    AddOrUpdate,
  },
  methods: {
    imgPreView(url) {
      this.previewImg = url;
      this.previewVisible = true;
    },
    contentStyleChange() {
      this.contentPageStyleChange();
    },
    // 分页
    contentPageStyleChange() {
      let arr = [];

      // if(this.contents.pageTotal) arr.push('total')
      // if(this.contents.pageSizes) arr.push('sizes')
      // if(this.contents.pagePrevNext){
      //   arr.push('prev')
      //   if(this.contents.pagePager) arr.push('pager')
      //   arr.push('next')
      // }
      // if(this.contents.pageJumper) arr.push('jumper')
      // this.layouts = arr.join()
      // this.contents.pageEachNum = 10
    },

    init() {},
    search() {
      this.pageIndex = 1;
      this.getDataList();
    },

    // 获取数据列表
    getDataList() {
      this.dataListLoading = true;
      let params = {
        page: this.pageIndex,
        limit: this.pageSize,
        sort: "id",
        order: "desc",
      };
      if (
        this.searchForm.yonghuzhanghao != "" &&
        this.searchForm.yonghuzhanghao != undefined
      ) {
        params["yonghuzhanghao"] = "%" + this.searchForm.yonghuzhanghao + "%";
      }
      if (
        this.searchForm.xingbie != "" &&
        this.searchForm.xingbie != undefined
      ) {
        params["xingbie"] = this.searchForm.xingbie;
      }
      let user = JSON.parse(this.$storage.getObj("userForm"));
      this.$http({
        url: "yonghu/page",
        method: "get",
        params: params,
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.dataList = data.data.list;
          this.totalPage = data.data.total;
        } else {
          this.dataList = [];
          this.totalPage = 0;
        }
        this.dataListLoading = false;
      });
    },
    // 每页数
    sizeChangeHandle(val) {
      this.pageSize = val;
      this.pageIndex = 1;
      this.getDataList();
    },
    // 当前页
    currentChangeHandle(val) {
      this.pageIndex = val;
      this.getDataList();
    },
    // 多选
    selectionChangeHandler(val) {
      this.dataListSelections = val;
    },
    // 添加/修改
    addOrUpdateHandler(id, type) {
      this.showFlag = false;
      this.addOrUpdateFlag = true;
      this.crossAddOrUpdateFlag = false;
      if (type != "info" && type != "msg") {
        type = "else";
      }
      this.$nextTick(() => {
        this.$refs.addOrUpdate.init(id, type);
      });
    },
    // 删除
    async deleteHandler(id) {
      var ids = id
        ? [Number(id)]
        : this.dataListSelections.map((item) => {
            return Number(item.id);
          });
      await this.$confirm(
        `确定进行[${id ? "删除" : "批量删除"}]操作?`,
        "提示",
        {
          confirmButtonText: "确定",
          cancelButtonText: "取消",
          type: "warning",
        }
      ).then(async () => {
        await this.$http({
          url: "yonghu/delete",
          method: "post",
          data: ids,
        }).then(async ({ data }) => {
          if (data && data.code === 0) {
            this.$message({
              message: "操作成功",
              type: "success",
              duration: 1500,
              onClose: () => {
                this.search();
              },
            });
          } else {
            this.$message.error(data.msg);
          }
        });
      });
    },
  },
};
</script>

<style lang="scss" scoped>
.center-form-pv {
  .el-date-editor.el-input {
    width: auto;
  }
}

.el-input {
  width: auto;
}

.center-form-pv .el-input {
  width: 100%;
}
.center-form-pv .el-input /deep/ .el-input__inner {
  border: 1px solid #e0e0e0;
  border-radius: 6px;
  padding: 0 15px;
  color: #666;
  width: 180px;
  font-size: 14px;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
}
.center-form-pv .el-input /deep/ .el-input__inner:hover {
  border-color: #409eff;
}
.center-form-pv .el-input /deep/ .el-input__inner:focus {
  border-color: #409eff;
  box-shadow: 0 2px 8px rgba(64, 158, 255, 0.15);
}

.center-form-pv .el-select {
  width: 100%;
}
.center-form-pv .el-select /deep/ .el-input__inner {
  border: 1px solid #e0e0e0;
  border-radius: 6px;
  padding: 0 30px 0 15px;
  color: #666;
  width: 180px;
  font-size: 14px;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
}
.center-form-pv .el-select /deep/ .el-input__inner:hover {
  border-color: #409eff;
}

.center-form-pv .el-date-editor {
  width: 100%;
}

.center-form-pv .el-date-editor /deep/ .el-input__inner {
  border: 1px solid #e0e0e0;
  border-radius: 6px;
  padding: 0 15px 0 35px;
  color: #666;
  width: 180px;
  font-size: 14px;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
}
.center-form-pv .el-date-editor /deep/ .el-input__inner:hover {
  border-color: #409eff;
}

.center-form-pv .search {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  color: #fff;
  background: linear-gradient(135deg, #409eff 0%, #3a8eea 100%);
  width: auto;
  font-size: 14px;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(64, 158, 255, 0.25);
}

.center-form-pv .search:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.35);
}

.center-form-pv .search:active {
  transform: translateY(0);
}

.center-form-pv .actions .add {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 4px 8px 4px 0;
  color: #fff;
  background: linear-gradient(135deg, #157ed2 0%, #1270bc 100%);
  width: auto;
  font-size: inherit;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(21, 126, 210, 0.25);
}

.center-form-pv .actions .add:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(21, 126, 210, 0.35);
}

.center-form-pv .actions .del {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 4px 8px 4px 0;
  color: #fff;
  background: linear-gradient(135deg, #59b5ff 0%, #4aa3ef 100%);
  width: auto;
  font-size: inherit;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(89, 181, 255, 0.25);
}

.center-form-pv .actions .del:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(89, 181, 255, 0.35);
}

.center-form-pv .actions .statis {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 4px 8px 4px 0;
  color: #fff;
  background: linear-gradient(135deg, #3bc1ff 0%, #2db0ef 100%);
  width: auto;
  font-size: inherit;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(59, 193, 255, 0.25);
}

.center-form-pv .actions .statis:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(59, 193, 255, 0.35);
}

.center-form-pv .actions .btn18 {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 4px 8px 4px 0;
  color: #fff;
  background: linear-gradient(135deg, #55d8ec 0%, #46c7dc 100%);
  width: auto;
  font-size: inherit;
  height: 38px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(85, 216, 236, 0.25);
}

.center-form-pv .actions .btn18:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(85, 216, 236, 0.35);
}

// table - 优化后的表格样式
.el-table /deep/ .el-table__header-wrapper thead {
  color: #333;
  font-weight: 600;
  width: 100%;
}

.el-table /deep/ .el-table__header-wrapper thead tr {
  background: linear-gradient(135deg, #6db5fa 0%, #5ca5ea 100%);
}

.el-table /deep/ .el-table__header-wrapper thead tr th {
  padding: 12px 0;
  background: none;
  border-color: rgba(255, 255, 255, 0.3);
  border-width: 0 1px 0 0;
  border-style: solid;
  text-align: center;
}

.el-table /deep/ .el-table__header-wrapper thead tr th .cell {
  padding: 0 10px;
  word-wrap: normal;
  color: #fff;
  white-space: normal;
  font-weight: 600;
  display: flex;
  vertical-align: middle;
  font-size: 14px;
  line-height: 24px;
  text-overflow: ellipsis;
  word-break: break-all;
  width: 100%;
  align-items: center;
  position: relative;
  min-width: 110px;
  text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
}

.el-table /deep/ .el-table__body-wrapper tbody {
  width: 100%;
}

.el-table /deep/ .el-table__body-wrapper tbody tr {
  background: #fff;
  transition: all 0.3s ease;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td {
  padding: 10px 0;
  color: #666;
  background: #fff;
  font-size: inherit;
  border-color: #f0f0f0;
  border-width: 0 0 1px 0;
  border-style: solid;
  text-align: left;
  transition: all 0.3s ease;
}

.el-table /deep/ .el-table__body-wrapper tbody tr.el-table__row--striped td {
  background: #fafafa;
}

.el-table /deep/ .el-table__body-wrapper tbody tr:hover td {
  padding: 10px 0;
  color: #333;
  background: #f5f9ff;
  border-color: #e8f2ff;
  border-width: 0 0 1px 0;
  border-style: solid;
  text-align: left;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .cell {
  padding: 0 10px;
  overflow: hidden;
  word-break: break-all;
  white-space: normal;
  font-size: inherit;
  line-height: 24px;
  text-overflow: ellipsis;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .view {
  border: 1px solid #409eff;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 15px;
  margin: 0 8px 8px 0;
  color: #409eff;
  background: transparent;
  width: auto;
  font-size: 13px;
  height: 32px;
  transition: all 0.3s ease;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .view:hover {
  color: #fff;
  background: #409eff;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(64, 158, 255, 0.3);
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .edit {
  border: 1px solid #67c23a;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 15px;
  margin: 0 8px 8px 0;
  color: #67c23a;
  background: transparent;
  width: auto;
  font-size: 13px;
  height: 32px;
  transition: all 0.3s ease;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .edit:hover {
  color: #fff;
  background: #67c23a;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(103, 194, 58, 0.3);
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .del {
  border: 1px solid #f56c6c;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 15px;
  margin: 0 8px 8px 0;
  color: #f56c6c;
  background: transparent;
  width: auto;
  font-size: 13px;
  height: 32px;
  transition: all 0.3s ease;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .del:hover {
  color: #fff;
  background: #f56c6c;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(245, 108, 108, 0.3);
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .btn8 {
  border: 1px solid #e6a23c;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 15px;
  margin: 0 8px 8px 0;
  color: #e6a23c;
  background: transparent;
  width: auto;
  font-size: 13px;
  height: 32px;
  transition: all 0.3s ease;
}

.el-table /deep/ .el-table__body-wrapper tbody tr td .btn8:hover {
  color: #fff;
  background: #e6a23c;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(230, 162, 60, 0.3);
}

// 分页器容器样式
.main-content .el-pagination {
  padding: 20px 0;
  margin: 30px auto 20px;
  background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
  display: flex;
  justify-content: center;
  align-items: center;
  flex-wrap: wrap;
  width: 70%;
  min-width: 600px;
}

// 总数显示
.main-content .el-pagination /deep/ .el-pagination__total {
  margin: 0 20px 0 10px;
  padding: 0 15px;
  color: #606266;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
  font-size: 14px;
  line-height: 40px;
  height: 40px;
  border-radius: 8px;
  background: linear-gradient(135deg, #e8f4ff 0%, #d4e9ff 100%);
}

// 上一页按钮
.main-content .el-pagination /deep/ .btn-prev {
  border: 2px solid #e0e6ed;
  border-radius: 8px;
  padding: 0;
  margin: 0 8px;
  color: #606266;
  background: #ffffff;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  vertical-align: middle;
  font-size: 16px;
  font-weight: 600;
  line-height: 40px;
  min-width: 80px;
  height: 40px;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
  overflow: hidden;
}

.main-content .el-pagination /deep/ .btn-prev::before {
  content: "";
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(
    90deg,
    transparent,
    rgba(64, 158, 255, 0.1),
    transparent
  );
  transition: left 0.5s;
}

.main-content .el-pagination /deep/ .btn-prev:hover::before {
  left: 100%;
}

.main-content .el-pagination /deep/ .btn-prev:hover {
  color: #409eff;
  border-color: #409eff;
  background: linear-gradient(135deg, #ecf5ff 0%, #d9ecff 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.2);
}

.main-content .el-pagination /deep/ .btn-prev:active {
  transform: translateY(0);
}

// 下一页按钮
.main-content .el-pagination /deep/ .btn-next {
  border: 2px solid #e0e6ed;
  border-radius: 8px;
  padding: 0;
  margin: 0 8px;
  color: #606266;
  background: #ffffff;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  vertical-align: middle;
  font-size: 16px;
  font-weight: 600;
  line-height: 40px;
  min-width: 80px;
  height: 40px;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
  overflow: hidden;
}

.main-content .el-pagination /deep/ .btn-next::before {
  content: "";
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(
    90deg,
    transparent,
    rgba(64, 158, 255, 0.1),
    transparent
  );
  transition: left 0.5s;
}

.main-content .el-pagination /deep/ .btn-next:hover::before {
  left: 100%;
}

.main-content .el-pagination /deep/ .btn-next:hover {
  color: #409eff;
  border-color: #409eff;
  background: linear-gradient(135deg, #ecf5ff 0%, #d9ecff 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.2);
}

.main-content .el-pagination /deep/ .btn-next:active {
  transform: translateY(0);
}

// 禁用状态的上一页
.main-content .el-pagination /deep/ .btn-prev:disabled {
  border: 2px solid #f0f2f5;
  cursor: not-allowed;
  border-radius: 8px;
  padding: 0;
  margin: 0 8px;
  color: #c0c4cc;
  background: #f5f7fa;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  vertical-align: middle;
  font-size: 16px;
  font-weight: 600;
  line-height: 40px;
  min-width: 80px;
  height: 40px;
  opacity: 0.6;
}

.main-content .el-pagination /deep/ .btn-prev:disabled:hover {
  transform: none;
  box-shadow: none;
}

// 禁用状态的下一页
.main-content .el-pagination /deep/ .btn-next:disabled {
  border: 2px solid #f0f2f5;
  cursor: not-allowed;
  border-radius: 8px;
  padding: 0;
  margin: 0 8px;
  color: #c0c4cc;
  background: #f5f7fa;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  vertical-align: middle;
  font-size: 16px;
  font-weight: 600;
  line-height: 40px;
  min-width: 80px;
  height: 40px;
  opacity: 0.6;
}

.main-content .el-pagination /deep/ .btn-next:disabled:hover {
  transform: none;
  box-shadow: none;
}

// 页码容器
.main-content .el-pagination /deep/ .el-pager {
  padding: 0;
  margin: 0 5px;
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
  gap: 6px;
}

// 页码按钮
.main-content .el-pagination /deep/ .el-pager .number {
  cursor: pointer;
  border: 2px solid transparent;
  border-radius: 8px;
  padding: 0;
  margin: 0;
  color: #606266;
  background: #ffffff;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  vertical-align: middle;
  font-size: 14px;
  font-weight: 500;
  line-height: 40px;
  text-align: center;
  min-width: 40px;
  height: 40px;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
  overflow: hidden;
}

.main-content .el-pagination /deep/ .el-pager .number::after {
  content: "";
  position: absolute;
  width: 100%;
  height: 100%;
  top: 0;
  left: 0;
  background: radial-gradient(
    circle,
    rgba(64, 158, 255, 0.1) 0%,
    transparent 70%
  );
  transform: scale(0);
  transition: transform 0.4s;
}

.main-content .el-pagination /deep/ .el-pager .number:hover::after {
  transform: scale(1);
}

.main-content .el-pagination /deep/ .el-pager .number:hover {
  color: #409eff;
  border-color: #c6e2ff;
  background: linear-gradient(135deg, #f0f7ff 0%, #e6f2ff 100%);
  transform: translateY(-2px);
  box-shadow: 0 3px 8px rgba(64, 158, 255, 0.15);
}

// 激活状态的页码
.main-content .el-pagination /deep/ .el-pager .number.active {
  cursor: default;
  border: 2px solid transparent;
  border-radius: 8px;
  padding: 0;
  margin: 0;
  color: #ffffff;
  background: linear-gradient(135deg, #409eff 0%, #2d8cf0 100%);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  vertical-align: middle;
  font-size: 14px;
  font-weight: 700;
  line-height: 40px;
  text-align: center;
  min-width: 40px;
  height: 40px;
  box-shadow: 0 4px 15px rgba(64, 158, 255, 0.35);
  transform: scale(1.05);
  position: relative;
}

.main-content .el-pagination /deep/ .el-pager .number.active::before {
  content: "";
  position: absolute;
  width: 100%;
  height: 100%;
  top: 0;
  left: 0;
  background: linear-gradient(
    45deg,
    rgba(255, 255, 255, 0.2) 0%,
    transparent 100%
  );
  border-radius: 8px;
}

// 更多页码按钮(...)
.main-content .el-pagination /deep/ .el-pager .more {
  cursor: pointer;
  border: none;
  padding: 0;
  margin: 0;
  color: #909399;
  background: transparent;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 14px;
  line-height: 40px;
  min-width: 40px;
  height: 40px;
  transition: all 0.3s ease;
}

.main-content .el-pagination /deep/ .el-pager .more:hover {
  color: #409eff;
  transform: scale(1.2);
}

// 每页显示数量选择器
.main-content .el-pagination /deep/ .el-pagination__sizes {
  margin: 0 15px;
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
  font-size: 14px;
  line-height: 40px;
  height: 40px;
}

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input {
  margin: 0;
  width: 120px;
  position: relative;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__sizes
  .el-input
  .el-input__inner {
  border: 2px solid #e0e6ed;
  cursor: pointer;
  padding: 0 35px 0 15px;
  color: #606266;
  display: inline-block;
  font-size: 14px;
  font-weight: 500;
  line-height: 36px;
  border-radius: 8px;
  outline: 0;
  background: #ffffff;
  width: 100%;
  text-align: left;
  height: 40px;
  transition: all 0.3s ease;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__sizes
  .el-input
  .el-input__inner:hover {
  border-color: #409eff;
  background: #f0f7ff;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__sizes
  .el-input
  .el-input__inner:focus {
  border-color: #409eff;
  box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__sizes
  .el-input
  span.el-input__suffix {
  top: 0;
  position: absolute;
  right: 5px;
  height: 100%;
  display: flex;
  align-items: center;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__sizes
  .el-input
  .el-input__suffix
  .el-select__caret {
  cursor: pointer;
  color: #909399;
  width: 30px;
  font-size: 14px;
  text-align: center;
  transition: all 0.3s ease;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__sizes
  .el-input:hover
  .el-input__suffix
  .el-select__caret {
  color: #409eff;
}

// 跳转输入框
.main-content .el-pagination /deep/ .el-pagination__jump {
  margin: 0 0 0 15px;
  color: #606266;
  display: inline-flex;
  align-items: center;
  vertical-align: middle;
  font-size: 14px;
  font-weight: 500;
  line-height: 40px;
  height: 40px;
}

.main-content .el-pagination /deep/ .el-pagination__jump .el-input {
  border-radius: 8px;
  padding: 0;
  margin: 0 10px;
  display: inline-block;
  width: 60px;
  font-size: 14px;
  position: relative;
  text-align: center;
  height: 40px;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__jump
  .el-input
  .el-input__inner {
  border: 2px solid #e0e6ed;
  cursor: pointer;
  padding: 0 8px;
  color: #606266;
  display: inline-block;
  font-size: 14px;
  font-weight: 600;
  line-height: 36px;
  border-radius: 8px;
  outline: 0;
  background: #ffffff;
  width: 100%;
  text-align: center;
  height: 40px;
  transition: all 0.3s ease;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__jump
  .el-input
  .el-input__inner:hover {
  border-color: #409eff;
  background: #f0f7ff;
}

.main-content
  .el-pagination
  /deep/
  .el-pagination__jump
  .el-input
  .el-input__inner:focus {
  border-color: #409eff;
  box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
  background: #ffffff;
}

// 响应式适配
@media screen and (max-width: 768px) {
  .main-content .el-pagination {
    width: 95%;
    min-width: auto;
    padding: 15px 10px;
  }

  .main-content .el-pagination /deep/ .el-pagination__total {
    margin: 5px;
  }

  .main-content .el-pagination /deep/ .btn-prev,
  .main-content .el-pagination /deep/ .btn-next {
    min-width: 70px;
    font-size: 14px;
    margin: 5px;
  }

  .main-content .el-pagination /deep/ .el-pager .number {
    min-width: 36px;
    height: 36px;
    line-height: 36px;
  }
}

// list one
.one .list1-view {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 0 8px 8px 0;
  outline: none;
  color: #fff;
  background: linear-gradient(135deg, #157ed2 0%, #1270bc 100%);
  width: auto;
  font-size: 14px;
  height: 36px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 6px rgba(21, 126, 210, 0.25);
}

.one .list1-view:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 10px rgba(21, 126, 210, 0.35);
}

.one .list1-edit {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 0 8px 8px 0;
  outline: none;
  color: #fff;
  background: linear-gradient(135deg, #409eff 0%, #3a8eea 100%);
  width: auto;
  font-size: 14px;
  height: 36px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 6px rgba(64, 158, 255, 0.25);
}

.one .list1-edit:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 10px rgba(64, 158, 255, 0.35);
}

.one .list1-del {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 20px;
  margin: 0 8px 8px 0;
  outline: none;
  color: #fff;
  background: linear-gradient(135deg, #f56c6c 0%, #f25555 100%);
  width: auto;
  font-size: 14px;
  height: 36px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 6px rgba(245, 108, 108, 0.25);
}

.one .list1-del:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 10px rgba(245, 108, 108, 0.35);
}

.one .list1-btn8 {
  border: 0;
  cursor: pointer;
  border-radius: 6px;
  padding: 0 24px;
  margin: 0 8px 8px 0;
  outline: none;
  color: #fff;
  background: linear-gradient(135deg, #ff8000 0%, #e67300 100%);
  width: auto;
  font-size: 14px;
  height: 36px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 6px rgba(255, 128, 0, 0.25);
}

.one .list1-btn8:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 10px rgba(255, 128, 0, 0.35);
}

// Switch 开关样式优化
.main-content .el-table .el-switch {
  display: inline-flex;
  vertical-align: middle;
  line-height: 30px;
  position: relative;
  align-items: center;
  height: 30px;
}
.main-content .el-table .el-switch /deep/ .el-switch__label--left {
  cursor: pointer;
  margin: 0 10px 0 0;
  color: #333;
  font-weight: 500;
  display: none;
  vertical-align: middle;
  font-size: 14px;
  transition: 0.3s;
  height: 30px;
}
.main-content .el-table .el-switch /deep/ .el-switch__label--right {
  cursor: pointer;
  margin: 0 0 0 10px;
  color: #333;
  font-weight: 500;
  display: none;
  vertical-align: middle;
  font-size: 14px;
  transition: 0.3s;
  height: 30px;
}
.main-content .el-table .el-switch /deep/ .el-switch__core {
  border: 1px solid #75c0d6;
  cursor: pointer;
  border-radius: 12px;
  margin: 0;
  background: #75c0d6;
  display: inline-block;
  width: 44px;
  box-sizing: border-box;
  transition: all 0.3s ease;
  height: 22px;
  box-shadow: 0 2px 4px rgba(117, 192, 214, 0.2);
}
.main-content .el-table .el-switch /deep/ .el-switch__core::after {
  border-radius: 100%;
  top: 1px;
  left: 1px;
  background: #fff;
  width: 18px;
  position: absolute;
  transition: all 0.3s ease;
  height: 18px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
}
.main-content .el-table .el-switch.is-checked /deep/ .el-switch__core::after {
  margin: 0 0 0 -20px;
  left: 100%;
}

// Rate 评分样式优化
.main-content .el-table .el-rate /deep/ .el-rate__item {
  cursor: pointer;
  display: inline-block;
  vertical-align: middle;
  font-size: 0;
  position: relative;
}
.main-content .el-table .el-rate /deep/ .el-rate__item .el-rate__icon {
  margin: 0 4px;
  display: inline-block;
  font-size: 18px;
  position: relative;
  transition: all 0.3s ease;
}
.main-content .el-table .el-rate /deep/ .el-rate__item .el-rate__icon:hover {
  transform: scale(1.1);
}

// Section内容卡片优化
.section-content {
  cursor: pointer;
  padding: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
  margin: 0 0 20px;
  color: #333;
  background: #fff;
  display: flex;
  width: 100%;
  border-radius: 8px;
  align-items: center;
  position: relative;
  transition: all 0.3s ease;
}

.section-content:hover {
  color: #409eff;
  background: #f5f9ff;
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12);
}

// 聊天内容区域优化
.chat-content {
  padding: 20px;
  width: 100%;
  margin-bottom: 15px;
  max-height: 400px;
  height: 400px;
  overflow-y: auto;
  border: 1px solid #e8e8e8;
  border-radius: 8px;
  background: #fafafa;
  scrollbar-width: thin;
  scrollbar-color: #ddd #f5f5f5;

  .addtime {
    width: 100%;
    text-align: center;
    font-size: 12px;
    color: #999;
    margin: 15px 0;
  }

  .left-content {
    float: left;
    margin-bottom: 15px;
    padding: 12px;
    max-width: 70%;
    display: flex;
    align-items: flex-start;
    animation: slideInLeft 0.3s ease;

    .text-content {
      border-radius: 8px 8px 8px 2px;
    }
  }

  .right-content {
    float: right;
    margin-bottom: 15px;
    padding: 12px;
    max-width: 70%;
    display: flex;
    align-items: flex-start;
    animation: slideInRight 0.3s ease;

    .text-content {
      border-radius: 8px 8px 2px 8px;
    }
  }
}

// 聊天内容滚动条优化
.chat-content::-webkit-scrollbar {
  width: 6px;
}

.chat-content::-webkit-scrollbar-track {
  background: #f5f5f5;
  border-radius: 3px;
}

.chat-content::-webkit-scrollbar-thumb {
  background: #ddd;
  border-radius: 3px;
  transition: all 0.3s ease;
}

.chat-content::-webkit-scrollbar-thumb:hover {
  background: #bbb;
}

// 动画定义
@keyframes slideInLeft {
  from {
    opacity: 0;
    transform: translateX(-20px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

@keyframes slideInRight {
  from {
    opacity: 0;
    transform: translateX(20px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

.clear-float {
  clear: both;
}

.noList {
  color: #9e9e9e;
  width: 100%;
  text-align: center;
  padding: 80px 0;
  font-size: 14px;
}
</style>