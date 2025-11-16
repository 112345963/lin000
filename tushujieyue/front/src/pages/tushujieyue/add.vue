<template>
	<div class="add-update-preview">
		<div class="form-header">
			<div class="header-icon">
				<span class="icon iconfont icon-tushu">📖</span>
			</div>
			<h2 class="form-title">图书借阅申请</h2>
			<p class="form-subtitle">请完善借阅信息，确保信息准确无误</p>
		</div>
		
		<el-form
			class="add-update-form"
			ref="ruleForm"
			:model="ruleForm"
			:rules="rules"
			label-width="120px"
			>
			<div class="form-card">
				<div class="card-title">
					<span class="title-icon">📚</span>
					<span class="title-text">图书基本信息</span>
				</div>
				
				<div class="form-row">
					<el-form-item class="add-item half-width" label="借阅编号" prop="jieyuebianhao">
						<el-input v-model="ruleForm.jieyuebianhao" placeholder="自动生成" disabled>
							<i slot="prefix" class="el-input__icon el-icon-postcard"></i>
						</el-input>
					</el-form-item>
					
					<el-form-item class="add-item half-width" label="ISBN号" prop="isbn">
						<el-input v-model="ruleForm.isbn" 
							placeholder="请输入ISBN号" clearable :disabled="false || ro.isbn">
							<i slot="prefix" class="el-input__icon el-icon-tickets"></i>
						</el-input>
					</el-form-item>
				</div>

				<div class="form-row">
					<el-form-item class="add-item half-width" label="图书名称" prop="tushumingcheng">
						<el-input v-model="ruleForm.tushumingcheng" 
							placeholder="请输入图书名称" clearable :disabled="false || ro.tushumingcheng">
							<i slot="prefix" class="el-input__icon el-icon-reading"></i>
						</el-input>
					</el-form-item>
					
					<el-form-item class="add-item half-width" label="作者" prop="zuozhe">
						<el-input v-model="ruleForm.zuozhe" 
							placeholder="请输入作者" clearable :disabled="false || ro.zuozhe">
							<i slot="prefix" class="el-input__icon el-icon-user"></i>
						</el-input>
					</el-form-item>
				</div>

				<div class="form-row">
					<el-form-item class="add-item half-width" label="出版社" prop="chubanshe">
						<el-input v-model="ruleForm.chubanshe" 
							placeholder="请输入出版社" clearable :disabled="false || ro.chubanshe">
							<i slot="prefix" class="el-input__icon el-icon-office-building"></i>
						</el-input>
					</el-form-item>
					
					<el-form-item class="add-item half-width" label="借阅期限" prop="jieyueqixian">
						<el-input v-model="ruleForm.jieyueqixian" 
							placeholder="请输入借阅期限" clearable :disabled="false || ro.jieyueqixian">
							<i slot="prefix" class="el-input__icon el-icon-timer"></i>
						</el-input>
					</el-form-item>
				</div>

				<el-form-item class="add-item full-width" label="图书图片" v-if="type!='cross' || (type=='cross' && !ro.tupian)" prop="tupian">
					<file-upload
						tip="点击上传图片"
						action="file/upload"
						:limit="3"
						:multiple="true"
						:fileUrls="ruleForm.tupian?ruleForm.tupian:''"
						@change="tupianUploadChange"
						></file-upload>
				</el-form-item>
				<el-form-item class="add-item full-width" v-else label="图书图片" prop="tupian">
					<div class="image-preview">
						<img v-if="ruleForm.tupian.substring(0,4)=='http'" class="upload-img" v-bind:key="index" :src="ruleForm.tupian.split(',')[0]">
						<img v-else class="upload-img" v-bind:key="index" v-for="(item,index) in ruleForm.tupian.split(',')" :src="baseUrl+item">
					</div>
				</el-form-item>
			</div>

			<div class="form-card">
				<div class="card-title">
					<span class="title-icon">📋</span>
					<span class="title-text">借阅详情</span>
				</div>
				
				<div class="form-row">
					<el-form-item class="add-item half-width" label="借阅数量" prop="shuliang">
						<el-input v-model.number="ruleForm.shuliang" 
							placeholder="请输入借阅数量" clearable :disabled="false || ro.shuliang">
							<i slot="prefix" class="el-input__icon el-icon-files"></i>
						</el-input>
					</el-form-item>
					
					
				</div>

				<div class="form-row">
					<el-form-item class="add-item half-width" label="借阅时间" prop="jieyueshijian">
						<el-date-picker
							:disabled="true || ro.jieyueshijian"
							value-format="yyyy-MM-dd HH:mm:ss"
							v-model="ruleForm.jieyueshijian" 
							type="datetime"
							placeholder="借阅时间">
						</el-date-picker>
					</el-form-item>
					
					<el-form-item class="add-item half-width" label="图书状态" prop="tushuzhuangtai">
						<el-select v-model="ruleForm.tushuzhuangtai" placeholder="请选择借阅状态" :disabled="true || ro.tushuzhuangtai">
							<el-option
								v-for="(item,index) in tushuzhuangtaiOptions"
								:key="index"
								:label="item"
								:value="item">
							</el-option>
						</el-select>
					</el-form-item>
				</div>
			</div>

			<div class="form-card">
				<div class="card-title">
					<span class="title-icon">👤</span>
					<span class="title-text">借阅人信息</span>
				</div>
				
				<div class="form-row">
					<el-form-item class="add-item half-width" label="用户账号" prop="yonghuzhanghao">
						<el-input v-model="ruleForm.yonghuzhanghao" 
							placeholder="请输入用户账号" clearable :disabled="false || ro.yonghuzhanghao">
							<i slot="prefix" class="el-input__icon el-icon-user-solid"></i>
						</el-input>
					</el-form-item>
					
					<el-form-item class="add-item half-width" label="用户姓名" prop="yonghuxingming">
						<el-input v-model="ruleForm.yonghuxingming" 
							placeholder="请输入用户姓名" clearable :disabled="false || ro.yonghuxingming">
							<i slot="prefix" class="el-input__icon el-icon-s-custom"></i>
						</el-input>
					</el-form-item>
				</div>

				<div class="form-row">
					<el-form-item class="add-item half-width" label="手机号码" prop="shoujihaoma">
						<el-input v-model="ruleForm.shoujihaoma" 
							placeholder="请输入手机号码" clearable :disabled="false || ro.shoujihaoma">
							<i slot="prefix" class="el-input__icon el-icon-mobile-phone"></i>
						</el-input>
					</el-form-item>
				</div>
			</div>

			<el-form-item class="add-btn-item">
				<el-button class="submitBtn" type="primary" @click="onSubmit">
					<i class="el-icon-check"></i>
					<span class="text">确认借阅</span>
				</el-button>
				<el-button class="closeBtn" @click="back()">
					<i class="el-icon-close"></i>
					<span class="text">取消</span>
				</el-button>
			</el-form-item>
		</el-form>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				id: '',
				baseUrl: '',
				ro:{
					jieyuebianhao : false,
					isbn : false,
					tushumingcheng : false,
					tupian : false,
					zuozhe : false,
					chubanshe : false,
					jieyueqixian : false,
					shuliang : false,
					jieyuejine : false,
					jieyueshijian : false,
					tushuzhuangtai : false,
					yonghuzhanghao : false,
					yonghuxingming : false,
					shoujihaoma : false,
					sfsh : false,
					shhf : false,
					ispay : false,
					userid : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					jieyuebianhao: this.getUUID(),
					isbn: '',
					tushumingcheng: '',
					tupian: '',
					zuozhe: '',
					chubanshe: '',
					jieyueqixian: '',
					shuliang: '',
					jieyuejine: '',
					jieyueshijian: '',
					tushuzhuangtai: '借阅中',
					yonghuzhanghao: '',
					yonghuxingming: '',
					shoujihaoma: '',
					userid: '',
				},
				tushuzhuangtaiOptions: [],
				rules: {
					jieyuebianhao: [],
					isbn: [],
					tushumingcheng: [
						{ required: true, message: '图书名称不能为空', trigger: 'blur' },
					],
					tupian: [],
					zuozhe: [],
					chubanshe: [],
					jieyueqixian: [
						{ required: true, message: '借阅期限不能为空', trigger: 'blur' },
					],
					shuliang: [
						{ validator: this.$validate.isIntNumer, trigger: 'blur' },
					],
					jieyuejine: [
						{ validator: this.$validate.isNumber, trigger: 'blur' },
					],
					jieyueshijian: [],
					tushuzhuangtai: [],
					yonghuzhanghao: [],
					yonghuxingming: [],
					shoujihaoma: [],
					sfsh: [],
					shhf: [],
					ispay: [],
					userid: [],
				},
				centerType: false,
			};
		},
		computed: {
			jieyuejine:{
				get: function () {
					
				}
			},
		},
		components: {},
		created() {
			if(this.$route.query.centerType){
				this.centerType = true
			}
			let type = this.$route.query.type ? this.$route.query.type : '';
			this.init(type);
			this.baseUrl = this.$config.baseUrl;
			this.ruleForm.jieyueshijian = this.getCurDateTime()
		},
		methods: {
			getMakeZero(s) {
				return s < 10 ? '0' + s : s;
			},
			download(file){
				window.open(`${file}`)
			},
			init(type) {
				this.type = type;
				if(type=='cross'){
					var obj = JSON.parse(localStorage.getItem('crossObj'));
					for (var o in obj){
						if(o=='jieyuebianhao'){
							this.ruleForm.jieyuebianhao = obj[o];
							this.ro.jieyuebianhao = true;
							continue;
						}
						if(o=='isbn'){
							this.ruleForm.isbn = obj[o];
							this.ro.isbn = true;
							continue;
						}
						if(o=='tushumingcheng'){
							this.ruleForm.tushumingcheng = obj[o];
							this.ro.tushumingcheng = true;
							continue;
						}
						if(o=='tupian'){
							this.ruleForm.tupian = obj[o]?obj[o].split(",")[0]:'';
							this.ro.tupian = true;
							continue;
						}
						if(o=='zuozhe'){
							this.ruleForm.zuozhe = obj[o];
							this.ro.zuozhe = true;
							continue;
						}
						if(o=='chubanshe'){
							this.ruleForm.chubanshe = obj[o];
							this.ro.chubanshe = true;
							continue;
						}
						if(o=='jieyueqixian'){
							this.ruleForm.jieyueqixian = obj[o];
							this.ro.jieyueqixian = true;
							continue;
						}
						if(o=='shuliang'){
							this.ruleForm.shuliang = obj[o];
							this.ro.shuliang = true;
							continue;
						}
						if(o=='jieyuejine'){
							this.ruleForm.jieyuejine = obj[o];
							this.ro.jieyuejine = true;
							continue;
						}
						if(o=='jieyueshijian'){
							this.ruleForm.jieyueshijian = obj[o];
							this.ro.jieyueshijian = true;
							continue;
						}
						if(o=='tushuzhuangtai'){
							this.ruleForm.tushuzhuangtai = obj[o];
							this.ro.tushuzhuangtai = true;
							continue;
						}
						if(o=='yonghuzhanghao'){
							this.ruleForm.yonghuzhanghao = obj[o];
							this.ro.yonghuzhanghao = true;
							continue;
						}
						if(o=='yonghuxingming'){
							this.ruleForm.yonghuxingming = obj[o];
							this.ro.yonghuxingming = true;
							continue;
						}
						if(o=='shoujihaoma'){
							this.ruleForm.shoujihaoma = obj[o];
							this.ro.shoujihaoma = true;
							continue;
						}
						if(o=='userid'){
							this.ruleForm.userid = obj[o];
							this.ro.userid = true;
							continue;
						}
					}
					this.ruleForm.shuliang = 1;
					this.ro.shuliang = false;
				}else if(type=='edit'){
					this.info()
				}
				this.$http.get(this.userTableName + '/session', {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						var json = res.data.data;
						if((json.yonghuzhanghao!=''&&json.yonghuzhanghao) || json.yonghuzhanghao==0){
							this.ruleForm.yonghuzhanghao = json.yonghuzhanghao;
							this.ro.yonghuzhanghao = true;
						}
						if((json.yonghuxingming!=''&&json.yonghuxingming) || json.yonghuxingming==0){
							this.ruleForm.yonghuxingming = json.yonghuxingming;
							this.ro.yonghuxingming = true;
						}
						if((json.shoujihaoma!=''&&json.shoujihaoma) || json.shoujihaoma==0){
							this.ruleForm.shoujihaoma = json.shoujihaoma;
							this.ro.shoujihaoma = true;
						}
					}
				});
				this.tushuzhuangtaiOptions = "已归还,借阅中".split(',')

				if (localStorage.getItem('raffleType') && localStorage.getItem('raffleType') != null) {
					localStorage.removeItem('raffleType')
					setTimeout(() => {
						this.onSubmit()
					}, 300)
				}
			},
			info() {
				this.$http.get(`tushujieyue/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						this.ruleForm = res.data.data;
					}
				});
			},
			async onSubmit() {
				if(this.ruleForm.jieyuebianhao){
					this.ruleForm.jieyuebianhao = String(this.ruleForm.jieyuebianhao)
				}
				this.ruleForm.jieyuejine = this.jieyuejine
				if(!this.ruleForm.shuliang&&this.ruleForm.shuliang!=0){
					this.$message.error("数量不能为空");
					return
				}
				var obj = JSON.parse(localStorage.getItem('crossObj'));
				var table = localStorage.getItem('crossTable');
				obj.shuliang = obj.shuliang - this.ruleForm.shuliang
				if(this.ruleForm.shuliang<=0){
					this.$message.error("借阅数量不能小于等于0");
					return
				}
				if(obj.shuliang<0){
					this.$message.error("数量不足");
					return
				}
				if(!this.ruleForm.id) {
					delete this.ruleForm.userid
				}
				await this.$refs["ruleForm"].validate(async valid => {
					if(valid) {
						if(this.type=='cross'){
							var statusColumnName = localStorage.getItem('statusColumnName');
							var statusColumnValue = localStorage.getItem('statusColumnValue');
							if(statusColumnName && statusColumnName!='') {
								var obj = JSON.parse(localStorage.getItem('crossObj'));
								if(!statusColumnName.startsWith("[")) {
									for (var o in obj){
										if(o==statusColumnName){
											obj[o] = statusColumnValue;
										}
									}
									var table = localStorage.getItem('crossTable');
									await this.$http.post(table+'/update', obj).then(res => {});
								}
							}
						}
						var obj = JSON.parse(localStorage.getItem('crossObj'));
						var table = localStorage.getItem('crossTable');
						obj.shuliang = Number((parseFloat(obj.shuliang) - parseFloat(this.ruleForm.shuliang)).toFixed(2))
						await this.$http.post(table+`/update`,obj).then(res => {});
						await this.$http.post(`tushujieyue/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
							if (res.data.code == 0) {
								this.$message({
									message: '操作成功',
									type: 'success',
									duration: 1500,
									onClose: () => {
										this.$router.go(-1);
									}
								});
							} else {
								this.$message({
									message: res.data.msg,
									type: 'error',
									duration: 1500
								});
							}
						});
					}
				});
			},
			getUUID () {
				return new Date().getTime();
			},
			back() {
				this.$router.go(-1);
			},
			tupianUploadChange(fileUrls) {
				this.ruleForm.tupian = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
			},
		}
	};
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.add-update-preview {
		min-height: 100vh;
		padding: 30px 20px;
		background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
		
		.form-header {
			text-align: center;
			margin-bottom: 30px;
			animation: fadeInDown 0.6s ease;
			
			.header-icon {
				width: 80px;
				height: 80px;
				margin: 0 auto 20px;
				background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
				border-radius: 50%;
				display: flex;
				align-items: center;
				justify-content: center;
				box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
				
				.icon {
					font-size: 40px;
					color: #fff;
				}
			}
			
			.form-title {
				color: #fff;
				font-size: 32px;
				font-weight: 600;
				margin: 0 0 10px 0;
				text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
			}
			
			.form-subtitle {
				color: rgba(255, 255, 255, 0.9);
				font-size: 16px;
				margin: 0;
			}
		}
		
		.add-update-form {
			max-width: 1000px;
			margin: 0 auto;
			animation: fadeInUp 0.6s ease;
			
			.form-card {
				background: #fff;
				border-radius: 16px;
				padding: 30px;
				margin-bottom: 20px;
				box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
				transition: transform 0.3s ease, box-shadow 0.3s ease;
				
				&:hover {
					transform: translateY(-5px);
					box-shadow: 0 15px 50px rgba(0, 0, 0, 0.15);
				}
				
				.card-title {
					display: flex;
					align-items: center;
					margin-bottom: 25px;
					padding-bottom: 15px;
					border-bottom: 2px solid #f0f0f0;
					
					.title-icon {
						font-size: 24px;
						margin-right: 10px;
					}
					
					.title-text {
						font-size: 20px;
						font-weight: 600;
						color: #333;
						background: linear-gradient(135deg, #667eea 0%, #007aff 100%);
						-webkit-background-clip: text;
						-webkit-text-fill-color: transparent;
					}
				}
			}
			
			.form-row {
				display: flex;
				gap: 20px;
				margin-bottom: 0;
				
				@media (max-width: 768px) {
					flex-direction: column;
				}
			}
			
			.add-item {
				margin-bottom: 20px;
				
				&.half-width {
					flex: 1;
				}
				
				&.full-width {
					width: 100%;
				}
				
				/deep/ .el-form-item__label {
					padding: 0 12px 0 0;
					color: #555;
					font-weight: 500;
					font-size: 14px;
					line-height: 40px;
				}
				
				/deep/ .el-form-item__content {
					line-height: 40px;
				}
				
				.el-input {
					width: 100%;
				}
				
				.el-input /deep/ .el-input__inner {
					border: 2px solid #e8e8f0;
					border-radius: 10px;
					padding: 0 15px 0 40px;
					transition: all 0.3s ease;
					outline: none;
					color: #333;
					font-size: 14px;
					height: 44px;
					background: #fafafa;
					
					&:focus {
						border-color: #667eea;
						background: #fff;
						box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
					}
					
					&:hover {
						border-color: #667eea;
					}
				}
				
				.el-input /deep/ .el-input__prefix {
					left: 12px;
					color: #667eea;
				}
				
				.el-input /deep/ .el-input__inner[readonly="readonly"],
				.el-input /deep/ .el-input__inner[disabled] {
					border: 2px solid #e0e0e0;
					cursor: not-allowed;
					background: #f5f5f5;
					color: #999;
				}
				
				.el-select {
					width: 100%;
				}
				
				.el-select /deep/ .el-input__inner {
					border: 2px solid #e8e8f0;
					border-radius: 10px;
					padding: 0 15px 0 40px;
					transition: all 0.3s ease;
					outline: none;
					color: #333;
					font-size: 14px;
					height: 44px;
					background: #fafafa;
					
					&:focus {
						border-color: #667eea;
						background: #fff;
						box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
					}
				}
				
				.el-select /deep/ .is-disabled .el-input__inner {
					border: 2px solid #e0e0e0;
					cursor: not-allowed;
					background: #f5f5f5;
					color: #999;
				}
				
				.el-date-editor {
					width: 100%;
				}
				
				.el-date-editor /deep/ .el-input__inner {
					border: 2px solid #e8e8f0;
					border-radius: 10px;
					padding: 0 15px 0 40px;
					transition: all 0.3s ease;
					outline: none;
					color: #333;
					font-size: 14px;
					height: 44px;
					background: #fafafa;
					
					&:focus {
						border-color: #667eea;
						background: #fff;
						box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
					}
				}
				
				.el-date-editor /deep/ .el-input__inner[readonly="readonly"] {
					border: 2px solid #e0e0e0;
					cursor: not-allowed;
					background: #f5f5f5;
					color: #999;
				}
				
				/deep/ .el-upload--picture-card {
					background: #fafafa;
					border: 2px dashed #667eea;
					border-radius: 10px;
					width: auto;
					height: auto;
					transition: all 0.3s ease;
					
					&:hover {
						border-color: #007aff;
						background: #f5f5ff;
					}
				}
				
				.image-preview {
					display: flex;
					gap: 15px;
					flex-wrap: wrap;
				}
				
				.upload-img {
					width: 150px;
					height: 150px;
					object-fit: cover;
					border-radius: 10px;
					box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
					transition: transform 0.3s ease;
					
					&:hover {
						transform: scale(1.05);
					}
				}
			}
			
			.add-btn-item {
				text-align: center;
				margin-top: 30px;
				padding-top: 20px;
				
				.submitBtn {
					border: none;
					cursor: pointer;
					border-radius: 25px;
					padding: 0 40px;
					margin: 0 10px;
					outline: none;
					background: linear-gradient(135deg, #667eea 0%,#764ba2 100%);
					color: #fff;
					font-size: 16px;
					font-weight: 600;
					height: 50px;
					min-width: 160px;
					box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
					transition: all 0.3s ease;
					
					i {
						margin-right: 8px;
						font-size: 18px;
					}
					
					&:hover {
						transform: translateY(-2px);
						box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
					}
					
					&:active {
						transform: translateY(0);
					}
				}
				
				.closeBtn {
					border: 2px solid #e0e0e0;
					cursor: pointer;
					border-radius: 25px;
					padding: 0 40px;
					margin: 0 10px;
					outline: none;
					background: #fff;
					color: #666;
					font-size: 16px;
					font-weight: 600;
					height: 50px;
					min-width: 160px;
					transition: all 0.3s ease;
					
					i {
						margin-right: 8px;
						font-size: 18px;
					}
					
					&:hover {
						border-color: #667eea;
						color: #667eea;
						background: #f5f5ff;
						transform: translateY(-2px);
					}
					
					&:active {
						transform: translateY(0);
					}
				}
			}
		}
	}
	
	@keyframes fadeInDown {
		from {
			opacity: 0;
			transform: translateY(-30px);
		}
		to {
			opacity: 1;
			transform: translateY(0);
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
	
	.el-date-editor.el-input {
		width: 100%;
	}
</style>