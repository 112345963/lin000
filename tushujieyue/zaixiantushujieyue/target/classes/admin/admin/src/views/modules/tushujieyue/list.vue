<template>
	<div class="main-content" :style='{"width":"calc(100% - 40px)","padding":"20px 30px","margin":"20px 0 0 auto","fontSize":"15px","borderRadius":"10px","background":"#fff"}'>
		<!-- 列表页 -->
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 10px 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"padding":"10px","flexWrap":"wrap","background":"#fff","display":"flex"}' >
					<div :style='{"alignItems":"center","margin":"0 10px 10px 0","display":"flex"}'>
						<label :style='{"margin":"0 10px 0 0","whiteSpace":"nowrap","color":"#666","display":"inline-block","lineHeight":"40px","fontSize":"inherit","fontWeight":"500","height":"40px"}' class="item-label">借阅编号</label>
						<el-input v-model="searchForm.jieyuebianhao" placeholder="借阅编号" @keydown.enter.native="search()" clearable></el-input>
					</div>
					<div :style='{"alignItems":"center","margin":"0 10px 10px 0","display":"flex"}'>
						<label :style='{"margin":"0 10px 0 0","whiteSpace":"nowrap","color":"#666","display":"inline-block","lineHeight":"40px","fontSize":"inherit","fontWeight":"500","height":"40px"}' class="item-label">图书名称</label>
						<el-input v-model="searchForm.tushumingcheng" placeholder="图书名称" @keydown.enter.native="search()" clearable></el-input>
					</div>
					<div :style='{"alignItems":"center","margin":"0 10px 10px 0","display":"flex"}'>
						<label :style='{"margin":"0 10px 0 0","whiteSpace":"nowrap","color":"#666","display":"inline-block","lineHeight":"40px","fontSize":"inherit","fontWeight":"500","height":"40px"}' class="item-label">用户姓名</label>
						<el-input v-model="searchForm.yonghuxingming" placeholder="用户姓名" @keydown.enter.native="search()" clearable></el-input>
					</div>
					<div :style='{"alignItems":"center","margin":"0 10px 10px 0","display":"flex"}' class="select">
						<label :style='{"margin":"0 10px 0 0","whiteSpace":"nowrap","color":"#666","display":"inline-block","lineHeight":"40px","fontSize":"inherit","fontWeight":"500","height":"40px"}' class="item-label">是否通过</label>
						<el-select clearable v-model="searchForm.sfsh" placeholder="是否通过">
							<el-option v-for="(item,index) in sfshOptions" v-bind:key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					
<el-button class="search" type="success" @click="search()" 
	:style='{
		"border":"0",
		"cursor":"pointer",
		"borderRadius":"8px",
		"padding":"0 24px",
		"background":"linear-gradient(135deg, #409eff 0%, #3a8eea 100%)",
		"fontSize":"15px",
		"fontWeight":"600",
		"height":"42px",
		"boxShadow":"0 3px 10px rgba(64,158,255,0.3)",
		"transition":"all 0.3s ease"
	}'>
	<span class="icon iconfont icon-fangdajing07" :style='{"margin":"0 6px 0 0","fontSize":"16px","color":"#fff","verticalAlign":"middle"}'></span>
	查询
</el-button>
				</el-row>

				<el-row class="actions" :style='{"padding":"15px","margin":"20px 0","flexWrap":"wrap","background":"linear-gradient(135deg, #fff 0%, #fafafa 100%)","display":"flex","borderRadius":"10px","boxShadow":"0 2px 12px rgba(0,0,0,0.06)"}'>
	<el-button class="add" v-if="isAuth('tushujieyue','新增')" type="success" @click="addOrUpdateHandler()"
		:style='{
			"border":"0",
			"cursor":"pointer",
			"borderRadius":"8px",
			"padding":"0 24px",
			"margin":"4px 10px 4px 0",
			"background":"linear-gradient(135deg, #67c23a 0%, #5daf34 100%)",
			"fontSize":"15px",
			"fontWeight":"600",
			"height":"40px",
			"boxShadow":"0 3px 10px rgba(103,194,58,0.3)",
			"transition":"all 0.3s ease"
		}'>
		<span class="icon iconfont icon-tianjia16" :style='{"margin":"0 6px 0 0","fontSize":"15px","color":"#fff","verticalAlign":"middle"}'></span>
		添加
	</el-button>
	<el-button class="del" v-if="isAuth('tushujieyue','删除')" :disabled="dataListSelections.length?false:true" type="danger" @click="deleteHandler()"
		:style='{
			"border":"0",
			"cursor": dataListSelections.length?"pointer":"not-allowed",
			"borderRadius":"8px",
			"padding":"0 24px",
			"margin":"4px 10px 4px 0",
			"background": dataListSelections.length?"linear-gradient(135deg, #f56c6c 0%, #f25555 100%)":"linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%)",
			"color": dataListSelections.length?"#fff":"#c0c4cc",
			"fontSize":"15px",
			"fontWeight":"600",
			"height":"40px",
			"boxShadow": dataListSelections.length?"0 3px 10px rgba(245,108,108,0.3)":"none",
			"opacity": dataListSelections.length?1:0.7,
			"transition":"all 0.3s ease"
		}'>
		<span class="icon iconfont icon-shanchu1" :style='{"margin":"0 6px 0 0","fontSize":"15px","color": dataListSelections.length?"#fff":"#c0c4cc","verticalAlign":"middle"}'></span>
		删除
	</el-button>
<el-button class="btn18" v-if="isAuth('tushujieyue','审核')" :disabled="dataListSelections.length?false:true" type="success" @click="shBatchDialog()"
		:style='{
			"border":"0",
			"cursor": dataListSelections.length?"pointer":"not-allowed",
			"borderRadius":"8px",
			"padding":"0 24px",
			"margin":"4px 10px 4px 0",
			"background": dataListSelections.length?"linear-gradient(135deg, #e6a23c 0%, #d89234 100%)":"linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%)",
			"color": dataListSelections.length?"#fff":"#c0c4cc",
			"fontSize":"15px",
			"fontWeight":"600",
			"height":"40px",
			"boxShadow": dataListSelections.length?"0 3px 10px rgba(230,162,60,0.3)":"none",
			"opacity": dataListSelections.length?1:0.7,
			"transition":"all 0.3s ease"
		}'>
		<span class="icon iconfont icon-shenhe8" :style='{"margin":"0 6px 0 0","fontSize":"15px","color": dataListSelections.length?"#fff":"#c0c4cc","verticalAlign":"middle"}'></span>
		审核
	</el-button>
					
				
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"0 10px","fontSize":"14px","color":"#000"}'>
				<el-table class="tables"
					:stripe='false'
					:style='{"padding":"10px 0","borderColor":"#eee","borderRadius":"20px 20px 0 0","borderWidth":"0","background":"#fff","width":"100%","fontSize":"inherit","borderStyle":"solid"}' 
					:border='false'
					v-if="isAuth('tushujieyue','查看')"
					:data="dataList"
					v-loading="dataListLoading"
				@selection-change="selectionChangeHandler">
					<el-table-column :resizable='true' type="selection" align="center" width="50"></el-table-column>
					<el-table-column :resizable='true' :sortable='true' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='true'  
						prop="jieyuebianhao"
						label="借阅编号">
						<template slot-scope="scope">
							{{scope.row.jieyuebianhao}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="isbn"
						label="ISBN号">
						<template slot-scope="scope">
							{{scope.row.isbn}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="tushumingcheng"
						label="图书名称">
						<template slot-scope="scope">
							{{scope.row.tushumingcheng}}
						</template>
					</el-table-column>
					<el-table-column  :resizable='true' prop="tupian" width="200" label="图片">
						<template slot-scope="scope">
							<div v-if="scope.row.tupian">
								<img v-if="scope.row.tupian.substring(0,4)=='http'&&scope.row.tupian.split(',w').length>1" :src="scope.row.tupian" width="100" height="100" style="object-fit: cover" @click="imgPreView(scope.row.tupian)">
								<img v-else-if="scope.row.tupian.substring(0,4)=='http'" :src="scope.row.tupian.split(',')[0]" width="100" height="100" style="object-fit: cover" @click="imgPreView(scope.row.tupian.split(',')[0])">
								<img v-else :src="$base.url+scope.row.tupian.split(',')[0]" width="100" height="100" style="object-fit: cover" @click="imgPreView($base.url+scope.row.tupian.split(',')[0])">
							</div>
							<div v-else>无图片</div>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="zuozhe"
						label="作者">
						<template slot-scope="scope">
							{{scope.row.zuozhe}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="chubanshe"
						label="出版社">
						<template slot-scope="scope">
							{{scope.row.chubanshe}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="jieyueqixian"
						label="借阅期限">
						<template slot-scope="scope">
							{{scope.row.jieyueqixian}}
						</template>
					</el-table-column>
			
					<el-table-column :resizable='true' :sortable='true'  
						prop="shuliang"
						label="数量">
						<template slot-scope="scope">
							{{scope.row.shuliang}}
						</template>
					</el-table-column>
					
					<el-table-column :resizable='true' :sortable='true'  
						prop="jieyueshijian"
						label="借阅时间">
						<template slot-scope="scope">
							{{scope.row.jieyueshijian}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="tushuzhuangtai"
						label="借阅状态">
						<template slot-scope="scope">
							{{scope.row.tushuzhuangtai}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="yonghuzhanghao"
						label="用户账号">
						<template slot-scope="scope">
							{{scope.row.yonghuzhanghao}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="yonghuxingming"
						label="用户姓名">
						<template slot-scope="scope">
							{{scope.row.yonghuxingming}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="shoujihaoma"
						label="手机号码">
						<template slot-scope="scope">
							{{scope.row.shoujihaoma}}
						</template>
					</el-table-column>
		
					<el-table-column :resizable='true' :sortable='true' prop="shhf" label="审核回复" show-overflow-tooltip>
						<template slot-scope="scope">
							<div style="white-space: nowrap;">{{scope.row.shhf}}</div>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true' prop="sfsh" label="审核状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.sfsh=='否'" type="danger">未通过</el-tag>
							<el-tag v-if="scope.row.sfsh=='待审核'" type="warning">待审核</el-tag>
							<el-tag v-if="scope.row.sfsh=='是'" type="success">通过</el-tag>
						</template>
					</el-table-column>
					
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if=" isAuth('tushujieyue','查看')" type="success" @click="addOrUpdateHandler(scope.row.id,'info')">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
								查看
							</el-button>
						
							<el-button class="btn8" v-if="isAuth('tushujieyue','归还记录')" @click="tushuguihaiCrossAddOrUpdateHandler(scope.row,'cross','是','','tushuzhuangtai','已归还','已归还,借阅中'.split(',')[0])" type="success">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
								归还记录
							</el-button>
				
							<el-button class="edit" v-if=" isAuth('tushujieyue','修改')  && scope.row.sfsh=='待审核' " type="success" @click="addOrUpdateHandler(scope.row.id)">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
								修改
							</el-button>




							<el-button class="del" v-if="isAuth('tushujieyue','删除') " type="primary" @click="deleteHandler(scope.row.id )">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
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
				:style='{"padding":"0","boxShadow":"inset 0px 3px 6px 0px #ccc","margin":"20px auto 0","whiteSpace":"nowrap","color":"#333","textAlign":"center","background":"#fff","width":"60%","fontSize":"inherit","fontWeight":"500"}'
			></el-pagination>
		</template>
		
		<!-- 添加/修改页面  将父组件的search方法传递给子组件-->
		<add-or-update v-if="addOrUpdateFlag" :parent="this" ref="addOrUpdate"></add-or-update>

	
		<tushuguihai-cross-add-or-update v-if="tushuguihaiCrossAddOrUpdateFlag" :parent="this" ref="tushuguihaiCrossaddOrUpdate"></tushuguihai-cross-add-or-update>
		

		
		<el-dialog :title="this.batchIds.length>1?'批量审核':'审核'" :visible.sync="sfshBatchVisiable" width="50%">
			<el-form ref="shBatchForm" :model="shBatchForm" :rules="shRules" label-width="80px">
				<el-form-item label="审核状态" prop="sfsh">
					<el-select v-model="shBatchForm.sfsh" placeholder="审核状态">
						<el-option label="通过" value="是"></el-option>
						<el-option label="不通过" value="否"></el-option>
						<el-option label="待审核" value="待审核"></el-option>
					</el-select>
				</el-form-item>
				<el-form-item label="内容" prop="shhf">
					<el-input type="textarea" :rows="8" v-model="shBatchForm.shhf"></el-input>
				</el-form-item>
			</el-form>
			<span slot="footer" class="dialog-footer">
				<el-button @click="sfshBatchVisiable=false">取 消</el-button>
				<el-button type="primary" @click="shBatchHandler">确 定</el-button>
			</span>
		</el-dialog>


		<el-dialog
			:visible.sync="chartVisiable1"
			width="800">
			<div id="shuliangChart1" style="width:100%;height:600px;"></div>
			<span slot="footer" class="dialog-footer">
				<el-button @click="chartDialog1">返回</el-button>
			</span>
		</el-dialog>
		<el-dialog
			:visible.sync="chartVisiable2"
			width="800">
			<div id="yonghuxingmingChart2" style="width:100%;height:600px;"></div>
			<span slot="footer" class="dialog-footer">
				<el-button @click="chartDialog2">返回</el-button>
			</span>
		</el-dialog>

		<el-dialog title="预览图" :visible.sync="previewVisible" width="50%">
			<img :src="previewImg" alt="" style="width: 100%;">
		</el-dialog>
	</div>
</template>

<script>
	import * as echarts from 'echarts'
	import chinaJson from "@/components/echarts/china.json";
	import axios from 'axios';
	import AddOrUpdate from "./add-or-update";
	
	import tushuguihaiCrossAddOrUpdate from "../tushuguihai/add-or-update";
	
	import {
		Loading
	} from 'element-ui';
	export default {
		data() {
			return {
				indexQueryCondition: '',
				searchForm: {
					key: ""
				},
				form:{},
				sfshOptions: [],
				
				dataList: [],
				pageIndex: 1,
				pageSize: 10,
				totalPage: 0,
				dataListLoading: false,
				dataListSelections: [],
				showFlag: true,
				sfshVisiable: false,
				shForm: {},
				sfshBatchVisiable: false,
				shBatchForm: {
					sfsh:'',
					shhf:''
				},
				shRules: {
					sfsh:[{ required: true, message: '审核状态不能为空', trigger: 'blur' },],
					shhf:[{ required: true, message: '审核回复不能为空', trigger: 'blur' },],
				},
				batchIds:[],
				shList: [],
				chartVisiable1: false,
				line: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":15,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":false,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#666","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":4,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":false,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"color":["#686DFF","#FDC274","#FE7978","#B797FF","#35DB9F","#FF5F32","#107ED6","#33E3FF","#FF5F32"],"legend":{"padding":0,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"orient":"horizontal","shadowBlur":0,"bottom":"auto","itemHeight":14,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":"auto","top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"80%","itemWidth":20,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"showSymbol":true,"symbol":"emptyCircle","symbolSize":1},"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"title":{"borderType":"solid","padding":0,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"left","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","fontSize":14,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0},"shadowColor":"transparent"}},
				bar: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":12,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#666","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":4,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"color":["#686DFF","#FDC274","#FE7978","#B797FF","#35DB9F","#FF5F32","#107ED6","#33E3FF","#FF5F32"],"legend":{"padding":0,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"orient":"horizontal","shadowBlur":0,"bottom":"auto","itemHeight":14,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":"auto","top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"80%","itemWidth":20,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":12,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"barWidth":"auto","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"#fff","shadowOffsetY":0,"color":"","shadowBlur":4,"borderWidth":1,"opacity":1,"shadowColor":"#fff"},"colorBy":"data","barCategoryGap":"20%"},"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"title":{"borderType":"solid","padding":0,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"left","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","fontSize":14,"lineHeight":24,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0},"shadowColor":"transparent"},"base":{"animate":false,"interval":2000}},
				pie: {"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"backgroundColor":"transparent","color":["#686DFF","#FDC274","#FE7978","#B797FF","#35DB9F","#FF5F32","#107ED6","#33E3FF","#FF5F32"],"title":{"borderType":"solid","padding":0,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"left","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#333","textShadowColor":"transparent","fontSize":14,"lineHeight":14,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":600,"textBorderColor":"#666","textShadowBlur":0},"shadowColor":"transparent"},"legend":{"padding":0,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"orient":"horizontal","shadowBlur":0,"bottom":"auto","itemHeight":2,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"right":0,"top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"right","borderWidth":0,"width":"80%","itemWidth":2,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":12,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"#fff","shadowOffsetY":0,"color":"","shadowBlur":5,"borderWidth":1,"opacity":1,"shadowColor":"#fff"},"label":{"borderType":"solid","rotate":0,"padding":0,"textBorderWidth":0,"backgroundColor":"transparent","borderColor":"#666","color":"inherit","show":true,"textShadowColor":"transparent","distanceToLabelLine":5,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"fontSize":12,"lineHeight":18,"textShadowOffsetX":0,"position":"outside","textShadowOffsetY":0,"textBorderType":"solid","textBorderColor":"#666","textShadowBlur":0},"labelLine":{"show":true,"length":10,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"#666","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"#000"},"length2":14,"smooth":false}}},
				funnel: {"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"backgroundColor":"transparent","color":["#686DFF","#FDC274","#FE7978","#B797FF","#35DB9F","#FF5F32","#107ED6","#33E3FF","#FF5F32"],"title":{"borderType":"solid","padding":2,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#ccc","shadowOffsetY":0,"shadowBlur":0,"bottom":"auto","show":true,"right":"auto","top":"auto","borderRadius":0,"left":"center","borderWidth":0,"textStyle":{"textBorderWidth":0,"color":"#666","textShadowColor":"transparent","fontSize":14,"lineHeight":12,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"#ccc","textShadowBlur":0},"shadowColor":"transparent"},"legend":{"padding":5,"itemGap":10,"shadowOffsetX":0,"backgroundColor":"transparent","borderColor":"#ccc","shadowOffsetY":0,"orient":"vertical","shadowBlur":0,"bottom":"auto","itemHeight":2,"show":true,"icon":"roundRect","itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"inherit","shadowOffsetY":0,"color":"inherit","shadowBlur":0,"borderWidth":0,"opacity":1,"shadowColor":"transparent"},"top":"auto","borderRadius":0,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"inherit","shadowBlur":0,"width":"auto","type":"inherit","opacity":1,"shadowColor":"transparent"},"left":"left","borderWidth":0,"width":"auto","itemWidth":8,"textStyle":{"textBorderWidth":0,"color":"inherit","textShadowColor":"transparent","ellipsis":"...","overflow":"none","fontSize":12,"lineHeight":20,"textShadowOffsetX":0,"textShadowOffsetY":0,"textBorderType":"solid","fontWeight":500,"textBorderColor":"transparent","textShadowBlur":0},"shadowColor":"rgba(0,0,0,.3)","height":"auto"},"series":{"itemStyle":{"borderType":"solid","shadowOffsetX":0,"borderColor":"#fff","shadowOffsetY":0,"color":"","shadowBlur":4,"borderWidth":1,"opacity":1,"shadowColor":"#fff"},"label":{"borderType":"solid","rotate":0,"padding":0,"textBorderWidth":0,"backgroundColor":"transparent","borderColor":"#fff","color":"","show":true,"textShadowColor":"transparent","distanceToLabelLine":5,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"fontSize":12,"lineHeight":18,"textShadowOffsetX":0,"position":"outside","textShadowOffsetY":0,"textBorderType":"solid","textBorderColor":"#fff","textShadowBlur":0},"labelLine":{"show":true,"length":10,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"#000"},"length2":14,"smooth":false}}},
				boardBase: {"funnelNum":8,"lineNum":8,"gaugeNum":8,"barNum":8,"pieNum":8},
				gauge: {"tooltip":{"backgroundColor":"#123","textStyle":{"color":"#fff"}},"backgroundColor":"transparent","color":["#686DFF","#FDC274","#FE7978","#B797FF","#35DB9F","#FF5F32","#107ED6","#33E3FF","#FF5F32"],"title":{"top":"top","left":"left","textStyle":{"fontSize":14,"lineHeight":24,"color":"#333","fontWeight":600}},"series":{"pointer":{"offsetCenter":[0,"10%"],"icon":"path://M2.9,0.7L2.9,0.7c1.4,0,2.6,1.2,2.6,2.6v115c0,1.4-1.2,2.6-2.6,2.6l0,0c-1.4,0-2.6-1.2-2.6-2.6V3.3C0.3,1.9,1.4,0.7,2.9,0.7z","width":8,"length":"80%"},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"opacity":0.5,"shadowBlur":1,"shadowColor":"#000"},"roundCap":true},"anchor":{"show":true,"itemStyle":{"color":"inherit"},"size":18,"showAbove":true},"emphasis":{"disabled":false},"progress":{"show":true,"roundCap":true,"overlap":true},"splitNumber":25,"detail":{"formatter":"{value}","backgroundColor":"inherit","color":"#fff","borderRadius":3,"width":20,"fontSize":12,"height":10},"title":{"fontSize":14},"animation":true}},
				chartVisiable2: false,
				addOrUpdateFlag:false,
				
				tushuguihaiCrossAddOrUpdateFlag: false,
			
				layouts: ["total","prev","pager","next","sizes","jumper"],
//导出excel
				json_fields: {
					"借阅编号": "jieyuebianhao",    //常规字段
					"ISBN号": "isbn",    //常规字段
					"图书名称": "tushumingcheng",    //常规字段
					"图片": "tupian",    //常规字段
					"作者": "zuozhe",    //常规字段
					"出版社": "chubanshe",    //常规字段
					"借阅期限": "jieyueqixian",    //常规字段
				
					"数量": "shuliang",    //常规字段
					
					"借阅时间": "jieyueshijian",    //常规字段
					"借阅状态": "tushuzhuangtai",    //常规字段
					"用户账号": "yonghuzhanghao",    //常规字段
					"用户姓名": "yonghuxingming",    //常规字段
					"手机号码": "shoujihaoma",    //常规字段
					"是否审核": "sfsh",    //常规字段
					"审核回复": "shhf",    //常规字段
	
					"用户id": "userid",    //常规字段
				},
				json_meta: [
					[
						{
							" key ": " charset ",
							" value ": " utf- 8 "
						}
					]
				],
				previewImg: '',
				previewVisible: false,
			};
		},
		created() {
			this.init();
			this.getDataList();
			this.contentStyleChange();
		},
		mounted() {
		},
		filters: {
			htmlfilter: function (val) {
				return val.replace(/<[^>]*>/g).replace(/undefined/g,'');
			}
		},
		computed: {
			tablename(){
				return this.$storage.get('sessionTable')
			},
		},
		components: {
			AddOrUpdate,
			
			tushuguihaiCrossAddOrUpdate,
			
		},
		methods: {
			imgPreView(url){
				this.previewImg = url
				this.previewVisible = true
				
			},
			contentStyleChange() {
				this.contentPageStyleChange()
			},
			// 分页
			contentPageStyleChange(){
				let arr = []

			},
			
			tushuguihaiCrossAddOrUpdateHandler(row,type,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue){
				if(crossOptAudit=='是'&&row.sfsh!='是') {
					this.$message({
						message: "请审核通过后再操作",
						type: "success",
						duration: 1500,
						onClose: () => {
						}
					});
					return
				}
				
				this.showFlag = false;
				this.addOrUpdateFlag = false;
				this.tushuguihaiCrossAddOrUpdateFlag = true;
				this.$storage.set('crossObj',row);
				this.$storage.set('crossTable','tushujieyue');
				this.$storage.set('statusColumnName',statusColumnName);
				this.$storage.set('statusColumnValue',statusColumnValue);
				this.$storage.set('tips',tips);
				if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
					var obj = this.$storage.getObj('crossObj');
					for (var o in obj){
						if(o==statusColumnName && obj[o]==statusColumnValue){
							this.$message({
								message: tips,
								type: "success",
								duration: 1500,
								onClose: () => {
									this.getDataList();
								}
							});
							this.showFlag = true;
							this.tushuguihaiCrossAddOrUpdateFlag = false;
							return;
						}
					}
				}
				this.$nextTick(() => {
					this.$refs.tushuguihaiCrossaddOrUpdate.init(row.id,type);
				});
			},
	
			
			

			// 统计接口
			chartDialog1() {
				this.chartVisiable1 = !this.chartVisiable1;
				this.$nextTick(()=>{
					var shuliangChart1 = echarts.init(document.getElementById("shuliangChart1"),'macarons');
					this.$http({
						url: `tushujieyue/value/tushumingcheng/shuliang`,
						method: "get",
					}).then(({ data }) => {
						if (data && data.code === 0) {
							let res = data.data;
							let xAxis = [];
							let yAxis = [];
							let pArray = []
							for(let i=0;i<res.length;i++){
								if(this.boardBase&&i==this.boardBase.lineNum){
									break;
								}
								xAxis.push(res[i].tushumingcheng);
								yAxis.push(parseFloat((res[i].total)));
								pArray.push({
									value: parseFloat((res[i].total)),
									name: res[i].tushumingcheng
								})
							}
							var option = {};
							let titleObj = this.line.title
							titleObj.text = '借阅记录量'
							
							const legendObj = this.line.legend
							let tooltipObj = { trigger: 'item',formatter: '{b} : {c}'}
							tooltipObj = Object.assign(tooltipObj , this.line.tooltip?this.line.tooltip:{})
							let xAxisObj = this.line.xAxis
							xAxisObj.type = 'category'
							xAxisObj.boundaryGap = false
							xAxisObj.data = xAxis
							
							let yAxisObj = this.line.yAxis
							yAxisObj.type = 'value'
							const gridObj = this.line.grid
							let seriesObj = {
								data: yAxis,
								type: 'line',
							}
							seriesObj = Object.assign(seriesObj , this.line.series)
							option = {
								backgroundColor: this.line.backgroundColor,
								color: this.line.color,
								title: titleObj,
								legend: legendObj,
								grid: gridObj,
								tooltip: tooltipObj,
								xAxis: xAxisObj,
								yAxis: yAxisObj,
								series: [seriesObj]
							};
							// 使用刚指定的配置项和数据显示图表。
							shuliangChart1.setOption(option);
							  //根据窗口的大小变动图表
							window.onresize = function() {
								shuliangChart1.resize();
							};
						}else{
							this.$message({
								message: data.msg,
								type: "warning",
								duration: 1500,
							})
						}
					});
				})
			},

			// 统计接口
			chartDialog2() {
				this.chartVisiable2 = !this.chartVisiable2;
				this.$nextTick(()=>{

					var yonghuxingmingChart2 = echarts.init(document.getElementById("yonghuxingmingChart2"),'macarons');
					this.$http({
						url: "tushujieyue/group/yonghuxingming",
						method: "get",
					}).then(({ data }) => {
						if (data && data.code === 0) {
							let res = data.data;
							let xAxis = [];
							let yAxis = [];
							let pArray = []
							if(this.boardBase&&this.boardBase.gaugeNum>6){
								this.boardBase.gaugeNum = 6
							}
							for(let i=0;i<res.length;i++){
								if(this.boardBase&&i==this.boardBase.gaugeNum){
									break;
								}
								xAxis.push(res[i].yonghuxingming);
								yAxis.push(parseFloat((res[i].total)));
								pArray.push({
									value: parseFloat((res[i].total)),
									name: res[i].yonghuxingming
								})
							}
							var option = {};
							let titleObj = this.gauge.title
							titleObj.text = '用户活跃度'
							let tooltipObj = {trigger: 'item',formatter: '{b} : {c}'}
							tooltipObj = Object.assign(tooltipObj , this.gauge.tooltip?this.gauge.tooltip:{})
							
							for(let x=0;x<pArray.length;x++){
								pArray[x] = Object.assign(pArray[x], {
									title: {
										offsetCenter: [String((-200 + (x) * 80) + '%'), '80%']
									},
									detail: {
										offsetCenter: [String((-200 + (x) * 80) + '%'), '105%']
									}
								})
							}
							let seriesObj = {
								data: pArray,
								type: 'gauge',
							}
							seriesObj = Object.assign(seriesObj, this.gauge.series)
							const gridObj = this.gauge.grid
							option = {
								backgroundColor: this.gauge.backgroundColor,
								color: this.gauge.color,
								title: titleObj,
								tooltip: tooltipObj,
								series: [seriesObj],
								grid: gridObj
							}
							// 使用刚指定的配置项和数据显示图表。
							yonghuxingmingChart2.setOption(option);
							//根据窗口的大小变动图表
							window.onresize = function() {
								yonghuxingmingChart2.resize();
							};
						}else{
							this.$message({
								message: data.msg,
								type: "warning",
								duration: 1500,
							})
						}
					});
				})
			},


			init () {
				this.sfshOptions = "是,否,待审核".split(',');
			
			},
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
					sort: 'id',
					order: 'desc',
				}
 				if(this.searchForm.jieyuebianhao!='' && this.searchForm.jieyuebianhao!=undefined){
					params['jieyuebianhao'] = '%' + this.searchForm.jieyuebianhao + '%'
				}
 				if(this.searchForm.tushumingcheng!='' && this.searchForm.tushumingcheng!=undefined){
					params['tushumingcheng'] = '%' + this.searchForm.tushumingcheng + '%'
				}
				if(this.searchForm.tushuzhuangtai!='' && this.searchForm.tushuzhuangtai!=undefined){
					params['tushuzhuangtai'] = this.searchForm.tushuzhuangtai
				}
 				if(this.searchForm.yonghuxingming!='' && this.searchForm.yonghuxingming!=undefined){
					params['yonghuxingming'] = '%' + this.searchForm.yonghuxingming + '%'
				}
				if(this.searchForm.sfsh!='' && this.searchForm.sfsh!=undefined){
					params['sfsh'] = this.searchForm.sfsh
				}
				
				let user = JSON.parse(this.$storage.getObj('userForm'))
				this.$http({
					url: "tushujieyue/page",
					method: "get",
					params: params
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
			addOrUpdateHandler(id,type) {
				this.showFlag = false;
				this.addOrUpdateFlag = true;
				this.crossAddOrUpdateFlag = false;
				if(type!='info'&&type!='msg'){
					type = 'else';
				}
				this.$nextTick(() => {
					this.$refs.addOrUpdate.init(id,type);
				});
			},
			//批量审核窗口
			shBatchDialog(){
				for(let x in this.dataListSelections){
					if(this.dataListSelections[x].sfsh&&this.dataListSelections[x].sfsh!='待审核'){
						this.$message.error('存在已审核数据，不能继续操作');
						this.batchIds = []
						return false
					}
					this.batchIds.push(this.dataListSelections[x].id)
				}
				this.shList = this.dataListSelections
				this.sfshBatchVisiable = true
			},
			//批量审核
			shBatchHandler(){
				this.$refs["shBatchForm"].validate(valid => {
					if(valid){
						this.$confirm(`是否${this.batchIds.length>1?'一键审核':'审核'}选中数据?`, "提示", {
							confirmButtonText: "确定",
							cancelButtonText: "取消",
							type: "warning"
						}).then(() => {
							this.$http({
								url: "tushujieyue/shBatch?sfsh="+this.shBatchForm.sfsh+"&shhf="+this.shBatchForm.shhf,
								method: "post",
								data: this.batchIds
							}).then(async ({ data }) => {
								if (data && data.code === 0) {
									this.$message({
										message: "操作成功",
										type: "success",
										duration: 1500,
										onClose: () => {
											this.getDataList();
											this.sfshBatchVisiable = false
											this.batchIds = []
										}
									});
								} else {
									this.$message.error(data.msg);
								}
							});
						});
					}
				})
			},
			// 删除
			async deleteHandler(id ) {
				var ids = id? [Number(id)]: this.dataListSelections.map(item => {
					return Number(item.id);
				});
				await this.$confirm(`确定进行[${id ? "删除" : "批量删除"}]操作?`, "提示", {
					confirmButtonText: "确定",
					cancelButtonText: "取消",
					type: "warning"
				}).then(async () => {
					await this.$http({
						url: "tushujieyue/delete",
						method: "post",
						data: ids
					}).then(async ({ data }) => {
						if (data && data.code === 0) {
							this.$message({
								message: "操作成功",
								type: "success",
								duration: 1500,
								onClose: () => {
									this.search();
								}
							});
			
						} else {
							this.$message.error(data.msg);
						}
					});
				});
			},


		}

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
		box-shadow: 0 2px 4px rgba(0,0,0,.04);
	}
	.center-form-pv .el-input /deep/ .el-input__inner:hover {
		border-color: #409eff;
	}
	.center-form-pv .el-input /deep/ .el-input__inner:focus {
		border-color: #409eff;
		box-shadow: 0 2px 8px rgba(64,158,255,.15);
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
		box-shadow: 0 2px 4px rgba(0,0,0,.04);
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
		box-shadow: 0 2px 4px rgba(0,0,0,.04);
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
		box-shadow: 0 2px 8px rgba(64,158,255,.25);
	}
	
	.center-form-pv .search:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(64,158,255,.35);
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
		box-shadow: 0 2px 8px rgba(21,126,210,.25);
	}
	
	.center-form-pv .actions .add:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(21,126,210,.35);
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
		box-shadow: 0 2px 8px rgba(89,181,255,.25);
	}
	
	.center-form-pv .actions .del:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(89,181,255,.35);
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
		box-shadow: 0 2px 8px rgba(59,193,255,.25);
	}
	
	.center-form-pv .actions .statis:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(59,193,255,.35);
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
		box-shadow: 0 2px 8px rgba(85,216,236,.25);
	}
	
	.center-form-pv .actions .btn18:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(85,216,236,.35);
	}
	
	// table - 优化后的表格样式
	.el-table /deep/ .el-table__header-wrapper thead {
		color: #333;
		font-weight: 600;
		width: 100%;
	}
	
	.el-table /deep/ .el-table__header-wrapper thead tr {
		background: linear-gradient(135deg, #6DB5FA 0%, #5ca5ea 100%);
	}
	
	.el-table /deep/ .el-table__header-wrapper thead tr th {
		padding: 12px 0;
		background: none;
		border-color: rgba(255,255,255,.3);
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
		text-shadow: 0 1px 2px rgba(0,0,0,.1);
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
		box-shadow: 0 4px 8px rgba(64,158,255,.3);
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
		box-shadow: 0 4px 8px rgba(103,194,58,.3);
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
		box-shadow: 0 4px 8px rgba(245,108,108,.3);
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
		box-shadow: 0 4px 8px rgba(230,162,60,.3);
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
	content: '';
	position: absolute;
	top: 0;
	left: -100%;
	width: 100%;
	height: 100%;
	background: linear-gradient(90deg, transparent, rgba(64, 158, 255, 0.1), transparent);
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
	content: '';
	position: absolute;
	top: 0;
	left: -100%;
	width: 100%;
	height: 100%;
	background: linear-gradient(90deg, transparent, rgba(64, 158, 255, 0.1), transparent);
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
	content: '';
	position: absolute;
	width: 100%;
	height: 100%;
	top: 0;
	left: 0;
	background: radial-gradient(circle, rgba(64, 158, 255, 0.1) 0%, transparent 70%);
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
	content: '';
	position: absolute;
	width: 100%;
	height: 100%;
	top: 0;
	left: 0;
	background: linear-gradient(45deg, rgba(255, 255, 255, 0.2) 0%, transparent 100%);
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

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input .el-input__inner {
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

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input .el-input__inner:hover {
	border-color: #409eff;
	background: #f0f7ff;
}

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input .el-input__inner:focus {
	border-color: #409eff;
	box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
}

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input span.el-input__suffix {
	top: 0;
	position: absolute;
	right: 5px;
	height: 100%;
	display: flex;
	align-items: center;
}

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input .el-input__suffix .el-select__caret {
	cursor: pointer;
	color: #909399;
	width: 30px;
	font-size: 14px;
	text-align: center;
	transition: all 0.3s ease;
}

.main-content .el-pagination /deep/ .el-pagination__sizes .el-input:hover .el-input__suffix .el-select__caret {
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

.main-content .el-pagination /deep/ .el-pagination__jump .el-input .el-input__inner {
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

.main-content .el-pagination /deep/ .el-pagination__jump .el-input .el-input__inner:hover {
	border-color: #409eff;
	background: #f0f7ff;
}

.main-content .el-pagination /deep/ .el-pagination__jump .el-input .el-input__inner:focus {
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
		box-shadow: 0 2px 6px rgba(21,126,210,.25);
	}
	
	.one .list1-view:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 10px rgba(21,126,210,.35);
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
		box-shadow: 0 2px 6px rgba(64,158,255,.25);
	}
	
	.one .list1-edit:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 10px rgba(64,158,255,.35);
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
		box-shadow: 0 2px 6px rgba(245,108,108,.25);
	}
	
	.one .list1-del:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 10px rgba(245,108,108,.35);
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
		box-shadow: 0 2px 6px rgba(255,128,0,.25);
	}
	
	.one .list1-btn8:hover {
		transform: translateY(-2px);
		box-shadow: 0 4px 10px rgba(255,128,0,.35);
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
		transition: .3s;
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
		transition: .3s;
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
		transition: all .3s ease;
		height: 22px;
		box-shadow: 0 2px 4px rgba(117,192,214,.2);
	}
	.main-content .el-table .el-switch /deep/ .el-switch__core::after {
		border-radius: 100%;
		top: 1px;
		left: 1px;
		background: #fff;
		width: 18px;
		position: absolute;
		transition: all .3s ease;
		height: 18px;
		box-shadow: 0 1px 3px rgba(0,0,0,.2);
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
		transition: all .3s ease;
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