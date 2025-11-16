<template>
	<div class="home-preview">
		<!-- 图书推荐 - 优先显示 -->
		<div id="animate_recommendtushuxinxi" class="recommend animate__animated">
			<div class="section-header">
				<div class="header-content">
					<div class="icon-box">📚</div>
					<div class="title-box">
						<h2 class="section-title">精选图书推荐</h2>
						<p class="section-subtitle">FEATURED BOOKS</p>
					</div>
				</div>
				<div class="more-btn" @click="moreBtn('tushuxinxi')">
					<span>查看更多</span>
					<i class="icon iconfont icon-gengduo1"></i>
				</div>
			</div>

			<div v-if="tushuxinxiRecommend.length" class="book-grid">
				<div v-for="(item, index) in tushuxinxiRecommend" :key="index" 
					@click="toDetail('tushuxinxiDetail', item)" 
					class="book-card">
					<div class="book-cover">
						<img v-if="preHttp(item.tupian)" :src="item.tupian.split(',')[0]" alt="" />
						<img v-else :src="baseUrl + (item.tupian ? item.tupian.split(',')[0] : '')" alt="" />
						<div class="cover-overlay">
							<div class="overlay-content">
								<div class="book-title">{{item.tushumingcheng}}</div>
								<div class="book-meta">
									<span class="meta-item">
										<i class="icon iconfont icon-zan10"></i>
										{{item.thumbsupnum}}
									</span>
									<span class="meta-item">
										<i class="icon iconfont icon-shoucang10"></i>
										{{item.storeupnum}}
									</span>
								</div>
							</div>
						</div>
					</div>
					<div class="book-info">
						<h3 class="book-name">{{item.tushumingcheng}}</h3>
						<div class="book-stats">
							<span class="stat-badge">
								<i class="icon iconfont icon-chakan2"></i>
								{{item.clicknum}}
							</span>
							<span class="stat-badge quantity">
								库存: {{item.shuliang}}
							</span>
						</div>
						<div class="book-date">
							<i class="icon iconfont icon-shijian21"></i>
							{{item.addtime.split(' ')[0]}}
						</div>
					</div>
				</div>
			</div>
		</div>


	</div>
</template>

<script>
import 'animate.css'
import Swiper from "swiper";

export default {
	data() {
		return {
			baseUrl: '',
			newsList: [],
			tushuxinxiRecommend: [],
		}
	},
	created() {
		this.baseUrl = this.$config.baseUrl;
		
		this.getList();
	},
	mounted() {
		window.addEventListener('scroll', this.handleScroll)
		setTimeout(() => {
			this.handleScroll()
		}, 100)
	},
	beforeDestroy() {
		window.removeEventListener('scroll', this.handleScroll)
	},
	methods: {
		handleScroll() {
			let arr = [
				{id: 'animate_recommendtushuxinxi', css: 'animate__fadeInUp'},
				{id: 'animate_newsnews', css: 'animate__fadeInUp'},
			]
			
			for (let i in arr) {
				let doc = document.getElementById(arr[i].id)
				if (doc) {
					let top = doc.offsetTop
					let win_top = window.innerHeight + window.pageYOffset
					if (win_top > top && doc.classList.value.indexOf(arr[i].css) < 0) {
						doc.classList.add(arr[i].css)
					}
				}
			}
		},
		preHttp(str) {
			return str && str.substr(0, 4) == 'http';
		},
		
		getList() {
			let autoSortUrl = "";
			let data = {}
			autoSortUrl = "tushuxinxi/autoSort";
			if (localStorage.getItem('frontToken')) {
				autoSortUrl = "tushuxinxi/autoSort2";
			}
			data = {
				page: 1,
				limit: 6,
			}
			this.$http.get(autoSortUrl, {params: data}).then(res => {
				if (res.data.code == 0) {
					this.tushuxinxiRecommend = res.data.data.list;
				}
			});
		},
		toDetail(path, item) {
			this.$router.push({path: '/index/' + path, query: {id: item.id}});
		},
		moreBtn(path) {
			this.$router.push({path: '/index/' + path});
		}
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

.home-preview {
	padding: 0;
	margin: 0;
	background: $bg-gray;
	min-height: 100vh;

	// 通用区块样式
	.section-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 40px;
		padding-bottom: 20px;
		border-bottom: 2px solid $border-color;

		.header-content {
			display: flex;
			align-items: center;
			gap: 20px;

			.icon-box {
				width: 60px;
				height: 60px;
				background: linear-gradient(135deg, $primary-blue, $light-blue);
				border-radius: 16px;
				display: flex;
				align-items: center;
				justify-content: center;
				font-size: 32px;
				box-shadow: 0 4px 20px rgba(24, 144, 255, 0.3);
			}

			.title-box {
				.section-title {
					margin: 0;
					color: $text-dark;
					font-size: 28px;
					font-weight: 700;
					line-height: 1.2;
				}

				.section-subtitle {
					margin: 5px 0 0;
					color: $text-gray;
					font-size: 14px;
					letter-spacing: 2px;
				}
			}
		}

		.more-btn {
			cursor: pointer;
			padding: 12px 24px;
			background: $bg-white;
			border: 2px solid $primary-blue;
			border-radius: 8px;
			color: $primary-blue;
			font-size: 14px;
			font-weight: 600;
			transition: all 0.3s ease;
			display: flex;
			align-items: center;
			gap: 8px;

			&:hover {
				background: $primary-blue;
				color: $bg-white;
				transform: translateY(-2px);
				box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
			}
		}
	}

	// 图书推荐区域
	.recommend {
		padding: 60px 100px;
		margin: 0;
		background: $bg-white;

		.book-grid {
			display: grid;
			grid-template-columns: repeat(3, 1fr);
			gap: 30px;

			.book-card {
				cursor: pointer;
				background: $bg-white;
				border-radius: 16px;
				overflow: hidden;
				box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
				transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);

				&:hover {
					transform: translateY(-10px);
					box-shadow: 0 12px 40px rgba(24, 144, 255, 0.2);

					.book-cover {
						img {
							transform: scale(1.1);
						}

						.cover-overlay {
							opacity: 1;
						}
					}
				}

				.book-cover {
					position: relative;
					width: 100%;
					height: 320px;
					overflow: hidden;
					background: $bg-gray;

					img {
						width: 100%;
						height: 100%;
						object-fit: cover;
						transition: transform 0.6s ease;
					}

					.cover-overlay {
						position: absolute;
						top: 0;
						left: 0;
						right: 0;
						bottom: 0;
						background: linear-gradient(180deg, transparent 0%, rgba(0, 0, 0, 0.8) 100%);
						display: flex;
						align-items: flex-end;
						padding: 20px;
						opacity: 0;
						transition: opacity 0.3s ease;

						.overlay-content {
							width: 100%;

							.book-title {
								color: $bg-white;
								font-size: 16px;
								font-weight: 600;
								margin-bottom: 10px;
								line-height: 1.4;
							}

							.book-meta {
								display: flex;
								gap: 20px;

								.meta-item {
									color: $bg-white;
									font-size: 14px;
									display: flex;
									align-items: center;
									gap: 5px;

									.icon {
										font-size: 16px;
									}
								}
							}
						}
					}
				}

				.book-info {
					padding: 20px;

					.book-name {
						margin: 0 0 12px;
						color: $text-dark;
						font-size: 16px;
						font-weight: 600;
						line-height: 1.4;
						overflow: hidden;
						text-overflow: ellipsis;
						white-space: nowrap;
					}

					.book-stats {
						display: flex;
						gap: 10px;
						margin-bottom: 12px;

						.stat-badge {
							padding: 4px 12px;
							background: $bg-gray;
							border-radius: 20px;
							color: $text-gray;
							font-size: 12px;
							display: flex;
							align-items: center;
							gap: 4px;

							&.quantity {
								background: linear-gradient(135deg, rgba(24, 144, 255, 0.1), rgba(64, 169, 255, 0.1));
								color: $primary-blue;
								font-weight: 600;
							}

							.icon {
								font-size: 14px;
							}
						}
					}

					.book-date {
						color: $text-gray;
						font-size: 12px;
						display: flex;
						align-items: center;
						gap: 5px;

						.icon {
							font-size: 14px;
						}
					}
				}
			}
		}
	}

	// 系统公告区域
	.news {
		padding: 60px 100px;
		margin: 0;
		background: linear-gradient(180deg, $bg-white 0%, $bg-gray 100%);

		.news-grid {
			display: grid;
			grid-template-columns: repeat(3, 1fr);
			gap: 24px;
			margin-bottom: 40px;

			.news-card {
				cursor: pointer;
				background: $bg-white;
				border-radius: 16px;
				overflow: hidden;
				box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
				transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
				position: relative;

				&:hover {
					transform: translateY(-8px);
					box-shadow: 0 12px 40px rgba(24, 144, 255, 0.2);

					.card-image {
						img {
							transform: scale(1.1);
						}

						.image-overlay {
							opacity: 0.3;
						}
					}

					.card-arrow {
						transform: translateX(5px);
					}
				}

				// 第一个占两列
				&.card-1 {
					grid-column: span 2;
					grid-row: span 2;

					.card-image {
						height: 400px;
					}

					.card-content {
						padding: 30px;

						.card-number {
							font-size: 48px;
						}

						.card-title {
							font-size: 24px;
							margin-bottom: 15px;
							-webkit-line-clamp: 2;
						}

						.card-intro {
							display: block;
							font-size: 15px;
							-webkit-line-clamp: 3;
						}
					}
				}

				.card-image {
					position: relative;
					width: 100%;
					height: 200px;
					overflow: hidden;
					background: $bg-gray;

					img {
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
						background: linear-gradient(180deg, transparent 0%, rgba(0, 0, 0, 0.6) 100%);
						opacity: 0;
						transition: opacity 0.3s ease;
					}
				}

				.card-content {
					padding: 20px;
					position: relative;

					.card-number {
						position: absolute;
						top: -30px;
						right: 20px;
						font-size: 72px;
						font-weight: 900;
						color: rgba(24, 144, 255, 0.1);
						line-height: 1;
						z-index: 0;
					}

					.card-title {
						position: relative;
						z-index: 1;
						margin: 0 0 10px;
						color: $text-dark;
						font-size: 16px;
						font-weight: 600;
						line-height: 1.5;
						overflow: hidden;
						text-overflow: ellipsis;
						display: -webkit-box;
						-webkit-line-clamp: 2;
						-webkit-box-orient: vertical;
					}

					.card-intro {
						display: none;
						margin: 0 0 15px;
						color: $text-gray;
						font-size: 14px;
						line-height: 1.8;
						overflow: hidden;
						text-overflow: ellipsis;
						-webkit-box-orient: vertical;
					}

					.card-footer {
						display: flex;
						justify-content: space-between;
						align-items: center;
						position: relative;
						z-index: 1;

						.card-date {
							color: $text-gray;
							font-size: 12px;
							display: flex;
							align-items: center;
							gap: 5px;

							.icon {
								font-size: 14px;
							}
						}

						.card-arrow {
							color: $primary-blue;
							font-size: 18px;
							font-weight: bold;
							transition: transform 0.3s ease;
						}
					}
				}
			}
		}

		.more-news {
			background: $bg-white;
			border-radius: 16px;
			padding: 30px;
			box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);

			.more-news-header {
				display: flex;
				align-items: center;
				gap: 20px;
				margin-bottom: 25px;

				.more-title {
					color: $text-dark;
					font-size: 18px;
					font-weight: 600;
					white-space: nowrap;
				}

				.divider {
					flex: 1;
					height: 2px;
					background: linear-gradient(90deg, rgba(24, 144, 255, 0.3) 0%, transparent 100%);
				}
			}

			.more-news-list {
				.more-news-item {
					cursor: pointer;
					display: flex;
					justify-content: space-between;
					align-items: center;
					padding: 16px 20px;
					border-radius: 8px;
					transition: all 0.3s ease;
					gap: 20px;

					&:hover {
						background: linear-gradient(90deg, rgba(24, 144, 255, 0.05) 0%, transparent 100%);
						transform: translateX(8px);

						.item-left {
							.item-index {
								background: $primary-blue;
								color: $bg-white;
								transform: scale(1.1);
							}

							.item-title {
								color: $primary-blue;
							}
						}
					}

					.item-left {
						flex: 1;
						display: flex;
						align-items: center;
						gap: 15px;
						overflow: hidden;

						.item-index {
							flex: 0 0 32px;
							width: 32px;
							height: 32px;
							background: $bg-gray;
							color: $text-gray;
							border-radius: 8px;
							display: flex;
							align-items: center;
							justify-content: center;
							font-size: 12px;
							font-weight: 600;
							transition: all 0.3s ease;
						}

						.item-title {
							flex: 1;
							color: $text-dark;
							font-size: 14px;
							line-height: 1.6;
							overflow: hidden;
							text-overflow: ellipsis;
							white-space: nowrap;
							transition: color 0.3s ease;
						}
					}

					.item-date {
						flex: 0 0 auto;
						color: $text-gray;
						font-size: 12px;
						white-space: nowrap;
					}
				}
			}
		}
	}
}

// 响应式设计
@media (max-width: 1400px) {
	.home-preview {
		.recommend, .news {
			padding: 50px 60px;
		}

		.recommend .book-grid {
			gap: 20px;
		}
	}
}

@media (max-width: 1024px) {
	.home-preview {
		.recommend, .news {
			padding: 40px 30px;
		}

		.recommend .book-grid {
			grid-template-columns: repeat(2, 1fr);
		}

		.news .news-grid {
			grid-template-columns: repeat(2, 1fr);

			.news-card.card-1 {
				grid-column: span 2;
				grid-row: span 1;

				.card-image {
					height: 300px;
				}
			}
		}
	}
}

@media (max-width: 768px) {
	.home-preview {
		.recommend, .news {
			padding: 30px 20px;
		}

		.section-header {
			flex-direction: column;
			align-items: flex-start;
			gap: 20px;

			.header-content {
				.icon-box {
					width: 50px;
					height: 50px;
					font-size: 26px;
				}

				.title-box {
					.section-title {
						font-size: 22px;
					}
				}
			}

			.more-btn {
				width: 100%;
				justify-content: center;
			}
		}

		.recommend .book-grid {
			grid-template-columns: 1fr;
		}

		.news .news-grid {
			grid-template-columns: 1fr;

			.news-card.card-1 {
				grid-column: span 1;

				.card-image {
					height: 250px;
				}

				.card-content {
					padding: 20px;

					.card-number {
						font-size: 60px;
					}

					.card-title {
						font-size: 18px;
					}

					.card-intro {
						font-size: 14px;
					}
				}
			}
		}

		.news .more-news {
			padding: 20px;

			.more-news-list {
				.more-news-item {
					flex-direction: column;
					align-items: flex-start;
					gap: 10px;

					.item-left {
						width: 100%;
					}

					.item-date {
						align-self: flex-end;
					}
				}
			}
		}
	}
}
</style>