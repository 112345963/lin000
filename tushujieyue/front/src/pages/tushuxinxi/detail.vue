<template>
	<div class="detail-page">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-preview">
			<el-breadcrumb :separator="'>'">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" v-for="(item, index) in breadcrumbItem" :key="index" 
					:to="'/index/tushuxinxi?centerType=' + (centerType?'1':'0')">
					<a>{{item.name}}</a>
				</el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">详情</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div class="back_box">
			<el-button class="backBtn" size="mini" @click="backClick">
				<i class="el-icon-back"></i>
				<span>返回列表</span>
			</el-button>
		</div>

		<div class="detail-container">
			<!-- 图书主信息区 -->
			<div class="book-main-info">
				<!-- 左侧轮播图 -->
				<div class="image-gallery" v-if="detailBanner.length">
					<div class="main-image">
						<div class="swiper-container mySwiper21">
							<div class="swiper-wrapper">
								<div class="swiper-slide" v-for="item in detailBanner" :key="item">
									<img v-if="item.substr(0,4)=='http'" :src="item" class="book-image">
									<img v-else :src="baseUrl + item" class="book-image">
								</div>
							</div>
							<div class="swiper-button-prev">
								<i class="el-icon-arrow-left"></i>
							</div>
							<div class="swiper-button-next">
								<i class="el-icon-arrow-right"></i>
							</div>
						</div>
					</div>
					<div class="thumb-images">
						<div class="swiper-container mySwiper22">
							<div class="swiper-wrapper">
								<div class="swiper-slide" v-for="item in detailBanner" :key="item">
									<img v-if="item.substr(0,4)=='http'" :src="item">
									<img v-else :src="baseUrl + item">
								</div>
							</div>
						</div>
					</div>
				</div>

				<!-- 右侧详情信息 -->
				<div class="book-details">
					<div class="book-header">
						<h1 class="book-title">{{detail.tushumingcheng}}</h1>
						<div class="collect-btn" @click="storeup(isStoreup ? -1 : 1)">
							<i :class="isStoreup ? 'el-icon-star-on' : 'el-icon-star-off'"></i>
							<span>{{isStoreup ? '已收藏' : '收藏'}}</span>
							<span class="count">({{detail.storeupnum}})</span>
						</div>
					</div>

					<div class="book-info-grid">
						<div class="info-item">
							<span class="label">ISBN号</span>
							<span class="value">{{detail.isbn}}</span>
						</div>
						<div class="info-item">
							<span class="label">图书分类</span>
							<span class="value tag">{{detail.tushufenlei}}</span>
						</div>
						<div class="info-item">
							<span class="label">作者</span>
							<span class="value">{{detail.zuozhe}}</span>
						</div>
						<div class="info-item">
							<span class="label">出版社</span>
							<span class="value">{{detail.chubanshe}}</span>
						</div>
						<div class="info-item">
							<span class="label">库存数量</span>
							<span class="value stock">{{detail.shuliang}} 本</span>
						</div>
						<div class="info-item">
							<span class="label">借阅期限</span>
							<span class="value">{{detail.jieyueqixian}}</span>
						</div>
						<div class="info-item">
							<span class="label">摆放位置</span>
							<span class="value">{{detail.tushuweizhi}}</span>
						</div>
						<div class="info-item">
							<span class="label">借阅规则</span>
							<span class="value">{{detail.jieyueguize}}</span>
						</div>
					</div>

					<!-- 统计信息 -->
					<div class="stats-row">
						<div class="stat-item">
							<i class="el-icon-view"></i>
							<span class="stat-label">浏览</span>
							<span class="stat-value">{{detail.clicknum}}</span>
						</div>
						<div class="stat-item">
							<i class="el-icon-star-off"></i>
							<span class="stat-label">收藏</span>
							<span class="stat-value">{{detail.storeupnum}}</span>
						</div>
						<div class="stat-item" :class="isThumbsupnum ? 'active' : ''" @click="isThumbsupnum ? cancelThumbsupOrCrazily(21) : thumbsupOrCrazily(21)">
							<i :class="isThumbsupnum ? 'el-icon-thumb' : 'el-icon-thumb'"></i>
							<span class="stat-label">{{isThumbsupnum ? '已赞' : '点赞'}}</span>
							<span class="stat-value">{{detail.thumbsupnum}}</span>
						</div>
						<div class="stat-item踩" :class="isCrazilynum ? 'active' : ''" @click="isCrazilynum ? cancelThumbsupOrCrazily(22) : thumbsupOrCrazily(22)">
							<i class="el-icon-bottom"></i>
							<span class="stat-label">{{isCrazilynum ? '已踩' : '踩'}}</span>
							<span class="stat-value">{{detail.crazilynum}}</span>
						</div>
					</div>

					<!-- 操作按钮 -->
					<div class="action-buttons">
						<el-button class="borrow-btn" v-if="btnAuth('tushuxinxi','借阅记录')"
							@click="onAcross('tushujieyue','','','','')" type="primary" size="large">
							<i class="el-icon-reading"></i>
							立即借阅
						</el-button>
						<el-button class="edit-btn" v-if="btnAuth('tushuxinxi','修改')" @click="editClick" size="large">
							<i class="el-icon-edit"></i>
							修改
						</el-button>
						<el-button class="del-btn" v-if="btnAuth('tushuxinxi','删除')" @click="delClick" size="large">
							<i class="el-icon-delete"></i>
							删除
						</el-button>
					</div>
				</div>
			</div>

			<!-- 标签页区域 -->
			<el-tabs class="detail-tabs" v-model="activeName" v-if="tabsNum>0">
				<el-tab-pane name="first">
					<span slot="label">
						<i class="el-icon-document"></i>
						图书详情
					</span>
					<div class="tab-content">
						<div class="ql-snow ql-editor" v-html="detail.tushujianjie"></div>
					</div>
				</el-tab-pane>

				<el-tab-pane name="second">
					<span slot="label">
						<i class="el-icon-chat-dot-round"></i>
						评论 ({{total}})
					</span>
					<div class="tab-content">
						<!-- 评论表单 -->
						<div class="comment-form-card">
							<h3 class="form-title">发表评论</h3>
							<el-form :model="form" :rules="rules" ref="form">
								<el-form-item prop="content">
									<editor
										myQuillEditor="content"
										v-model="form.content" 
										class="editor" 
										action="file/upload">
									</editor>
								</el-form-item>
								<el-form-item class="form-actions">
									<el-button class="submit-btn" type="primary" @click="submitForm('form')">
										<i class="el-icon-position"></i>
										发表评论
									</el-button>
									<el-button class="reset-btn" @click="resetForm('form')">重置</el-button>
								</el-form-item>
							</el-form>
						</div>

						<!-- 评论列表 -->
						<div v-if="infoList.length" class="comment-list">
							<div class="comment-item" v-for="item in infoList" :key="item.id" 
								@mouseenter="discussEnter(item.id)"
								@mouseleave="discussLeave">
								<div class="top-badge" v-if="item.istop">
									<i class="el-icon-top"></i>
									<span>置顶</span>
								</div>
								<div class="comment-header">
									<el-image class="user-avatar" 
										:src="item.avatarurl ? baseUrl + item.avatarurl : require('@/assets/touxiang.png')">
									</el-image>
									<div class="user-info">
										<div class="user-name">{{item.nickname}}</div>
										<div class="comment-time">{{item.addtime}}</div>
									</div>
								</div>
								<div class="comment-body">
									<div class="comment-content ql-snow ql-editor" v-html="item.content"></div>
									<div class="comment-reply" v-if="item.reply">
										<div class="reply-label">回复：</div>
										<div class="reply-content ql-snow ql-editor" v-html="item.reply"></div>
									</div>
								</div>
								<div class="comment-footer">
									<div class="comment-actions">
										<div class="action-btn" :class="comzanChange(item)?'active':''" @click="comzanClick(item)">
											<i :class="comzanChange(item)?'el-icon-thumb':'el-icon-thumb'"></i>
											<span>{{comzanChange(item)?'已赞':'赞'}}</span>
											<span class="count">({{item.thumbsupnum}})</span>
										</div>
										<div class="action-btn cai" v-if="!comzanChange(item)" :class="comcaiChange(item)?'active':''" @click="comcaiClick(item)">
											<i class="el-icon-bottom"></i>
											<span>{{comcaiChange(item)?'已踩':'踩'}}</span>
											<span class="count">({{item.crazilynum}})</span>
										</div>
										<el-button class="delete-btn" v-if="showIndex==item.id&&userid==item.userid" 
											size="mini" @click="discussDel(item.id)">
											<i class="el-icon-delete"></i>
											删除
										</el-button>
									</div>
								</div>
							</div>
						</div>

						<!-- 分页 -->
						<el-pagination
							background
							class="pagination"
							:page-size="pageSize"
							:hide-on-single-page="true"
							layout="total, prev, pager, next, sizes, jumper"
							:total="total"
							@current-change="curChange"
							@prev-click="prevClick"
							@next-click="nextClick"
							@size-change="sizeChange">
						</el-pagination>
					</div>
				</el-tab-pane>
			</el-tabs>
		</div>
	</div>
</template>

<script>
import axios from 'axios'
import Swiper from "swiper";

export default {
	data() {
		return {
			tablename: 'tushuxinxi',
			baseUrl: '',
			breadcrumbItem: [{name: '图书信息'}],
			title: '',
			detailBanner: [],
			userid: Number(localStorage.getItem('frontUserid')),
			id: 0,
			detail: {},
			tabsNum: 2,
			activeName: 'second',
			form: {
				content: '',
				userid: Number(localStorage.getItem('frontUserid')),
				nickname: localStorage.getItem('username'),
				avatarurl: '',
			},
			showIndex: -1,
			infoList: [],
			rules: {
				content: [
					{ required: true, message: '请输入内容', trigger: 'blur' }
				],
			},
			total: 1,
			pageSize: 10,
			totalPage: 1,
			storeupParams: {
				name: '',
				picture: '',
				refid: 0,
				tablename: 'tushuxinxi',
				userid: Number(localStorage.getItem('frontUserid'))
			},
			isStoreup: false,
			storeupInfo: {},
			isCrazilynum: false,
			isThumbsupnum: false,
			thumbsupOrCrazilyInfo: {},
			buynumber: 1,
			centerType: false,
			storeupType: false,
			shareUrl: location.href,
		}
	},
	created() {
		if(this.$route.query.centerType&&this.$route.query.centerType!=0) {
			this.centerType = true
		}
		if(this.$route.query.storeupType&&this.$route.query.storeupType!=0) {
			this.storeupType = true
		}
		this.init();
	},
	mounted() {
		setTimeout(()=>{
			let mySwiper22 = new Swiper(".mySwiper22", {
				freeMode:true,
				watchSlidesVisibility:true,
				watchSlidesProgress:true,
				loopedSlides:5,
				slidesPerView:4,
				spaceBetween:10
			})
			let option21 = {
				navigation:{
					nextEl:".swiper-button-next",
					prevEl:".swiper-button-prev"
				},
				loopedSlides:5,
				spaceBetween:10
			}
			option21.thumbs = {
				swiper: mySwiper22
			}
			new Swiper(".mySwiper21", option21)
		},100)
	},
	methods: {
		init() {
			this.id = this.$route.query.id
			this.baseUrl = this.$config.baseUrl;
			this.$http.get(this.tablename + '/detail/' + this.id, {}).then(res => {
				if (res.data.code == 0) {
					this.detail = res.data.data;
					this.title = this.detail.tushumingcheng;
					if(this.detail.tupian) {
						this.detailBanner = this.detail.tupian.split(",w").length>1?[this.detail.tupian]:this.detail.tupian.split(',');
					}
					this.$forceUpdate();
					this.getDiscussList(1);
					if(localStorage.getItem('frontToken')){
						this.getStoreupStatus();
						this.getThumbsupOrCrazilyStatus();
					}
				}
			});
		},
		async onAcross(acrossTable,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue,type=1){
			localStorage.setItem('crossTable',`tushuxinxi`);
			localStorage.setItem('crossObj', JSON.stringify(this.detail));
			localStorage.setItem('statusColumnName',statusColumnName);
			localStorage.setItem('statusColumnValue',statusColumnValue);
			localStorage.setItem('tips',tips);
			if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
				var obj = JSON.parse(localStorage.getItem('crossObj'));
				for (var o in obj){
					if(o==statusColumnName && obj[o]==statusColumnValue){
						this.$message({
							type: 'error',
							message: tips,
							duration: 1500
						});
						return
					}
				}
			}
			this.$router.push({path: '/index/' + acrossTable + 'Add', query: {type: 'cross'}});
		},
		storeup(type) {
			if (type == 1 && !this.isStoreup) {
				this.storeupParams.name = this.title;
				this.storeupParams.picture = this.detailBanner[0];
				this.storeupParams.inteltype = this.detail.tushufenlei;
				this.storeupParams.refid = this.detail.id;
				this.storeupParams.type = String(type);
				this.$http.post('storeup/add', this.storeupParams).then(res => {
					if (res.data.code == 0) {
						this.isStoreup = true;
						this.detail.storeupnum++
						this.$http.post('tushuxinxi/update', this.detail).then(res => {});
						this.$message({
							type: 'success',
							message: '收藏成功!',
							duration: 1500,
						});
					}
				});
			}
			if (type == -1 && this.isStoreup) {
				this.$http.get('storeup/list', {params: {page: 1, limit: 1, type: '1', refid: this.detail.id, tablename: 'tushuxinxi', userid: Number(localStorage.getItem('frontUserid'))}}).then(res => {
					if (res.data.code == 0 && res.data.data.list.length > 0) {
						this.isStoreup = true;
						this.storeupInfo = res.data.data.list[0];
						let delIds = new Array();
						delIds.push(this.storeupInfo.id);
						this.$http.post('storeup/delete', delIds).then(res => {
							if (res.data.code == 0) {
								this.isStoreup = false;
								this.detail.storeupnum--
								this.$http.post('tushuxinxi/update', this.detail).then(res => {});
								this.$message({
									type: 'success',
									message: '取消成功!',
									duration: 1500,
								});
							}
						});
					}
				});
			}
		},
		getStoreupStatus(){
			if(localStorage.getItem("frontToken")) {
				this.$http.get('storeup/list', {params: {page: 1, limit: 1, type: '1', refid: this.detail.id, tablename: 'tushuxinxi', userid: Number(localStorage.getItem('frontUserid'))}}).then(res => {
					if (res.data.code == 0 && res.data.data.list.length > 0) {
						this.isStoreup = true;
						this.storeupInfo = res.data.data.list[0];
					}
				});
			}
		},
		thumbsupOrCrazily(type) {
			this.storeupParams.name = this.title;
			this.storeupParams.picture = this.detailBanner[0];
			this.storeupParams.refid = this.detail.id;
			this.storeupParams.type = String(type);
			this.$http.post('storeup/add', this.storeupParams).then(res => {
				if (res.data.code == 0) {
					this.getThumbsupOrCrazilyStatus();
					this.$message({
						type: 'success',
						message: '操作成功!',
						duration: 1500,
					});
				}
			});
			if (type == 21) this.detail.thumbsupnum = Number(this.detail.thumbsupnum) + 1;
			if (type == 22) this.detail.crazilynum = Number(this.detail.crazilynum) + 1;
			this.$http.post('tushuxinxi/update', this.detail).then(res => {});
		},
		cancelThumbsupOrCrazily(type) {
			let delIds = new Array();
			delIds.push(this.thumbsupOrCrazilyInfo.id);
			this.$http.post('storeup/delete', delIds).then(res => {
				if (res.data.code == 0) {
					this.isThumbsupnum = false;
					this.isCrazilynum = false;
					this.$message({
						type: 'success',
						message: '取消成功!',
						duration: 1500,
					});
				}
			});
			if (type == 21) this.detail.thumbsupnum -= 1;
			if (type == 22) this.detail.crazilynum -= 1;
			this.$http.post('tushuxinxi/update', this.detail).then(res => {});
		},
		getThumbsupOrCrazilyStatus() {
			if(localStorage.getItem("frontToken")) {
				this.$http.get('storeup/list', {params: {page: 1, limit: 1, type: '21', refid: this.detail.id, tablename: 'tushuxinxi', userid: Number(localStorage.getItem('frontUserid'))}}).then(res => {
					if (res.data.code == 0 && res.data.data.list.length > 0) {
						this.isThumbsupnum = true;
						this.thumbsupOrCrazilyInfo = res.data.data.list[0];
					}
				});
				this.$http.get('storeup/list', {params: {page: 1, limit: 1, type: '22', refid: this.detail.id, tablename: 'tushuxinxi', userid: Number(localStorage.getItem('frontUserid'))}}).then(res => {
					if (res.data.code == 0 && res.data.data.list.length > 0) {
						this.isCrazilynum = true;
						this.thumbsupOrCrazilyInfo = res.data.data.list[0];
					}
				});
			}
		},
		curChange(page) {
			this.getDiscussList(page);
		},
		prevClick(page) {
			this.getDiscussList(page);
		},
		nextClick(page) {
			this.getDiscussList(page);
		},
		sizeChange(size){
			this.pageSize = size
			this.getDiscussList(1);
		},
		backClick(){
			if(this.storeupType){
				history.back()
			}else{
				let params = {}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/tushuxinxi', query: params});
			}
		},
		download(file ){
			// 下载逻辑保持原样
		},
		getDiscussList(page) {
			this.$http.get('discusstushuxinxi/list', {params: {page, limit: this.pageSize, refid: this.detail.id,sort: 'istop',order: 'desc'}}).then(res => {
				if (res.data.code == 0) {
					this.infoList = res.data.data.list;
					this.total = res.data.data.total;
					this.pageSize = Number(res.data.data.pageSize);
					this.totalPage = res.data.data.totalPage;
				}
			});
		},
		comzanChange(row){
			if(row.tuserids){
				let arr = row.tuserids.split(',')
				for(let x in arr){
					if(arr[x] == this.userid){
						return true
					}
				}
			}
			return false
		},
		comzanClick(row){
			if(!this.userid){
				return false
			}
			if(!this.comzanChange(row)){
				row.thumbsupnum++
				if(row.tuserids){
					row.tuserids = row.tuserids + ',' + this.userid
				}else {
					row.tuserids = String(this.userid)
				}
				this.$http.post('discusstushuxinxi/update',row).then(rs=>{
					this.$message.success('点赞成功')
				})
			}else {
				row.thumbsupnum--
				let arr = row.tuserids.split(',')
				for(let x in arr){
					if(arr[x] == this.userid){
						arr.splice(x,1)
					}
				}
				row.tuserids = arr.join(',')
				this.$http.post('discusstushuxinxi/update',row).then(rs=>{
					this.$message.success('取消成功')
				})
			}
		},
		comcaiChange(row){
			if(row.cuserids){
				let arr = row.cuserids.split(',')
				for(let x in arr){
					if(arr[x] == this.userid){
						return true
					}
				}
			}
			return false
		},
		comcaiClick(row){
			if(!this.userid){
				return false
			}
			if(!this.comcaiChange(row)){
				row.crazilynum++
				if(row.cuserids){
					row.cuserids = row.cuserids + ',' + this.userid
				}else {
					row.cuserids = String(this.userid)
				}
				this.$http.post('discusstushuxinxi/update',row).then(rs=>{
					this.$message.success('点踩成功')
				})
			}else {
				row.crazilynum--
				let arr = row.cuserids.split(',')
				for(let x in arr){
					if(arr[x] == this.userid){
						arr.splice(x,1)
					}
				}
				row.cuserids = arr.join(',')
				this.$http.post('discusstushuxinxi/update',row).then(rs=>{
					this.$message.success('取消成功')
				})
			}
		},
		discussEnter(index){
			this.showIndex = index
		},
		discussLeave(){
			this.showIndex = -1
		},
		discussDel(id){
			this.$confirm('是否删除此评论?').then(_ => {
				this.$http.post('discusstushuxinxi/delete',[id]).then(res=>{
					if(res.data&&res.data.code==0){
						this.addDiscussNum(1)
						this.$message({
							type: 'success',
							message: '删除成功!',
							duration: 1500,
							onClose: () => {
								this.getDiscussList(1);
							}
						});
					}
				})
			}).catch(_ => {});
		},
		submitForm(formName) {
			this.$refs[formName].validate((valid) => {
				if (valid) {
					this.form.refid = this.detail.id;
					this.form.avatarurl = localStorage.getItem('frontHeadportrait')?localStorage.getItem('frontHeadportrait'):'';
					this.$http.post('discusstushuxinxi/add', this.form).then(rs2 => {
						if (rs2.data.code == 0) {
							this.form.content = '';
							this.addDiscussNum(2)
							this.getDiscussList(1);
							this.$message({
								type: 'success',
								message: '评论成功!',
								duration: 1500,
							});
						}
					});
				} else {
					return false;
				}
			});
		},
		resetForm(formName) {
			this.$refs[formName].resetFields();
		},
		addDiscussNum(type){
			if(type==2){
				this.detail.discussnum++
			}else if(type==1){
				if(this.detail.discussnum!=0){
					this.detail.discussnum--
				}else{
					this.detail.discussnum = 0
				}
			}
			this.$http.post('tushuxinxi/update',this.detail).then(res=>{})
		},
		btnAuth(tableName,key){
			if(this.centerType){
				return this.isBackAuth(tableName,key)
			}else{
				return this.isAuth(tableName,key)
			}
		},
		editClick(){
			this.$router.push(`/index/tushuxinxiAdd?type=edit&&id=${this.detail.id}`);
		},
		async delClick(){
			await this.$confirm('是否删除此图书信息?') .then(_ => {
				this.$http.post('tushuxinxi/delete', [this.detail.id]).then(async res => {
					if (res.data.code == 0) {
						this.$http.get('storeup/list',{params:{
							page: 1,
							limit: 100,
							refid: this.detail.id,
							tablename: 'tushuxinxi',
						}}).then(async obj=>{
							if(obj.data&&obj.data.code==0){
								let arr = []
								for(let x in obj.data.data.list){
									arr.push(obj.data.data.list[x].id)
								}
								if(arr.length){
									await this.$http.post('storeup/delete',arr).then(()=>{})
								}
								this.$message({
									type: 'success',
									message: '删除成功!',
									duration: 1500,
									onClose: () => {
										history.back()
									}
								});
							}
						})
					}
				});
			}).catch(_ => {});
		},
	}
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
$primary-blue: #1890ff;
$dark-blue: #096dd9;
$light-blue: #40a9ff;
$bg-white: #ffffff;
$bg-gray: #f5f7fa;
$text-dark: #262626;
$text-gray: #8c8c8c;
$border-color: #e8e8e8;
$success-green: #52c41a;
$warning-orange: #fa8c16;
$danger-red: #ff4d4f;

.detail-page {
	background: $bg-gray;
	min-height: 100vh;
	padding-bottom: 60px;
}

.breadcrumb-preview {
	padding: 20px 100px;
	background: linear-gradient(135deg, #e6f7ff 0%, #f0f5ff 100%);
	border-bottom: 2px solid $primary-blue;

/deep/ .el-breadcrumb {
		.el-breadcrumb__item {
			.el-breadcrumb__inner {
				color: $text-gray;
				font-weight: 400;
				transition: color 0.3s ease;

				&:hover {
					color: $primary-blue;
				}
			}

			&:last-child .el-breadcrumb__inner {
				color: $primary-blue;
			}
		}
	}
}

.back_box {
	padding: 20px 100px;

	.backBtn {
		background: $bg-white;
		border: 1.5px solid $primary-blue;
		color: $primary-blue;
		font-weight: 600;
		transition: all 0.3s ease;

		&:hover {
			background: $primary-blue;
			color: $bg-white;
			transform: translateX(-4px);
		}

		i {
			margin-right: 6px;
		}
	}
}

.detail-container {
	max-width: 1400px;
	margin: 0 auto;
	padding: 0 100px;
}

.book-main-info {
	background: $bg-white;
	border-radius: 20px;
	padding: 40px;
	margin-bottom: 30px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
	display: grid;
	grid-template-columns: 500px 1fr;
	gap: 50px;

	.image-gallery {
		.main-image {
			border-radius: 16px;
			overflow: hidden;
			box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
			margin-bottom: 15px;

			.mySwiper21 {
				height: 500px;

				.book-image {
					width: 100%;
					height: 100%;
					object-fit: cover;
				}

				.swiper-button-prev, .swiper-button-next {
					width: 44px;
					height: 44px;
					background: rgba(255, 255, 255, 0.95);
					border-radius: 50%;
					transition: all 0.3s ease;

					&:hover {
						background: $primary-blue;

						i {
							color: $bg-white;
						}
					}

					i {
						font-size: 20px;
						color: $primary-blue;
					}

					&::after {
						display: none;
					}
				}
			}
		}

		.thumb-images {
			.mySwiper22 {
				.swiper-slide {
					border-radius: 8px;
					overflow: hidden;
					opacity: 0.5;
					transition: opacity 0.3s ease;
					cursor: pointer;

					&.swiper-slide-thumb-active {
						opacity: 1;
						box-shadow: 0 0 0 3px $primary-blue;
					}

					img {
						width: 100%;
						height: 100px;
						object-fit: cover;
					}
				}
			}
		}
	}

	.book-details {
		.book-header {
			display: flex;
			justify-content: space-between;
			align-items: flex-start;
			margin-bottom: 30px;
			padding-bottom: 20px;
			border-bottom: 2px solid $border-color;

			.book-title {
				flex: 1;
				margin: 0;
				color: $text-dark;
				font-size: 32px;
				font-weight: 700;
				line-height: 1.3;
			}

			.collect-btn {
				cursor: pointer;
				padding: 12px 24px;
				background: $bg-gray;
				border: 2px solid transparent;
				border-radius: 12px;
				display: flex;
				align-items: center;
				gap: 8px;
				transition: all 0.3s ease;
				flex-shrink: 0;
				margin-left: 20px;

				i {
					font-size: 20px;
					color: $text-gray;
					transition: color 0.3s ease;
				}

				span {
					color: $text-dark;
					font-weight: 600;
				}

				.count {
					color: $text-gray;
				}

				&:hover {
					background: rgba(24, 144, 255, 0.1);
					border-color: $primary-blue;
					transform: translateY(-2px);

					i {
						color: $primary-blue;
					}
				}

				&:has(.el-icon-star-on) {
					background: linear-gradient(135deg, $warning-orange, #ffa940);
					border-color: $warning-orange;

					i, span, .count {
						color: $bg-white;
					}

					&:hover {
						background: linear-gradient(135deg, #fa8c16, $warning-orange);
					}
				}
			}
		}

		.book-info-grid {
			display: grid;
			grid-template-columns: repeat(2, 1fr);
			gap: 20px;
			margin-bottom: 30px;

			.info-item {
				display: flex;
				align-items: center;
				padding: 15px 20px;
				background: $bg-gray;
				border-radius: 12px;
				transition: all 0.3s ease;

				&:hover {
					background: rgba(24, 144, 255, 0.08);
					transform: translateX(4px);
				}

				.label {
					color: $text-gray;
					font-size: 14px;
					font-weight: 500;
					min-width: 90px;
					margin-right: 15px;
				}

				.value {
					flex: 1;
					color: $text-dark;
					font-size: 15px;
					font-weight: 500;

					&.tag {
						display: inline-block;
						padding: 4px 12px;
						background: linear-gradient(135deg, $primary-blue, $light-blue);
						color: $bg-white;
						border-radius: 6px;
						font-size: 13px;
					}

					&.stock {
						color: $success-green;
						font-weight: 600;
						font-size: 16px;
					}
				}
			}
		}

		.stats-row {
			display: flex;
			gap: 20px;
			margin-bottom: 30px;
			padding: 20px;
			background: $bg-gray;
			border-radius: 12px;

			.stat-item {
				cursor: pointer;
				flex: 1;
				display: flex;
				flex-direction: column;
				align-items: center;
				gap: 8px;
				padding: 15px;
				background: $bg-white;
				border-radius: 10px;
				transition: all 0.3s ease;

				i {
					font-size: 28px;
					color: $primary-blue;
				}

				.stat-label {
					color: $text-gray;
					font-size: 13px;
				}

				.stat-value {
					color: $text-dark;
					font-size: 18px;
					font-weight: 600;
				}

				&:hover {
					transform: translateY(-4px);
					box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
				}

				&.active {
					background: linear-gradient(135deg, $primary-blue, $light-blue);

					i, .stat-label, .stat-value {
						color: $bg-white;
					}
				}

				&.stat-item踩.active {
					background: linear-gradient(135deg, $danger-red, #ff7875);
				}
			}
		}

		.action-buttons {
			display: flex;
			gap: 15px;

			button {
				flex: 1;
				height: 50px;
				font-size: 16px;
				font-weight: 600;
				border-radius: 12px;
				transition: all 0.3s ease;

				i {
					margin-right: 8px;
					font-size: 18px;
				}

				&:hover {
					transform: translateY(-2px);
					box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
				}
			}

			.borrow-btn {
				flex: 2;
				background: linear-gradient(135deg, $primary-blue, $light-blue);
				border: none;
				color: $bg-white;
				font-size: 18px;

				&:hover {
					background: linear-gradient(135deg, $light-blue, $primary-blue);
				}
			}

			.edit-btn {
				background: $bg-white;
				border: 1.5px solid $primary-blue;
				color: $primary-blue;

				&:hover {
					background: $primary-blue;
					color: $bg-white;
				}
			}

			.del-btn {
				background: $bg-white;
				border: 1.5px solid $danger-red;
				color: $danger-red;

				&:hover {
					background: $danger-red;
					color: $bg-white;
				}
			}
		}
	}
}

.detail-tabs {
	background: $bg-white;
	border-radius: 20px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
	border: none;

	/deep/ .el-tabs__header {
		margin: 0;
		padding: 0 30px;
		background: linear-gradient(135deg, $primary-blue, $light-blue);
		border-radius: 20px 20px 0 0;
		border: none;

		.el-tabs__nav-wrap {
			&::after {
				display: none;
			}

			.el-tabs__nav-scroll {
				.el-tabs__nav {
					border: none;

					.el-tabs__item {
						border: none;
						padding: 0 30px;
						color: rgba(255, 255, 255, 0.8);
						font-size: 15px;
						font-weight: 600;
						height: 54px;
						line-height: 54px;
						transition: all 0.3s ease;

						i {
							margin-right: 8px;
							font-size: 16px;
						}

						&:hover {
							color: $bg-white;
							background: rgba(255, 255, 255, 0.1);
						}

						&.is-active {
							color: $primary-blue;
							background: $bg-white;
							border-radius: 12px 12px 0 0;
						}
					}
				}
			}
		}
	}

	/deep/ .el-tabs__content {
		padding: 0;

		.tab-content {
			padding: 40px;
		}
	}
}

.comment-form-card {
	background: $bg-gray;
	border-radius: 16px;
	padding: 30px;
	margin-bottom: 30px;

	.form-title {
		margin: 0 0 20px;
		color: $text-dark;
		font-size: 18px;
		font-weight: 600;
	}

	.editor {
		border: 1.5px solid $border-color;
		border-radius: 12px;
		min-height: 300px;
		transition: all 0.3s ease;

		&:focus-within {
			border-color: $primary-blue;
			box-shadow: 0 0 0 3px rgba(24, 144, 255, 0.1);
		}
	}

	.form-actions {
		margin-top: 20px;
		text-align: right;

		.submit-btn {
			background: linear-gradient(135deg, $primary-blue, $light-blue);
			border: none;
			color: $bg-white;
			padding: 12px 32px;
			font-weight: 600;

			&:hover {
				transform: translateY(-2px);
				box-shadow: 0 6px 20px rgba(24, 144, 255, 0.4);
			}
		}

		.reset-btn {
			margin-left: 12px;
		}
	}
}

.comment-list {
	.comment-item {
		background: $bg-gray;
		border-radius: 16px;
		padding: 25px;
		margin-bottom: 20px;
		position: relative;
		transition: all 0.3s ease;

		&:hover {
			box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
		}

		.top-badge {
			position: absolute;
			top: 25px;
			right: 25px;
			padding: 6px 12px;
			background: linear-gradient(135deg, $warning-orange, #ffa940);
			color: $bg-white;
			border-radius: 8px;
			font-size: 12px;
			font-weight: 600;
			display: flex;
			align-items: center;
			gap: 4px;

			i {
				font-size: 14px;
			}
		}

		.comment-header {
			display: flex;
			align-items: center;
			gap: 15px;
			margin-bottom: 15px;

			.user-avatar {
				width: 50px;
				height: 50px;
				border-radius: 50%;
				border: 3px solid $bg-white;
			}

			.user-info {
				.user-name {
					color: $text-dark;
					font-size: 16px;
					font-weight: 600;
					margin-bottom: 4px;
				}

				.comment-time {
					color: $text-gray;
					font-size: 13px;
				}
			}
		}

		.comment-body {
			background: $bg-white;
			border-radius: 12px;
			padding: 20px;
			margin-bottom: 15px;

			.comment-content {
				color: $text-dark;
				font-size: 14px;
				line-height: 1.8;
			}

			.comment-reply {
				margin-top: 15px;
				padding-top: 15px;
				border-top: 1px dashed $border-color;

				.reply-label {
					color: $primary-blue;
					font-weight: 600;
					margin-bottom: 8px;
				}

				.reply-content {
					color: $text-gray;
					font-size: 13px;
					line-height: 1.8;
				}
			}
		}

		.comment-footer {
			.comment-actions {
				display: flex;
				align-items: center;
				gap: 15px;

				.action-btn {
					cursor: pointer;
					padding: 8px 16px;
					background: $bg-white;
					border-radius: 8px;
					display: flex;
					align-items: center;
					gap: 6px;
					font-size: 13px;
					color: $text-gray;
					transition: all 0.3s ease;

					i {
						font-size: 16px;
					}

					&:hover {
						background: rgba(24, 144, 255, 0.1);
						color: $primary-blue;
					}

					&.active {
						background: $primary-blue;
						color: $bg-white;

						i {
							animation: heartbeat 0.6s ease;
						}
					}

					&.cai.active {
						background: $danger-red;
					}
				}

				.delete-btn {
					margin-left: auto;
					background: $danger-red;
					border: none;
					color: $bg-white;

					&:hover {
						background: #ff7875;
					}
				}
			}
		}
	}
}

@keyframes heartbeat {
	0%, 100% { transform: scale(1); }
	25% { transform: scale(1.2); }
	50% { transform: scale(1); }
	75% { transform: scale(1.1); }
}

.pagination {
	display: flex;
	justify-content: center;
	padding: 30px 0;
}

// 响应式
@media (max-width: 1200px) {
	.detail-container {
		padding: 0 60px;
	}

	.book-main-info {
		grid-template-columns: 1fr;
		gap: 30px;
	}
}

@media (max-width: 768px) {
	.breadcrumb-preview,
	.back_box,
	.detail-container {
		padding-left: 20px;
		padding-right: 20px;
	}

	.book-main-info {
		padding: 20px;

		.book-details {
			.book-header {
				flex-direction: column;
				gap: 15px;

				.collect-btn {
					margin-left: 0;
					width: 100%;
					justify-content: center;
				}
			}

			.book-info-grid {
				grid-template-columns: 1fr;
			}

			.stats-row {
				flex-wrap: wrap;
			}

			.action-buttons {
				flex-direction: column;
			}
		}
	}

	.detail-tabs {
		/deep/ .el-tabs__content .tab-content {
			padding: 20px;
		}
	}
}
</style>