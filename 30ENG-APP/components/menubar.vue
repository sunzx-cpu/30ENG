<template>
	<view>
		<tm-menubars title="" :showback="false" color="white">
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
					<tm-icons :size="34" name="icon-shoppingcart"></tm-icons>
				</view>
			</template>
		</tm-menubars>

		<tm-poup v-model="showLeftMenu" :position="pos" width="500">
			<view class="pop-content text-center">
				<tm-avatar :size="180" :src="$store.state.user.avatar"></tm-avatar>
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
					<tm-listitem v-for="item in listItem" class-style="listitem-text" :title="item.title"
						:left-icon="item.leftIcon" show-left-icon left-icon-color="green" :margin="listMargin"
						:shadow="0" right-icon="" :font-size="listFontSize" :open-type="item.openType" :url="item.url"
						@click="clickListItem(item)"></tm-listitem>
				</view>
				<view class="margin-left-lg margin-right-lg margin-top-lg">
					<tm-button bgcolor="#249C13" block size="l" :height="70" @click="handleLogout">退出登錄</tm-button>
				</view>
			</view>
		</tm-poup>
	</view>
</template>

<script>
	import {
		getCompanyConfig
	} from '@/api/api.js'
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
					openType: "switchTab",
					url: "/pages/mine/index"
				}, {
					title: "地板介紹",
					leftIcon: "icon-layergroup-fill",
					openType: "",
					url: ""
				}, {
					title: "無土植物綠化系統",
					leftIcon: "icon-aligncenter-fill",
					openType: "",
					url: ""
				}, {
					title: "產品",
					leftIcon: "icon-box-fill",
					openType: "",
					url: ""
				}, {
					title: "聯絡我們",
					leftIcon: "icon-user-group-fill",
					openType: "switchTab",
					url: "/pages/mine/index"
				}],
				listMargin: [0, 32],
				listFontSize: 28,
			};
		},
		mounted() {
			this.getCompanyInfo()
		},
		methods: {
			// 查询公司信息
			getCompanyInfo() {
				getCompanyConfig().then(res => {
					this.companyInfo = res.data
					this.companyInfo.logo = config.baseUrl + res.data.logo
				})
			},
			openLeftMenu() {
				this.showLeftMenu = true
			},
			handleLogout() {
				this.$modal.confirm('確定註銷並退出系統嗎？').then(() => {
					this.$store.dispatch('LogOut').then(() => {
						this.$tab.reLaunch('/pages/index')
					})
				})
			},
			clickListItem(listItem) {
				this.showLeftMenu = false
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