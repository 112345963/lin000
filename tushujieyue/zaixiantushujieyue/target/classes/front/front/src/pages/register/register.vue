<template>
	<div class="register-page">
		<!-- 背景装饰 -->
		<div class="bg-decoration">
			<div class="floating-shape shape-1"></div>
			<div class="floating-shape shape-2"></div>
			<div class="floating-shape shape-3"></div>
		</div>

		<div class="register-container" v-if="pageFlag=='register'">
			<!-- 注册表单 -->
			<div class="form-section">
				<div class="register-card">
					<div class="card-header">
						<h1 class="system-title">在线图书借阅系统</h1>
						<h2 class="register-title">创建账户</h2>
						<p class="register-subtitle">填写信息,开始您的借阅之旅</p>
					</div>

					<el-form ref="registerForm" :model="registerForm" :rules="rules" class="register-form">
						<!-- 用户账号 -->
						<el-form-item prop="yonghuzhanghao" v-if="tableName=='yonghu'" class="form-group">
							<div class="input-wrapper">
								<input
									v-model="registerForm.yonghuzhanghao"
									placeholder="请输入用户账号"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
							</div>
						</el-form-item>

						<!-- 用户姓名 -->
						<el-form-item prop="yonghuxingming" v-if="tableName=='yonghu'" class="form-group">
							<div class="input-wrapper">
								<input
									v-model="registerForm.yonghuxingming"
									placeholder="请输入用户姓名"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
							</div>
						</el-form-item>

						<!-- 手机号码 -->
						<el-form-item prop="shoujihaoma" v-if="tableName=='yonghu'" class="form-group">
							<div class="input-wrapper">
								<input
									v-model="registerForm.shoujihaoma"
									placeholder="请输入手机号"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
							</div>
						</el-form-item>

						<!-- 性别 -->
						<el-form-item prop="xingbie" v-if="tableName=='yonghu'" class="form-group">
							<div class="select-wrapper">
								<el-select
									v-model="registerForm.xingbie"
									placeholder="请选择性别"
									class="form-select"
								>
									<el-option
										v-for="(item,index) in yonghuxingbieOptions"
										:key="index"
										:label="item"
										:value="item"
									/>
								</el-select>
							</div>
						</el-form-item>

						<!-- 密码 -->
						<el-form-item prop="mima" v-if="tableName=='yonghu'" class="form-group">
							<div class="input-wrapper">
								<input
									v-model="registerForm.mima"
									placeholder="请输入密码"
									:type="showPassword ? 'text' : 'password'"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
								<span class="password-toggle" @click="showPassword = !showPassword">
									<span v-if="showPassword">👁</span>
									<span v-else>🙈</span>
								</span>
							</div>
						</el-form-item>

						<!-- 确认密码 -->
						<el-form-item prop="mima2" v-if="tableName=='yonghu'" class="form-group">
							<div class="input-wrapper">
								<input
									v-model="registerForm.mima2"
									placeholder="请再次输入密码"
									:type="showPassword2 ? 'text' : 'password'"
									class="form-input"
									@focus="onInputFocus"
									@blur="onInputBlur"
								>
								<span class="password-toggle" @click="showPassword2 = !showPassword2">
									<span v-if="showPassword2">👁</span>
									<span v-else>🙈</span>
								</span>
							</div>
						</el-form-item>

						<!-- 头像上传 -->
						<div class="form-group" v-if="tableName=='yonghu'">
							<div class="upload-wrapper">
								<span class="upload-label">头像 (可选)：</span>
								<file-upload
									tip="点击上传头像"
									action="file/upload"
									:limit="1"
									:multiple="false"
									:fileUrls="registerForm.touxiang?registerForm.touxiang:''"
									@change="yonghutouxiangUploadChange"
								></file-upload>
							</div>
						</div>

						<div class="form-actions">
							<button
								type="button"
								class="register-btn"
								v-if="tableName=='yonghu'"
								@click="submitForm('registerForm')"
								:disabled="isLoading"
							>
								<span v-if="isLoading" class="loading-spinner"></span>
								<span v-else>注 册</span>
							</button>

							<div class="login-links">
								<router-link class="login-link" to="/login">
									已有账户?立即登录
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

export default {
    data() {
		return {
            pageFlag : '',
			tableName: '',
			registerForm: {},
			forgetForm: {},
			rules: {},
			requiredRules: {},
            yonghuxingbieOptions: [],
			showPassword: false,
			showPassword2: false,
			isLoading: false,
		}
    },
	mounted() {
		if(this.$route.query.pageFlag=='register'){
			this.tableName = this.$route.query.role;
			if(this.tableName=='yonghu'){
				this.registerForm = {
					yonghuzhanghao: '',
					mima: '',
					mima2: '',
					yonghuxingming: '',
					touxiang: '',
					shoujihaoma: '',
					youxiang: '',
					xingbie: '',
				}
			}
			if ('yonghu' == this.tableName) {
				this.rules.yonghuzhanghao = [{ required: true, message: '请输入用户账号', trigger: 'blur' }];
				this.requiredRules.yonghuzhanghao = [{ required: true, message: '请输入用户账号', trigger: 'blur' }]
			}
			if ('yonghu' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }];
				this.requiredRules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
			if ('yonghu' == this.tableName) {
				// 添加确认密码验证
				this.rules.mima2 = [
					{ required: true, message: '请再次输入密码', trigger: 'blur' },
					{ 
						validator: (rule, value, callback) => {
							if (value !== this.registerForm.mima) {
								callback(new Error('两次密码输入不一致'));
							} else {
								callback();
							}
						}, 
						trigger: 'blur' 
					}
				];
				this.requiredRules.mima2 = this.rules.mima2;
			}
			if ('yonghu' == this.tableName) {
				this.rules.yonghuxingming = [{ required: true, message: '请输入用户姓名', trigger: 'blur' }];
				this.requiredRules.yonghuxingming = [{ required: true, message: '请输入用户姓名', trigger: 'blur' }]
			}
				
			if ('yonghu' == this.tableName) {
    this.rules.shoujihaoma = [
        { required: true, message: '请输入手机号', trigger: 'blur' },
        { validator: this.$validate.isMobile, trigger: 'blur' }
    ];
}
		
			this.yonghuxingbieOptions = "男,女".split(',');
			if ('yonghu' == this.tableName) {
    this.rules.xingbie = [{ required: true, message: '请选择性别', trigger: 'change' }];
    this.requiredRules.xingbie = [{ required: true, message: '请选择性别', trigger: 'change' }];
}
		}
	},
    created() {
		this.pageFlag = this.$route.query.pageFlag;
    },
    methods: {
		changeRules(name){
			if(this.requiredRules[name]){
				return true
			}
			return false
		},
		getUUID () {
			return new Date().getTime();
		},
		yonghutouxiangUploadChange(fileUrls) {
			this.registerForm.touxiang = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
		},
		onInputFocus(e) {
			e.target.parentElement.classList.add('focused');
		},
		onInputBlur(e) {
			if (!e.target.value) {
				e.target.parentElement.classList.remove('focused');
			}
		},
		submitForm(formName) {
			this.isLoading = true;

			this.$refs[formName].validate((valid) => {
				if (valid) {
					var url=this.tableName+"/register";
					// 密码一致性检查已经在验证规则中处理
					this.$http.post(url, this.registerForm).then(res => {
						this.isLoading = false;
						if (res.data.code === 0) {
							this.$message({
								message: '注册成功,正在跳转...',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.$router.push('/login');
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
					this.$message.error('请正确填写表单信息');
					return false;
				}
			});
		},
		resetForm(formName) {
			this.$refs[formName].resetFields();
		}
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

.register-page {
	min-height: 100vh;
	background: url('../../assets/login_bg.jpg') center bottom / cover no-repeat, linear-gradient(135deg, $neutral-light 0%, $bg-white 50%, $neutral-light 100%);
	display: flex;
	align-items: center;
	justify-content: center;
	position: relative;
	overflow: hidden;
	font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;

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

.register-container {
	display: flex;
	justify-content: center;
	align-items: center;
	max-width: 500px;
	width: 90%;
	min-height: auto;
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

.form-section {
	width: 100%;
	padding: 40px;
	display: flex;
	align-items: center;
	justify-content: center;
	background: transparent;

	.register-card {
		width: 100%;
		max-width: 400px;
		animation: fadeInRight 1s ease-out 0.3s both;

		.card-header {
			text-align: center;
			margin-bottom: 40px;

			.system-title {
				font-size: 24px;
				font-weight: 700;
				color: $primary-blue;
				margin: 0 0 20px 0;
			}

			.register-title {
				font-size: 28px;
				font-weight: 700;
				color: #2c3e50;
				margin: 0 0 8px 0;
			}

			.register-subtitle {
				color: $neutral-gray;
				margin: 0;
				font-size: 16px;
			}
		}

		.register-form {
			/* 隐藏 Element UI 的默认验证样式 */
			/deep/ .el-form-item {
				margin-bottom: 0;
			}
			
			/deep/ .el-form-item__error {
				position: absolute;
				top: 100%;
				left: 0;
				padding-top: 4px;
				font-size: 12px;
				line-height: 1;
			}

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

					.form-input {
						width: 100%;
						height: 56px;
						border: none;
						outline: none;
						padding: 0 50px 0 20px;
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
								padding: 0 20px;
								font-size: 16px;
								color: #2c3e50;

								&::placeholder {
									color: $neutral-gray;
								}
							}
						}
					}
				}

				/* 验证错误时的样式 */
				&.is-error {
					.input-wrapper,
					.select-wrapper {
						border-color: #f56c6c;
					}
				}

				.upload-wrapper {
					margin-bottom: 24px;

					.upload-label {
						display: block;
						color: $neutral-gray;
						font-size: 14px;
						margin-bottom: 10px;
						font-weight: 500;
					}
				}
			}

			.form-actions {
				margin-top: 30px;

				.register-btn {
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

				.login-links {
					text-align: center;

					.login-link {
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

@media (max-width: 768px) {
	.register-container {
		width: 95%;
		margin: 20px;
	}

	.form-section {
		padding: 20px;

		.register-card {
			.card-header {
				.system-title {
					font-size: 20px;
				}
				.register-title {
					font-size: 24px;
				}
			}
		}
	}
}

@media (max-width: 480px) {
	.register-page {
		padding: 10px;
	}

	.register-container {
		margin: 0;
	}

	.form-section .register-card .register-form .form-group .input-wrapper .form-input,
	.form-section .register-card .register-form .form-group .select-wrapper .form-input {
		padding: 0 40px 0 15px;
	}
}

::-webkit-scrollbar {
	display: none;
}
</style>