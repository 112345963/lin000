<template>
	<div class="menu-preview">

		<div class="userinfo" :style='{"padding":"20px 10px","alignItems":"center","flexDirection":"column","background":"rgba(255,255,255,0.1)","display":"flex","justifyContent":"center","height":"auto","borderBottom":"1px solid rgba(255,255,255,0.2)","marginBottom":"20px","flexShrink":"0"}'>
			<el-image :style='{"width":"60px","objectFit":"cover","borderRadius":"50%","display":"block","height":"60px","border":"3px solid rgba(255,255,255,0.3)","marginBottom":"10px"}' :src="avatar?this.$base.url + avatar: require('@/assets/img/avator.png')" fit="cover"></el-image>
			<div :style='{"fontSize":"14px","lineHeight":"1.4","color":"#fff","textAlign":"center","fontWeight":"500"}'>{{this.$storage.get('adminName')}}</div>
		</div>
		<el-scrollbar class="menu-scrollbar">
			<el-menu :default-active="activeMenu" :unique-opened="true" :style='{"border":0,"padding":"0","listStyle":"none","margin":"0","position":"relative","background":"transparent"}' mode="vertical" class="el-menu-vertical-2">
		    <el-menu-item class="home" :style='{"border":"0","padding":"15px 20px","listStyle":"none","margin":"0 10px 5px","color":"#fff","background":"transparent","borderRadius":"8px","transition":"all 0.3s ease"}' @click.native="menuHandler('')" index="/">
				<div class="el-tooltip">
					<i :style='{"verticalAlign":"middle","margin":"0 10px 0 0","fontSize":"18px","color":"inherit","textAlign":"center"}' class="icon iconfont icon-shouye-zhihui"></i>
					<span :style='{"color":"inherit","verticalAlign":"middle","fontSize":"14px","fontWeight":"500"}' slot="title">首页</span>
				</div>
			</el-menu-item>
		    <el-submenu class="user" popper-class="user" :popper-append-to-body="false" :style='{"border":"0","padding":"0","listStyle":"none","margin":"0 10px 5px","color":"#fff","background":"transparent","borderRadius":"8px"}' index="1">
				<template slot="title">
					<i :style='{"verticalAlign":"middle","margin":"0 10px 0 0","fontSize":"18px","color":"inherit","textAlign":"center"}' class="icon iconfont icon-kuaijiezhifu"></i>
					<span :style='{"color":"inherit","verticalAlign":"middle","fontSize":"14px","fontWeight":"500"}' slot="title">个人中心</span>
				</template>
				<el-menu-item index="/updatePassword" @click="menuHandler('updatePassword')">修改密码</el-menu-item>
				<el-menu-item index="/center" @click="menuHandler('center')">个人信息</el-menu-item>
		    </el-submenu>
			<template v-for="(menu,index) in menuList.backMenu" v-if="menu.child.length&&menu.child[0].tableName!='hasBoard'">
				<el-submenu v-if="menu.child.length > 1 || !horizontalIsMultiple" class="other" popper-class="other" :popper-append-to-body="false" :style='{"border":"0","padding":"0","listStyle":"none","margin":"0 10px 5px","color":"#fff","background":"transparent","borderRadius":"8px"}' :index="index+2+''">
					<template slot="title">
						<i :style='{"verticalAlign":"middle","margin":"0 10px 0 0","fontSize":"18px","color":"inherit","textAlign":"center"}' class="el-icon-menu" :class="icons[index]"></i>
						<span :style='{"color":"inherit","verticalAlign":"middle","fontSize":"14px","fontWeight":"500"}' slot="title">{{menu.menu + (horizontalFlag ? '管理' : '')}}</span>
					</template>
					<el-menu-item v-for="(child,sort) in menu.child" :key="sort" :index="'/'+child.tableName" @click="menuHandler(child.tableName)">{{ child.menu }}</el-menu-item>
				</el-submenu>
				<el-menu-item v-if="menu.child.length <= 1 && horizontalIsMultiple" class="other" popper-class="other" :style='{"border":"0","padding":"15px 20px","listStyle":"none","margin":"0 10px 5px","color":"#fff","background":"transparent","borderRadius":"8px","transition":"all 0.3s ease"}' @click="menuHandler(menu.child[0].tableName)" :index="'/'+menu.child[0].tableName">
					<div class="el-tooltip">
						<i :style='{"verticalAlign":"middle","margin":"0 10px 0 0","fontSize":"18px","color":"inherit","textAlign":"center"}' class="el-icon-menu" :class="icons[index]"></i>
						<span :style='{"color":"inherit","verticalAlign":"middle","fontSize":"14px","fontWeight":"500"}' slot="title">{{menu.child[0].menu + (horizontalFlag ? '管理' : '')}}</span>
					</div>
				</el-menu-item>
			</template>
		</el-menu>
		</el-scrollbar>

	</div>
</template>

<script>
import menu from '@/utils/menu'
export default {
	data() {
		return {
			menuList: [],
			dynamicMenuRoutes: [],
			role: '',
			user: null,
			avatar:'',
			icons: [
				'el-icon-s-cooperation',
				'el-icon-s-order',
				'el-icon-s-platform',
				'el-icon-s-fold',
				'el-icon-s-unfold',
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
				'el-icon-s-custom',
				'el-icon-s-opportunity',
				'el-icon-s-data',
				'el-icon-s-check',
				'el-icon-s-grid',
				'el-icon-menu',
				'el-icon-chat-dot-square',
				'el-icon-message',
				'el-icon-postcard',
				'el-icon-position',
				'el-icon-microphone',
				'el-icon-close-notification',
				'el-icon-bangzhu',
				'el-icon-time',
				'el-icon-odometer',
				'el-icon-crop',
				'el-icon-aim',
				'el-icon-switch-button',
				'el-icon-full-screen',
				'el-icon-copy-document',
				'el-icon-mic',
				'el-icon-stopwatch',
			],
			menulistBorderBottom: {},
			horizontalFlag: false,
			horizontalIsMultiple: true,
		}
	},
	computed: {
		activeMenu() {
			const route = this.$route
			const {
				meta,
				path
			} = route
			// if st path, the sidebar will highlight the path you sete
			if (meta.activeMenu) {
				return meta.activeMenu
			}
			return path
		}
	},
	watch:{
		avatar(){
			this.$forceUpdate()
		},
	},
	mounted() {
		const menus = menu.list()
		if(menus) {
			this.menuList = menus
		} else {
			let params = {
				page: 1,
				limit: 1,
				sort: 'id',
			}
			
			this.$http({
				url: "menu/list",
				method: "get",
				params: params
			}).then(({
				data
			}) => {
				if (data && data.code === 0) {
					this.menuList = JSON.parse(data.data.list[0].menujson);
					this.$storage.set("menus", this.menuList);
				}
			})
		}
		this.role = this.$storage.get('role')
		
		for(let i=0;i<this.menuList.length;i++) {
			if(this.menuList[i].roleName == this.role) {
				this.menuList = this.menuList[i];
				break;
			}
		}
		this.styleChange()
		
		let sessionTable = this.$storage.get("sessionTable")
		this.$http({
			url: sessionTable + '/session',
			method: "get"
		}).then(({
			data
		}) => {
			if (data && data.code === 0) {
				if(sessionTable == 'yonghu') {
					this.avatar = data.data.touxiang
				}
				if(sessionTable == 'kefu') {
					this.avatar = data.data.touxiang
				}
				if(sessionTable == 'weixiushifu') {
					this.avatar = data.data.touxiang
				}
				if(sessionTable=='users') {
					this.avatar = data.data.image
				}
				this.user = data.data;
			} else {
				let message = this.$message
				message.error(data.msg);
			}
		});
	},
	created(){
		this.icons.sort(()=>{
			return (0.5-Math.random())
		})
	},
	methods: {
		collapse() {
		  this.isCollapse = !this.isCollapse
		  this.$emit('oncollapsechange', this.isCollapse)
		},
		styleChange() {
			this.$nextTick(() => {
												document.querySelectorAll('.el-menu-horizontal-demo .el-submenu .el-menu').forEach(el => {
				  el.removeAttribute('style')
				  const icon = {"border":"none","background":"linear-gradient(135deg, #1e3c72, #2a5298)"}
				  Object.keys(icon).forEach((key) => {
				    el.style[key] = icon[key]
				  })
				})
							})
		},
		menuHandler(name) {
			let router = this.$router
			name = '/'+name
			router.push(name)
		},
	}
}
</script>
<style lang="scss" scoped>
	.menu-preview {
		background: linear-gradient(135deg, #74b9ff, #0984e3);
		padding: 10px 0;
		box-shadow: 0 2px 8px rgba(0, 123, 255, 0.2);
		height: 100vh;
		display: flex;
		flex-direction: column;
		overflow: hidden;

		.menu-scrollbar {
			flex: 1;
			overflow: hidden;

			/deep/ .el-scrollbar__wrap {
				overflow-x: hidden;
				overflow-y: auto;
			}

			/deep/ .el-scrollbar__bar.is-vertical {
				width: 6px;
				right: 2px;

				.el-scrollbar__thumb {
					background: rgba(255, 255, 255, 0.3);
					border-radius: 3px;
				}

				.el-scrollbar__thumb:hover {
					background: rgba(255, 255, 255, 0.5);
				}
			}
		}

		.el-scrollbar {
			height: 100%;

			& /deep/ .scrollbar-wrapper {
				overflow-x: hidden;
			}

		}
		// --- 横向 ---
		.el-menu-horizontal-demo {
			.el-submenu:first-of-type /deep/ .el-submenu__title .el-submenu__icon-arrow {
				display: none;
			}
		}
	  
		.el-menu-horizontal-demo>.el-menu-item {
			border: 0;
			cursor: pointer;
			padding: 0 20px;
			color: #fff;
			white-space: nowrap;
			font-size: 14px;
			line-height: 60px;
			list-style: none;
			height: 60px;
		}
		
		.el-menu-horizontal-demo>.el-menu-item:hover {
			color: #fff;
			background: linear-gradient(135deg, #007BFF, #0056B3);
		}
	  
		.el-menu-horizontal-demo .el-submenu {
			padding: 0;
			margin: 0;
			float: left;
			list-style: none;
		}
	  
		.el-menu-horizontal-demo .el-submenu /deep/ .el-submenu__title {
			border: 0;
			cursor: pointer;
			padding: 0 20px;
			color: #fff;
			white-space: nowrap;
			font-size: 14px;
			line-height: 60px;
			list-style: none;
			height: 60px;
		}
	  
		.el-menu-horizontal-demo .el-submenu /deep/ .el-submenu__title:hover {
			color: #fff;
			background: linear-gradient(135deg, #007BFF, #0056B3);
		}
	  
		.el-menu-horizontal-demo .el-submenu /deep/ .el-submenu__title .el-submenu__icon-arrow {
			margin: -3px 0 0 8px;
			color: inherit;
			vertical-align: middle;
			font-size: 12px;
			position: static;
		}
	  
		// .el-menu-horizontal-demo .el-submenu /deep/ .el-menu {
// 			// 	border: none;
// 			// 	background: linear-gradient(135deg, #1e3c72, #2a5298);
// 			// }
	  
		.el-menu-horizontal-demo .el-submenu /deep/ .el-menu .el-menu-item {
			padding: 0 40px;
			color: #fff;
			background: #fff;
			line-height: 50px;
			height: 50px;
		}
	  
		.el-menu-horizontal-demo .el-submenu /deep/ .el-menu .el-menu-item:hover {
			padding: 0 40px;
			color: #fff;
			background: linear-gradient(135deg, #007BFF, #0056B3);
			line-height: 50px;
			height: 50px;
		}
	  
		.el-menu-horizontal-demo .el-submenu /deep/ .el-menu .el-menu-item.is-active {
			padding: 0 40px;
			color: #fff;
			background: linear-gradient(135deg, #007BFF, #0056B3);
			line-height: 50px;
			height: 50px;
		}
		// --- 横向 ---
	}
	// 横向 样式二
	.el-menu-horizontal-2>.el-menu-item.other>.el-tooltip {
		border: 0;
		cursor: pointer;
		padding: 0 20px;
		color: #fff;
		white-space: nowrap;
		background: transparent;
		font-size: 14px;
		line-height: 60px;
		list-style: none;
		height: 60px;
	}
	
	.el-menu-horizontal-2>.el-menu-item.other>.el-tooltip:hover {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2>.el-menu-item.other.is-active>.el-tooltip {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2 .el-submenu.other /deep/ .el-submenu__title {
		border: 0;
		cursor: pointer;
		padding: 0 20px;
		color: #fff;
		white-space: nowrap;
		background: transparent;
		font-size: 14px;
		line-height: 60px;
		list-style: none;
		height: 60px;
	}
	
	.el-menu-horizontal-2 .el-submenu.other /deep/ .el-submenu__title:hover {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2 .el-submenu.other /deep/ .el-submenu__title .iconfont {
		margin: 0 3px;
		color: inherit;
		vertical-align: middle;
		font-size: 18px;
		text-align: center;
	}
	
	.el-menu-horizontal-2 .el-submenu.other /deep/ .el-submenu__title .el-submenu__icon-arrow {
		margin: -3px 0 0 8px;
		color: inherit;
		vertical-align: middle;
		font-size: 12px;
		position: static;
	}
	
	.el-menu-horizontal-2  /deep/.el-menu--horizontal.other .el-menu {
		border: none;
		border-radius: 2px;
		padding: 5px 0;
		box-shadow: 0 2px 12px 0 rgba(0,0,0,.1);
		margin: 5px 0 0 0;
		z-index: 999;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		position: relative;
		list-style: none;
		min-width: 160px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.other .el-menu .el-menu-item {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.other .el-menu .el-menu-item:hover {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.other .el-menu .el-menu-item.is-active {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}

	// 横向 样式二-首页
	.el-menu-horizontal-2>.el-menu-item.home>.el-tooltip {
		border: 0;
		cursor: pointer;
		padding: 0 20px;
		color: #fff;
		white-space: nowrap;
		background: transparent;
		font-size: 14px;
		line-height: 60px;
		list-style: none;
		height: 60px;
	}
	
	.el-menu-horizontal-2>.el-menu-item.home>.el-tooltip:hover {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2>.el-menu-item.home.is-active>.el-tooltip {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2 .el-submenu.home /deep/ .el-submenu__title {
		border: 0;
		cursor: pointer;
		padding: 0 20px;
		color: #fff;
		white-space: nowrap;
		background: transparent;
		font-size: 14px;
		line-height: 60px;
		list-style: none;
		height: 60px;
	}
	
	.el-menu-horizontal-2 .el-submenu.home /deep/ .el-submenu__title:hover {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2 .el-submenu.home /deep/ .el-submenu__title .iconfont {
		margin: 0 3px;
		color: inherit;
		vertical-align: middle;
		font-size: 18px;
		text-align: center;
	}
	
	.el-menu-horizontal-2 .el-submenu.home /deep/ .el-submenu__title .el-submenu__icon-arrow {
		margin: -3px 0 0 8px;
		color: inherit;
		vertical-align: middle;
		font-size: 12px;
		position: static;
	}
	
	.el-menu-horizontal-2 /deep/.el-menu--horizontal.home .el-menu {
		border: none;
		border-radius: 2px;
		padding: 5px 0;
		box-shadow: 0 2px 12px 0 rgba(0,0,0,.1);
		margin: 5px 0 0 0;
		z-index: 999;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		position: relative;
		list-style: none;
		min-width: 160px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.home .el-menu .el-menu-item {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.home .el-menu .el-menu-item:hover {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.home .el-menu .el-menu-item.is-active {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	// 横向 样式二-个人中心
	.el-menu-horizontal-2>.el-menu-item.user>.el-tooltip {
		border: 0;
		cursor: pointer;
		padding: 0 20px;
		color: #fff;
		white-space: nowrap;
		background: transparent;
		font-size: 14px;
		line-height: 60px;
		list-style: none;
		height: 60px;
	}
	
	.el-menu-horizontal-2>.el-menu-item.user>.el-tooltip:hover {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2>.el-menu-item.user.is-active>.el-tooltip {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2 .el-submenu.user /deep/ .el-submenu__title {
		border: 0;
		cursor: pointer;
		padding: 0 20px;
		color: #fff;
		white-space: nowrap;
		background: transparent;
		font-size: 14px;
		line-height: 60px;
		list-style: none;
		height: 60px;
	}
	
	.el-menu-horizontal-2 .el-submenu.user /deep/ .el-submenu__title:hover {
		border: 0;
		color: #fff;
		background: transparent;
	}
	
	.el-menu-horizontal-2 .el-submenu.user /deep/ .el-submenu__title .iconfont {
		margin: 0 3px;
		color: inherit;
		vertical-align: middle;
		font-size: 18px;
		text-align: center;
	}
	
	.el-menu-horizontal-2 .el-submenu.user /deep/ .el-submenu__title .el-submenu__icon-arrow {
		margin: -3px 0 0 8px;
		color: inherit;
		vertical-align: middle;
		font-size: 12px;
		position: static;
	}
	
	.el-menu-horizontal-2 /deep/.el-menu--horizontal.user .el-menu {
		border: none;
		border-radius: 2px;
		padding: 5px 0;
		box-shadow: 0 2px 12px 0 rgba(0,0,0,.1);
		margin: 5px 0 0 0;
		z-index: 999;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		position: relative;
		list-style: none;
		min-width: 160px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.user .el-menu .el-menu-item {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.user .el-menu .el-menu-item:hover {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}
	
	.el-menu-horizontal-2 .el-menu--horizontal.user .el-menu .el-menu-item.is-active {
		padding: 0 10px;
		color: #fff;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		line-height: 36px;
		text-align: center;
		min-width: 160px;
		height: 36px;
	}

	/* 添加动画过渡效果 */
	.el-menu-horizontal-2 > .el-menu-item,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title {
		transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
		border-radius: 8px;
		margin: 0 4px;
		position: relative;
		overflow: hidden;
		backdrop-filter: blur(10px);
	}

	.el-menu-horizontal-2 > .el-menu-item:hover,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title:hover {
		transform: translateY(-3px) scale(1.02);
		box-shadow: 0 8px 25px rgba(255, 255, 255, 0.2);
		background: rgba(255, 255, 255, 0.1);
		backdrop-filter: blur(15px);
	}

	/* 波纹效果 */
	.el-menu-horizontal-2 > .el-menu-item::before,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title::before {
		content: '';
		position: absolute;
		top: 50%;
		left: 50%;
		width: 0;
		height: 0;
		border-radius: 50%;
		background: rgba(255, 255, 255, 0.4);
		transition: width 0.5s ease-out, height 0.5s ease-out, top 0.5s ease-out, left 0.5s ease-out;
		transform: translate(-50%, -50%);
		z-index: 0;
		pointer-events: none;
	}

	.el-menu-horizontal-2 > .el-menu-item:active::before,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title:active::before {
		width: 200px;
		height: 200px;
	}

	/* 菜单项闪光效果 */
	.el-menu-horizontal-2 > .el-menu-item::after,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title::after {
		content: '';
		position: absolute;
		top: -2px;
		left: -100%;
		width: 100%;
		height: calc(100% + 4px);
		background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.4), transparent);
		transition: left 0.5s ease-in-out;
		z-index: 1;
		pointer-events: none;
	}

	.el-menu-horizontal-2 > .el-menu-item:hover::after,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title:hover::after {
		left: 100%;
	}

	/* 下拉菜单动画 */
	.el-menu-horizontal-2 /deep/ .el-menu {
		transform: translateY(-10px);
		opacity: 0;
		animation: slideDown 0.3s ease forwards;
	}

	@keyframes slideDown {
		to {
			transform: translateY(0);
			opacity: 1;
		}
	}

	/* 图标旋转动画 */
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title .el-submenu__icon-arrow {
		transition: transform 0.3s ease;
	}

	.el-menu-horizontal-2 .el-submenu.is-opened /deep/ .el-submenu__title .el-submenu__icon-arrow {
		transform: rotate(180deg);
	}

	/* 确保文字层级显示正确 */
	.el-menu-horizontal-2 > .el-menu-item span,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title span,
	.el-menu-horizontal-2 > .el-menu-item i,
	.el-menu-horizontal-2 .el-submenu /deep/ .el-submenu__title i {
		position: relative;
		z-index: 2;
		color: #fff;
		font-weight: 500;
		text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
	}

	/* 菜单容器整体样式优化 */
	.el-menu-horizontal-2 {
		background: transparent;
		border: none;
		padding: 0 20px;
	}

	/* 垂直菜单样式 */
	.el-menu-vertical-2 {
		background: transparent;
		border: none;
		padding: 0 10px;
		width: 100%;
	}

	.el-menu-vertical-2 > .el-menu-item,
	.el-menu-vertical-2 .el-submenu /deep/ .el-submenu__title {
		transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
		border-radius: 8px;
		margin: 0 0 5px 0;
		position: relative;
		overflow: hidden;
		backdrop-filter: blur(10px);
		padding: 15px 20px;
		color: #fff;
		background: transparent;
		font-weight: 500;
		min-height: auto;
		height: auto;
		line-height: 1.5;
	}

	.el-menu-vertical-2 > .el-menu-item:hover,
	.el-menu-vertical-2 .el-submenu /deep/ .el-submenu__title:hover {
		background: rgba(255, 255, 255, 0.15);
		box-shadow: 0 4px 15px rgba(255, 255, 255, 0.2);
		transform: translateX(5px);
		backdrop-filter: blur(15px);
	}

	.el-menu-vertical-2 > .el-menu-item.is-active,
	.el-menu-vertical-2 .el-submenu.is-active /deep/ .el-submenu__title {
		background: rgba(255, 255, 255, 0.2);
		box-shadow: 0 4px 15px rgba(255, 255, 255, 0.3);
	}

	/* 子菜单样式 */
	.el-menu-vertical-2 .el-submenu /deep/ .el-menu {
		background: rgba(255, 255, 255, 0.1);
		border-radius: 8px;
		margin: 5px 0;
		padding: 5px 0;
		border: none;
	}

	.el-menu-vertical-2 .el-submenu /deep/ .el-menu .el-menu-item {
		padding: 10px 40px;
		color: #fff;
		background: transparent;
		line-height: 1.5;
		height: auto;
		min-height: auto;
		transition: all 0.3s ease;
		margin: 2px 10px;
		border-radius: 6px;
	}

	.el-menu-vertical-2 .el-submenu /deep/ .el-menu .el-menu-item:hover {
		background: rgba(255, 255, 255, 0.15);
		transform: translateX(5px);
	}

	.el-menu-vertical-2 .el-submenu /deep/ .el-menu .el-menu-item.is-active {
		background: rgba(255, 255, 255, 0.2);
	}

	/* 下拉箭头样式 */
	.el-menu-vertical-2 .el-submenu /deep/ .el-submenu__icon-arrow {
		transition: transform 0.3s ease;
		color: #fff;
		right: 20px;
	}

	.el-menu-vertical-2 .el-submenu.is-opened /deep/ .el-submenu__icon-arrow {
		transform: rotate(90deg);
	}
</style>
