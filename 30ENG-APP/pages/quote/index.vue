<template>
	<view>
		<menubar ref="menubar" />
		<view>
			<view class="quote-text text-center">
				<text class="text-bold">報價</text>
				<view class="c-s-content">
					<tm-form @submit="submit" ref="formData" @request="success" method="post">
						<tm-sheet style="border: 1px solid #797979;" border :margin="[30,30]" :padding="[20,20]">
							<tm-pickers :default-value.sync="formData.category" rang-key="name" :list="categoryOptions"
								@confirm="confirmCategory">
								<tm-input name="category" :vertical="true" required disabled title="1. 服務分類"
									input-type="text" :value="obTCategory(formData.category)"
									border-color="grey-lighten-1" suffix-icon="icon-angle-right"></tm-input>
							</tm-pickers>

							<view class="text-left margin-left">
								<uni-view data-v-3b4f5966=""
									class="tm-input-left flex-start flex-shrink pb-24"><!----><uni-view
										data-v-3b4f5966="" class="d-inline-block   text-grey-darken-4"
										style="font-size: 14px;">
										<uni-text data-v-3b4f5966="" class="text-red">
											<span>*</span>
										</uni-text>2. 服務選項 (可多選)</uni-view>
								</uni-view>
								<tm-groupcheckbox @change="changeCheckbox">
									<tm-checkbox v-for="(item, index) in productList" :key="index"
										v-model="productList[index].category" color="grey" :size="26" :round="0"
										:label="item.title"></tm-checkbox>
								</tm-groupcheckbox>
							</view>

							<tm-calendar :default-value.sync="formData.decorationDate" style="display: block;">
								<tm-input name="decorationDate" :vertical="true" required disabled title="3. 裝修日期"
									:value="obTDecorationDate(formData.decorationDate)" border-color="grey-lighten-1"
									suffix-icon="icon-calendar-alt"></tm-input>
							</tm-calendar>

							<tm-pickers :default-value.sync="formData.decorationPrice" rang-key="dictLabel"
								:list="decorationPriceOptions">
								<tm-input name="decorationPrice" :vertical="true" required disabled title="4. 裝修預算"
									input-type="text" :value="obTDecorationPrice(formData.decorationPrice)"
									border-color="grey-lighten-1" suffix-icon="icon-angle-right"></tm-input>
							</tm-pickers>

							<tm-input name="unitSize" :vertical="true" required title="5. 單位呎數" input-type="text"
								v-model="formData.unitSize" suffix="呎" border-color="grey-lighten-1"></tm-input>

							<tm-input name="homeName" :vertical="true" required title="6. 屋苑名稱" input-type="text"
								v-model="formData.homeName" border-color="grey-lighten-1"></tm-input>

							<tm-input name="specialRequirements" :vertical="true" required title="7. 特別要求"
								input-type="textarea" v-model="formData.specialRequirements"
								border-color="grey-lighten-1" :height="220"></tm-input>
						</tm-sheet>
						<tm-button class="margin-lg" block size="l" navtie-type="form">提交</tm-button>
					</tm-form>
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
	import * as dict from '@/api/system/dict/data.js'
	import config from '@/config'

	export default {
		components: {
			menubar,
			tabbar
		},
		data() {
			return {
				formData: {},
				categoryOptions: [], // 分类
				decorationPriceOptions: [], // 装修预算
				productList: [], // 产品列表
			}
		},
		mounted() {
			this.getCategoryList()
			this.getDicts()
		},
		methods: {
			// 查询分类
			getCategoryList() {
				api.getCategoryList({
					pageNum: 1,
					pageSize: 100,
				}).then(res => {
					this.categoryOptions = res.rows
				})
			},
			// 根据分类查询产品列表
			getProductList(categoryId) {
				api.getProductList({
					pageNum: 1,
					pageSize: 100,
					categoryId: categoryId
				}).then(res => {
					this.productList = res.rows
					this.productList.forEach(item => {
						item.checked = false
					})
				})
			},
			// 点击服务分类
			confirmCategory(category) {
				this.getProductList(category[0].data.id)
			},
			// 选择服务选项
			changeCheckbox(slectedlist) {
				this.formData.categoryCheckedList = slectedlist
			},
			// 查询装修预算列表
			getDicts() {
				dict.getDicts("decoration_price").then(res => {
					this.decorationPriceOptions = res.data
				})
			},
			// 格式化分类数据
			obTCategory(o) {
				if (Array.isArray(o)) {
					if (o.length.length === 0) return "";
					return o[0].name || ""
				}
				return ''
			},
			// 格式化装修日期数据
			obTDecorationDate(o) {
				if (o) {
					return o
				}
				return ''
			},
			// 格式化装修预算数据
			obTDecorationPrice(o) {
				if (Array.isArray(o)) {
					if (o.length.length === 0) return "";
					return o[0].dictLabel || ""
				}
				return ''
			},
			submit(e) {
				//e为false表示校验未通过。否则为数据集合对象数据。
				if (e === false) {
					uni.$tm.toast("请填写必填项。")
				}
				if (this.formData.categoryCheckedList.length === 0) {
					uni.$tm.toast("请填写必填项。")
				}
				console.log(this.formData)
			},
			//当前使用自动验证提交数据到服务器时，提交后，会触发此request事件，下面 的e是服务器返回的数据。
			success(e) {
				//提交成功 。
				uni.$tm.toast(e.msg)
			}
		}
	}
</script>

<style lang="scss">
	.quote-text {
		margin-top: 60rpx;
		font-size: 17px;
	}
</style>