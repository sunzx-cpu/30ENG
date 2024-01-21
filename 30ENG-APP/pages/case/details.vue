<template>
	<view class="ql-snow ql-container">
		<view class="article ql-editor" v-html="product.detail">
			<!-- <u-parse :content="product.detail" @preview="preview" @navigate="navigate"></u-parse> -->
		</view>
		<view class="text-center">
			<tm-button class="d-btn" block size="n" :height="80" @click="toQuote">立即報價</tm-button>
		</view>
		<view class="c-scroll">
			<tm-scroll width="680">
				<tm-row>
					<tm-col :grid="8" v-for="(item,index) in productList" :key="index">
						<tm-sheet :margin="[0,0]" :padding="[20,20]" :shadow="0" width="400" height="auto">
							<view class="c-s-content">
								<view class="mt-20">
									<tm-images :previmage="false" model="widthFix" :width="320" :height="350"
										:src="item.cover"></tm-images>
								</view>
								<text class="mt-10 text-bold">{{item.subtitle}}</text>
								<text class="mt-10 wrap font-11">{{item.intro}}</text>
							</view>
						</tm-sheet>
					</tm-col>
				</tm-row>
			</tm-scroll>
		</view>
	</view>

</template>

<script>
	import * as api from '@/api/api.js'
	import config from '@/config'
	import uParse from '@/components/u-parse/u-parse.vue'

	export default {
		components: {
			uParse
		},
		data() {
			return {
				product: {},
				productList: [],
			}
		},
		onLoad(e) {
			this.getProductInfo(e.id)
		},
		mounted() {
			this.getProductList()
		},
		methods: {
			// 查询产品详情
			getProductInfo(id) {
				api.getProductInfo(id).then(res => {
					this.product = res.data
					this.product.detail = this.product.detail.replaceAll('/dev-api', config.baseUrl)
				})
			},
			// 查询首页产品列表
			getProductList() {
				api.getProductList({
					pageNum: 1,
					pageSize: 6,
					showRecommend: "1"
				}).then(res => {
					res.rows.forEach(item => {
						item.cover = config.baseUrl + item.cover
					})
					this.productList = res.rows
				})
			},
			// 跳转报价
			toQuote() {
				uni.switchTab({
					url: '/pages/quote/index'
				})
			},
			preview(src, e) {
				// do something
			},
			navigate(href, e) {
				// do something
			}
		}
	}
</script>

<style lang="scss">
	.d-btn {
		margin: 0 35%;
	}

	.c-scroll {
		margin: 40rpx 40rpx;

		.c-scroll-user {}

		.c-s-content {
			display: flex;
			flex-direction: column;
			justify-content: center;
			align-items: center;
			font-size: 16px;
		}
	}

	@import "@/static/css/quill.core.css";
	@import "@/static/css/quill.snow.css";
	@import "@/static/css/quill.bubble.css";
	@import url("@/components/u-parse/u-parse.css");
</style>