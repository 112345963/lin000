<template>
	<div>
		<div class="login-container">
			<div class="background-overlay"></div>
			<el-form class="login_form animate__animated animate__fadeInUp">
				<div class="login_form2">
					<div class="title-container">在线图书借阅系统</div>
					<div v-if="loginType==1" class="list-item">
						<div class="lable">
							<i class="icon-user"></i>账号：
						</div>
						<input placeholder="请输入账号" name="username" type="text" v-model="rulesForm.username">
					</div>
					<div v-if="loginType==1" class="list-item">
						<div class="lable">
							<i class="icon-lock"></i>密码：
						</div>
						<div class="password-box">
							<input placeholder="请输入密码" name="password" :type="showPassword?'text':'password'" v-model="rulesForm.password">
							<span class="icon iconfont" :class="showPassword?'icon-liulan13':'icon-liulan17'" @click="showPassword=!showPassword"></span>
						</div>
					</div>

					<div class="list-item select" v-if="roles.length>1">
						<div class="lable">
							<i class="icon-role"></i>角色：
						</div>
						<el-select v-model="rulesForm.role" placeholder="请选择角色">
							<el-option v-if="loginType==1||(loginType==2&&item.roleName!='管理员')" v-for="item in roles" :key="item.roleName" :label="item.roleName" :value="item.roleName" />
						</el-select>
					</div>

					<div class="login-btn">
						<div class="login-btn1">
							<el-button v-if="loginType==1" type="primary" @click="login()" class="loginInBt">
								<span>登录</span>
							</el-button>
						</div>
						
					</div>
				</div>
			</el-form>
		</div>
	</div>
</template>
<script>
	import 'animate.css'
	import menu from "@/utils/menu";
	export default {
		data() {
			return {
				verifyCheck2: false,
				flag: false,
				baseUrl:this.$base.url,
				loginType: 1,
				rulesForm: {
					username: "",
					password: "",
					role: "",
				},
				menus: [],
				roles: [],
				tableName: "",
				showPassword: false,
			};
		},
		mounted() {
			let menus = menu.list();
			this.menus = menus;

			for (let i = 0; i < this.menus.length; i++) {
				if (this.menus[i].hasBackLogin=='是') {
					this.roles.push(this.menus[i])
				}
			}

		},
		created() {

		},
		destroyed() {
		},
		components: {
		},
		methods: {

			//注册
			register(tableName){
				this.$storage.set("loginTable", tableName);
				this.$router.push({path:'/register',query:{pageFlag:'register'}})
			},
			// 登陆
			login() {

				if (!this.rulesForm.username) {
					this.$message.error("请输入账号");
					return;
				}
				if (!this.rulesForm.password) {
					this.$message.error("请输入密码");
					return;
				}
				if(this.roles.length>1) {
					if (!this.rulesForm.role) {
						this.$message.error("请选择角色");
						return;
					}

					let menus = this.menus;
					for (let i = 0; i < menus.length; i++) {
						if (menus[i].roleName == this.rulesForm.role) {
							this.tableName = menus[i].tableName;
						}
					}
				} else {
					this.tableName = this.roles[0].tableName;
					this.rulesForm.role = this.roles[0].roleName;
				}

				this.loginPost()
			},
			loginPost() {
				this.$http({
					url: `${this.tableName}/login?username=${this.rulesForm.username}&password=${this.rulesForm.password}`,
					method: "post"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.$storage.set("Token", data.token);
						this.$storage.set("role", this.rulesForm.role);
						this.$storage.set("sessionTable", this.tableName);
						this.$storage.set("adminName", this.rulesForm.username);
						this.$router.replace({ path: "/" });
					} else {
						this.$message.error(data.msg);
					}
				});
			},
		}
	}
</script>

<style lang="scss" scoped>
.login-container {
	position: relative;
	background: url('~@/assets/img/bg.jpg') no-repeat center center;
	background-size: cover;
	display: flex;
	width: 100%;
	min-height: 100vh;
	justify-content: center;
	align-items: center;
	.login_form {
		.login_form2 {
		scrollbar-width: thin;
		background-color: #fff;
		padding: 60px 48px 20px 62px;
		overflow: auto;
		width: 500px;
		height: 100%;
		}
		padding: 0;
		margin: 0;
		z-index: 1000;
		display: flex;
		border-radius: 30px;
		box-shadow: 0px 4px 30px 0px rgba(255,255,255,0.3);
		flex-direction: column;
		overflow: hidden;
		background: rgba(255,255,255,0.5);
		width: 1230px;
		align-items: flex-end;
		position: relative;
		height: 600px;
		.title-container {
			padding: 0;
			margin: 0;
			color: #333333;
			top: 250px;
			left: 0;
			background: none;
			font-weight: 600;
			width: 730px;
			font-size: 28px;
			line-height: 40px;
			position: absolute;
			text-align: center;
		}

		.list-item {
			padding: 0;
			margin: 0 0 25px;
			display: flex;
			width: calc(100% - 0px);
			align-items: center;
			position: relative;
			flex-wrap: wrap;

			.lable {
				color: #495057;
				width: 100%;
				font-size: 16px;
				line-height: 40px;
				text-align: left;
				font-weight: 500;
				display: flex;
				align-items: center;
				gap: 8px;

				i {
					color: #007BFF;
					font-size: 18px;
				}
			}

			input {
				border: 2px solid #e9ecef;
				border-radius: 10px;
				padding: 0 15px;
				color: #495057;
				width: 100%;
				font-size: 16px;
				height: 50px;
				transition: all 0.3s ease;
				background: rgba(255, 255, 255, 0.9);

				&:focus {
					border: 2px solid #007BFF;
					box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
					outline: none;
					transform: translateY(-1px);
				}

				&:hover {
					border-color: #007BFF;
				}
			}

			.password-box {
				display: flex;
				width: 100%;
				position: relative;
				align-items: center;

				input {
					border: 2px solid #e9ecef;
					border-radius: 10px;
					padding: 0 50px 0 15px;
					color: #495057;
					width: 100%;
					font-size: 16px;
					height: 50px;
					transition: all 0.3s ease;

					&:focus {
						border: 2px solid #007BFF;
						box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
						outline: none;
					}
				}

				.iconfont {
					cursor: pointer;
					z-index: 1;
					color: #6c757d;
					top: 50%;
					transform: translateY(-50%);
					font-size: 18px;
					position: absolute;
					right: 15px;
					transition: color 0.3s ease;

					&:hover {
						color: #007BFF;
					}
				}
			}

			input::placeholder {
				color: #adb5bd;
				font-size: 14px;
			}

			/deep/ .el-select {
				width: 100%;

				.el-input__inner {
					border: 2px solid #e9ecef;
					border-radius: 10px;
					padding: 0 15px;
					color: #495057;
					width: 100%;
					font-size: 16px;
					height: 50px;
					transition: all 0.3s ease;

					&:focus {
						border-color: #007BFF;
						box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
					}
				}

				.el-input__inner::placeholder {
					color: #adb5bd;
					font-size: 14px;
				}
			}
		}

		.login-btn {
			margin: 30px auto 0;
			display: flex;
			width: 100%;
			justify-content: center;
			align-items: center;
			flex-wrap: wrap;
			gap: 20px;

			.login-btn1 {
				width: 100%;
				display: flex;
				justify-content: center;
			}

			.login-btn2 {
				top: 320px;
				left: 0;
				display: flex;
				gap: 20px;
				width: 680px;
				justify-content: center;
				align-items: center;
				position: absolute;
				flex-wrap: wrap;
			}

			.loginInBt {
				border: 0px solid rgba(0, 0, 0, 1);
				cursor: pointer;
				border-radius: 5px;
				padding: 0 10px;
				margin: 0;
				color: #fff;
				background: #007BFF;
				display: block;
				width: 189px;
				font-size: 24px;
				height: 64px;
			}
			.loginInBt:hover {
				border: 0px solid rgba(0, 0, 0, 1);
				opacity: 0.8;
			}
			.register {
				border: 0px solid rgba(0, 0, 0, 1);
				cursor: pointer;
				border-radius: 5px;
				padding: 0 10px;
				margin: 0;
				color: #fff;
				background: #007BFF;
				display: block;
				width: 189px;
				font-size: 24px;
				height: 64px;
			}
			.register:hover {
				border: 0px solid rgba(0, 0, 0, 1);
				opacity: 0.8;
			}
		}
	}
}

</style>