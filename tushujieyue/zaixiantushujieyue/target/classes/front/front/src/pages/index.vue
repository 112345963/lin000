<template>
	<div class="main-containers">
		<div class="body-containers">
			<div class="top-container">
				<!-- Logo和标题 -->
				<div class="top_title">
					<div class="logo-wrapper" @click="goMenu('/index/home')">
						<span class="logo-icon">📚</span>
						<span class="title-text">在线图书借阅系统</span>
					</div>
				</div>

				<!-- 用户信息区域 -->
				<el-dropdown class="dropdown-box" @command="handleCommand" trigger="click">
					<div class="el-dropdown-link" v-show="Token">
						<img class="top_avatar2" v-show="headportrait&&Token" :src="headportrait?baseUrl + headportrait:require('@/assets/avator.png')">
						<div class="user-info">
							<span class="top_label2">欢迎</span>
							<span class="top_nickname2">{{username}}</span>
						</div>
						<span class="icon iconfont icon-xiala dropdown-arrow"></span>
					</div>
					<div class="el-dropdown-link" v-show="!Token">
						<div class="login-item" @click="toLogin">
							<span class="icon iconfont icon-wuliu8"></span>
							登录
						</div>
					</div>
					<el-dropdown-menu class="top-el-dropdown-menu" slot="dropdown" v-show="Token">
						<el-dropdown-item v-show="notAdmin" class="user-item" :command="'user'">
							<span class="icon iconfont icon-wuliu8"></span>
							个人中心
						</el-dropdown-item>
						<el-dropdown-item class="register-item" :command="'register'">
							<span class="icon iconfont icon-wuliu8"></span>
							退出
						</el-dropdown-item>
					</el-dropdown-menu>
				</el-dropdown>
			</div>

			<!-- 菜单导航 -->
			<div class="menu-preview">
				<div class="menu-container">
					<div class="menu-list">
						<div class="menu-home" :class="activeMenu=='/index/home'?'menu-active':''" @click="goMenu('/index/home')">
							<div class="title">
								<span class="icon iconfont icon-shouye-zhihui"></span>
								<div class="text">系统首页</div>
							</div>
						</div>
						<div class="menu-item" v-for="(item,index) in menuList" :key="index" :class="activeMenu==item.url?'menu-active':''" @click="goMenu(item.url)">
							<div class="title">
								<span :class="iconArr[index]"></span>
								<div class="text">{{item.name}}</div>
							</div>
						</div>
						<div class="menu-user" :class="activeMenu=='/index/center'?'menu-active':''" @click="goMenu('/index/center')" v-if="Token && notAdmin">
							<div class="title">
								<span class="icon iconfont icon-shouye-zhihui"></span>
								<div class="text">个人中心</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- 轮播图 - 走马灯式 -->
			<div class="banner-preview" v-if="carouselChange()">
				<el-carousel 
					trigger="click" 
					indicator-position="outside" 
					arrow="always" 
					type="card" 
					direction="horizontal" 
					height="420px" 
					:autoplay="true" 
					:interval="4000" 
					:loop="true"
				>
					<el-carousel-item v-for="item in carouselList" :key="item.id">
						<div class="carousel-card">
							<el-image v-if="preHttp(item.value)" @click="carouselClick(item.url)" :src="item.value" fit="cover"></el-image>
							<el-image v-else @click="carouselClick(item.url)" :src="baseUrl + item.value" fit="cover"></el-image>
						</div>
					</el-carousel-item>
				</el-carousel>
			</div>
			
			<router-view id="scrollView"></router-view>
			
			<!-- 底部 -->
			<div class="bottom-preview">
				<div class="footer">
					<div class="footer-content">
						<div v-html="bottomContent"></div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import Vue from 'vue'
	import Swiper from "swiper";
	import axios from 'axios'
export default {
	data() {
		return {
			activeIndex: '0',
			baseUrl: '',
			carouselList: [],
			carouselForm: {
				inHome: true,
				inOther: false,
			},
			menuList: [],
			headportrait: localStorage.getItem('frontHeadportrait')?localStorage.getItem('frontHeadportrait'):'',
			Token: localStorage.getItem('frontToken'),
			username: localStorage.getItem('username'),
			notAdmin: localStorage.getItem('frontSessionTable')!='"users"',
			iconArr: [
				'el-icon-star-off',
				'el-icon-goods',
				'el-icon-warning',
				'el-icon-question',
				'el-icon-info',
				'el-icon-help',
				'el-icon-picture-outline-round',
				'el-icon-camera-solid',
				'el-icon-video-camera-solid',
				'el-icon-video-camera',
				'el-icon-bell',
				'el-icon-s-cooperation',
				'el-icon-s-order',
				'el-icon-s-platform',
				'el-icon-s-operation',
				'el-icon-s-promotion',
				'el-icon-s-release',
				'el-icon-s-ticket',
				'el-icon-s-management',
				'el-icon-s-open',
				'el-icon-s-shop',
				'el-icon-s-marketing',
				'el-icon-s-flag',
				'el-icon-s-comment',
				'el-icon-s-finance',
				'el-icon-s-claim',
				'el-icon-s-opportunity',
				'el-icon-s-data',
				'el-icon-s-check'
			],
			bottomContent: '',
		}
	},
	async created() {
		this.baseUrl = this.$config.baseUrl;
		this.menuList = this.$config.indexNav;
		this.getCarousel();
		if(localStorage.getItem('frontToken') && localStorage.getItem('frontToken')!=null) {
			this.getSession()
		}
	},
	mounted() {
		this.activeIndex = localStorage.getItem('keyPath') || '0';
	},
	computed: {
		activeMenu() {
			const route = this.$route
			const {
				meta,
				path
			} = route
			if (meta.activeMenu) {
				return meta.activeMenu
			}
			return path
		},
	},
	watch: {
		$route(newValue) {
			let that = this
			let url = window.location.href
			let arr = url.split('#')
			for (let x in this.menuList) {
				if (newValue.path == this.menuList[x].url) {
					this.activeIndex = x
				}
			}
			this.Token = localStorage.getItem('frontToken')
			if(arr[1]!='/index/home'){
				var element = document.getElementById('scrollView');
				var distance = element.offsetTop;
				window.scrollTo( 0, distance )
			}else{
				window.scrollTo( 0, 0 )
			}
		},
		headportrait(){
			this.$forceUpdate()
		},
	},
	methods: {
		preHttp(str) {
			return str && str.substr(0,4)=='http';
		},
		async getSession() {
			await this.$http.get(`${localStorage.getItem('UserTableName')}/session`, {emulateJSON: true}).then(async res => {
				if (res.data.code == 0) {
					if(localStorage.getItem('UserTableName')== 'yonghu') {
						localStorage.setItem('username', res.data.data.yonghuzhanghao);
					}
					localStorage.setItem('sessionForm',JSON.stringify(res.data.data))
					localStorage.setItem('frontUserid', res.data.data.id);
					if(res.data.data.vip) {
						localStorage.setItem('vip', res.data.data.vip);
					}
					if(res.data.data.touxiang) {
						this.headportrait = res.data.data.touxiang
						localStorage.setItem('frontHeadportrait', res.data.data.touxiang);
					} else if(res.data.data.headportrait) {
						this.headportrait = res.data.data.headportrait
						localStorage.setItem('frontHeadportrait', res.data.data.headportrait);
					}
				}
			});
		},
		handleSelect(keyPath) {
			if (keyPath) {
				localStorage.setItem('keyPath', keyPath)
			}
		},
		toLogin() {
		  this.$router.push('/login');
		},
		logout() {
			localStorage.clear();
			Vue.http.headers.common['Token'] = "";
			this.$router.push('/index/home');
			this.activeIndex = '0'
			localStorage.setItem('keyPath', this.activeIndex)
			this.Token = ''
			this.$forceUpdate()
			this.$message({
				message: '登出成功',
				type: 'success',
				duration: 1000,
			});
		},
		getCarousel() {
			this.$http.get('config/list', {params: { page: 1, limit: 3 }}).then(res => {
				if (res.data.code == 0) {
					this.carouselList = res.data.data.list;
				}
			});
		},
		carouselClick(url) {
			if (url) {
				if (url.indexOf('https') != -1) {
					window.open(url)
				} else {
					this.$router.push(url)
				}
			}
		},
		carouselChange(){
			let url = window.location.href
			let arr = url.split('#')
			return (this.carouselForm.inHome&&arr[1]=='/index/home')||(this.carouselForm.inOther&&arr[1]!='/index/home')
		},
		goBackend() {
			localStorage.setItem('Token', localStorage.getItem('frontToken'));
			localStorage.setItem('role', localStorage.getItem('frontRole'));
			localStorage.setItem('sessionTable', localStorage.getItem('frontSessionTable'));
			localStorage.setItem('headportrait', localStorage.getItem('frontHeadportrait'));
			localStorage.setItem('userid', Number(localStorage.getItem('frontUserid')));
			localStorage.setItem('adminName', localStorage.getItem('username'));
			window.location.href = `${this.$config.baseUrl}admin/dist/index.html`
		},
		goMenu(path) {
			this.$router.push(path);
		},
		handleCommand(name){
			if(name == 'register') {
				this.logout()
			}
			else if (name == 'user'){
				this.goMenu('/index/center')
			}
			else if (name == 'login'){
				this.toLogin()
			}
		},
	}
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
/* 蓝色主题配色 */
$primary-blue: #1890ff;
$dark-blue: #096dd9;
$light-blue: #40a9ff;
$hover-blue: #69c0ff;
$bg-blue: #e6f7ff;
$bg-white: #ffffff;
$bg-gray: #f5f7fa;
$text-dark: #262626;
$text-gray: #8c8c8c;
$border-color: #e8e8e8;

.top-el-dropdown-menu {
	border: none;
	border-radius: 8px;
	padding: 8px 0;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
	margin: 12px 0;
	background: $bg-white;
	
	.user-item, .register-item {
		border: 0;
		padding: 10px 20px;
		margin: 4px 8px;
		color: $text-dark;
		background: transparent;
		border-radius: 6px;
		font-size: 14px;
		line-height: 24px;
		height: auto;
		transition: all 0.3s ease;
		
		.icon {
			color: inherit;
			font-size: 14px;
			margin-right: 8px;
		}
		
		&:hover {
			color: $bg-white;
			background: linear-gradient(135deg, $primary-blue, $light-blue);
			transform: translateX(4px);
		}
	}
}

.main-containers {
	.body-containers {
		padding: 0;
		margin: 0;
		background: $bg-gray;
		min-height: 100vh;
		position: relative;
		
		.top-container {
			background: linear-gradient(135deg, $primary-blue 0%, $dark-blue 100%);
			box-shadow: 0 2px 12px rgba(24, 144, 255, 0.15);
			padding: 0 80px;
			z-index: 100;
			color: $bg-white;
			display: flex;
			gap: 30px;
			width: 100%;
			justify-content: space-between;
			align-items: center;
			height: 64px;
			position: sticky;
			top: 0;
			backdrop-filter: blur(10px);
			
			.top_title {
				flex: 1;
				display: flex;
				align-items: center;
				order: 1;
				
				.logo-wrapper {
					display: flex;
					align-items: center;
					gap: 12px;
					cursor: pointer;
					transition: all 0.3s ease;
					padding: 8px 16px;
					border-radius: 8px;
					
					.logo-icon {
						font-size: 28px;
						animation: float 3s ease-in-out infinite;
					}
					
					.title-text {
						font-weight: 700;
						font-size: 22px;
						letter-spacing: 0.5px;
					}
					
					&:hover {
						background: rgba(255, 255, 255, 0.1);
						transform: translateY(-2px);
					}
				}
			}
			
			@keyframes float {
				0%, 100% { transform: translateY(0); }
				50% { transform: translateY(-5px); }
			}
			
			.dropdown-box {
				display: flex;
				font-size: 14px;
				order: 5;
				
				.el-dropdown-link {
					display: flex;
					align-items: center;
					gap: 8px;
					padding: 8px 16px;
					border-radius: 8px;
					transition: all 0.3s ease;
					cursor: pointer;
					
					&:hover {
						background: rgba(255, 255, 255, 0.15);
					}
					
					.top_avatar2 {
						border-radius: 50%;
						object-fit: cover;
						display: inline-block;
						width: 36px;
						height: 36px;
						border: 2px solid rgba(255, 255, 255, 0.3);
						transition: all 0.3s ease;
						
						&:hover {
							border-color: $bg-white;
							transform: scale(1.05);
						}
					}
					
					.user-info {
						display: flex;
						flex-direction: column;
						align-items: flex-start;
						
						.top_label2 {
							color: rgba(255, 255, 255, 0.8);
							font-size: 12px;
							line-height: 1.2;
						}
						
						.top_nickname2 {
							color: $bg-white;
							font-size: 14px;
							font-weight: 600;
							line-height: 1.2;
						}
					}
					
					.dropdown-arrow {
						color: $bg-white;
						font-size: 12px;
						transition: transform 0.3s ease;
					}
					
					&:hover .dropdown-arrow {
						transform: rotate(180deg);
					}
					
					.login-item {
						cursor: pointer;
						padding: 8px 20px;
						margin: 0;
						color: $primary-blue;
						background: $bg-white;
						border-radius: 6px;
						font-size: 14px;
						font-weight: 600;
						line-height: 24px;
						height: auto;
						transition: all 0.3s ease;
						box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
						
						.icon {
							color: inherit;
							font-size: 14px;
							margin-right: 6px;
						}
						
						&:hover {
							color: $bg-white;
							background: $light-blue;
							transform: translateY(-2px);
							box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
						}
					}
				}
			}
		}
		
		.menu-preview {
			background: $bg-white;
			width: 100%;
			box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
			position: relative;
			z-index: 2;
			
			.menu-container {
				max-width: 1400px;
				margin: 0 auto;
				padding: 0 40px;
			}
			
			.menu-list {
				display: flex;
				justify-content: center;
				position: relative;
				gap: 4px;
				
				.menu-home, .menu-item, .menu-user {
					cursor: pointer;
					color: $text-dark;
					line-height: 56px;
					height: 56px;
					position: relative;
					transition: all 0.3s ease;
					
					.title {
						padding: 0 24px;
						background: transparent;
						display: flex;
						align-items: center;
						gap: 8px;
						height: 56px;
						border-radius: 8px;
						transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
						position: relative;
						
						&::after {
							content: '';
							position: absolute;
							bottom: 0;
							left: 50%;
							transform: translateX(-50%) scaleX(0);
							width: 80%;
							height: 3px;
							background: linear-gradient(90deg, $primary-blue, $light-blue);
							border-radius: 3px 3px 0 0;
							transition: transform 0.3s ease;
						}
						
						.icon, span {
							color: inherit;
							font-size: 16px;
							line-height: 56px;
							height: 56px;
							transition: all 0.3s ease;
						}
						
						.text {
							color: inherit;
							font-size: 15px;
							font-weight: 500;
							line-height: 56px;
							height: 56px;
						}
					}
					
					&:hover .title {
						color: $primary-blue;
						background: $bg-blue;
						
						&::after {
							transform: translateX(-50%) scaleX(1);
						}
					}
					
					&.menu-active .title {
						color: $primary-blue;
						background: $bg-blue;
						
						&::after {
							transform: translateX(-50%) scaleX(1);
						}
					}
				}
				
				.menu-user {
					display: none;
				}
			}
		}
		
		.banner-preview {
			width: 100%;
			height: auto;
			padding: 50px 0;
			background: linear-gradient(180deg, #f0f5ff 0%, $bg-white 100%);
			position: relative;
			overflow: hidden;
			
			&::before {
				content: '';
				position: absolute;
				top: 0;
				left: -50%;
				width: 200%;
				height: 100%;
				background: radial-gradient(ellipse at center, rgba(24, 144, 255, 0.05) 0%, transparent 70%);
				animation: bgMove 20s ease-in-out infinite;
			}
			
			@keyframes bgMove {
				0%, 100% { transform: translateX(0); }
				50% { transform: translateX(10%); }
			}
			
			.el-carousel {
				margin: 0 auto;
				width: 100%;
				max-width: 1400px;
				position: relative;
				z-index: 1;
				
				/deep/ .el-carousel__item {
					border-radius: 20px;
					overflow: hidden;
					transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
					
					.carousel-card {
						width: 100%;
						height: 100%;
						border-radius: 20px;
						overflow: hidden;
						box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
						transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
						position: relative;
						
						&::before {
							content: '';
							position: absolute;
							top: 0;
							left: 0;
							right: 0;
							bottom: 0;
							background: linear-gradient(180deg, transparent 0%, rgba(0, 0, 0, 0.3) 100%);
							opacity: 0;
							transition: opacity 0.3s ease;
							z-index: 1;
						}
						
						.el-image {
							object-fit: cover;
							width: 100%;
							height: 100%;
							cursor: pointer;
							transition: transform 0.6s ease;
						}
					}
					
					&.is-active {
						.carousel-card {
							box-shadow: 0 15px 60px rgba(24, 144, 255, 0.4);
							
							&::before {
								opacity: 0;
							}
							
							.el-image {
								transform: scale(1.02);
							}
						}
					}
					
					&:not(.is-active) {
						.carousel-card {
							&::before {
								opacity: 1;
							}
						}
					}
					
					&:hover {
						.carousel-card {
							transform: translateY(-5px);
							box-shadow: 0 20px 50px rgba(24, 144, 255, 0.3);
							
							.el-image {
								transform: scale(1.05);
							}
						}
					}
				}
				
				/deep/ .el-carousel__container {
					.el-carousel__arrow {
						background: rgba(255, 255, 255, 0.95);
						width: 52px;
						height: 52px;
						border-radius: 50%;
						font-size: 20px;
						transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
						box-shadow: 0 4px 20px rgba(0, 0, 0, 0.12);
						border: 2px solid transparent;
						
						&:hover {
							background: $primary-blue;
							color: $bg-white;
							transform: scale(1.2);
							box-shadow: 0 8px 30px rgba(24, 144, 255, 0.5);
							border-color: $bg-white;
						}
						
						&.el-carousel__arrow--left {
							left: 30px;
						}
						
						&.el-carousel__arrow--right {
							right: 30px;
						}
					}
				}
				
				/deep/ .el-carousel__indicators {
					padding: 16px 0;
					margin: 0;
					list-style: none;
					
					.el-carousel__indicator {
						padding: 0;
						margin: 0 8px;
						
						.el-carousel__button {
							width: 14px;
							height: 14px;
							border-radius: 14px;
							background: rgba(0, 0, 0, 0.25);
							transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
							opacity: 1;
							border: 2px solid transparent;
						}
						
						&:hover .el-carousel__button {
							background: rgba(24, 144, 255, 0.7);
							width: 36px;
							border-color: $primary-blue;
						}
						
						&.is-active .el-carousel__button {
							background: $primary-blue;
							width: 48px;
							box-shadow: 0 0 15px rgba(24, 144, 255, 0.5);
							border-color: $bg-white;
						}
					}
				}
			}
		}
		
		.bottom-preview {
			width: 100%;
			height: auto;
			margin-top: 60px;
			
			.footer {
				background: linear-gradient(135deg, $dark-blue 0%, $primary-blue 100%);
				padding: 0;
				overflow: hidden;
				color: $bg-white;
				width: 100%;
				text-align: center;
				height: auto;
				
				.footer-content {
					padding: 30px 20px;
					max-width: 1200px;
					margin: 0 auto;
					
					/deep/ * {
						color: $bg-white;
					}
				}
			}
		}
	}
}

/* 响应式设计 */
@media (max-width: 1200px) {
	.main-containers .body-containers {
		.top-container {
			padding: 0 40px;
		}
		
		.menu-preview .menu-container {
			padding: 0 20px;
		}
		
		.banner-preview {
			padding: 30px 0;
			
			.el-carousel {
				/deep/ .el-carousel__container .el-carousel__arrow {
					width: 44px;
					height: 44px;
					font-size: 16px;
					
					&.el-carousel__arrow--left {
						left: 20px;
					}
					
					&.el-carousel__arrow--right {
						right: 20px;
					}
				}
			}
		}
	}
}

@media (max-width: 768px) {
	.main-containers .body-containers {
		.top-container {
			padding: 0 20px;
			height: 56px;
			
			.top_title .logo-wrapper {
				.logo-icon {
					font-size: 24px;
				}
				
				.title-text {
					font-size: 16px;
				}
			}
			
			.dropdown-box .el-dropdown-link {
				.top_avatar2 {
					width: 32px;
					height: 32px;
				}
				
				.user-info {
					display: none;
				}
			}
		}
		
		.menu-preview {
			overflow-x: auto;
			
			.menu-list {
				justify-content: flex-start;
				min-width: max-content;
			}
		}
		
		.banner-preview {
			padding: 20px 10px;
			
			.el-carousel {
				/deep/ .el-carousel__item {
					border-radius: 12px;
					
					.carousel-card {
						border-radius: 12px;
					}
				}
				
				/deep/ .el-carousel__container .el-carousel__arrow {
					width: 36px;
					height: 36px;
					font-size: 14px;
					
					&.el-carousel__arrow--left {
						left: 10px;
					}
					
					&.el-carousel__arrow--right {
						right: 10px;
					}
				}
			}
		}
	}
}

/* 滚动条样式 */
::-webkit-scrollbar {
	width: 8px;
	height: 8px;
}

::-webkit-scrollbar-track {
	background: $bg-gray;
	border-radius: 4px;
}

::-webkit-scrollbar-thumb {
	background: linear-gradient(135deg, $primary-blue, $light-blue);
	border-radius: 4px;
	
	&:hover {
		background: linear-gradient(135deg, $dark-blue, $primary-blue);
	}
}
</style>