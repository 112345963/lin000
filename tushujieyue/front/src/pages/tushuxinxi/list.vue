<template>
	<div class="page-wrapper">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-preview">
			<el-breadcrumb :separator="'>'">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" v-for="(item, index) in breadcrumbItem" :key="index">
					<a>{{item.name}}</a>
				</el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div v-if="centerType" class="back_box">
			<el-button class="backBtn" size="mini" @click="backClick">
				<span class="icon iconfont icon-jiantou33"></span>
				<span class="text">返回</span>
			</el-button>
		</div>

		<div class="list-preview">
			<!-- 页面标题 -->
			<div class="page-header">
				<div class="header-icon">📚</div>
				<div class="header-text">
					<h1 class="page-title">图书信息</h1>
					<p class="page-subtitle">BOOK LIBRARY</p>
				</div>
			</div>

			<!-- 分类导航 -->
			<div class="category-nav">
				<div class="nav-title">分类筛选</div>
				<div class="category-list">
					<div class="category-item" :class="swiperIndex == '-1' ? 'active' : ''" @click="getList(1, '全部')">
						全部
					</div>
					<div class="category-item" :class="swiperIndex == index ? 'active' : ''" 
						v-for="(item, index) in fenlei" :key="index" @click="getList(1, item)">
						{{item}}
					</div>
				</div>
			</div>

			<!-- 搜索表单 -->
			<div class="search-section">
				<el-form :inline="true" :model="formSearch" class="search-form">
					<el-form-item class="form-item">
						<div class="input-group">
							<label class="input-label">图书名称</label>
							<el-input v-model="formSearch.tushumingcheng" 
								placeholder="请输入图书名称" 
								@keydown.enter.native="getList(1, curFenlei)" 
								clearable>
								<i slot="prefix" class="el-input__icon el-icon-search"></i>
							</el-input>
						</div>
					</el-form-item>

					<el-form-item class="form-item">
						<div class="input-group">
							<label class="input-label">作者</label>
							<el-input v-model="formSearch.zuozhe" 
								placeholder="请输入作者" 
								@keydown.enter.native="getList(1, curFenlei)" 
								clearable>
								<i slot="prefix" class="el-input__icon el-icon-edit"></i>
							</el-input>
						</div>
					</el-form-item>

					<el-form-item class="form-item">
						<div class="input-group">
							<label class="input-label">出版社</label>
							<el-input v-model="formSearch.chubanshe" 
								placeholder="请输入出版社" 
								@keydown.enter.native="getList(1, curFenlei)" 
								clearable>
								<i slot="prefix" class="el-input__icon el-icon-office-building"></i>
							</el-input>
						</div>
					</el-form-item>

					<div class="button-group">
						<el-button class="search-btn" type="primary" @click="getList(1, curFenlei)">
							<i class="el-icon-search"></i>
							搜索
						</el-button>
						<el-button v-if="btnAuth('tushuxinxi','新增')" class="add-btn" @click="add('/index/tushuxinxiAdd')">
							<i class="el-icon-plus"></i>
							添加图书
						</el-button>
					</div>
				</el-form>
			</div>

			<!-- 排序栏 -->
			<div class="sort-bar">
				<div class="sort-label">排序方式：</div>
				<div class="sort-buttons">
					<div class="sort-btn" :class="sortType == 'clicknum' ? 'active' : ''" @click="sortClick('clicknum')">
						<i class="el-icon-view"></i>
						<span>点击量</span>
						<i v-if="sortType == 'clicknum'" :class="sortOrder == 'desc' ? 'el-icon-arrow-down' : 'el-icon-arrow-up'"></i>
					</div>
					<div class="sort-btn" :class="sortType == 'storeupnum' ? 'active' : ''" @click="sortClick('storeupnum')">
						<i class="el-icon-star-off"></i>
						<span>收藏数</span>
						<i v-if="sortType == 'storeupnum'" :class="sortOrder == 'desc' ? 'el-icon-arrow-down' : 'el-icon-arrow-up'"></i>
					</div>
					<div class="sort-btn" :class="sortType == 'thumbsupnum' ? 'active' : ''" @click="sortClick('thumbsupnum')">
						<i class="el-icon-thumb"></i>
						<span>点赞数</span>
						<i v-if="sortType == 'thumbsupnum'" :class="sortOrder == 'desc' ? 'el-icon-arrow-down' : 'el-icon-arrow-up'"></i>
					</div>
				</div>
			</div>

			<!-- 图书列表 -->
			<div class="book-list">
				<div v-for="(item, index) in dataList" :key="index" 
					class="book-item"
					@click="toDetail(item)">
					<div class="book-image-wrapper">
						<img v-if="item.tupian && item.tupian.substr(0,4)=='http'" 
							:src="item.tupian.split(',')[0]" 
							class="book-image" 
							@click.stop="imgPreView(item.tupian.split(',')[0])" />
						<img v-else 
							:src="baseUrl + (item.tupian ? item.tupian.split(',')[0] : '')" 
							class="book-image"
							@click.stop="imgPreView(baseUrl + (item.tupian ? item.tupian.split(',')[0] : ''))" />
						<div class="image-overlay">
							<i class="el-icon-zoom-in"></i>
						</div>
					</div>

					<div class="book-content">
						<h3 class="book-title">{{item.tushumingcheng}}</h3>
						
						<div class="book-quantity">
							<i class="el-icon-goods"></i>
							库存：<span class="quantity-num">{{item.shuliang}}</span>
						</div>

						<div class="book-stats">
							<div class="stat-item">
								<i class="el-icon-thumb"></i>
								<span class="stat-label">点赞</span>
								<span class="stat-value">{{item.thumbsupnum}}</span>
							</div>
							<div class="stat-item">
								<i class="el-icon-star-off"></i>
								<span class="stat-label">收藏</span>
								<span class="stat-value">{{item.storeupnum}}</span>
							</div>
							<div class="stat-item">
								<i class="el-icon-view"></i>
								<span class="stat-label">浏览</span>
								<span class="stat-value">{{item.clicknum}}</span>
							</div>
						</div>

						<div class="book-footer">
							<div class="book-date">
								<i class="el-icon-time"></i>
								{{item.addtime}}
							</div>
							<div class="view-btn">
								查看详情
								<i class="el-icon-arrow-right"></i>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- 分页 -->
			<el-pagination
				background
				class="pagination"
				:pager-count="7"
				:page-size="pageSize"
				prev-text="上一页"
				next-text="下一页"
				:hide-on-single-page="true"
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
		<el-dialog title="图片预览" :visible.sync="previewVisible" width="50%">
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
					name: '图书信息'
				}
			],
			formSearch: {
				tushumingcheng: '',
				zuozhe: '',
				chubanshe: '',
			},
			fenlei: [],
			dataList: [],
			total: 1,
			pageSize: 6,
			pageSizes: [],
			totalPage: 1,
			curFenlei: '全部',
			isPlain: false,
			indexQueryCondition: '',
			timeRange: [],
			centerType: false,
			previewImg: '',
			previewVisible: false,
			sortType: 'id',
			sortOrder: 'desc',
		}
	},
	async created() {
		if (this.$route.query.centerType && this.$route.query.centerType != 0) {
			this.centerType = true
		}
		this.baseUrl = this.$config.baseUrl;
		await this.getFenlei();
		let fenlei = '全部'
		if (this.$route.query.homeFenlei) {
			fenlei = this.$route.query.homeFenlei
		}
		this.getList(1, fenlei);
	},
	watch: {
		$route(newValue) {
			this.getList(1, newValue.query.homeFenlei);
		}
	},
	methods: {
		selectClick2(row, index) {
			row.check = index
			if (index == -1) {
				this.formSearch[row.tableName] = ''
			} else {
				this.formSearch[row.tableName] = row.list[index]
			}
			this.getList()
		},
		add(path) {
			let query = {}
			if (this.centerType) {
				query.centerType = 1
			}
			this.$router.push({path: path, query: query});
		},
		async getFenlei() {
			await this.$http.get('option/tushufenlei/tushufenlei').then(res => {
				if (res.data.code == 0) {
					this.fenlei = res.data.data;
					if (this.$route.query.homeFenlei) {
						for (let i = 0; i < this.fenlei.length; i++) {
							if (this.$route.query.homeFenlei == this.fenlei[i]) {
								this.swiperIndex = i;
								const currentRoute = this.$route;
								const routeWithoutQuery = {...currentRoute};
								delete routeWithoutQuery.query;
								this.$router.replace(routeWithoutQuery)
								break;
							}
						}
					}
				}
			});
		},
		getList(page, fenlei, ref = '') {
			if (fenlei == '全部') this.swiperIndex = -1;
			for (let i = 0; i < this.fenlei.length; i++) {
				if (fenlei == this.fenlei[i]) {
					this.swiperIndex = i;
					break;
				}
			}
			if (fenlei) {
				this.curFenlei = fenlei;
			}
			let params = {
				page,
				limit: this.pageSize,
			};
			let searchWhere = {};
			if (this.formSearch.tushumingcheng != '') searchWhere.tushumingcheng = '%' + this.formSearch.tushumingcheng + '%';
			if (this.formSearch.zuozhe != '') searchWhere.zuozhe = '%' + this.formSearch.zuozhe + '%';
			if (this.formSearch.chubanshe != '') searchWhere.chubanshe = '%' + this.formSearch.chubanshe + '%';
			if (this.curFenlei != '全部') searchWhere.tushufenlei = this.curFenlei;
			let user = JSON.parse(localStorage.getItem('sessionForm'))
			if (this.sortType) searchWhere.sort = this.sortType
			if (this.sortOrder) searchWhere.order = this.sortOrder
			this.$http.get(`tushuxinxi/${this.centerType ? 'page' : 'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
				if (res.data.code == 0) {
					this.dataList = res.data.data.list;
					this.total = Number(res.data.data.total);
					this.pageSize = Number(res.data.data.pageSize);
					this.totalPage = res.data.data.totalPage;
					if (this.pageSizes.length == 0) {
						this.pageSizes = [this.pageSize, this.pageSize * 2, this.pageSize * 3, this.pageSize * 5];
					}
				}
			});
		},
		sortClick(type) {
			if (this.sortType == type) {
				if (this.sortOrder == 'desc') {
					this.sortOrder = 'asc'
				} else {
					this.sortOrder = 'desc'
				}
			} else {
				this.sortType = type
				this.sortOrder = 'desc'
			}
			this.getList(1, '全部')
		},
		curChange(page) {
			this.getList(page, this.curFenlei);
		},
		prevClick(page) {
			this.getList(page, this.curFenlei);
		},
		sizeChange(size) {
			this.pageSize = size
			this.getList(1, this.curFenlei);
		},
		nextClick(page) {
			this.getList(page, this.curFenlei);
		},
		imgPreView(url) {
			this.previewImg = url
			this.previewVisible = true
		},
		toDetail(item) {
			let params = {
				id: item.id
			}
			if (this.centerType) {
				params.centerType = 1
			}
			this.$router.push({path: '/index/tushuxinxiDetail', query: params});
		},
		btnAuth(tableName, key) {
			if (this.centerType) {
				return this.isBackAuth(tableName, key)
			} else {
				return this.isAuth(tableName, key)
			}
		},
		backClick() {
			this.$router.push({path: '/index/center'});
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

.page-wrapper {
	background: $bg-gray;
	min-height: 100vh;
	padding-bottom: 40px;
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
		border: 1px solid $primary-blue;
		color: $primary-blue;
		transition: all 0.3s ease;

		&:hover {
			background: $primary-blue;
			color: $bg-white;
		}
	}
}

.list-preview {
	max-width: 1400px;
	margin: 0 auto;
	padding: 40px 100px;

	.page-header {
		display: flex;
		align-items: center;
		gap: 20px;
		margin-bottom: 40px;

		.header-icon {
			width: 70px;
			height: 70px;
			background: linear-gradient(135deg, $primary-blue, $light-blue);
			border-radius: 20px;
			display: flex;
			align-items: center;
			justify-content: center;
			font-size: 36px;
			box-shadow: 0 4px 20px rgba(24, 144, 255, 0.3);
		}

		.header-text {
			.page-title {
				margin: 0;
				color: $text-dark;
				font-size: 32px;
				font-weight: 700;
				line-height: 1.2;
			}

			.page-subtitle {
				margin: 5px 0 0;
				color: $text-gray;
				font-size: 14px;
				letter-spacing: 3px;
			}
		}
	}

	.category-nav {
		background: $bg-white;
		border-radius: 16px;
		padding: 25px 30px;
		margin-bottom: 30px;
		box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);

		.nav-title {
			color: $text-dark;
			font-size: 16px;
			font-weight: 600;
			margin-bottom: 15px;
		}

		.category-list {
			display: flex;
			flex-wrap: wrap;
			gap: 12px;

			.category-item {
				cursor: pointer;
				padding: 8px 20px;
				background: $bg-gray;
				border: 2px solid transparent;
				border-radius: 8px;
				color: $text-dark;
				font-size: 14px;
				transition: all 0.3s ease;

				&:hover {
					background: rgba(24, 144, 255, 0.1);
					border-color: $primary-blue;
					color: $primary-blue;
					transform: translateY(-2px);
				}

				&.active {
					background: linear-gradient(135deg, $primary-blue, $light-blue);
					border-color: $primary-blue;
					color: $bg-white;
					box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
				}
			}
		}
	}

	.search-section {
		background: $bg-white;
		border-radius: 16px;
		padding: 30px;
		margin-bottom: 30px;
		box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);

		.search-form {
			display: flex;
			flex-wrap: wrap;
			gap: 20px;
			align-items: flex-end;

			.form-item {
				margin: 0;
				flex: 1;
				min-width: 200px;

				/deep/ .el-form-item__content {
					width: 100%;
				}

				.input-group {
					.input-label {
						display: block;
						color: $text-dark;
						font-size: 14px;
						font-weight: 500;
						margin-bottom: 8px;
					}

					.el-input {
						/deep/ .el-input__inner {
							border: 1.5px solid $border-color;
							border-radius: 8px;
							height: 42px;
							transition: all 0.3s ease;

							&:focus {
								border-color: $primary-blue;
								box-shadow: 0 0 0 3px rgba(24, 144, 255, 0.1);
							}
						}
					}
				}
			}

			.button-group {
				display: flex;
				gap: 12px;

				.search-btn, .add-btn {
					height: 42px;
					padding: 0 24px;
					border-radius: 8px;
					font-size: 14px;
					font-weight: 600;
					transition: all 0.3s ease;

					i {
						margin-right: 6px;
					}
				}

				.search-btn {
					background: linear-gradient(135deg, $primary-blue, $light-blue);
					border: none;

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 6px 20px rgba(24, 144, 255, 0.4);
					}
				}

				.add-btn {
					background: $bg-white;
					border: 1.5px solid $primary-blue;
					color: $primary-blue;

					&:hover {
						background: $primary-blue;
						color: $bg-white;
						transform: translateY(-2px);
					}
				}
			}
		}
	}

	.sort-bar {
		background: $bg-white;
		border-radius: 12px;
		padding: 20px 25px;
		margin-bottom: 30px;
		display: flex;
		align-items: center;
		gap: 20px;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);

		.sort-label {
			color: $text-dark;
			font-size: 14px;
			font-weight: 600;
		}

		.sort-buttons {
			display: flex;
			gap: 12px;

			.sort-btn {
				cursor: pointer;
				padding: 8px 16px;
				background: $bg-gray;
				border: 2px solid transparent;
				border-radius: 8px;
				color: $text-dark;
				font-size: 13px;
				display: flex;
				align-items: center;
				gap: 6px;
				transition: all 0.3s ease;

				i {
					font-size: 14px;
				}

				&:hover {
					background: rgba(24, 144, 255, 0.1);
					border-color: $primary-blue;
					color: $primary-blue;
				}

				&.active {
					background: $primary-blue;
					border-color: $primary-blue;
					color: $bg-white;
				}
			}
		}
	}

	.book-list {
		display: grid;
		grid-template-columns: repeat(2, 1fr);
		gap: 24px;
		margin-bottom: 40px;

		.book-item {
			cursor: pointer;
			background: $bg-white;
			border-radius: 16px;
			overflow: hidden;
			display: flex;
			box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
			transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);

			&:hover {
				transform: translateY(-8px);
				box-shadow: 0 12px 40px rgba(24, 144, 255, 0.2);

				.book-image-wrapper {
					.book-image {
						transform: scale(1.1);
					}

					.image-overlay {
						opacity: 1;
					}
				}

				.view-btn {
					transform: translateX(5px);
				}
			}

			.book-image-wrapper {
				position: relative;
				width: 200px;
				flex-shrink: 0;
				overflow: hidden;
				background: $bg-gray;

				.book-image {
					width: 100%;
					height: 100%;
					object-fit: cover;
					transition: transform 0.6s ease;
				}

				.image-overlay {
					position: absolute;
					top: 0;
					left: 0;
					right: 0;
					bottom: 0;
					background: rgba(0, 0, 0, 0.5);
					display: flex;
					align-items: center;
					justify-content: center;
					opacity: 0;
					transition: opacity 0.3s ease;

					i {
						color: $bg-white;
						font-size: 36px;
					}
				}
			}

			.book-content {
				flex: 1;
				padding: 20px 25px;
				display: flex;
				flex-direction: column;

				.book-title {
					margin: 0 0 12px;
					color: $text-dark;
					font-size: 18px;
					font-weight: 600;
					line-height: 1.4;
					overflow: hidden;
					text-overflow: ellipsis;
					white-space: nowrap;
				}

				.book-quantity {
					margin-bottom: 15px;
					color: $text-gray;
					font-size: 14px;
					display: flex;
					align-items: center;
					gap: 8px;

					i {
						color: $primary-blue;
						font-size: 16px;
					}

					.quantity-num {
						color: $primary-blue;
						font-weight: 600;
					}
				}

				.book-stats {
					display: flex;
					gap: 20px;
					margin-bottom: 15px;
					padding-bottom: 15px;
					border-bottom: 1px solid $border-color;

					.stat-item {
						display: flex;
						align-items: center;
						gap: 6px;
						font-size: 13px;
						color: $text-gray;

						i {
							color: $primary-blue;
							font-size: 14px;
						}

						.stat-label {
							font-weight: 500;
						}

						.stat-value {
							color: $text-dark;
							font-weight: 600;
						}
					}
				}

				.book-footer {
					margin-top: auto;
					display: flex;
					justify-content: space-between;
					align-items: center;

					.book-date {
						color: $text-gray;
						font-size: 12px;
						display: flex;
						align-items: center;
						gap: 6px;

						i {
							font-size: 14px;
						}
					}

					.view-btn {
						color: $primary-blue;
						font-size: 13px;
						font-weight: 600;
						display: flex;
						align-items: center;
						gap: 4px;
						transition: transform 0.3s ease;

						i {
							font-size: 14px;
						}
					}
				}
			}
		}
	}

	.pagination {
		display: flex;
		justify-content: center;
		padding: 20px 0;

		/deep/ .el-pagination {
			.btn-prev, .btn-next {
				background: $bg-white;
				border: 1px solid $border-color;
				border-radius: 8px;
				color: $text-dark;

				&:hover {
					color: $primary-blue;
					border-color: $primary-blue;
				}
			}

			.el-pager {
				li {
					background: $bg-white;
					border: 1px solid $border-color;
					border-radius: 8px;
					color: $text-dark;
					margin: 0 5px;

					&:hover {
						color: $primary-blue;
						border-color: $primary-blue;
					}

					&.active {
						background: $primary-blue;
						border-color: $primary-blue;
						color: $bg-white;
					}
				}
			}
		}
	}
}

// 响应式设计
@media (max-width: 1200px) {
	.list-preview {
		padding: 30px 60px;

		.book-list {
			grid-template-columns: 1fr;
		}
	}
}

@media (max-width: 768px) {
	.breadcrumb-preview {
		padding: 15px 20px;
	}

	.back_box {
		padding: 15px 20px;
	}

	.list-preview {
		padding: 20px;

		.page-header {
			.header-icon {
				width: 60px;
				height: 60px;
				font-size: 30px;
			}

			.header-text {
				.page-title {
					font-size: 24px;
				}
			}
		}

		.search-section {
			padding: 20px;

			.search-form {
				.form-item {
					min-width: 100%;
				}

				.button-group {
					width: 100%;

					button {
						flex: 1;
					}
				}
			}
		}

		.book-list {
			.book-item {
				flex-direction: column;

				.book-image-wrapper {
					width: 100%;
					height: 250px;
				}
			}
		}
	}
}
</style>