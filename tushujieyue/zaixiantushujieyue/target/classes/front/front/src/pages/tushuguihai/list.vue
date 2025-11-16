<template>
	<div class="list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-preview">
			<el-breadcrumb :separator="'›'">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" v-for="(item, index) in breadcrumbItem" :key="index"><a>{{item.name}}</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 页面头部 -->
		<div class="page-header">
			<div class="header-content">
				<el-button v-if="centerType" class="backBtn" size="medium" @click="backClick">
					<i class="el-icon-arrow-left"></i>
					<span class="text">返回</span>
				</el-button>
				<div class="header-title">
					<i class="el-icon-circle-check"></i>
					<h1>图书归还记录</h1>
				</div>
			</div>
		</div>

		<div class="list-preview">
			<!-- 搜索栏 -->
			<div class="search-card">
				<el-form :inline="true" :model="formSearch" class="search-form">
					<el-form-item class="search-item">
						<el-input 
							v-model="formSearch.jieyuebianhao" 
							placeholder="请输入借阅编号" 
							@keydown.enter.native="getList(1, curFenlei)" 
							clearable
							prefix-icon="el-icon-postcard">
						</el-input>
					</el-form-item>
					<el-form-item class="search-item">
						<el-input 
							v-model="formSearch.tushumingcheng" 
							placeholder="请输入图书名称" 
							@keydown.enter.native="getList(1, curFenlei)" 
							clearable
							prefix-icon="el-icon-reading">
						</el-input>
					</el-form-item>
				
					<el-form-item class="search-item">
						<el-button class="search-btn" v-if="true" type="primary" @click="getList(1, curFenlei)">
							<i class="el-icon-search"></i>
							查询
						</el-button>
						<el-button class="add-btn" v-if="btnAuth('tushuguihai','新增')" type="success" @click="add('/index/tushuguihaiAdd')">
							<i class="el-icon-plus"></i>
							添加
						</el-button>
					</el-form-item>
				</el-form>
			</div>

			<!-- 筛选器 -->
			<div class="filter-card" v-if="selectOptionsList.length">
				<div class="filter-section" v-for="(item,index) in selectOptionsList" :key="index">
					<div class="filter-label">
						<i class="el-icon-s-operation"></i>
						{{item.name}}
					</div>
					<div class="filter-options">
						<div 
							class="filter-option" 
							@click="selectClick2(item,-1)" 
							:class="item.check ==-1 ? 'active' : ''">
							全部
						</div>
						<div 
							class="filter-option" 
							@click="selectClick2(item,index1)" 
							:class="item.check == index1 ? 'active' : ''" 
							v-for="item1,index1 in item.list" 
							:key="index1">
							{{item1}}
						</div>
					</div>
				</div>
			</div>

			<!-- 列表统计 -->
			<div class="list-stats">
				<div class="stats-info">
					<i class="el-icon-document"></i>
					共 <span class="highlight">{{total}}</span> 条记录
				</div>
			</div>

			<!-- 图书归还列表 -->
			<div class="book-list">
				<div 
					v-for="(item,index) in dataList" 
					:key="index" 
					class="book-card"
					@click.stop="toDetail(item)">
					<div class="card-image">
						<img 
							@click.stop="imgPreView(item.tupian)" 
							v-if="item.tupian && item.tupian.substr(0,4)=='http'&&item.tupian.split(',w').length>1" 
							:src="item.tupian" 
							class="image" />
						<img 
							@click.stop="imgPreView(item.tupian.split(',')[0])" 
							v-else-if="item.tupian && item.tupian.substr(0,4)=='http'" 
							:src="item.tupian.split(',')[0]" 
							class="image" />
						<img 
							@click.stop="imgPreView(baseUrl + (item.tupian?item.tupian.split(',')[0]:''))" 
							v-else 
							:src="baseUrl + (item.tupian?item.tupian.split(',')[0]:'')" 
							class="image" />
						<div class="card-overlay">
							<i class="el-icon-view"></i>
							<span>查看详情</span>
						</div>
						<div class="return-badge">
							<i class="el-icon-circle-check"></i>
							<span>已归还</span>
						</div>
					</div>
					<div class="card-content">
						<div class="card-header">
							<h3 class="book-title">{{item.tushumingcheng}}</h3>
							<el-tag size="small" type="success">已归还</el-tag>
						</div>
						<div class="card-info">
							<div class="info-row">
								<div class="info-item">
									<i class="el-icon-circle-check"></i>
									<span class="label">归还时间：</span>
									<span class="value">{{item.guihaishijian}}</span>
								</div>
							</div>
							<div class="info-row">
								<div class="info-item">
									<i class="el-icon-user-solid"></i>
									<span class="label">归还人：</span>
									<span class="value">{{item.yonghuzhanghao}}</span>
								</div>
							</div>
							<div class="info-row">
								<div class="info-item">
									<i class="el-icon-clock"></i>
									<span class="label">创建时间：</span>
									<span class="value">{{item.addtime}}</span>
								</div>
							</div>
						</div>
						<div class="card-footer">
							<el-button 
								class="detail-btn" 
								size="small" 
								type="primary" 
								@click.stop="toDetail(item)">
								<i class="el-icon-document"></i>
								查看详情
							</el-button>
						</div>
					</div>
				</div>
			</div>

			<!-- 空状态 -->
			<div class="empty-state" v-if="dataList.length === 0">
				<i class="el-icon-folder-opened"></i>
				<p>暂无归还记录</p>
			</div>

			<!-- 分页 -->
			<el-pagination
				v-if="dataList.length > 0"
				background
				class="pagination"
				:pager-count="7"
				:page-size="pageSize"
				prev-text="上一页"
				next-text="下一页"
				:hide-on-single-page="false"
				:layout='["total","prev","pager","next","sizes","jumper"].join()'
				:total="total"
				:page-sizes="pageSizes"
				@current-change="curChange"
				@size-change="sizeChange"
				@prev-click="prevClick"
				@next-click="nextClick">
			</el-pagination>
		</div>

		<!-- 图片预览对话框 -->
		<el-dialog title="图片预览" :visible.sync="previewVisible" width="60%">
			<img :src="previewImg" alt="" style="width: 100%;">
		</el-dialog>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				selectIndex2: 0,
				selectOptionsList: [],
				layouts: '',
				swiperIndex: -1,
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '归还记录'
					}
				],
				formSearch: {
					jieyuebianhao: '',
					tushumingcheng: '',
					yonghuxingming: '',
				},
				fenlei: [],
				dataList: [],
				total: 1,
				pageSize: 4,
				pageSizes: [],
				totalPage: 1,
				curFenlei: '全部',
				isPlain: false,
				indexQueryCondition: '',
				timeRange: [],
				centerType:false,
				previewImg: '',
				previewVisible: false,
				sortType: 'id',
				sortOrder: 'desc',
			}
		},
		async created() {
			if(this.$route.query.centerType&&this.$route.query.centerType!=0){
				this.centerType = true
			}
			this.baseUrl = this.$config.baseUrl;
			await this.getFenlei();
			let fenlei = '全部'
			if(this.$route.query.homeFenlei){
				fenlei = this.$route.query.homeFenlei
			}
			this.getList(1, fenlei);
		},
		watch:{
			$route(newValue){
				this.getList(1, newValue.query.homeFenlei);
			}
		},
		methods: {
			selectClick2(row,index) {
				row.check = index
				if(index == -1){
					this.formSearch[row.tableName] = ''
				}else {
					this.formSearch[row.tableName] = row.list[index]
				}
				this.getList()
			},
			add(path) {
				let query = {}
				if(this.centerType){
					query.centerType = 1
				}
				this.$router.push({path: path,query:query});
			},
			async getFenlei() {
			},
			getList(page, fenlei, ref = '') {
				let params = {
					page,
					limit: this.pageSize,
				};
				let searchWhere = {};
				if (this.formSearch.jieyuebianhao != '') searchWhere.jieyuebianhao = '%' + this.formSearch.jieyuebianhao + '%';
				if (this.formSearch.tushumingcheng != '') searchWhere.tushumingcheng = '%' + this.formSearch.tushumingcheng + '%';
				if (this.formSearch.yonghuxingming != '') searchWhere.yonghuxingming = '%' + this.formSearch.yonghuxingming + '%';
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`tushuguihai/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.dataList = res.data.data.list;
						this.total = Number(res.data.data.total);
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
						if(this.pageSizes.length==0){
							this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
						}
					}
				});
			},
			curChange(page) {
				this.getList(page);
			},
			prevClick(page) {
				this.getList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getList(1);
			},
			nextClick(page) {
				this.getList(page);
			},
			imgPreView(url){
				this.previewImg = url
				this.previewVisible = true
			},
			toDetail(item) {
				let params = {
					id: item.id
				}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/tushuguihaiDetail', query: params});
			},
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			backClick() {
				this.$router.push({path: '/index/center'});
			},
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.list-container {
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

			.el-breadcrumb__item {
				.el-breadcrumb__inner {
					color: #606266;
					transition: color 0.3s;

					&:hover {
						color: #667eea;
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
					border-color: #667eea;
					color: #667eea;
					background: #f0f7ff;
				}
			}

			.header-title {
				display: flex;
				align-items: center;
				gap: 12px;

				i {
					font-size: 32px;
					color: #667eea;
				}

				h1 {
					font-size: 28px;
					font-weight: 600;
					color: #303133;
					margin: 0;
				}
			}
		}
	}

	.list-preview {
		padding: 0 calc(50% - 600px);
		animation: fadeInUp 0.6s ease;
	}

	.search-card {
		background: #fff;
		border-radius: 16px;
		padding: 25px;
		margin-bottom: 20px;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);

		.search-form {
			display: flex;
			flex-wrap: wrap;
			gap: 15px;
			align-items: center;

			.search-item {
				margin: 0;

				/deep/ .el-form-item__content {
					margin: 0 !important;
				}

				.el-input {
					width: 200px;

					/deep/ .el-input__inner {
						border: 2px solid #e8e8f0;
						border-radius: 10px;
						padding: 0 15px 0 40px;
						transition: all 0.3s;
						height: 42px;
						
						&:focus {
							border-color: #667eea;
							box-shadow: 0 0 0 3px rgba(48, 207, 208, 0.1);
						}
					}
				}

				.search-btn {
					border: none;
					border-radius: 10px;
					padding: 0 25px;
					background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
					color: #fff;
					height: 42px;
					font-weight: 500;
					transition: all 0.3s;

					i {
						margin-right: 6px;
					}

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 20px rgba(48, 207, 208, 0.3);
					}
				}

				.add-btn {
					border: none;
					border-radius: 10px;
					padding: 0 25px;
					background: linear-gradient(135dx, #4facfe 0%, #00f2fe 100%);
					color: #fff;
					height: 42px;
					font-weight: 500;
					transition: all 0.3s;

					i {
						margin-right: 6px;
					}

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 20px rgba(79, 172, 254, 0.3);
					}
				}
			}
		}
	}

	.filter-card {
		background: #fff;
		border-radius: 16px;
		padding: 20px 25px;
		margin-bottom: 20px;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);

		.filter-section {
			display: flex;
			align-items: center;
			gap: 15px;
			margin-bottom: 10px;

			&:last-child {
				margin-bottom: 0;
			}

			.filter-label {
				display: flex;
				align-items: center;
				gap: 8px;
				color: #606266;
				font-size: 14px;
				font-weight: 500;
				min-width: 100px;

				i {
					color: #667eea;
					font-size: 16px;
				}
			}

			.filter-options {
				display: flex;
				flex-wrap: wrap;
				gap: 10px;
				flex: 1;

				.filter-option {
					cursor: pointer;
					border: 2px solid #e8e8f0;
					border-radius: 8px;
					padding: 6px 16px;
					color: #606266;
					background: #fff;
					font-size: 14px;
					transition: all 0.3s;

					&:hover {
						border-color: #667eea;
						color: #667eea;
						background: #f0f7ff;
					}

					&.active {
						border-color: #667eea;
						color: #fff;
						background: #667eea;
					}
				}
			}
		}
	}

	.list-stats {
		background: #fff;
		border-radius: 12px;
		padding: 15px 25px;
		margin-bottom: 20px;
		box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);

		.stats-info {
			display: flex;
			align-items: center;
			gap: 8px;
			color: #606266;
			font-size: 15px;

			i {
				color: #667eea;
				font-size: 18px;
			}

			.highlight {
				color: #667eea;
				font-weight: 600;
				font-size: 18px;
			}
		}
	}

	.book-list {
		display: grid;
		grid-template-columns: repeat(2, 1fr);
		gap: 20px;
		margin-bottom: 30px;

		@media (max-width: 1200px) {
			grid-template-columns: 1fr;
		}

		.book-card {
			background: #fff;
			border-radius: 16px;
			overflow: hidden;
			box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
			transition: all 0.3s ease;
			cursor: pointer;
			display: flex;
			flex-direction: column;

			&:hover {
				transform: translateY(-8px);
				box-shadow: 0 15px 50px rgba(0, 0, 0, 0.15);

				.card-image {
					.image {
						transform: scale(1.1);
					}

					.card-overlay {
						opacity: 1;
					}
				}
			}

			.card-image {
				position: relative;
				height: 220px;
				overflow: hidden;
				background: linear-gradient(135deg, #667eea 0%, #007aff 100%);

				.image {
					width: 100%;
					height: 100%;
					object-fit: cover;
					transition: transform 0.5s ease;
				}

				.card-overlay {
					position: absolute;
					top: 0;
					left: 0;
					right: 0;
					bottom: 0;
					background: rgba(0, 0, 0, 0.6);
					display: flex;
					flex-direction: column;
					align-items: center;
					justify-content: center;
					gap: 10px;
					opacity: 0;
					transition: opacity 0.3s ease;

					i {
						font-size: 40px;
						color: #fff;
					}

					span {
						color: #fff;
						font-size: 16px;
						font-weight: 500;
					}
				}

				.return-badge {
					position: absolute;
					top: 15px;
					right: 15px;
					background: linear-gradient(135deg, #67C23A 0%, #85CE61 100%);
					color: #fff;
					padding: 6px 12px;
					border-radius: 20px;
					display: flex;
					align-items: center;
					gap: 5px;
					font-size: 12px;
					font-weight: 600;
					box-shadow: 0 3px 10px rgba(103, 194, 58, 0.3);

					i {
						font-size: 14px;
					}
				}
			}

			.card-content {
				padding: 20px;
				flex: 1;
				display: flex;
				flex-direction: column;

				.card-header {
					display: flex;
					justify-content: space-between;
					align-items: flex-start;
					margin-bottom: 15px;
					gap: 10px;

					.book-title {
						font-size: 18px;
						font-weight: 600;
						color: #303133;
						margin: 0;
						flex: 1;
						overflow: hidden;
						text-overflow: ellipsis;
						white-space: nowrap;
					}
				}

				.card-info {
					flex: 1;
					display: flex;
					flex-direction: column;
					gap: 12px;
					margin-bottom: 15px;

					.info-row {
						.info-item {
							display: flex;
							align-items: center;
							gap: 8px;

							i {
								color: #667eea;
								font-size: 16px;
								flex-shrink: 0;
							}

							.label {
								color: #909399;
								font-size: 14px;
							}

							.value {
								color: #606266;
								font-size: 14px;
								font-weight: 500;
							}
						}
					}
				}

				.card-footer {
					padding-top: 15px;
					border-top: 1px solid #f0f0f0;

					.detail-btn {
						width: 100%;
						border-radius: 8px;
						background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
						border: none;
						font-weight: 500;
						transition: all 0.3s;

						i {
							margin-right: 6px;
						}

						&:hover {
							box-shadow: 0 5px 15px rgba(48, 207, 208, 0.3);
						}
					}
				}
			}
		}
	}

	.empty-state {
		background: #fff;
		border-radius: 16px;
		padding: 80px 20px;
		text-align: center;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);

		i {
			font-size: 100px;
			color: #dcdfe6;
			margin-bottom: 20px;
		}

		p {
			font-size: 18px;
			color: #909399;
			margin: 0;
		}
	}

	.pagination {
		display: flex;
		justify-content: center;
		padding: 20px 0;

		/deep/ .el-pagination {
			.btn-prev,
			.btn-next,
			.el-pager li {
				border-radius: 8px;
				margin: 0 5px;
				background: #fff;
				box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);

				&:hover {
					color: #667eea;
				}
			}

			.el-pager li.active {
				background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
				color: #fff;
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
</style>