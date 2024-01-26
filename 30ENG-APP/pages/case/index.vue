<template>
	<view>
		<menubar ref="menubar" @changeCategory="handleCategoryEvent" />
		<view>
			<z-paging ref="paging" v-model="productList" safe-area-inset-bottom use-page-scroll @query="getProductList">
				<view class="case-text text-center">
					<text class="text-bold">案例</text>
				</view>
				<view class="case-card">
					<tm-card v-for="item in productList" :key="item.id" :action-border="false" :titleBorder="false"
						:shadow="7" @click="toDetails(item)">
						<template v-slot:content="{ text }">
							<view>
								<tm-images :previmage="false" model="widthFix" :height="350"
									:src="item.cover"></tm-images>
								<view class="text-right mt-20" @click.stop="collectProdtct(item)">
									<tm-icons :size="30" :color="item.collect ? 'yellow' : 'grey'"
										:name="item.collect ? 'icon-heart-fill' : 'icon-like'"></tm-icons>
								</view>
								<view class="text-center mt-20 text-bold" style="font-size: 12px;">
									<text>{{ item.size }}</text>
									<text class="margin-left font-13">{{ item.title }}</text>
								</view>
								<view class="text-center mt-20 margin-bottom">
									<text>{{item.subtitle}}</text>
								</view>
							</view>
						</template>
					</tm-card>
				</view>
			</z-paging>
		</view>
		<occupation />
		<tabbar />
	</view>
</template>

<script>
	import menubar from '@/components/menubar'
	import tabbar from '@/components/tabbar'
	import occupation from '@/components/occupation'
	import * as api from '@/api/api.js'
	import config from '@/config'
	// 使用页面滚动时引入此mixin，用于监听和处理onPullDownRefresh等页面生命周期方法(如果全局引入了，就不要这一步，全局引入示例见main.js)
	import ZPMixin from '@/uni_modules/z-paging/components/z-paging/js/z-paging-mixin'

	export default {
		// 注意这一步不要漏掉，必须注册mixins(如果全局引入了，就不要这一步，全局引入示例见main.js)
		mixins: [ZPMixin],
		components: {
			menubar,
			tabbar,
			occupation
		},
		data() {
			return {
				productList: [],
				categoryId: ''
			}
		},
		onShow() {
			this.categoryId = getApp().globalData.categoryId
			if (this.categoryId) {
				this.$refs.paging.reload();
			}
		},
		mounted() {},
		methods: {
			// 查询产品列表
			getProductList(pageNum, pageSize) {
				api.getProductList({
					pageNum: pageNum,
					pageSize: pageSize,
					categoryId: this.categoryId
				}).then(res => {
					const list = res.rows
					list.forEach(item => {
						item.cover = config.baseUrl + item.cover
					})
					this.$refs.paging.complete(list);
				}).catch(res => {
					this.$refs.paging.complete(false);
				})
			},
			handleCategoryEvent(data) {
				this.categoryId = data;
				this.$refs.paging.reload();
			},
			// 查看详情
			toDetails(product) {
				uni.navigateTo({
					url: "/pages/case/details?id=" + product.id
				})
			},
			// 收藏
			collectProdtct(product) {
				if (product.collect) {
					api.cancelCollect({
						productId: product.id
					}).then(res => {
						uni.$tm.toast("已取消收藏")
						this.$refs.paging.refresh();
					})
				} else {
					api.addCollect({
						productId: product.id
					}).then(res => {
						uni.$tm.toast("已收藏")
						this.$refs.paging.refresh();
					})
				}
				this.getProductList()
			}
		}
	}
</script>

<style lang="scss">
	.case-text {
		margin-top: 60rpx;
		font-size: 17px;
	}

	.case-card {
		margin: 0 10%;
	}
</style>