<template>
	<view>
		<view class="carousel">
			<tm-swiper :list="companyInfo.carousel" autoplay circular indicator-dots dot-model="rect" :height="700" :margin="30"></tm-swiper>
		</view>
		<view class="continer ql-snow">
			<view class="article ql-editor" v-html="companyInfo.intro"></view>
		</view>
		<view class="c-btn margin-top-lg">
			<tm-button bgcolor="#5AC35D" :round="24" block size="n" :height="100" @click="toProduct">立即查詢</tm-button>
		</view>
	</view>
</template>

<script>
	import * as api from '@/api/api.js'
	import config from '@/config'

	export default {
		data() {
			return {
				companyInfo: {},
				listMargin: [0, 32],
				listFontSize: 28,
			}
		},
		mounted() {
			this.getCompanyInfo()
		},
		methods: {
			// 查询公司信息
			getCompanyInfo() {
				api.getCompanyConfig().then(res => {
					this.companyInfo = res.data
					this.companyInfo.logo = config.baseUrl + res.data.logo
					this.companyInfo.cover = config.baseUrl + res.data.cover
					this.companyInfo.carousel = this.companyInfo.carousel.replaceAll("/profile", config.baseUrl +
						"/profile").split(",")
				})
			},
			// 跳转产品页面
			toProduct() {
				uni.switchTab({
					url: "/pages/case/index"
				})
			}
		}
	}
</script>

<style lang="scss">
	/deep/.actvieMarginDh-item {
		border-top-left-radius: 300px !important;
		border-top-right-radius: 300px !important;
	}
	.continer {
		margin-top: 80rpx
	}
	
	.c-btn {
		margin-left: 5%;
		margin-right: 5%;
	}
	@import "@/static/css/quill.core.css";
	@import "@/static/css/quill.snow.css";
	@import "@/static/css/quill.bubble.css";
</style>