<template>
	<view class="normal-login-container">
		<view class="logo-content align-center justify-center flex">
			<image style="width: 70%;" :src="globalConfig.appInfo.logo" mode="widthFix">
			</image>
		</view>
		<view class="login-form-content">
			<tm-input v-model="registerForm.nickName" placeholder="Nickname" :vertical="true" title="姓名"
				title-class="login-input-title" border-color="grey-lighten-1" :round="4" :height="90" :maxlength="30"
				:padding="[0, 12]"></tm-input>
			<tm-input v-model="registerForm.phonenumber" placeholder="Phone" number :vertical="true" title="電話"
				title-class="login-input-title" border-color="grey-lighten-1" :round="4" :height="90" :maxlength="20"
				:padding="[0, 12]"></tm-input>
			<tm-input v-model="registerForm.username" placeholder="Username" :vertical="true" title="登入名稱"
				title-class="login-input-title" border-color="grey-lighten-1" :round="4" :height="90" :maxlength="20"
				:padding="[0, 12]"></tm-input>
			<tm-input v-model="registerForm.password" placeholder="Password" password :vertical="true" title="密碼"
				title-class="login-input-title" border-color="grey-lighten-1" :round="4" :height="90" :maxlength="20"
				:padding="[0, 12]"></tm-input>
			<view class="login-checkbox">
				<tm-checkbox v-model="checkedCondition" :size="32" label="Accept all terms and condition"></tm-checkbox>
			</view>
			<view class="login-btn">
				<tm-button @click="handleRegister" :round="4" block>註冊帳號</tm-button>
			</view>
			<view class="register-btn">
				<tm-button @click="handleUserLogin" theme="white" plan :round="4" block>已經有帳戶？</tm-button>
			</view>
		</view>
	</view>
</template>

<script>
	import {
		getCodeImg,
		register
	} from '@/api/login'

	export default {
		data() {
			return {
				codeUrl: "",
				captchaEnabled: true,
				globalConfig: getApp().globalData.config,
				registerForm: {
					nickName: "",
					phonenumber: "",
					username: "",
					password: "",
				},
				checkedCondition: false
			}
		},
		methods: {
			// 用户登录
			handleUserLogin() {
				this.$tab.reLaunch(`/pages/login`)
			},
			// 注册方法
			async handleRegister() {
				if (this.registerForm.nickName === "") {
					uni.$tm.toast("请输入您的姓名")
				} else if (this.registerForm.username === "") {
					uni.$tm.toast("请输入您的登入名稱")
				} else if (this.registerForm.phonenumber === "") {
					uni.$tm.toast("请输入您的電話")
				} else if (this.registerForm.password === "") {
					uni.$tm.toast("请输入您的密碼")
				} else if (!this.checkedCondition) {
					uni.$tm.toast("請先勾選接受所有條款和條件")
				} else {
					this.$modal.loading("註冊中，請耐心等待...")
					this.register()
				}
			},
			// 用户注册
			async register() {
				register(this.registerForm).then(res => {
					this.$modal.closeLoading()
					uni.showModal({
						title: "系统提示",
						content: "恭喜你，您的賬號 " + this.registerForm.username + " 註冊成功！",
						success: function(res) {
							if (res.confirm) {
								uni.redirectTo({
									url: `/pages/login`
								});
							}
						}
					})
				}).catch(() => {
					if (this.captchaEnabled) {
						this.getCode()
					}
				})
			},
			// 注册成功后，处理函数
			registerSuccess(result) {
				// 设置用户信息
				this.$store.dispatch('GetInfo').then(res => {
					this.$tab.reLaunch('/pages/index')
				})
			}
		}
	}
</script>

<style lang="scss" scoped>
	page {
		background-color: #ffffff;
	}

	.normal-login-container {
		margin-top: 10%;
		width: 100%;

		.logo-content {
			width: 100%;
			font-size: 21px;
			text-align: center;

			image {
				border-radius: 4px;
			}

			.title {
				margin-left: 10px;
			}
		}

		.login-form-content {
			text-align: center;
			margin: 20px auto;
			width: 90%;

			.login-btn {
				margin-top: 10px;
			}

			.register-btn {
				margin-top: 10px;
			}

			.login-checkbox {
				color: #333;
				text-align: left;
			}
		}
	}

	/deep/.tm-input .tm-input-center .tm-input-center-wk[data-v-3b4f5966] {
		border: 2px #9C9C9C solid !important;
	}
</style>