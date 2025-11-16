<template>
	<div class="detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-preview">
			<el-breadcrumb :separator="'›'">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" v-for="(item, index) in breadcrumbItem" :key="index" :to="'/index/tushuguihai?centerType=' + (centerType?'1':'0')"><a>{{item.name}}</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">详情</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 页面标题和返回按钮 -->
		<div class="page-header">
			<div class="header-content">
				<el-button class="backBtn" size="medium" @click="backClick">
					<i class="el-icon-arrow-left"></i>
					<span class="text">返回</span>
				</el-button>
				<h1 class="page-title">
					<i class="el-icon-circle-check"></i>
					{{detail.tushumingcheng || '图书归还详情'}}
				</h1>
			</div>
		</div>

		<!-- 主要内容区域 -->
		<div class="detail-preview">
			<!-- 左侧：图片轮播 -->
			<div class="detail-swiper-section" v-if="detailBanner.length">
				<div class="swiper-card">
					<div class="return-status-badge">
						<i class="el-icon-circle-check"></i>
						<span>已归还</span>
					</div>
					<div class="swiper-main">
						<div class="swiper-container mySwiper21">
							<div class="swiper-wrapper">
								<div class="swiper-slide" v-for="item in detailBanner" :key="item.id">
									<div class="swiper-item">
										<img v-if="item.substr(0,4)=='http'" :src="item" class="image">
										<img v-else :src="baseUrl + item" class="image">
									</div>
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
					<div class="swiper-thumbs" v-if="detailBanner.length > 1">
						<div class="swiper-container mySwiper22">
							<div class="swiper-wrapper">
								<div class="swiper-slide" v-for="item in detailBanner" :key="item.id">
									<div class="swiper-item">
										<img v-if="item.substr(0,4)=='http'" :src="item" class="image">
										<img v-else :src="baseUrl + item" class="image">
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- 右侧：详细信息 -->
			<div class="detail-info-section">
				<!-- 图书基本信息 -->
				<div class="info-card">
					<div class="card-header">
						<span class="header-icon">📚</span>
						<h3 class="card-title">图书基本信息</h3>
					</div>
					<div class="info-grid">
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-postcard"></i>
								<span>借阅编号</span>
							</div>
							<div class="item-value">{{detail.jieyuebianhao}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-tickets"></i>
								<span>ISBN号</span>
							</div>
							<div class="item-value">{{detail.isbn}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-user"></i>
								<span>作者</span>
							</div>
							<div class="item-value">{{detail.zuozhe}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-office-building"></i>
								<span>出版社</span>
							</div>
							<div class="item-value">{{detail.chubanshe}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-files"></i>
								<span>数量</span>
							</div>
							<div class="item-value">{{detail.shuliang}}</div>
						</div>
					
					</div>
				</div>

				<!-- 借阅信息 -->
				<div class="info-card">
					<div class="card-header">
						<span class="header-icon">📋</span>
						<h3 class="card-title">借阅信息</h3>
					</div>
					<div class="info-grid">
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-timer"></i>
								<span>借阅期限</span>
							</div>
							<div class="item-value">{{detail.jieyueqixian}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-time"></i>
								<span>借阅时间</span>
							</div>
							<div class="item-value">{{detail.jieyueshijian}}</div>
						</div>
					</div>
				</div>

				<!-- 归还信息 -->
				<div class="info-card return-card">
					<div class="card-header">
						<span class="header-icon">✅</span>
						<h3 class="card-title">归还信息</h3>
					</div>
					<div class="info-grid">
						<div class="info-item full-width">
							<div class="item-label">
								<i class="el-icon-circle-check"></i>
								<span>归还时间</span>
							</div>
							<div class="item-value highlight">{{detail.guihaishijian}}</div>
						</div>
					</div>
				</div>

				<!-- 用户信息 -->
				<div class="info-card">
					<div class="card-header">
						<span class="header-icon">👤</span>
						<h3 class="card-title">归还人信息</h3>
					</div>
					<div class="info-grid">
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-user-solid"></i>
								<span>用户账号</span>
							</div>
							<div class="item-value">{{detail.yonghuzhanghao}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-s-custom"></i>
								<span>用户姓名</span>
							</div>
							<div class="item-value">{{detail.yonghuxingming}}</div>
						</div>
						<div class="info-item">
							<div class="item-label">
								<i class="el-icon-mobile-phone"></i>
								<span>手机号码</span>
							</div>
							<div class="item-value">{{detail.shoujihaoma}}</div>
						</div>
					</div>
				</div>

				
			</div>
		</div>

		<el-tabs class="detail-tabs" v-model="activeName" type="border-card" v-if="tabsNum>0"></el-tabs>
	</div>
</template>

<script>
	import axios from 'axios'
	import Swiper from "swiper";
	export default {
		data() {
			return {
				tablename: 'tushuguihai',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '归还记录'
					}
				],
				title: '',
				detailBanner: [],
				userid: Number(localStorage.getItem('frontUserid')),
				id: 0,
				detail: {},
				tabsNum: 0,
				activeName: 'first',
				total: 1,
				pageSize: 10,
				totalPage: 1,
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
					"navigation":{"nextEl":".swiper-button-next","prevEl":".swiper-button-prev"},
					"freeMode":true,
					"watchSlidesVisibility":true,
					"watchSlidesProgress":true,
					"loopedSlides":5,
					"slidesPerView":4,
					"spaceBetween":10
				})
				let option21 = {
					...{"navigation":{"nextEl":".swiper-button-next","prevEl":".swiper-button-prev"},"loopedSlides":5,"spaceBetween":10}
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
				this.$http.get(this.tablename + '/detail/'  + this.id, {}).then(res => {
					if (res.data.code == 0) {
						this.detail = res.data.data;
						this.title = this.detail.tushumingcheng;
						if(this.detail.tupian) {
							this.detailBanner = this.detail.tupian.split(",w").length>1?[this.detail.tupian]:this.detail.tupian.split(',');
						}
						this.$forceUpdate();
						if(localStorage.getItem('frontToken')){
						}
					}
				});
			},
			async onAcross(acrossTable,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue,type=1){
				localStorage.setItem('crossTable',`tushuguihai`);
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
			backClick(){
				if(this.storeupType){
					history.back()
				}else{
					let params = {}
					if(this.centerType){
						params.centerType = 1
					}
					this.$router.push({path: '/index/tushuguihai', query: params});
				}
			},
			download(file){
				if(!file) {
					this.$message({
						type: 'error',
						message: '文件不存在',
						duration: 1500,
					});
					return;
				}
				let arr = file.replace(new RegExp('upload/', "g"), "")
				axios.get(this.baseUrl + '/file/download?fileName=' + arr, {
					headers: {
						token: localStorage.getItem("frontToken")
					},
					responseType: "blob"
				}).then(({data}) => {
					const binaryData = [];
					binaryData.push(data);
					const objectUrl = window.URL.createObjectURL(new Blob(binaryData, {
						type: 'application/pdf;chartset=UTF-8'
					}))
					const a = document.createElement('a')
					a.href = objectUrl
					a.download = arr
					a.dispatchEvent(new MouseEvent('click', {
						bubbles: true,
						cancelable: true,
						view: window
					}))
					window.URL.revokeObjectURL(data)
				})
			},
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			editClick(){
				this.$router.push(`/index/tushuguihaiAdd?type=edit&&id=${this.detail.id}`);
			},
			async delClick(){
				await this.$confirm('是否删除此归还记录？').then(_ => {
					this.$http.post('tushuguihai/delete', [this.detail.id]).then(async res => {
						if (res.data.code == 0) {
							this.$message({
								type: 'success',
								message: '删除成功!',
								duration: 1500,
								onClose: () => {
									history.back()
								}
							});
						}
					});
				}).catch(_ => {});
			},
		},
		components: {}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.detail-container {
		min-height: 100vh;
		background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
		padding-bottom: 40px;
	}

	.breadcrumb-preview {
		padding: 20px calc(50% - 600px);
		background: #fff;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);

		/deep/ .el-breadcrumb {
			font-size: 14px;
			line-height: 1;

			.el-breadcrumb__item {
				.el-breadcrumb__inner {
					color: #606266;
					transition: color 0.3s;

					&:hover {
						color: #30cfd0;
					}

					&.is-link {
						color: #30cfd0;
						font-weight: normal;
					}
				}
			}
		}
	}

	.page-header {
		padding: 30px calc(50% - 600px);
		background: #fff;
		margin-bottom: 20px;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);

		.header-content {
			display: flex;
			align-items: center;
			gap: 20px;

			.backBtn {
				border-radius: 8px;
				padding: 10px 20px;
				border: 2px solid #e0e0e0;
				background: #fff;
				color: #606266;
				transition: all 0.3s;

				i {
					margin-right: 5px;
				}

				&:hover {
					border-color: #30cfd0;
					color: #30cfd0;
					background: #f0f7ff;
				}
			}

			.page-title {
				font-size: 28px;
				font-weight: 600;
				color: #303133;
				margin: 0;
				display: flex;
				align-items: center;
				gap: 10px;

				i {
					color: #30cfd0;
					font-size: 32px;
				}
			}
		}
	}

	.detail-preview {
		padding: 0 calc(50% - 600px);
		display: grid;
		grid-template-columns: 1fr 1fr;
		gap: 20px;
		animation: fadeInUp 0.6s ease;

		@media (max-width: 1200px) {
			grid-template-columns: 1fr;
		}
	}

	.detail-swiper-section {
		.swiper-card {
			background: #fff;
			border-radius: 16px;
			padding: 20px;
			box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
			transition: transform 0.3s ease;
			position: relative;

			&:hover {
				transform: translateY(-5px);
			}

			.return-status-badge {
				position: absolute;
				top: 35px;
				right: 35px;
				background: linear-gradient(135deg, #67C23A 0%, #85CE61 100%);
				color: #fff;
				padding: 8px 16px;
				border-radius: 25px;
				display: flex;
				align-items: center;
				gap: 6px;
				font-size: 14px;
				font-weight: 600;
				box-shadow: 0 5px 15px rgba(103, 194, 58, 0.3);
				z-index: 10;

				i {
					font-size: 16px;
				}
			}

			.swiper-main {
				margin-bottom: 15px;

				.swiper-container {
					border-radius: 12px;
					overflow: hidden;
				}

				.swiper-item {
					.image {
						width: 100%;
						height: 500px;
						object-fit: cover;
					}
				}

				.swiper-button-prev,
				.swiper-button-next {
					width: 40px;
					height: 40px;
					background: rgba(255, 255, 255, 0.9);
					border-radius: 50%;
					display: flex;
					align-items: center;
					justify-content: center;
					transition: all 0.3s;

					&:after {
						display: none;
					}

					i {
						color: #30cfd0;
						font-size: 20px;
					}

					&:hover {
						background: #30cfd0;

						i {
							color: #fff;
						}
					}
				}
			}

			.swiper-thumbs {
				.swiper-item {
					opacity: 0.5;
					transition: opacity 0.3s;
					border-radius: 8px;
					overflow: hidden;

					.image {
						width: 100%;
						height: 100px;
						object-fit: cover;
					}
				}

				.swiper-slide-thumb-active .swiper-item {
					opacity: 1;
				}
			}
		}
	}

	.detail-info-section {
		display: flex;
		flex-direction: column;
		gap: 20px;

		.info-card {
			background: #fff;
			border-radius: 16px;
			padding: 25px;
			box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
			transition: transform 0.3s ease;

			&:hover {
				transform: translateY(-5px);
			}

			&.return-card {
				background: linear-gradient(135deg, #e0f7fa 0%, #fff 100%);
				border: 2px solid #30cfd0;
			}

			.card-header {
				display: flex;
				align-items: center;
				margin-bottom: 20px;
				padding-bottom: 15px;
				border-bottom: 2px solid #f0f0f0;

				.header-icon {
					font-size: 24px;
					margin-right: 10px;
				}

				.card-title {
					font-size: 18px;
					font-weight: 600;
					color: #303133;
					margin: 0;
				}
			}

			.info-grid {
				display: grid;
				grid-template-columns: repeat(2, 1fr);
				gap: 20px;

				@media (max-width: 768px) {
					grid-template-columns: 1fr;
				}

				.info-item {
					&.full-width {
						grid-column: 1 / -1;
					}

					.item-label {
						display: flex;
						align-items: center;
						gap: 8px;
						color: #909399;
						font-size: 14px;
						margin-bottom: 8px;

						i {
							color: #30cfd0;
							font-size: 16px;
						}
					}

					.item-value {
						color: #303133;
						font-size: 15px;
						font-weight: 500;
						word-break: break-all;

						&.highlight {
							color: #30cfd0;
							font-size: 16px;
							font-weight: 600;
						}
					}
				}
			}
		}

		.action-card {
			background: #fff;
			border-radius: 16px;
			padding: 25px;
			box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
			display: flex;
			flex-wrap: wrap;
			gap: 12px;

			.action-btn {
				border-radius: 10px;
				padding: 12px 24px;
				font-size: 15px;
				font-weight: 500;
				transition: all 0.3s;
				border: none;

				i {
					margin-right: 6px;
					font-size: 16px;
				}

				&.edit-btn {
					background: linear-gradient(135deg, #30cfd0 0%, #330867 100%);
					color: #fff;

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 20px rgba(48, 207, 208, 0.3);
					}
				}

				&.delete-btn {
					background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
					color: #fff;

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 20px rgba(245, 87, 108, 0.3);
					}
				}

				&.overdue-btn {
					background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
					color: #fff;

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 20px rgba(250, 112, 154, 0.3);
					}
				}
			}
		}
	}

	@keyframes fadeInUp {
		from {
			opacity: 0;
			transform: translateY(30px);
		}
		to {
			opacity: 1;
			transform: translateY(0);
		}
	}

	.detail-tabs {
		margin: 20px calc(50% - 600px);
		border-radius: 16px;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
		overflow: hidden;
	}
</style>