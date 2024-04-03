<template>
	<view>
		<tm-menubars title="" :showback="false" color="white" :auto-selected="false">
			<template v-slot:left="data">
				<view class="left-menu">
					<tm-icons :size="48" name="icon-menu" @click="openLeftMenu"></tm-icons>
				</view>
			</template>
			<template v-slot:default>
				<tm-images :previmage="false" :height="80" :src="companyInfo.logo"></tm-images>
			</template>
			<template v-slot:right>
				<view class="right-menu">
					<tm-icons :size="34" name="icon-shoppingcart" @click="openRightMenu"></tm-icons>
				</view>
			</template>
		</tm-menubars>

		<tm-poup v-model="showLeftMenu" :position="pos" width="500">
			<view class="pop-content text-center">
				<tm-avatar :size="180" :src="$store.state.user.avatar || '/static/avatar.png'"></tm-avatar>
				<view class="pop-text1 text-bold">
					<text>{{ $store.state.user.name }}</text>
				</view>
				<view class="pop-text2 text-bold">
					<text>{{ $store.state.user.phonenumber }}</text>
				</view>
				<view class="pop-divider">
					<tm-divider></tm-divider>
				</view>
				<view>
					<tm-listitem v-for="(item, index) in listItem" :key="index" class-style="listitem-text"
						:title="item.title" :left-icon="item.leftIcon" show-left-icon left-icon-color="green"
						:margin="listMargin" :shadow="0" right-icon="" :font-size="listFontSize"
						@click="clickListItem(item)"></tm-listitem>
				</view>
				<view class="margin-left-lg margin-right-lg margin-top-lg">
					<view v-if="$getToken()">
						<tm-button bgcolor="#249C13" block size="l" :height="70" @click="handleLogout">退出登錄</tm-button>
						<view class="margin-top-sm">
							<tm-button block size="l" :height="70" @click="handleDeleteUser">賬戶註銷</tm-button>
						</view>
					</view>
					<tm-button bgcolor="#249C13" block size="l" :height="70" @click="handleLogin" v-else>登錄</tm-button>
				</view>
			</view>
		</tm-poup>
	</view>
</template>

<script>
	import * as api from '@/api/api.js'
	import config from '@/config'

	export default {
		name: "menubar",
		data() {
			return {
				companyInfo: {},
				showLeftMenu: false,
				pos: 'left',
				listItem: [{
					title: "關於我們",
					leftIcon: "icon-info-circle-fill",
					path: "/pages/about/index",
					type: "navigateTo"
				}, {
					title: "產品",
					leftIcon: "icon-box-fill",
					path: "/pages/case/index",
					type: "switchTab"
				}, {
					title: "聯絡我們",
					leftIcon: "icon-user-group-fill",
					path: "/pages/contact/index",
					type: "switchTab"
				}],
				listMargin: [0, 32],
				listFontSize: 28,
			};
		},
		mounted() {
			this.getCompanyInfo()
			this.getCategoryList()
		},
		methods: {
			// 查询公司信息
			getCompanyInfo() {
				api.getCompanyConfig().then(res => {
					this.companyInfo = res.data
					this.companyInfo.logo = config.baseUrl + res.data.logo
				})
			},
			// 查询分类
			getCategoryList() {
				api.getCategoryList().then(res => {
					let categoryOptions = res.data
					let items = []
					categoryOptions.forEach(item => {
						let category = {
							title: item.name,
							leftIcon: item.icon,
							path: "/pages/case/index",
							type: "switchTab",
							value: item.id
						}
						items.push(category)
					})
					this.listItem.splice(1, 0, ...items)
				})
			},
			openLeftMenu() {
				this.showLeftMenu = true
			},
			openRightMenu() {
				uni.switchTab({
					url: "/pages/quote/index"
				});
			},
			handleLogout() {
				this.$modal.confirm('確定退出系統嗎？').then(() => {
					this.$store.dispatch('LogOut').then(() => {
						this.$tab.reLaunch('/pages/login')
					})
				})
			},
			handleLogin() {
				this.$tab.reLaunch('/pages/login')
			},
			clickListItem(item) {
				if (item.type === 'switchTab') {
					if (item.value) {
						getApp().globalData.categoryId = item.value
						this.$emit("changeCategory", item.value)
					}
					uni.switchTab({
						url: item.path
					});
				}
				if (item.type === 'navigateTo') {
					uni.navigateTo({
						url: item.path
					})
				}
				this.showLeftMenu = false
			},
			// 账户注销
			handleDeleteUser() {
				this.$modal.confirm('確定註銷賬戶嗎？').then(() => {
					api.deleteUser().then(res => {
						uni.$tm.toast("賬戶已註銷")
						setTimeout(() => {
							this.$store.dispatch('LogOut').then(() => {
								this.$tab.reLaunch('/pages/login')
							})
						}, 1000);
					})
				})
			}
		}
	}
</script>

<style lang="scss">
	.left-menu {
		margin-left: 40rpx;
	}

	.right-menu {
		margin-right: 40rpx;
	}

	.pop-content {
		margin-top: 80rpx;

		.pop-text1 {
			color: #0A0A0A;
			font-size: 18px;
			margin-top: 40rpx;
		}

		.pop-text2 {
			color: #ABAFB3;
			font-size: 15px;
			margin-top: 10rpx;
		}

		.pop-divider {
			margin: 40rpx 0;
		}
	}
</style>