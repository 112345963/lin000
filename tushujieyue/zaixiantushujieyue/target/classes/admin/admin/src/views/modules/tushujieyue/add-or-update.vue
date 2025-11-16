<template>
	<div class="addEdit-block">
		<el-form
			class="add-update-preview"
			ref="ruleForm"
			:model="ruleForm"
			:rules="rules"
			label-width="180px"
		>
			<template >
				<el-form-item class="input" v-if="type!='info'" label="借阅编号" prop="jieyuebianhao" >
					<el-input v-model="ruleForm.jieyuebianhao" placeholder="借阅编号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-else-if="ruleForm.jieyuebianhao" label="借阅编号" prop="jieyuebianhao" >
					<el-input v-model="ruleForm.jieyuebianhao" placeholder="借阅编号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="ISBN号" prop="isbn" >
					<el-input v-model="ruleForm.isbn" placeholder="ISBN号" clearable  :readonly="ro.isbn"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="ISBN号" prop="isbn" >
					<el-input v-model="ruleForm.isbn" placeholder="ISBN号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="图书名称" prop="tushumingcheng" >
					<el-input v-model="ruleForm.tushumingcheng" placeholder="图书名称" clearable  :readonly="ro.tushumingcheng"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="图书名称" prop="tushumingcheng" >
					<el-input v-model="ruleForm.tushumingcheng" placeholder="图书名称" readonly></el-input>
				</el-form-item>
				<el-form-item class="upload" v-if="type!='info' && !ro.tupian" label="图片" prop="tupian" >
					<file-upload
						tip="点击上传图片"
						action="file/upload"
						:limit="3"
						:multiple="true"
						:fileUrls="ruleForm.tupian?ruleForm.tupian:''"
						@change="tupianUploadChange"
					></file-upload>
				</el-form-item>
				<el-form-item class="upload" v-else-if="ruleForm.tupian" label="图片" prop="tupian" >
					<img v-if="ruleForm.tupian.substring(0,4)=='http'&&ruleForm.tupian.split(',w').length>1" class="upload-img" style="margin-right:20px;" v-bind:key="index" :src="ruleForm.tupian" width="100" height="100">
					<img v-else-if="ruleForm.tupian.substring(0,4)=='http'" class="upload-img" style="margin-right:20px;" v-bind:key="index" :src="ruleForm.tupian.split(',')[0]" width="100" height="100">
					<img v-else class="upload-img" style="margin-right:20px;" v-bind:key="index" v-for="(item,index) in ruleForm.tupian.split(',')" :src="$base.url+item" width="100" height="100">
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="作者" prop="zuozhe" >
					<el-input v-model="ruleForm.zuozhe" placeholder="作者" clearable  :readonly="ro.zuozhe"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="作者" prop="zuozhe" >
					<el-input v-model="ruleForm.zuozhe" placeholder="作者" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="出版社" prop="chubanshe" >
					<el-input v-model="ruleForm.chubanshe" placeholder="出版社" clearable  :readonly="ro.chubanshe"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="出版社" prop="chubanshe" >
					<el-input v-model="ruleForm.chubanshe" placeholder="出版社" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="借阅期限" prop="jieyueqixian" >
					<el-input v-model="ruleForm.jieyueqixian" placeholder="借阅期限" clearable  :readonly="ro.jieyueqixian"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="借阅期限" prop="jieyueqixian" >
					<el-input v-model="ruleForm.jieyueqixian" placeholder="借阅期限" readonly></el-input>
				</el-form-item>
				
				<el-form-item class="input" v-if="type!='info'"  label="数量" prop="shuliang" >
					<el-input v-model.number="ruleForm.shuliang" placeholder="数量" clearable  :readonly="ro.shuliang"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="数量" prop="shuliang" >
					<el-input v-model="ruleForm.shuliang" placeholder="数量" readonly></el-input>
				</el-form-item>
		
				<el-form-item class="date" v-if="type!='info'" label="借阅时间" prop="jieyueshijian" >
					<el-date-picker
						value-format="yyyy-MM-dd HH:mm:ss"
						v-model="ruleForm.jieyueshijian" 
						type="datetime"
						:readonly="ro.jieyueshijian"
						placeholder="借阅时间"
					></el-date-picker>
				</el-form-item>
				<el-form-item class="input" v-else-if="ruleForm.jieyueshijian" label="借阅时间" prop="jieyueshijian" >
					<el-input v-model="ruleForm.jieyueshijian" placeholder="借阅时间" readonly></el-input>
				</el-form-item>
				<el-form-item class="select" v-if="type!='info'"  label="借阅状态" prop="tushuzhuangtai" >
					<el-select :disabled="ro.tushuzhuangtai" v-model="ruleForm.tushuzhuangtai" placeholder="请选择借阅状态" >
						<el-option
							v-for="(item,index) in tushuzhuangtaiOptions"
							v-bind:key="index"
							:label="item"
							:value="item">
						</el-option>
					</el-select>
				</el-form-item>
				<el-form-item v-else class="input" label="借阅状态" prop="tushuzhuangtai" >
					<el-input v-model="ruleForm.tushuzhuangtai"
						placeholder="借阅状态" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="用户账号" prop="yonghuzhanghao" >
					<el-input v-model="ruleForm.yonghuzhanghao" placeholder="用户账号" clearable  :readonly="ro.yonghuzhanghao"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="用户账号" prop="yonghuzhanghao" >
					<el-input v-model="ruleForm.yonghuzhanghao" placeholder="用户账号" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="用户姓名" prop="yonghuxingming" >
					<el-input v-model="ruleForm.yonghuxingming" placeholder="用户姓名" clearable  :readonly="ro.yonghuxingming"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="用户姓名" prop="yonghuxingming" >
					<el-input v-model="ruleForm.yonghuxingming" placeholder="用户姓名" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="手机号码" prop="shoujihaoma" >
					<el-input v-model="ruleForm.shoujihaoma" placeholder="手机号码" clearable  :readonly="ro.shoujihaoma"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="手机号码" prop="shoujihaoma" >
					<el-input v-model="ruleForm.shoujihaoma" placeholder="手机号码" readonly></el-input>
				</el-form-item>
			</template>
<el-form-item class="btn" :style='{"padding":"10px 0 0","margin":"30px 0 0","borderTop":"2px solid #f0f2f5","width":"100%","textAlign":"center"}'>
	<el-button class="btn3" v-if="type!='info'" type="success" @click="onSubmit"
		:style='{
			"border":"0",
			"cursor":"pointer",
			"borderRadius":"25px",
			"padding":"0 35px",
			"margin":"0 12px 10px 0",
			"background":"linear-gradient(135deg, #409eff 0%, #3a8eea 100%)",
			"fontSize":"15px",
			"fontWeight":"600",
			"minWidth":"140px",
			"height":"46px",
			"boxShadow":"0 4px 14px rgba(64,158,255,0.35)",
			"transition":"all 0.3s cubic-bezier(0.4, 0, 0.2, 1)"
		}'>
		<span class="icon iconfont icon-tijiao04" :style='{"margin":"0 8px 0 0","fontSize":"16px","color":"#fff","verticalAlign":"middle"}'></span>
		保存
	</el-button>
	<el-button class="btn4" v-if="type!='info'" type="success" @click="back()"
		:style='{
			"border":"0",
			"cursor":"pointer",
			"borderRadius":"25px",
			"padding":"0 35px",
			"margin":"0 12px 10px 0",
			"background":"linear-gradient(135deg, #909399 0%, #7d7f85 100%)",
			"fontSize":"15px",
			"fontWeight":"600",
			"minWidth":"140px",
			"height":"46px",
			"boxShadow":"0 4px 14px rgba(144,147,153,0.35)",
			"transition":"all 0.3s cubic-bezier(0.4, 0, 0.2, 1)"
		}'>
		<span class="icon iconfont icon-quxiao03" :style='{"margin":"0 8px 0 0","fontSize":"16px","color":"#fff","verticalAlign":"middle"}'></span>
		取消
	</el-button>
	<el-button class="btn5" v-if="type=='info'" type="success" @click="back()"
		:style='{
			"border":"0",
			"cursor":"pointer",
			"borderRadius":"25px",
			"padding":"0 35px",
			"margin":"0 12px 10px 0",
			"background":"linear-gradient(135deg, #67c23a 0%, #5daf34 100%)",
			"fontSize":"15px",
			"fontWeight":"600",
			"minWidth":"140px",
			"height":"46px",
			"boxShadow":"0 4px 14px rgba(103,194,58,0.35)",
			"transition":"all 0.3s cubic-bezier(0.4, 0, 0.2, 1)"
		}'>
		<span class="icon iconfont icon-fanhui" :style='{"margin":"0 8px 0 0","fontSize":"16px","color":"#fff","verticalAlign":"middle"}'></span>
		返回
	</el-button>
</el-form-item>
		</el-form>
    

	</div>
</template>
<script>
	import { 
		isNumber,
		isIntNumer,
	} from "@/utils/validate";
	export default {
		data() {
			var validateNumber = (rule, value, callback) => {
				if(!value){
					callback();
				} else if (!isNumber(value)) {
					callback(new Error("请输入数字"));
				} else {
					callback();
				}
			};
			var validateIntNumber = (rule, value, callback) => {
				if(!value){
					callback();
				} else if (!isIntNumer(value)) {
					callback(new Error("请输入整数"));
				} else {
					callback();
				}
			};
			return {
				id: '',
				type: '',
			
			
				ro:{
					jieyuebianhao : false,
					isbn : false,
					tushumingcheng : false,
					tupian : false,
					zuozhe : false,
					chubanshe : false,
					jieyueqixian : false,
					jieyuejiage : false,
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
			
				ruleForm: {
					jieyuebianhao: this.getUUID(),
					isbn: '',
					tushumingcheng: '',
					tupian: '',
					zuozhe: '',
					chubanshe: '',
					jieyueqixian: '',
					jieyuejiage: '',
					shuliang: '',
					jieyuejine: '',
					jieyueshijian: '',
					tushuzhuangtai: '借阅中',
					yonghuzhanghao: '',
					yonghuxingming: '',
					shoujihaoma: '',
					shhf: '',
					userid: '',
				},
				tushuzhuangtaiOptions: [],

				rules: {
					jieyuebianhao: [
					],
					isbn: [
					],
					tushumingcheng: [
						{ required: true, message: '图书名称不能为空', trigger: 'blur' },
					],
					tupian: [
					],
					zuozhe: [
					],
					chubanshe: [
					],
					jieyueqixian: [
						{ required: true, message: '借阅期限不能为空', trigger: 'blur' },
					],
					jieyuejiage: [
						{ validator: validateNumber, trigger: 'blur' },
					],
					shuliang: [
						{ validator: validateIntNumber, trigger: 'blur' },
					],
					jieyuejine: [
						{ validator: validateNumber, trigger: 'blur' },
					],
					jieyueshijian: [
					],
					tushuzhuangtai: [
					],
					yonghuzhanghao: [
					],
					yonghuxingming: [
					],
					shoujihaoma: [
					],
					sfsh: [
					],
					shhf: [
					],
					ispay: [
					],
					userid: [
					],
				},
			};
		},
		props: ["parent"],
		computed: {


			jieyuejine:{
				get: function () {
					return 1*this.ruleForm.jieyuejiage*this.ruleForm.shuliang
				}
			},

		},
		components: {
		},
		created() {
			this.ruleForm.jieyueshijian = this.getCurDateTime()
		},
		methods: {
			// 下载
			download(file){
				window.open(`${file}`)
			},
			// 初始化
			init(id,type) {
				if (id) {
					this.id = id;
					this.type = type;
				}
				if(this.type=='info'||this.type=='else'||this.type=='msg'){
					this.info(id);
				}else if(this.type=='logistics'){
					for(let x in this.ro) {
						this.ro[x] = true
					}
					this.logistics=false;
					this.info(id);
				}else if(this.type=='cross'){
					var obj = this.$storage.getObj('crossObj');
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
							this.ruleForm.tupian = obj[o];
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
						if(o=='jieyuejiage'){
							this.ruleForm.jieyuejiage = obj[o];
							this.ro.jieyuejiage = true;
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
					this.ruleForm.shuliang = 0
					this.ro.shuliang = false;
					this.ruleForm.tushuzhuangtai = '借阅中'; 				}
				// 获取用户信息
				this.$http({
					url: `${this.$storage.get('sessionTable')}/session`,
					method: "get"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						var json = data.data;
						if(((json.yonghuzhanghao!=''&&json.yonghuzhanghao) || json.yonghuzhanghao==0) && this.$storage.get("role")!="管理员"){
							this.ruleForm.yonghuzhanghao = json.yonghuzhanghao
							this.ro.yonghuzhanghao = true;
						}
						if(((json.yonghuxingming!=''&&json.yonghuxingming) || json.yonghuxingming==0) && this.$storage.get("role")!="管理员"){
							this.ruleForm.yonghuxingming = json.yonghuxingming
							this.ro.yonghuxingming = true;
						}
						if(((json.shoujihaoma!=''&&json.shoujihaoma) || json.shoujihaoma==0) && this.$storage.get("role")!="管理员"){
							this.ruleForm.shoujihaoma = json.shoujihaoma
							this.ro.shoujihaoma = true;
						}
					} else {
						this.$message.error(data.msg);
					}
				});
				this.tushuzhuangtaiOptions = "已归还,借阅中".split(',')
			
			},
			// 多级联动参数

			info(id) {
				this.$http({
					url: `tushujieyue/info/${id}`,
					method: "get"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.ruleForm = data.data;
						//解决前台上传图片后台不显示的问题
						let reg=new RegExp('../../../upload','g')//g代表全部
					} else {
						this.$message.error(data.msg);
					}
				});
			},

			// 提交
			async onSubmit() {
					if(!this.ruleForm.id) {
						this.ruleForm.ispay = '未支付'
					}
					if(this.ruleForm.jieyuebianhao) {
						this.ruleForm.jieyuebianhao = String(this.ruleForm.jieyuebianhao)
					}
					this.ruleForm.jieyuejine = this.jieyuejine
					if(this.ruleForm.tupian!=null) {
						this.ruleForm.tupian = this.ruleForm.tupian.replace(new RegExp(this.$base.url,"g"),"");
					}
					var objcross = this.$storage.getObj('crossObj');
					var table = this.$storage.getObj('crossTable');
					if(objcross!=null) {
						if(!this.ruleForm.shuliang){
							this.$message.error("数量不能为空");
							return
						}
						objcross.shuliang = objcross.shuliang - this.ruleForm.shuliang
						if(objcross.shuliang<0){
							this.$message.error("数量不足");
							return
						}
											}
					if(!this.ruleForm.id) {
						delete this.ruleForm.userid
					}
					await this.$refs["ruleForm"].validate(async valid => {
						if (valid) {
							if(this.type=='cross'){
								var statusColumnName = this.$storage.get('statusColumnName');
								var statusColumnValue = this.$storage.get('statusColumnValue');
								if(statusColumnName!='') {
									var obj = this.$storage.getObj('crossObj');
									if(statusColumnName && !statusColumnName.startsWith("[")) {
										for (var o in obj){
											if(o==statusColumnName){
												obj[o] = statusColumnValue;
											}
										}
										var table = this.$storage.get('crossTable');
										await this.$http({
											url: `${table}/update`,
											method: "post",
											data: obj
										}).then(({ data }) => {});
										await this.$http({
											url: `${table}/update`,
											method: "post",
											data: objcross
										}).then(({ data }) => {});
									}
								}
							}
							
							await this.$http({
								url: `tushujieyue/${!this.ruleForm.id ? "save" : "update"}`,
								method: "post",
								data: this.ruleForm
							}).then(async ({ data }) => {
								if (data && data.code === 0) {
									this.$message({
										message: "操作成功",
										type: "success",
										duration: 1500,
										onClose: () => {
											this.parent.showFlag = true;
											this.parent.addOrUpdateFlag = false;
											this.parent.tushujieyueCrossAddOrUpdateFlag = false;
											this.parent.search();
											this.parent.contentStyleChange();
										}
									});
									var table = this.$storage.get('crossTable');
									await this.$http({
										url: `${table}/update`,
										method: "post",
										data: objcross
									}).then(({ data }) => {});
								} else {
									this.$message.error(data.msg);
								}
							});
						}
					});
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 返回
			back() {
				this.parent.showFlag = true;
				this.parent.addOrUpdateFlag = false;
				this.parent.tushujieyueCrossAddOrUpdateFlag = false;
				this.parent.contentStyleChange();
			},
			tupianUploadChange(fileUrls) {
				this.ruleForm.tupian = fileUrls;
			},
		}
	};
</script>
<style lang="scss" scoped>
	// 主容器样式
	.addEdit-block {
		border-radius: 12px;
		padding: 30px 40px;
		margin: 20px auto;
		background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
		width: calc(100% - 60px);
		max-width: 1400px;
		font-size: 15px;
		box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
		transition: all 0.3s ease;
	}
	
	.addEdit-block:hover {
		box-shadow: 0 6px 30px rgba(0, 0, 0, 0.12);
	}
	
	// 表单容器
	.add-update-preview {
		padding: 20px 0;
		border-color: #eee;
		border-width: 0;
		border-style: solid;
	}
	
	// 地图容器
	.amap-wrapper {
		width: 100%;
		height: 500px;
		border-radius: 8px;
		overflow: hidden;
		box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
	}
	
	.search-box {
		position: absolute;
		z-index: 10;
	}
	
	.el-date-editor.el-input {
		width: auto;
	}
	
	// 表单项样式
	.add-update-preview /deep/ .el-form-item {
		border: 0;
		padding: 0;
		margin: 0 0 30px 0;
		display: inline-block;
		width: 49%;
		vertical-align: top;
		transition: all 0.3s ease;
	}
	
	.add-update-preview /deep/ .el-form-item:hover {
		transform: translateX(2px);
	}
	
	// 表单标签
	.add-update-preview .el-form-item /deep/ .el-form-item__label {
		padding: 0 15px 0 0;
		color: #333;
		font-weight: 600;
		width: 180px;
		font-size: 15px;
		line-height: 44px;
		text-align: right;
		position: relative;
	}
	
	.add-update-preview .el-form-item /deep/ .el-form-item__label::after {
		content: '';
		position: absolute;
		right: 10px;
		top: 50%;
		transform: translateY(-50%);
		width: 3px;
		height: 16px;
		background: linear-gradient(180deg, #409eff 0%, #66b1ff 100%);
		border-radius: 2px;
		opacity: 0;
		transition: opacity 0.3s ease;
	}
	
	.add-update-preview .el-form-item:hover /deep/ .el-form-item__label::after {
		opacity: 1;
	}
	
	// 表单内容区
	.add-update-preview .el-form-item /deep/ .el-form-item__content {
		margin-left: 180px;
	}
	
	.add-update-preview .el-form-item span.text {
		padding: 0 15px;
		color: #333;
		background: linear-gradient(135deg, #f5f7fa 0%, #f0f2f5 100%);
		font-weight: 500;
		display: inline-block;
		font-size: 15px;
		line-height: 44px;
		min-width: 50%;
		border-radius: 8px;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
	}
	
	// 输入框样式
	.add-update-preview .el-input {
		width: 100%;
	}
	
	.add-update-preview .el-input /deep/ .el-input__inner {
		border: 2px solid #e8e8e8;
		border-radius: 8px;
		padding: 0 15px;
		color: #606266;
		width: 100%;
		font-size: 15px;
		min-width: 50%;
		height: 44px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
	}
	
	.add-update-preview .el-input /deep/ .el-input__inner:hover {
		border-color: #c0c4cc;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
	}
	
	.add-update-preview .el-input /deep/ .el-input__inner:focus {
		border-color: #409eff;
		box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
	}
	
	// 只读输入框
	.add-update-preview .el-input /deep/ .el-input__inner[readonly="readonly"] {
		border: 2px solid #e8e8e8;
		cursor: not-allowed;
		border-radius: 8px;
		padding: 0 15px;
		color: #909399;
		background: linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%);
		width: 100%;
		font-size: 15px;
		height: 44px;
	}
	
	// 数字输入框
	.add-update-preview .el-input-number {
		text-align: left;
		width: 100%;
	}
	
	.add-update-preview .el-input-number /deep/ .el-input__inner {
		text-align: left;
		border: 2px solid #e8e8e8;
		border-radius: 8px;
		padding: 0 15px;
		color: #606266;
		width: 100%;
		font-size: 15px;
		min-width: 50%;
		height: 44px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
	}
	
	.add-update-preview .el-input-number /deep/ .el-input__inner:hover {
		border-color: #c0c4cc;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
	}
	
	.add-update-preview .el-input-number /deep/ .el-input__inner:focus {
		border-color: #409eff;
		box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
	}
	
	.add-update-preview .el-input-number /deep/ .is-disabled .el-input__inner {
		text-align: left;
		border: 2px solid #e8e8e8;
		cursor: not-allowed;
		border-radius: 8px;
		padding: 0 15px;
		color: #909399;
		background: linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%);
		width: 100%;
		font-size: 15px;
		height: 44px;
	}
	
	.add-update-preview .el-input-number /deep/ .el-input-number__decrease {
		display: none;
	}
	
	.add-update-preview .el-input-number /deep/ .el-input-number__increase {
		display: none;
	}
	
	// 下拉选择框
	.add-update-preview .el-select {
		width: 100%;
	}
	
	.add-update-preview .el-select /deep/ .el-input__inner {
		border: 2px solid #e8e8e8;
		border-radius: 8px;
		padding: 0 30px 0 15px;
		color: #606266;
		width: 100%;
		font-size: 15px;
		height: 44px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
	}
	
	.add-update-preview .el-select /deep/ .el-input__inner:hover {
		border-color: #c0c4cc;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
	}
	
	.add-update-preview .el-select /deep/ .is-disabled .el-input__inner {
		border: 2px solid #e8e8e8;
		cursor: not-allowed;
		border-radius: 8px;
		padding: 0 30px 0 15px;
		color: #909399;
		background: linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%);
		width: 100%;
		font-size: 15px;
		height: 44px;
	}
	
	// 日期选择器
	.add-update-preview .el-date-editor {
		width: 100%;
	}
	
	.add-update-preview .el-date-editor /deep/ .el-input__inner {
		border: 2px solid #e8e8e8;
		border-radius: 8px;
		padding: 0 15px 0 40px;
		color: #606266;
		background: #fff;
		width: 100%;
		font-size: 15px;
		height: 44px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
	}
	
	.add-update-preview .el-date-editor /deep/ .el-input__inner:hover {
		border-color: #c0c4cc;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
	}
	
	.add-update-preview .el-date-editor /deep/ .el-input__inner:focus {
		border-color: #409eff;
		box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
	}
	
	.add-update-preview .el-date-editor /deep/ .el-input__inner[readonly="readonly"] {
		border: 2px solid #e8e8e8;
		cursor: not-allowed;
		border-radius: 8px;
		padding: 0 15px 0 40px;
		color: #909399;
		background: linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%);
		width: 100%;
		font-size: 15px;
		height: 44px;
	}
	
	// 查看按钮
	.add-update-preview .viewBtn {
		border: 2px solid #409eff;
		cursor: pointer;
		border-radius: 8px;
		padding: 0 20px;
		margin: 0 10px 0 0;
		color: #409eff;
		background: #fff;
		width: auto;
		font-size: 14px;
		line-height: 40px;
		height: 40px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(64, 158, 255, 0.15);
		
		.iconfont {
			margin: 0 5px 0 0;
			color: #409eff;
			font-size: 14px;
			height: 40px;
			transition: all 0.3s ease;
		}
	}
	
	.add-update-preview .viewBtn:hover {
		color: #fff;
		background: linear-gradient(135deg, #409eff 0%, #3a8eea 100%);
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3);
		
		.iconfont {
			color: #fff;
		}
	}
	
	// 下载按钮
	.add-update-preview .downBtn {
		border: 2px solid #67c23a;
		cursor: pointer;
		border-radius: 8px;
		padding: 0 20px;
		margin: 0 10px 0 0;
		color: #67c23a;
		background: #fff;
		width: auto;
		font-size: 14px;
		line-height: 40px;
		height: 40px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(103, 194, 58, 0.15);
		
		.iconfont {
			margin: 0 5px 0 0;
			color: #67c23a;
			font-size: 14px;
			height: 40px;
			transition: all 0.3s ease;
		}
	}
	
	.add-update-preview .downBtn:hover {
		color: #fff;
		background: linear-gradient(135deg, #67c23a 0%, #5daf34 100%);
		transform: translateY(-2px);
		box-shadow: 0 4px 12px rgba(103, 194, 58, 0.3);
		
		.iconfont {
			color: #fff;
		}
	}
	
	// 禁用按钮
	.add-update-preview .unBtn {
		border: 0;
		cursor: not-allowed;
		border-radius: 8px;
		padding: 0 20px;
		margin: 0 10px 0 0;
		outline: none;
		color: #c0c4cc;
		background: linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%);
		width: auto;
		font-size: 15px;
		line-height: 44px;
		height: 44px;
		opacity: 0.7;
		
		.iconfont {
			margin: 0 5px 0 0;
			color: #c0c4cc;
			display: none;
			font-size: 14px;
			height: 44px;
		}
	}
	
	// 上传组件样式
	.add-update-preview /deep/ .el-upload--picture-card {
		background: transparent;
		border: 0;
		border-radius: 10px;
		width: auto;
		height: auto;
		line-height: initial;
		vertical-align: middle;
	}
	
	.add-update-preview /deep/ .upload .upload-img {
		border: 2px dashed #d9d9d9;
		cursor: pointer;
		border-radius: 10px;
		color: #666;
		background: #fafafa;
		width: 200px;
		font-size: 24px;
		line-height: 90px;
		text-align: center;
		height: 90px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
		object-fit: cover;
	}
	
	.add-update-preview /deep/ .upload .upload-img:hover {
		border-color: #409eff;
		transform: scale(1.02);
		box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	}
	
	.add-update-preview /deep/ .el-upload-list .el-upload-list__item {
		border: 2px dashed #d9d9d9;
		cursor: pointer;
		border-radius: 10px;
		color: #666;
		background: #fafafa;
		width: 200px;
		font-size: 24px;
		line-height: 90px;
		text-align: center;
		height: 90px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
	}
	
	.add-update-preview /deep/ .el-upload-list .el-upload-list__item:hover {
		border-color: #409eff;
		transform: scale(1.02);
		box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	}
	
	.add-update-preview /deep/ .el-upload .el-icon-plus {
		border: 2px dashed #d9d9d9;
		cursor: pointer;
		border-radius: 10px;
		color: #8c939d;
		background: linear-gradient(135deg, #fafafa 0%, #f5f5f5 100%);
		width: 200px;
		font-size: 32px;
		line-height: 90px;
		text-align: center;
		height: 90px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
		position: relative;
		overflow: hidden;
	}
	
	.add-update-preview /deep/ .el-upload .el-icon-plus::before {
		transition: all 0.3s ease;
	}
	
	.add-update-preview /deep/ .el-upload .el-icon-plus:hover {
		border-color: #409eff;
		color: #409eff;
		background: linear-gradient(135deg, #ecf5ff 0%, #e6f2ff 100%);
		transform: scale(1.02);
		box-shadow: 0 4px 12px rgba(64, 158, 255, 0.2);
	}
	
	.add-update-preview /deep/ .el-upload__tip {
		color: #909399;
		font-size: 13px;
		line-height: 20px;
		margin-top: 8px;
	}
	
	// 文本域
	.add-update-preview .el-textarea /deep/ .el-textarea__inner {
		border: 2px solid #e8e8e8;
		border-radius: 8px;
		padding: 15px;
		color: #606266;
		background: #fff;
		width: 100%;
		font-size: 14px;
		line-height: 1.6;
		height: 120px;
		transition: all 0.3s ease;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.04);
		resize: vertical;
	}
	
	.add-update-preview .el-textarea /deep/ .el-textarea__inner:hover {
		border-color: #c0c4cc;
		box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
	}
	
	.add-update-preview .el-textarea /deep/ .el-textarea__inner:focus {
		border-color: #409eff;
		box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
	}
	
	.add-update-preview .el-textarea /deep/ .el-textarea__inner[readonly="readonly"] {
		border: 2px solid #e8e8e8;
		cursor: not-allowed;
		border-radius: 8px;
		padding: 15px;
		color: #909399;
		background: linear-gradient(135deg, #f5f7fa 0%, #e8e8e8 100%);
		width: 100%;
		font-size: 14px;
		line-height: 1.6;
		height: 120px;
	}
	
	// 按钮组样式
	.add-update-preview .el-form-item.btn {
		padding: 10px 0 0;
		margin: 30px 0 0;
		border-top: 2px solid #f0f2f5;
		width: 100%;
		text-align: center;
		
		// 按钮通用样式增强
		button {
			transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
			position: relative;
			overflow: hidden;
			
			&::before {
				content: '';
				position: absolute;
				top: 50%;
				left: 50%;
				width: 0;
				height: 0;
				border-radius: 50%;
				background: rgba(255, 255, 255, 0.3);
				transform: translate(-50%, -50%);
				transition: width 0.6s, height 0.6s;
			}
			
			&:active::before {
				width: 300px;
				height: 300px;
			}
		}
		
		.btn1 {
			border: 0;
			cursor: pointer;
			border-radius: 25px;
			padding: 0 30px;
			margin: 0 10px 10px 0;
			color: #fff;
			background: linear-gradient(135deg, #107ED6 0%, #0d6bb8 100%);
			width: auto;
			font-size: 15px;
			font-weight: 600;
			min-width: 140px;
			height: 44px;
			box-shadow: 0 4px 12px rgba(16, 126, 214, 0.3);
			
			.iconfont {
				margin: 0 6px 0 0;
				color: #fff;
				font-size: 16px;
				height: 44px;
			}
		}
		
		.btn1:hover {
			background: linear-gradient(135deg, #1a8de0 0%, #107ED6 100%);
			transform: translateY(-2px);
			box-shadow: 0 6px 16px rgba(16, 126, 214, 0.4);
		}
		
		.btn1:active {
			transform: translateY(0);
		}
		
		.btn2 {
			border: 0;
			cursor: pointer;
			border-radius: 25px;
			padding: 0 30px;
			margin: 0 10px 10px 0;
			color: #fff;
			background: linear-gradient(135deg, #FF5F32 0%, #e6552d 100%);
			width: auto;
			font-size: 15px;
			font-weight: 600;
			min-width: 140px;
			height: 44px;
			box-shadow: 0 4px 12px rgba(255, 95, 50, 0.3);
			
			.iconfont {
				margin: 0 6px 0 0;
				color: #fff;
				font-size: 16px;
				height: 44px;
			}
		}
		
		.btn2:hover {
			background: linear-gradient(135deg, #ff7347 0%, #FF5F32 100%);
			transform: translateY(-2px);
			box-shadow: 0 6px 16px rgba(255, 95, 50, 0.4);
		}
		
		.btn2:active {
			transform: translateY(0);
		}
		
		.btn3 {
			border: 0;
			cursor: pointer;
			border-radius: 25px;
			padding: 0 30px;
			margin: 0 10px 10px 0;
			color: #fff;
			background: linear-gradient(135deg, #437BC7 0%, #3a6bb0 100%);
			width: auto;
			font-size: 15px;
			font-weight: 600;
			min-width: 140px;
			height: 44px;
			box-shadow: 0 4px 12px rgba(67, 123, 199, 0.3);
			
			.iconfont {
				margin: 0 6px 0 0;
				color: #fff;
				font-size: 16px;
				height: 44px;
			}
		}
		
		.btn3:hover {
			background: linear-gradient(135deg, #5189d1 0%, #437BC7 100%);
			transform: translateY(-2px);
			box-shadow: 0 6px 16px rgba(67, 123, 199, 0.4);
		}
		
		.btn3:active {
			transform: translateY(0);
		}
		
		.btn4 {
			border: 0;
			cursor: pointer;
			border-radius: 25px;
			padding: 0 30px;
			margin: 0 10px 10px 0;
			color: #fff;
			background: linear-gradient(135deg, #B3B3B3 0%, #9e9e9e 100%);
			width: auto;
			font-size: 15px;
			font-weight: 600;
			min-width: 140px;
			height: 44px;
			box-shadow: 0 4px 12px rgba(179, 179, 179, 0.3);
			
			.iconfont {
				margin: 0 6px 0 0;
				color: #fff;
				font-size: 16px;
				height: 44px;
			}
		}
		
		.btn4:hover {
			background: linear-gradient(135deg, #c1c1c1 0%, #B3B3B3 100%);
			transform: translateY(-2px);
			box-shadow: 0 6px 16px rgba(179, 179, 179, 0.4);
		}
		
		.btn4:active {
			transform: translateY(0);
		}
		
		.btn5 {
			border: 0;
			cursor: pointer;
			border-radius: 25px;
			padding: 0 30px;
			margin: 0 10px 10px 0;
			color: #fff;
			background: linear-gradient(135deg, #477ECB 0%, #3e6fb5 100%);
			width: auto;
			font-size: 15px;
			font-weight: 600;
			min-width: 140px;
			height: 44px;
			box-shadow: 0 4px 12px rgba(71, 126, 203, 0.3);
			
			.iconfont {
				margin: 0 6px 0 0;
				color: #fff;
				font-size: 16px;
				height: 44px;
			}
		}
		
		.btn5:hover {
			background: linear-gradient(135deg, #558cd5 0%, #477ECB 100%);
			transform: translateY(-2px);
			box-shadow: 0 6px 16px rgba(71, 126, 203, 0.4);
		}
		
		.btn5:active {
			transform: translateY(0);
		}
	}
	
	// 响应式布局
	@media screen and (max-width: 1200px) {
		.add-update-preview /deep/ .el-form-item {
			width: 100%;
		}
	}
	
	@media screen and (max-width: 768px) {
		.addEdit-block {
			padding: 20px;
			width: calc(100% - 40px);
		}
		
		.add-update-preview .el-form-item /deep/ .el-form-item__label {
			width: 100%;
			text-align: left;
			line-height: 32px;
		}
		
		.add-update-preview .el-form-item /deep/ .el-form-item__content {
			margin-left: 0;
		}
		
		.add-update-preview .el-form-item.btn button {
			margin: 5px;
			min-width: 120px;
		}
	}
</style>
