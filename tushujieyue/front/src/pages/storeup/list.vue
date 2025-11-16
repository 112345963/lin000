<template>
	<div class="collection-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-preview">
			<el-breadcrumb :separator="'›'">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/center"><a>个人中心</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">我的收藏</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 页面头部 -->
		<div class="page-header">
			<div class="header-content">
				<el-button class="backBtn" size="medium" @click="backClick">
					<i class="el-icon-arrow-left"></i>
					<span class="text">返回</span>
				</el-button>
				<div class="header-title">
					<i class="el-icon-star-on"></i>
					<h1>我的收藏</h1>
				</div>
			</div>
		</div>

		<div class="collection-preview">
			<!-- 搜索栏 -->
			<div class="search-card">
				<el-form :inline="true" :model="formSearch" class="search-form">
					<el-form-item class="search-item">
						<el-input 
							v-model="formSearch.name" 
							placeholder="请输入名称搜索" 
							@keydown.enter.native="getStoreupList(1)" 
							clearable
							prefix-icon="el-icon-search">
						</el-input>
					</el-form-item>
					
					<el-form-item class="search-item">
						<el-button class="search-btn" type="primary" @click="getStoreupList(1)">
							<i class="el-icon-search"></i>
							查询
						</el-button>
					</el-form-item>
				</el-form>
			</div>

			<!-- 统计信息 -->
			<div class="stats-card">
				<div class="stats-info">
					<i class="el-icon-star-on"></i>
					共 <span class="highlight">{{total}}</span> 个收藏
				</div>
			</div>

			<!-- 收藏列表 -->
			<div class="collection-list" v-if="storeupList.length > 0">
				<div 
					v-for="(item, index) in storeupList" 
					:key="index" 
					class="collection-card"
					@click="toDetail(item)">
					<div class="card-image">
						<img 
							v-if="item.picture && item.picture.substr(0,4)=='http'" 
							:src="item.picture" 
							class="image" />
						<img 
							v-else-if="item.picture && item.picture.substr(0,4)!='http'" 
							:src="baseUrl + item.picture" 
							class="image" />
						<img 
							v-else 
							src="https://via.placeholder.com/300x400?text=No+Image" 
							class="image" />
						<div class="card-overlay">
							<i class="el-icon-view"></i>
							<span>查看详情</span>
						</div>
						<div class="favorite-badge">
							<i class="el-icon-star-on"></i>
						</div>
					</div>
					<div class="card-content">
						<div class="card-title">
							<h3>{{item.name}}</h3>
						</div>
						<div class="card-info" v-if="item.remark">
							<div class="info-item">
								<i class="el-icon-info"></i>
								<span class="remark">{{item.remark}}</span>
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
			<div class="empty-state" v-if="storeupList.length === 0">
				<i class="el-icon-star-off"></i>
				<p>暂无收藏内容</p>
				<span class="empty-hint">快去收藏您喜欢的内容吧！</span>
			</div>

			<!-- 分页 -->
			<el-pagination
				v-if="storeupList.length > 0"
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
	</div>
</template>

<script>
	import config from '@/config/config'
	export default {
		data() {
			return {
				layouts: '',
				baseUrl: config.baseUrl,
				formSearch: {
					name: ''
				},
				storeupType: 1,
				storeupList: [],
				total: 1,
				pageSize: 8,
				pageSizes: [],
				totalPage: 1
			}
		},
		created() {
			this.storeupType = localStorage.getItem('storeupType');
			this.getStoreupList(1);
		},
		methods: {
			backClick() {
				this.$router.push('/index/center')
			},
			getStoreupList(page) {
				let params = {
					page, 
					limit: this.pageSize, 
					type: this.storeupType, 
					userid: Number(localStorage.getItem('frontUserid')),
					sort:"addtime",
					order:"desc"
				};
				let searchWhere = {};
				if (this.formSearch.name != '') searchWhere.name = '%' + this.formSearch.name + '%';
				this.$http.get('storeup/list', {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.storeupList = res.data.data.list;
						this.total = res.data.data.total;
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
						if(this.pageSizes.length==0){
							this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
						}
					}
				});
			},
			curChange(page) {
				this.getStoreupList(page);
			},
			prevClick(page) {
				this.getStoreupList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getStoreupList(1);
			},
			nextClick(page) {
				this.getStoreupList(page);
			},
			toDetail(item) {
				this.$router.push({path: `/index/${item.tablename}Detail`, query: {id:item.refid,storeupType:1}});
			}
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.collection-container {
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
						color: #00ACC1;
					}

					&.is-link {
						color: #00ACC1;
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
					border-color: #00ACC1;
					color: #00ACC1;
					background: #e0f7fa;
				}
			}

			.header-title {
				display: flex;
				align-items: center;
				gap: 12px;

				i {
					font-size: 32px;
					color: #FFA726;
					animation: starPulse 2s ease-in-out infinite;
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

	.collection-preview {
		padding: 0 calc(50% - 600px);
		animation: fadeInUp 0.6s ease;
	}

	.search-card {
		background: #fff;
		border-radius: 16px;
		padding: 25px;
		margin-bottom: 20px;
		box-shadow: 0 10px 40px rgba(0, 172, 193, 0.15);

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
					width: 250px;

					/deep/ .el-input__inner {
						border: 2px solid #e8f4f5;
						border-radius: 10px;
						padding: 0 15px 0 40px;
						transition: all 0.3s;
						height: 42px;
						
						&:focus {
							border-color: #00ACC1;
							box-shadow: 0 0 0 3px rgba(0, 172, 193, 0.1);
						}
					}
				}

				.search-btn {
					border: none;
					border-radius: 10px;
					padding: 0 25px;
					background: linear-gradient(135deg, #00ACC1 0%, #00838F 100%);
					color: #fff;
					height: 42px;
					font-weight: 500;
					transition: all 0.3s;

					i {
						margin-right: 6px;
					}

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 20px rgba(0, 172, 193, 0.3);
					}
				}
			}
		}
	}

	.stats-card {
		background: #fff;
		border-radius: 12px;
		padding: 15px 25px;
		margin-bottom: 20px;
		box-shadow: 0 5px 20px rgba(0, 172, 193, 0.1);

		.stats-info {
			display: flex;
			align-items: center;
			gap: 8px;
			color: #606266;
			font-size: 15px;

			i {
				color: #FFA726;
				font-size: 20px;
				animation: starPulse 2s ease-in-out infinite;
			}

			.highlight {
				color: #00ACC1;
				font-weight: 600;
				font-size: 18px;
			}
		}
	}

	.collection-list {
		display: grid;
		grid-template-columns: repeat(4, 1fr);
		gap: 20px;
		margin-bottom: 30px;

		@media (max-width: 1400px) {
			grid-template-columns: repeat(3, 1fr);
		}

		@media (max-width: 1000px) {
			grid-template-columns: repeat(2, 1fr);
		}

		@media (max-width: 600px) {
			grid-template-columns: 1fr;
		}

		.collection-card {
			background: #fff;
			border-radius: 16px;
			overflow: hidden;
			box-shadow: 0 10px 40px rgba(0, 172, 193, 0.15);
			transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
			cursor: pointer;
			display: flex;
			flex-direction: column;

			&:hover {
				transform: translateY(-10px) scale(1.02);
				box-shadow: 0 20px 60px rgba(0, 172, 193, 0.25);

				.card-image {
					.image {
						transform: scale(1.15);
					}

					.card-overlay {
						opacity: 1;
					}

					.favorite-badge {
						transform: scale(1.2) rotate(360deg);
					}
				}
			}

			.card-image {
				position: relative;
				height: 280px;
				overflow: hidden;
				background: linear-gradient(135deg, #00ACC1 0%, #00838F 100%);

				.image {
					width: 100%;
					height: 100%;
					object-fit: cover;
					transition: transform 0.6s cubic-bezier(0.4, 0, 0.2, 1);
				}

				.card-overlay {
					position: absolute;
					top: 0;
					left: 0;
					right: 0;
					bottom: 0;
					background: rgba(0, 172, 193, 0.85);
					display: flex;
					flex-direction: column;
					align-items: center;
					justify-content: center;
					gap: 10px;
					opacity: 0;
					transition: opacity 0.4s ease;

					i {
						font-size: 45px;
						color: #fff;
					}

					span {
						color: #fff;
						font-size: 16px;
						font-weight: 500;
					}
				}

				.favorite-badge {
					position: absolute;
					top: 15px;
					right: 15px;
					width: 40px;
					height: 40px;
					background: linear-gradient(135deg, #FFA726 0%, #FF6F00 100%);
					border-radius: 50%;
					display: flex;
					align-items: center;
					justify-content: center;
					box-shadow: 0 4px 15px rgba(255, 167, 38, 0.4);
					transition: all 0.4s ease;

					i {
						font-size: 20px;
						color: #fff;
					}
				}
			}

			.card-content {
				padding: 20px;
				flex: 1;
				display: flex;
				flex-direction: column;

				.card-title {
					margin-bottom: 12px;

					h3 {
						font-size: 16px;
						font-weight: 600;
						color: #303133;
						margin: 0;
						overflow: hidden;
						text-overflow: ellipsis;
						display: -webkit-box;
						-webkit-line-clamp: 2;
						-webkit-box-orient: vertical;
						line-height: 1.4;
						min-height: 44px;
					}
				}

				.card-info {
					flex: 1;
					margin-bottom: 12px;

					.info-item {
						display: flex;
						align-items: flex-start;
						gap: 8px;

						i {
							color: #00ACC1;
							font-size: 14px;
							margin-top: 2px;
							flex-shrink: 0;
						}

						.remark {
							color: #909399;
							font-size: 13px;
							line-height: 1.5;
							overflow: hidden;
							text-overflow: ellipsis;
							display: -webkit-box;
							-webkit-line-clamp: 2;
							-webkit-box-orient: vertical;
						}
					}
				}

				.card-footer {
					padding-top: 12px;
					border-top: 1px solid #f0f0f0;

					.detail-btn {
						width: 100%;
						border-radius: 8px;
						background: linear-gradient(135deg, #00ACC1 0%, #00838F 100%);
						border: none;
						font-weight: 500;
						transition: all 0.3s;

						i {
							margin-right: 6px;
						}

						&:hover {
							box-shadow: 0 5px 15px rgba(0, 172, 193, 0.3);
							transform: translateY(-2px);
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
		box-shadow: 0 10px 40px rgba(0, 172, 193, 0.15);

		i {
			font-size: 100px;
			color: #dcdfe6;
			margin-bottom: 20px;
		}

		p {
			font-size: 18px;
			color: #909399;
			margin: 0 0 10px 0;
		}

		.empty-hint {
			font-size: 14px;
			color: #C0C4CC;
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
				box-shadow: 0 2px 8px rgba(0, 172, 193, 0.1);

				&:hover {
					color: #00ACC1;
				}
			}

			.el-pager li.active {
				background: linear-gradient(135deg, #00ACC1 0%, #00838F 100%);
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

	@keyframes starPulse {
		0%, 100% {
			transform: scale(1);
		}
		50% {
			transform: scale(1.15);
		}
	}
</style>