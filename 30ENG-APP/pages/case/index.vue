<template>
	<view>
		<menubar ref="menubar" />
		<z-paging ref="paging" v-model="productList" use-page-scroll show-loading-more-when-reload
			@query="getProductList">
			<view class="case-text text-center">
				<text class="text-bold">案例</text>
			</view>
			<view class="case-card">
				<tm-card v-for="item in productList" :key="item.id" :action-border="false" :titleBorder="false"
					:shadow="7">
					<template v-slot:content="{ text }">
						<view>
							<tm-images :previmage="false" model="widthFix" :height="350" :src="item.cover"></tm-images>
							<view class="text-right mt-20">
								<tm-icons :size="30" color="grey" name="icon-like" @click="collectProdtct"></tm-icons>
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
				productList: [],
			}
		},
		mounted() {},
		methods: {
			// 查询产品列表
			getProductList(pageNum, pageSize) {
				api.getProductList({
					pageNum: pageNum,
					pageSize: pageSize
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
			// 收藏
			collectProdtct() {
				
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