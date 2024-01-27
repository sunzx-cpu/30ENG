<template>
	<view class="main">
		<menubar ref="menubar" />
		<view class="content">
			<tm-images :src="companyInfo.cover"></tm-images>
			<view class="c-block"></view>
			<view class="c-card">
				<tm-card v-for="item in categoryList" :key="item.id" :action-border="false" :titleBorder="false"
					:shadow="6" @click="routeCase(item)">
					<template v-slot:content="{ text }">
						<view>
							<tm-images :previmage="false" model="widthFix" :src="item.cover"></tm-images>
							<view class="text-center pt-20">{{ item.name }}</view>
						</view>
					</template>
				</tm-card>
			</view>
			<view class="c-btn">
				<tm-button bgcolor="#249C13" block size="l" :height="70" @click="routeCase">產品案列</tm-button>
			</view>
			<view class="c-row">
				<tm-row>
					<tm-col v-for="item in productList" :key="item.id" :grid="6" padding="15">
						<tm-images :src="item.cover"></tm-images>
					</tm-col>
				</tm-row>
			</view>
			<view class="c-bg" />
			<view class="c-topview">
				<view class="c-btn c-btn-mt1">
					<tm-button bgcolor="#249C13" block size="l" :height="70">開創明碼實價</tm-button>
				</view>
				<view class="c-clock">
					<tm-images :previmage="false" model="widthFix" :width="200"
						src="static/images/clock.png"></tm-images>
					<text class="c-title">免費現場度量及報</text>
					<text class="c-subtitle">為提供更精準的專業規劃，我們將安排資深設計師前往現場，免費進行丈量與查詢。</text>
				</view>
				<view class="c-clock">
					<tm-images :previmage="false" model="widthFix" :width="200"
						src="static/images/clock.png"></tm-images>
					<text class="c-title">專業查詢溝通</text>
					<text class="c-subtitle">在詳細規劃前，可先線上預約查詢與估價，我們將有專人依據您的需求安排相關服務。</text>
				</view>
				<view class="c-clock">
					<tm-images :previmage="false" model="widthFix" :width="200"
						src="static/images/clock.png"></tm-images>
					<text class="c-title">一條龍多元服務</text>
					<text class="c-subtitle">整合多元服務，包辦專屬於您的工作空間設計及地板、為您一次搞定安裝。</text>
				</view>
				<view class="c-btn c-btn-mt2">
					<tm-button bgcolor="#249C13" block size="l" :height="70">我們的客戶</tm-button>
				</view>
				<view class="c-scroll">
					<tm-scroll width="680">
						<tm-row>
							<tm-col :grid="6" v-for="(item,index) in scoreList" :key="index">
								<tm-sheet style="border: 1px solid #797979;" border :margin="[0,0]" :padding="[20,20]"
									width="320" height="450">
									<view class="c-s-content">
										<view class="mt-20">
											<tm-avatar v-if="item.avatar" :size="150" :src="item.avatar"></tm-avatar>
											<tm-avatar v-else :size="150"></tm-avatar>
										</view>
										<view class="mt-20">
											<tm-rate v-model="item.score" color="yellow" disabled></tm-rate>
										</view>
										<text class="mt-10 text-bold">{{ item.content.length > 10 ? item.content.substring(0, 7)
							: item.content }}
											<tm-helpTips v-if="item.content.length > 10" direction="top"
												:label="item.content">
												<tm-icons name="icon-gengduo"></tm-icons>
											</tm-helpTips>
										</text>
										<text class="text-bold">{{ item.name }}</text>
									</view>
								</tm-sheet>
							</tm-col>
						</tm-row>
					</tm-scroll>
				</view>
				<view class="c-footer">
					<text class="c-f-text1 text-bold">聯絡我們或索取項目報價</text>
					<text class="c-f-text2 font-13">專業鋪砌各類木地板/ 植物</text>
					<tm-button class="c-f-btn" plan size="m" :height="50" @click="routeQuote">立即報價</tm-button>
				</view>
			</view>
		</view>
		<tabbar />
	</view>
</template>

<script>
	import menubar from '@/components/menubar'
	import tabbar from '@/components/tabbar'
	import * as api from '@/api/api.js'
	import config from '@/config'

	export default {
		components: {
			menubar,
			tabbar
		},
		data() {
			return {
				companyInfo: {},
				categoryList: [],
				productList: [],
				scoreList: []
			}
		},
		mounted() {
			this.getCompanyInfo()
			this.getCategoryList()
			this.getProductList()
			this.getScoreList()
		},
		methods: {
			// 查询公司信息
			getCompanyInfo() {
				api.getCompanyConfig().then(res => {
					this.companyInfo = res.data
					this.companyInfo.logo = config.baseUrl + res.data.logo
					this.companyInfo.cover = config.baseUrl + res.data.cover
				})
			},
			// 查询首页分类
			getCategoryList() {
				api.getCategoryList({
					showIndex: "1"
				}).then(res => {
					this.categoryList = res.data
					this.categoryList.forEach(item => {
						item.cover = config.baseUrl + item.cover
					})
				})
			},
			// 查询首页产品列表
			getProductList() {
				api.getProductList({
					pageNum: 1,
					pageSize: 6,
					showIndex: "1"
				}).then(res => {
					res.rows.forEach(item => {
						item.cover = config.baseUrl + item.cover
					})
					this.productList = res.rows
				})
			},
			// 查询客户评分列表
			getScoreList() {
				api.getScoreList({
					pageNum: 1,
					pageSize: 20,
				}).then(res => {
					res.rows.forEach(item => {
						if (item.avatar) {
							item.avatar = config.baseUrl + item.avatar
						}
					})
					this.scoreList = res.rows
				})
			},
			// 跳转产品实例
			routeCase(item) {
				if (item.id) {
					getApp().globalData.categoryId = item.id
					this.$emit("changeCategory", item.id)
				} else {
					getApp().globalData.categoryId = ''
					this.$emit("changeCategory", '')
				}
				uni.switchTab({
					url: "/pages/case/index"
				});
			},
			// 跳转报价
			routeQuote() {
				uni.switchTab({
					url: "/pages/quote/index"
				});
			},
		}
	}
</script>

<style lang="scss" scoped>
	.main {
		width: 100%;
	}

	.content {

		.c-block {
			height: 50rpx;
			background-color: #3AB228;
		}

		.c-card {
			z-index: 999;
			margin-top: -180rpx;
		}

		.c-btn {
			margin-left: 20%;
			margin-right: 20%;
		}

		.c-row {
			margin: 40rpx 20rpx;
		}

		.c-bg {
			position: absolute;
			z-index: 0;
			height: 827px;
			width: 100%;
			margin-top: 50px;
			background-color: #E1DEDE;
			transform: skewY(348deg);
			overflow: hidden;
		}

		.c-topview {
			position: absolute;
			z-index: 1;

			.c-btn-mt1 {
				margin-top: 90px;
			}

			.c-clock {
				margin-top: 60rpx;
				text-align: center;

				.c-title {
					margin-top: 30rpx;
					font-weight: bold;
					display: block;
				}

				.c-subtitle {
					margin: 30rpx 60rpx;
					display: block;
				}
			}

			.c-btn-mt2 {
				margin-top: 120px;
			}

			.c-scroll {
				margin: 40rpx 40rpx;

				.c-scroll-user {}

				.c-s-content {
					display: flex;
					flex-direction: column;
					justify-content: center;
					align-items: center;
					line-height: 60rpx;
				}
			}

			.c-footer {
				height: 200px;
				background-color: #349E37;
				display: flex;
				flex-direction: column;
				justify-content: left;
				color: #FFF;
				font-size: 16px;

				.c-f-text1 {
					margin-top: 60rpx;
					margin-left: 40rpx;
				}

				.c-f-text2 {
					margin-top: 40rpx;
					margin-left: 40rpx;
				}

				.c-f-btn {
					margin-top: 20rpx;
					margin-left: 40rpx;
				}
			}
		}
	}

	/deep/ .pa-24 {
		padding: 0px 0px 12px 0px;
	}

	/deep/ .mx-32 {
		margin-left: 30px;
		margin-right: 30px;
	}

	/deep/ .my-24 {
		margin-top: 20px;
		margin-bottom: 20px;
	}

	/deep/ .border-t-1 {
		border: none;
	}
</style>