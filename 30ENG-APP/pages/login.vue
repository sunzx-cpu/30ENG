<template>
	<view class="normal-login-container">
		<view class="logo-content align-center justify-center flex">
			<image style="width: 70%;" :src="globalConfig.appInfo.logo" mode="widthFix">
			</image>
		</view>
		<view class="login-form-content">
			<tm-input v-model="loginForm.username" placeholder="Username" :vertical="true" title="登入名稱"
				title-class="login-input-title" border-color="grey-lighten-1" :round="4" :height="90" :maxlength="30"
				:padding="[0, 12]"></tm-input>
			<tm-input v-model="loginForm.password" placeholder="Password" password :vertical="true" title="密碼"
				title-class="login-input-title" border-color="grey-lighten-1" :round="4" :height="90" :maxlength="20"
				:padding="[0, 12]"></tm-input>
			<view class="login-checkbox">
				<tm-checkbox v-model="checkedCondition" :size="32" label="Accept all terms and condition"></tm-checkbox>
			</view>
			<view class="login-btn">
				<tm-button @click="handleLogin" :round="4" block>登錄</tm-button>
			</view>
			<view class="register-btn">
				<tm-button @click="handleUserRegister" theme="white" plan :round="4" block>還沒有賬戶？</tm-button>
			</view>
		</view>
	</view>
</template>

<script>
	import {
		getCodeImg
	} from '@/api/login'
	import {
		getToken
	} from '@/utils/auth'

	export default {
		data() {
			return {
				codeUrl: "",
				captchaEnabled: true,
				// 用户注册开关
				register: true,
				globalConfig: getApp().globalData.config,
				loginForm: {
					username: "admin",
					password: "admin123"
				},
				checkedCondition: false
			}
		},
		onLoad() {
			if (getToken()) {
				this.$tab.reLaunch('/pages/index')
			}
		},
		methods: {
			// 用户注册
			handleUserRegister() {
				this.$tab.reLaunch(`/pages/register`)
			},
			// 登录方法
			async handleLogin() {
				if (this.loginForm.username === "") {
					uni.$tm.toast("请输入您的登入名稱")
				} else if (this.loginForm.password === "") {
					uni.$tm.toast("请输入您的密碼")
				} else if (!this.checkedCondition) {
					uni.$tm.toast("請先勾選接受所有條款和條件")
				} else {
					this.$modal.loading("登錄中，請耐心等待...")
					this.pwdLogin()
				}
			},
			// 密码登录
			async pwdLogin() {
				this.$store.dispatch('Login', this.loginForm).then(() => {
					this.$modal.closeLoading()
					this.loginSuccess()
				}).catch(() => {
					if (this.captchaEnabled) {
						this.getCode()
					}
				})
			},
			// 登录成功后，处理函数
			loginSuccess(result) {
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