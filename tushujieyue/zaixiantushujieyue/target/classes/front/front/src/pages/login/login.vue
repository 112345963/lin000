<template>
	<div class="login-page">
		<!-- 背景装饰 -->
		<div class="bg-decoration">
			<div class="floating-shape shape-1"></div>
			<div class="floating-shape shape-2"></div>
			<div class="floating-shape shape-3"></div>
		</div>

		<div class="login-container">
			<!-- 左侧信息区域 -->
			<div class="info-section">
				<div class="welcome-content">
					<div class="logo-area">
						<div class="logo-icon">📚</div>
						<h1 class="system-title">在线图书借阅系统</h1>
					</div>
					<p class="welcome-desc">为读者提供便捷的借阅服务，让阅读更随心、更高效</p>
					<div class="features">
						<div class="feature-item">
							<span class="feature-icon">✨</span>
							<span>书库丰富</span>
						</div>
						<div class="feature-item">
							<span class="feature-icon">🔒</span>
							<span>随借随还</span>
						</div>
						<div class="feature-item">
							<span class="feature-icon">⚡</span>
							<span>秒级响应</span>
						</div>
					</div>
				</div>
			</div>

			<!-- 右侧登录表单 -->
			<div class="form-section">
				<div class="login-card">
					<div class="card-header">
						<h2 class="login-title">欢迎回来</h2>
						<p class="login-subtitle">请登录您的账户</p>
					</div>

					<el-form ref="loginForm" :model="loginForm" :rules="rules" class="login-form">
						<div class="form-group" v-if="loginType==1">
							<div class="input-wrapper">
								<span class="input-icon">👤</span>
								<input
									v-model="loginForm.username"
									placeholder="请输入账号"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
							</div>
						</div>

						<div class="form-group" v-if="loginType==1">
							<div class="input-wrapper">
								<span class="input-icon">🔐</span>
								<input
									v-model="loginForm.password"
									placeholder="请输入密码"
									:type="showPassword ? 'text' : 'password'"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
								<span class="password-toggle" @click="showPassword = !showPassword">
									<span v-if="showPassword">👁️</span>
									<span v-else>🙈</span>
								</span>
							</div>
						</div>

						<div class="form-group" v-if="roles.length > 1">
							<div class="select-wrapper">
								<span class="input-icon">👥</span>
								<el-select
									v-model="loginForm.tableName"
									placeholder="请选择角色"
									@change="selectChange"
									class="form-select"
								>
									<el-option
										v-for="item, index in roles"
										:key="index"
										:label="item.roleName"
										:value="item.tableName"
									/>
								</el-select>
							</div>
						</div>

						<div class="form-actions">
							<button
								type="button"
								class="login-btn"
								v-if="loginType==1"
								@click="submitForm('loginForm')"
								:disabled="isLoading"
							>
								<span v-if="isLoading" class="loading-spinner"></span>
								<span v-else>登 录</span>
							</button>

							<div class="register-links">
								<router-link
									class="register-link"
									:to="{path: '/register', query: {role: item.tableName, pageFlag:'register'}}"
									v-if="item.hasFrontRegister=='是'"
									v-for="(item, index) in roles"
									:key="index"
								>
									没有账户？注册{{item.roleName.replace('注册','')}}
								</router-link>
							</div>
						</div>
					</el-form>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import 'animate.css';
import menu from '@/config/menu'
export default {
	//数据集合
	data() {
		return {
            baseUrl: this.$config.baseUrl,
            loginType: 1,
			roleMenus: [],
			loginForm: {
				username: '',
				password: '',
				tableName: '',
				code: '',
			},
			role: '',
            roles: [],
			rules: {
				username: [
					{ required: true, message: '请输入账号', trigger: 'blur' }
				],
				password: [
					{ required: true, message: '请输入密码', trigger: 'blur' }
				]
			},
			showPassword: false,
			isLoading: false,
		}
	},
	components: {
	},
	created() {
		this.roleMenus = menu.list()
		for(let item in this.roleMenus) {
			if(this.roleMenus[item].hasFrontLogin=='是') {
				this.roles.push(this.roleMenus[item]);
			}
		}
		
	},
	mounted() {
	},
	//方法集合
	methods: {
		onInputFocus(e) {
			e.target.parentElement.classList.add('focused');
		},
		onInputBlur(e) {
			if (!e.target.value) {
				e.target.parentElement.classList.remove('focused');
			}
		},
		selectChange(e){
			for(let x in this.roles){
				if(this.roles[x].tableName == e){
					this.role = this.roles[x].roleName
				}
			}
		},
		submitForm(formName) {
			this.isLoading = true;

			if (this.roles.length != 1) {
				if (!this.role) {
					this.$message.error("请选择登录用户类型");
					this.isLoading = false;
					return false;
				}
			} else {
				this.role = this.roles[0].roleName;
				this.loginForm.tableName = this.roles[0].tableName;
			}
			if (!this.loginForm.username) {
				this.$message.error("请输入用户名");
				this.isLoading = false;
				return;
			}
			if (!this.loginForm.password) {
				this.$message.error("请输入密码");
				this.isLoading = false;
				return;
			}

			this.loginPost(formName);
		},
		loginPost(formName) {
			this.$refs[formName].validate((valid) => {
				if (valid) {
					this.$http.get(`${this.loginForm.tableName}/login`, {params: this.loginForm}).then(res => {
						this.isLoading = false;
						if (res.data.code === 0) {
							localStorage.setItem('frontToken', res.data.token);
							localStorage.setItem('UserTableName', this.loginForm.tableName);
							localStorage.setItem('username', this.loginForm.username);
							localStorage.setItem('frontSessionTable', this.loginForm.tableName);
							localStorage.setItem('frontRole', this.role);
							localStorage.setItem('keyPath', 0);
							this.$message({
								message: '登录成功，正在跳转...',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.$router.push('/');
								}
							});
						} else {
							this.$message.error(res.data.msg);
						}
					}).catch(() => {
						this.isLoading = false;
					});
				} else {
					this.isLoading = false;
					return false;
				}
			});
		},
    }
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
/* 全局配色变量 */
$primary-blue: #007BFF;
$bg-white: #FFFFFF;
$neutral-light: #F8F9FA;
$neutral-gray: #6C757D;
$accent-orange: #FFA500;

.login-page {
	min-height: 100vh;
	background: url('../../assets/login_bg.jpg') center bottom / cover no-repeat, linear-gradient(135deg, $neutral-light 0%, $bg-white 50%, $neutral-light 100%);
	display: flex;
	align-items: center;
	justify-content: center;
	position: relative;
	overflow: hidden;
	font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;

	// 背景装饰动画
	.bg-decoration {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		pointer-events: none;
		z-index: 1;

		.floating-shape {
			position: absolute;
			border-radius: 50%;
			background: linear-gradient(45deg, rgba($primary-blue, 0.1), rgba($accent-orange, 0.1));
			animation: float 6s ease-in-out infinite;

			&.shape-1 {
				width: 100px;
				height: 100px;
				top: 10%;
				left: 15%;
				animation-delay: 0s;
			}

			&.shape-2 {
				width: 150px;
				height: 150px;
				top: 60%;
				right: 10%;
				animation-delay: 2s;
			}

			&.shape-3 {
				width: 80px;
				height: 80px;
				bottom: 20%;
				left: 70%;
				animation-delay: 4s;
			}
		}
	}

	@keyframes float {
		0%, 100% { transform: translateY(0px) rotate(0deg); }
		50% { transform: translateY(-20px) rotate(180deg); }
	}
}

.login-container {
	display: flex;
	max-width: 1200px;
	width: 90%;
	min-height: 600px;
	background: rgba(255, 255, 255, 0.92);
	backdrop-filter: blur(10px);
	border-radius: 20px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
	overflow: hidden;
	position: relative;
	z-index: 2;
	animation: slideUp 0.8s ease-out;

	@keyframes slideUp {
		from {
			transform: translateY(50px);
			opacity: 0;
		}
		to {
			transform: translateY(0);
			opacity: 1;
		}
	}
}

/* 左侧信息区域 */
.info-section {
	flex: 1;
	background: linear-gradient(135deg, $primary-blue, lighten($primary-blue, 10%));
	color: $bg-white;
	padding: 60px 40px;
	display: flex;
	align-items: center;
	justify-content: center;
	position: relative;
	overflow: hidden;

	&::before {
		content: '';
		position: absolute;
		top: -50%;
		right: -50%;
		width: 100%;
		height: 200%;
		background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="2" fill="rgba(255,255,255,0.1)"/></svg>') repeat;
		animation: drift 20s linear infinite;
	}

	@keyframes drift {
		from { transform: translateX(0) translateY(0); }
		to { transform: translateX(50px) translateY(50px); }
	}

	.welcome-content {
		position: relative;
		z-index: 1;
		text-align: center;
		animation: fadeInLeft 1s ease-out 0.3s both;

		.logo-area {
			margin-bottom: 30px;

			.logo-icon {
				font-size: 60px;
				margin-bottom: 20px;
				filter: drop-shadow(0 4px 8px rgba(0, 0, 0, 0.2));
				animation: bounce 2s infinite;
			}

			@keyframes bounce {
				0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
				40% { transform: translateY(-10px); }
				60% { transform: translateY(-5px); }
			}

			.system-title {
				font-size: 28px;
				font-weight: 700;
				margin: 0;
				margin-bottom: 20px;
				text-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
			}
		}

		.welcome-desc {
			font-size: 16px;
			opacity: 0.9;
			line-height: 1.6;
			margin-bottom: 40px;
		}

		.features {
			display: flex;
			justify-content: center;
			gap: 30px;
			flex-wrap: wrap;

			.feature-item {
				display: flex;
				align-items: center;
				gap: 8px;
				font-size: 14px;
				opacity: 0.8;
				transition: opacity 0.3s;

				&:hover {
					opacity: 1;
				}

				.feature-icon {
					font-size: 18px;
				}
			}
		}
	}

	@keyframes fadeInLeft {
		from {
			transform: translateX(-30px);
			opacity: 0;
		}
		to {
			transform: translateX(0);
			opacity: 1;
		}
	}
}

/* 右侧表单区域 */
.form-section {
	flex: 1;
	padding: 60px 40px;
	display: flex;
	align-items: center;
	justify-content: center;
	background: rgba(255, 255, 255, 0.85);

	.login-card {
		width: 100%;
		max-width: 400px;
		animation: fadeInRight 1s ease-out 0.3s both;

		.card-header {
			text-align: center;
			margin-bottom: 40px;

			.login-title {
				font-size: 32px;
				font-weight: 700;
				color: #2c3e50;
				margin: 0 0 8px 0;
			}

			.login-subtitle {
				color: $neutral-gray;
				margin: 0;
				font-size: 16px;
			}
		}

		.login-form {
			.form-group {
				margin-bottom: 24px;

				.input-wrapper,
				.select-wrapper {
					position: relative;
					border: 2px solid #e9ecef;
					border-radius: 12px;
					transition: all 0.3s ease;
					background: $neutral-light;

					&:hover {
						border-color: lighten($primary-blue, 20%);
						background: $bg-white;
					}

					&.focused,
					&:focus-within {
						border-color: $primary-blue;
						background: $bg-white;
						box-shadow: 0 0 0 3px rgba($primary-blue, 0.1);
						transform: translateY(-2px);
					}

					.input-icon {
						position: absolute;
						left: 16px;
						top: 50%;
						transform: translateY(-50%);
						font-size: 18px;
						color: $neutral-gray;
						z-index: 1;
						transition: color 0.3s ease;
					}

					&.focused .input-icon,
					&:focus-within .input-icon {
						color: $primary-blue;
					}

					.form-input {
						width: 100%;
						height: 56px;
						border: none;
						outline: none;
						padding: 0 50px 0 50px;
						font-size: 16px;
						color: #2c3e50;
						background: transparent;
						transition: all 0.3s ease;

						&::placeholder {
							color: $neutral-gray;
							transition: color 0.3s ease;
						}

						&:focus::placeholder {
							color: lighten($neutral-gray, 20%);
						}
					}

					.password-toggle {
						position: absolute;
						right: 16px;
						top: 50%;
						transform: translateY(-50%);
						cursor: pointer;
						font-size: 18px;
						color: $neutral-gray;
						transition: color 0.3s ease;
						user-select: none;

						&:hover {
							color: $primary-blue;
						}
					}

					.form-select {
						width: 100%;
						border: none;
						background: transparent;

						/deep/ .el-input {
							.el-input__inner {
								border: none;
								background: transparent;
								height: 56px;
								padding: 0 50px 0 50px;
								font-size: 16px;
								color: #2c3e50;

								&::placeholder {
									color: $neutral-gray;
								}
							}
						}
					}
				}
			}

			.form-actions {
				margin-top: 30px;

				.login-btn {
					width: 100%;
					height: 56px;
					border: none;
					border-radius: 12px;
					background: linear-gradient(135deg, $primary-blue, lighten($primary-blue, 10%));
					color: $bg-white;
					font-size: 16px;
					font-weight: 600;
					cursor: pointer;
					transition: all 0.3s ease;
					position: relative;
					overflow: hidden;
					margin-bottom: 20px;

					&::before {
						content: '';
						position: absolute;
						top: 0;
						left: -100%;
						width: 100%;
						height: 100%;
						background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
						transition: left 0.5s ease;
					}

					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 8px 25px rgba($primary-blue, 0.3);

						&::before {
							left: 100%;
						}
					}

					&:active {
						transform: translateY(0);
					}

					&:disabled {
						opacity: 0.7;
						cursor: not-allowed;
						transform: none;

						&:hover {
							transform: none;
							box-shadow: none;
						}
					}

					.loading-spinner {
						display: inline-block;
						width: 18px;
						height: 18px;
						border: 2px solid rgba(255, 255, 255, 0.3);
						border-radius: 50%;
						border-top-color: $bg-white;
						animation: spin 1s linear infinite;
					}

					@keyframes spin {
						to { transform: rotate(360deg); }
					}
				}

				.register-links {
					text-align: center;

					.register-link {
						color: $neutral-gray;
						text-decoration: none;
						font-size: 14px;
						transition: color 0.3s ease;
						position: relative;

						&::after {
							content: '';
							position: absolute;
							width: 0;
							height: 2px;
							bottom: -4px;
							left: 50%;
							background: $accent-orange;
							transition: all 0.3s ease;
							transform: translateX(-50%);
						}

						&:hover {
							color: $accent-orange;

							&::after {
								width: 100%;
							}
						}
					}
				}
			}
		}
	}

	@keyframes fadeInRight {
		from {
			transform: translateX(30px);
			opacity: 0;
		}
		to {
			transform: translateX(0);
			opacity: 1;
		}
	}
}

/* 响应式设计 */
@media (max-width: 768px) {
	.login-container {
		flex-direction: column;
		width: 95%;
		margin: 20px;
	}

	.info-section {
		padding: 40px 20px;

		.welcome-content {
			.logo-area .system-title {
				font-size: 24px;
			}

			.features {
				gap: 20px;
			}
		}
	}

	.form-section {
		padding: 40px 20px;

		.login-card {
			.card-header .login-title {
				font-size: 28px;
			}
		}
	}
}

@media (max-width: 480px) {
	.login-page {
		padding: 10px;
	}

	.login-container {
		margin: 0;
	}

	.info-section .welcome-content .features {
		flex-direction: column;
		gap: 15px;
	}

	.form-section .login-card .login-form .form-group .input-wrapper .form-input,
	.form-section .login-card .login-form .form-group .select-wrapper .form-input {
		padding: 0 40px 0 40px;
	}
}
</style>
