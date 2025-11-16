<template>
	<div class="center-container">
		<!-- 页面头部 -->
		<div class="page-header">
			<div class="header-content">
				<div class="header-icon">
					<i class="el-icon-user-solid"></i>
				</div>
				<div class="header-text">
					<h1 class="page-title">{{ title }}</h1>
					<p class="page-subtitle">管理您的个人信息和账户设置</p>
				</div>
			</div>
		</div>

		<!-- 用户信息 -->
		<div class="user-info-card" v-if="userTableName=='yonghu'">
			<div class="user-profile">
				<div class="avatar-section">
					<div class="avatar-wrapper">
						<img :src="sessionForm.touxiang?baseUrl + sessionForm.touxiang:require('@/assets/avator.png')" alt="头像">
						<div class="avatar-badge">
							<i class="el-icon-user"></i>
						</div>
					</div>
				</div>
				<div class="profile-info">
					<h2 class="user-name">{{sessionForm.yonghuxingming || '未设置姓名'}}</h2>
					<p class="user-account">@{{sessionForm.yonghuzhanghao}}</p>
				</div>
			</div>
			<div class="info-grid">
				<div class="info-card">
					<div class="info-icon">
						<i class="el-icon-user-solid"></i>
					</div>
					<div class="info-content">
						<div class="info-label">用户账号</div>
						<div class="info-value">{{sessionForm.yonghuzhanghao}}</div>
					</div>
				</div>
				<div class="info-card">
					<div class="info-icon">
						<i class="el-icon-s-custom"></i>
					</div>
					<div class="info-content">
						<div class="info-label">用户姓名</div>
						<div class="info-value">{{sessionForm.yonghuxingming}}</div>
					</div>
				</div>
				<div class="info-card">
					<div class="info-icon">
						<i class="el-icon-male"></i>
					</div>
					<div class="info-content">
						<div class="info-label">性别</div>
						<div class="info-value">{{sessionForm.xingbie}}</div>
					</div>
				</div>
				<div class="info-card">
					<div class="info-icon">
						<i class="el-icon-mobile-phone"></i>
					</div>
					<div class="info-content">
						<div class="info-label">手机号码</div>
						<div class="info-value">{{sessionForm.shoujihaoma}}</div>
					</div>
				</div>
			</div>
		</div>

		<!-- 主内容区域 -->
		<div class="main-content">
			<el-tabs class="center-tabs" v-model="activeTab" @tab-click="handleClick">
				<el-tab-pane name="info">
					<span slot="label">
						<i class="el-icon-user"></i>
						个人中心
					</span>
					<div class="tab-content">
						<div class="content-header">
							<h3>编辑个人信息</h3>
							<p>更新您的个人资料信息</p>
						</div>
						<el-form class="modern-form" ref="sessionForm" :model="sessionForm" :rules="rules" label-width="120px">
							<el-form-item class="form-item" v-if="userTableName=='yonghu'" label="用户账号" prop="yonghuzhanghao">
								<el-input v-model="sessionForm.yonghuzhanghao" placeholder="用户账号" readonly prefix-icon="el-icon-user-solid"></el-input>
							</el-form-item>
							<el-form-item class="form-item" v-if="userTableName=='yonghu'" label="用户姓名" prop="yonghuxingming">
								<el-input v-model="sessionForm.yonghuxingming" placeholder="请输入用户姓名" prefix-icon="el-icon-s-custom"></el-input>
							</el-form-item>
							<el-form-item class="form-item" v-if="userTableName=='yonghu'" label="头像" prop="touxiang">
								<file-upload
									tip="点击上传头像"
									action="file/upload"
									:limit="1"
									:multiple="true"
									:fileUrls="sessionForm.touxiang?sessionForm.touxiang:''"
									@change="yonghutouxiangHandleAvatarSuccess">
								</file-upload>
							</el-form-item>
							<el-form-item class="form-item" v-if="userTableName=='yonghu'" label="性别" prop="xingbie">
								<el-select v-model="sessionForm.xingbie" placeholder="请选择性别">
									<el-option v-for="(item, index) in dynamicProp.xingbie" :key="index" :label="item" :value="item"></el-option>
								</el-select>
							</el-form-item>
							<el-form-item class="form-item" v-if="userTableName=='yonghu'" label="手机号码" prop="shoujihaoma">
								<el-input v-model="sessionForm.shoujihaoma" placeholder="请输入手机号码" prefix-icon="el-icon-mobile-phone"></el-input>
							</el-form-item>
							<el-form-item class="form-actions">
								<el-button class="action-btn primary-btn" type="primary" @click="onSubmit('sessionForm')">
									<i class="el-icon-check"></i>
									更新信息
								</el-button>
								<el-button class="action-btn danger-btn" @click="logout">
									<i class="el-icon-switch-button"></i>
									退出登录
								</el-button>
							</el-form-item>
						</el-form>
					</div>
				</el-tab-pane>

				<el-tab-pane name="password">
					<span slot="label">
						<i class="el-icon-lock"></i>
						修改密码
					</span>
					<div class="tab-content">
						<div class="content-header">
							<h3>修改密码</h3>
							<p>定期更换密码以保障账号安全</p>
						</div>
						<el-form class="modern-form" ref="passwordForm" :model="passwordForm" :rules="passwordRules" label-width="120px">
							<el-form-item class="form-item" label="原密码" prop="password">
								<el-input type="password" v-model="passwordForm.password" placeholder="请输入原密码" prefix-icon="el-icon-lock" show-password></el-input>
							</el-form-item>
							<el-form-item class="form-item" label="新密码" prop="newpassword">
								<el-input type="password" v-model="passwordForm.newpassword" placeholder="请输入新密码" prefix-icon="el-icon-key" show-password></el-input>
							</el-form-item>
							<el-form-item class="form-item" label="确认密码" prop="repassword">
								<el-input type="password" v-model="passwordForm.repassword" placeholder="请再次输入新密码" prefix-icon="el-icon-key" show-password></el-input>
							</el-form-item>
							<el-form-item class="form-actions">
								<el-button class="action-btn primary-btn" type="primary" @click="updatePassword">
									<i class="el-icon-check"></i>
									确认修改
								</el-button>
							</el-form-item>
						</el-form>
					</div>
				</el-tab-pane>

				<el-tab-pane v-for="(item,index) in menuList" :key="index" v-if="hasBack(item.menu)" :label="item.child[0].menu" :name="item.child[0].tableName">
					<span slot="label">
						<i class="el-icon-document"></i>
						{{item.child[0].menu}}
					</span>
				</el-tab-pane>

				<el-tab-pane name="storeup">
					<span slot="label">
						<i class="el-icon-star-off"></i>
						我的收藏
					</span>
				</el-tab-pane>
			</el-tabs>
		</div>
	</div>
</template>

<script>
	import config from '@/config/config';
	import menu from '@/config/menu';
	import Vue from 'vue';
	export default {
		data() {
			return {
				title: '个人中心',
				activeTab: 'info',
				baseUrl: config.baseUrl,
				sessionForm: {},
				passwordForm: {},
				passwordRules: {
					password: [
						{
							required: true,
							message: "密码不能为空",
							trigger: "blur"
						}
					],
					newpassword: [
						{
							required: true,
							message: "新密码不能为空",
							trigger: "blur"
						}
					],
					repassword: [
						{
							required: true,
							message: "确认密码不能为空",
							trigger: "blur"
						}
					]
				},
				rules: {},
				menuList: [],
				disabled: false,
				uploadUrl: config.baseUrl + 'file/upload',
				imageUrl: '',
				headers: {Token: localStorage.getItem('frontToken')},
				userTableName: localStorage.getItem('UserTableName'),
				dynamicProp: {},
			}
		},
		created() {
			let menus = menu.list()
			for(let x in menus){
				if(menus[x].tableName == this.userTableName){
					for(let i in menus[x].backMenu){
						if(menus[x].backMenu[i].menu=='考试管理'){
							menus[x].backMenu.splice(i,1)
						}
					}
					this.menuList = menus[x].backMenu
				}
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.sessionForm, 'yonghuzhanghao', null);
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.sessionForm, 'mima', null);
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.sessionForm, 'yonghuxingming', null);
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.sessionForm, 'touxiang', null);
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.sessionForm, 'xingbie', null);
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.sessionForm, 'shoujihaoma', null);
			}

			if ('yonghu' == this.userTableName&&this.rules['yonghuzhanghao']){
				this.rules['yonghuzhanghao'].push({ required: true, message: '请输入用户账号', trigger: 'blur' })
			}else if('yonghu' == this.userTableName&&!this.rules['yonghuzhanghao']) {
				this.$set(this.rules, 'yonghuzhanghao', [{ required: true, message: '请输入用户账号', trigger: 'blur' }]);
			}
			if ('yonghu' == this.userTableName&&this.rules['mima']){
				this.rules['mima'].push({ required: true, message: '请输入密码', trigger: 'blur' })
			}else if('yonghu' == this.userTableName&&!this.rules['mima']) {
				this.$set(this.rules, 'mima', [{ required: true, message: '请输入密码', trigger: 'blur' }]);
			}
			if ('yonghu' == this.userTableName) {
				this.$set(this.rules, 'shoujihaoma', [{ required: false, validator: this.$validate.isMobile, trigger: 'blur' }]);
			}

			this.init();
			this.sessionForm = JSON.parse(localStorage.getItem('sessionForm'))
		},
		methods: {
			init() {
				if ('yonghu' == this.userTableName) {
					this.dynamicProp.xingbie = '男,女'.split(',');
				}
			},
			setSession(){
				localStorage.setItem('sessionForm',JSON.stringify(this.sessionForm))
			},
			onSubmit(formName) {
				if(`yonghu` == this.userTableName && this.sessionForm.touxiang!=null){
					this.sessionForm.touxiang = this.sessionForm.touxiang.replace(new RegExp(this.$config.baseUrl,"g"),"");
				}
				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.$http.post(this.userTableName + '/update', this.sessionForm).then(res => {
							if (res.data.code == 0) {
								this.setSession()
								this.$message({
									message: '更新成功',
									type: 'success',
									duration: 1500
								});
							}
						});
					} else {
						return false;
					}
				});
			},
			yonghutouxiangHandleAvatarSuccess(fileUrls) {
				this.sessionForm.touxiang = fileUrls;
			},
			handleClick(tab, event) {
				const tabName = tab.name;
				switch(tabName) {
					case 'info':
						this.title = '个人中心';
						break;
					case 'password':
						this.title = '修改密码';
						this.passwordForm = {
							password: '',
							newpassword: '',
							repassword: '',
						}
						this.$forceUpdate()
						break;
					case 'storeup':
						this.title = '我的收藏';
						localStorage.setItem('storeupType', 1);
						tab.$router.push('/index/storeup');
						break;
					default:
						if(tabName && tabName !== 'info' && tabName !== 'password' && tabName !== 'storeup') {
							tab.$router.push(`/index/${tabName}?centerType=1`);
						}
				}
			},
			async updatePassword(){
				this.$refs["passwordForm"].validate(async valid => {
					if (valid) {
						var password = "";
						if (this.sessionForm.mima) {
							password = this.sessionForm.mima;
						} else if (this.sessionForm.password) {
							password = this.sessionForm.password;
						}
						if (this.userTableName == 'yonghu') {
						}
						if (this.passwordForm.password != password) {
							this.$message.error("原密码错误");
							return;
						}
						if (this.passwordForm.newpassword != this.passwordForm.repassword) {
							this.$message.error("两次密码输入不一致");
							return;
						}
						if (this.passwordForm.newpassword == this.passwordForm.password) {
							this.$message.error("新密码与原密码相同！");
							return;
						}
						this.sessionForm.password = this.passwordForm.newpassword;
						this.sessionForm.mima = this.passwordForm.newpassword;
						this.$http.post(`${this.userTableName}/update`,this.sessionForm).then(({data})=>{
							if (data && data.code === 0) {
								this.$message({
									message: "修改密码成功,下次登录系统生效",
									type: "success",
									duration: 1500,
									onClose: () => {
									}
								});
								this.setSession()
							} else {
								this.$message.error(data.msg);
							}
						});
					}
				})
			},
			logout() {
				localStorage.clear();
				Vue.http.headers.common['Token'] = "";
				this.$router.push('/index/home');
				this.activeIndex = '0'
				localStorage.setItem('keyPath', this.activeIndex)
				this.$forceUpdate()
				this.$message({
					message: '登出成功',
					type: 'success',
					duration: 1500,
				});
			},
			hasBack(name){
				switch(name){
					case '我的收藏管理':
						return false
						break;
					default:
						return true
				}
			}
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.center-container {
		min-height: 100vh;
		background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
		padding: 30px calc(50% - 600px) 40px;
		animation: fadeIn 0.6s ease;
	}

	.page-header {
		background: #fff;
		border-radius: 16px;
		padding: 30px;
		margin-bottom: 20px;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
		animation: slideDown 0.6s ease;

		.header-content {
			display: flex;
			align-items: center;
			gap: 20px;

			.header-icon {
				width: 60px;
				height: 60px;
				background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
				border-radius: 50%;
				display: flex;
				align-items: center;
				justify-content: center;
				box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);

				i {
					font-size: 30px;
					color: #fff;
				}
			}

			.header-text {
				flex: 1;

				.page-title {
					font-size: 28px;
					font-weight: 600;
					color: #303133;
					margin: 0 0 5px 0;
				}

				.page-subtitle {
					font-size: 14px;
					color: #909399;
					margin: 0;
				}
			}
		}
	}

	.user-info-card {
		background: #fff;
		border-radius: 16px;
		padding: 30px;
		margin-bottom: 20px;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
		animation: slideUp 0.6s ease;

		.user-profile {
			display: flex;
			align-items: center;
			gap: 25px;
			padding-bottom: 25px;
			margin-bottom: 25px;
			border-bottom: 2px solid #f0f0f0;

			.avatar-section {
				.avatar-wrapper {
					position: relative;
					width: 100px;
					height: 100px;

					img {
						width: 100%;
						height: 100%;
						border-radius: 50%;
						object-fit: cover;
						border: 4px solid #fff;
						box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
					}

					.avatar-badge {
						position: absolute;
						bottom: 0;
						right: 0;
						width: 32px;
						height: 32px;
						background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
						border-radius: 50%;
						display: flex;
						align-items: center;
						justify-content: center;
						border: 3px solid #fff;
						box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);

						i {
							color: #fff;
							font-size: 14px;
						}
					}
				}
			}

			.profile-info {
				flex: 1;

				.user-name {
					font-size: 24px;
					font-weight: 600;
					color: #303133;
					margin: 0 0 8px 0;
				}

				.user-account {
					font-size: 16px;
					color: #909399;
					margin: 0;
				}
			}
		}

		.info-grid {
			display: grid;
			grid-template-columns: repeat(2, 1fr);
			gap: 15px;

			@media (max-width: 768px) {
				grid-template-columns: 1fr;
			}

			.info-card {
				background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 10%);
				border-radius: 12px;
				padding: 20px;
				display: flex;
				align-items: center;
				gap: 15px;
				transition: all 0.3s ease;

				&:hover {
					transform: translateY(-3px);
					box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
				}

				.info-icon {
					width: 50px;
					height: 50px;
					background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
					border-radius: 12px;
					display: flex;
					align-items: center;
					justify-content: center;
					flex-shrink: 0;

					i {
						font-size: 24px;
						color: #fff;
					}
				}

				.info-content {
					flex: 1;

					.info-label {
						font-size: 13px;
						color: #909399;
						margin-bottom: 5px;
					}

					.info-value {
						font-size: 16px;
						font-weight: 600;
						color: #303133;
					}
				}
			}
		}
	}

	.main-content {
		background: #fff;
		border-radius: 16px;
		overflow: hidden;
		box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
		animation: slideUp 0.6s ease 0.1s both;

		.center-tabs {
			/deep/ .el-tabs__header {
				background: #f5f7fa;
				margin: 0;
				padding: 20px;
				border-bottom: none;

				.el-tabs__nav-wrap {
					&::after {
						display: none;
					}
				}

				.el-tabs__nav {
					display: flex;
					flex-wrap: wrap;
					gap: 10px;
					border: none;
				}

				.el-tabs__item {
					border: 2px solid #e8e8f0;
					border-radius: 10px;
					padding: 12px 20px;
					color: #606266;
					background: #fff;
					transition: all 0.3s ease;
					height: auto;
					line-height: 1.5;
					font-weight: 500;

					i {
						margin-right: 6px;
						font-size: 16px;
					}

					&:hover {
						border-color: #667eea;
						color: #667eea;
						background: #f0f7ff;
					}

					&.is-active {
						border-color: #667eea;
						color: #fff;
						background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
						box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
					}
				}

				.el-tabs__active-bar {
					display: none;
				}
			}

			/deep/ .el-tabs__content {
				padding: 30px;
				background: #fff;
			}

			.tab-content {
				.content-header {
					margin-bottom: 30px;
					padding-bottom: 20px;
					border-bottom: 2px solid #f0f0f0;

					h3 {
						font-size: 22px;
						font-weight: 600;
						color: #303133;
						margin: 0 0 8px 0;
					}

					p {
						font-size: 14px;
						color: #909399;
						margin: 0;
					}
				}

				.modern-form {
					max-width: 600px;

					.form-item {
						margin-bottom: 25px;

						/deep/ .el-form-item__label {
							font-weight: 500;
							color: #606266;
							line-height: 44px;
						}

						.el-input {
							/deep/ .el-input__inner {
								border: 2px solid #e8e8f0;
								border-radius: 10px;
								padding: 0 15px 0 40px;
								transition: all 0.3s ease;
								height: 44px;
								font-size: 14px;

								&:focus {
									border-color: #667eea;
									box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
								}

								&[readonly] {
									background: #f5f5f5;
									color: #909399;
									cursor: not-allowed;
								}
							}

							/deep/ .el-input__prefix {
								left: 12px;
								color: #667eea;
								font-size: 16px;
							}
						}

						.el-select {
							width: 100%;

							/deep/ .el-input__inner {
								border: 2px solid #e8e8f0;
								border-radius: 10px;
								padding: 0 15px;
								transition: all 0.3s ease;
								height: 44px;

								&:focus {
									border-color: #667eea;
									box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
								}
							}
						}
					}

					.form-actions {
						padding-top: 20px;
						margin-top: 30px;
						border-top: 2px solid #f0f0f0;

						/deep/ .el-form-item__content {
							display: flex;
							gap: 15px;
						}

						.action-btn {
							border-radius: 10px;
							padding: 12px 30px;
							font-size: 15px;
							font-weight: 500;
							border: none;
							transition: all 0.3s ease;

							i {
								margin-right: 6px;
							}

							&.primary-btn {
								background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
								color: #fff;

								&:hover {
									transform: translateY(-2px);
									box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
								}
							}

							&.danger-btn {
								background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
								color: #fff;

								&:hover {
									transform: translateY(-2px);
									box-shadow: 0 8px 20px rgba(245, 87, 108, 0.3);
								}
							}
						}
					}
				}
			}
		}
	}

	@keyframes fadeIn {
		from {
			opacity: 0;
		}
		to {
			opacity: 1;
		}
	}

	@keyframes slideDown {
		from {
			opacity: 0;
			transform: translateY(-30px);
		}
		to {
			opacity: 1;
			transform: translateY(0);
		}
	}

	@keyframes slideUp {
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