<template>
	<view>
		<!-- <menubar ref="menubar" /> -->
		<view class="mine-map">
			<!-- <tm-images src="static/images/map.png"></tm-images> -->
			<map style="width: 100%; height: 200px;" :latitude="latitude" :longitude="longitude" :show-location='true'
				:markers="covers">
			</map>
		</view>
		<view class="mine-contact">
			<view class="margin-left-lg margin-right-lg padding-top-lg">
				<text class="mine-contact-text">FREQUENTLY ASKED QUESTIONS CONTACT US</text>
			</view>
			<view class="margin-left-lg margin-right-lg margin-top-lg flex">
				<tm-icons :size="45" name="/static/images/phone.png"></tm-icons>
				<text class="margin-left-sm">電話/ Whatsapp: {{companyInfo.phone}}</text>
			</view>
			<view class="margin-left-lg margin-right-lg margin-top-lg flex">
				<tm-icons :size="45" name="/static/images/email.png"></tm-icons>
				<text class="margin-left-sm">電郵: {{companyInfo.email}}</text>
			</view>
			<view class="margin-left-lg margin-right-lg margin-top-lg flex">
				<tm-icons :size="45" name="/static/images/businessHours.png"></tm-icons>
				<text class="margin-left-sm">營業時間: {{companyInfo.businessHours}}</text>
			</view>
			<view class="margin-left-lg margin-right-lg margin-top-lg padding-bottom-lg flex">
				<tm-icons :size="45" name="/static/images/address.png"></tm-icons>
				<text class="margin-left-sm">地址: {{companyInfo.address}}</text>
			</view>
		</view>
		<view class="mine-send">
			<view class="margin-left margin-bottom-sm mine-send-title">
				<text>SEND US AN EMAIL</text>
			</view>
			<tm-form @submit="sendEmail" ref="formData">
				<view>
					<tm-input name="firstName" required v-model="formData.firstName" :border-bottom="false"
						:vertical="true" title="First Name" border-color="grey-lighten-1" :round="10" :height="50"
						placeholder=""></tm-input>
				</view>
				<view>
					<tm-input name="lastName" required v-model="formData.lastName" :border-bottom="false"
						:vertical="true" title="Last Name" border-color="grey-lighten-1" :round="10" :height="50"
						placeholder=""></tm-input>
				</view>
				<view>
					<tm-input name="email" required v-model="formData.email" :border-bottom="false" :vertical="true"
						title="Email" border-color="grey-lighten-1" :round="10" :height="50" placeholder=""></tm-input>
				</view>
				<view>
					<tm-input name="content" required v-model="formData.content" input-type="textarea"
						:border-bottom="false" :vertical="true" title="Your Message" border-color="grey-lighten-1"
						:round="6" :height="220" placeholder=""></tm-input>
				</view>
				<view class="margin-left-lg margin-right-lg margin-top-lg">
					<tm-button size="n" :width="240" :height="70" navtie-type="form">提交</tm-button>
				</view>
			</tm-form>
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

	export default {
		components: {
			menubar,
			tabbar,
			occupation
		},
		data() {
			return {
				companyInfo: {},
				listMargin: [0, 32],
				listFontSize: 28,
				formData: {},
				// 地图
				id: 0, // 使用 marker点击事件 需要填写id
				title: 'map',
				latitude: 22.300382,
				longitude: 114.179425,
				covers: [{
					latitude: 22.300382,
					longitude: 114.179425,
					iconPath: '/static/location.png',
					callout: {
						content: '',
						display: 'ALWAYS',
						padding: 5,
						borderWidth: 1,
						borderRadius: 4
					}
				}]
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
					this.covers[0].callout.content = this.companyInfo.address
				})
			},
			// 留言
			sendEmail(e) {
				//e为false表示校验未通过。否则为数据集合对象数据。
				if (e === false) {
					uni.$tm.toast("请填写必填项。")
					return
				}
				api.addMessage(e).then(res => {
					uni.$tm.toast("留言成功")
					this.formData = {}
				}).catch(() => {
					this.formData = {}
					uni.$tm.toast("留言失敗")
				})
			}
		}
	}
</script>

<style lang="scss">
	.mine-map {
		margin: 20rpx;
		height: 200px;
	}

	.mine-contact {
		background-color: #EDE8E8;
		width: 100%;
		padding: 0 25rpx;

		.mine-contact-text {
			font-size: 18px;
			font-weight: 300;
		}
	}

	.mine-send {
		margin: 35rpx 35rpx 0;

		.mine-send-title {
			font-size: 13px;
			font-weight: bold;
		}
	}
</style>