<template>
	<view>
		<menubar ref="menubar" />
		<view>
			<view class="quote-text text-center">
				<text class="text-bold">報價</text>
				<view class="c-s-content">
					<tm-form @submit="submit" ref="formData">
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
									<tm-checkbox :name="item.id" v-for="(item, index) in productList" :key="index"
										v-model="productList[index].category" color="grey" :size="26" :round="0"
										:label="item.title"></tm-checkbox>
								</tm-groupcheckbox>
							</view>

							<tm-calendar :default-value.sync="formData.decorationDate" style="display: block;">
								<tm-input name="decorationDate" :vertical="true" required disabled title="3. 裝修日期"
									:value="obTDecorationDate(formData.decorationDate)" border-color="grey-lighten-1"
									suffix-icon="icon-calendar-alt"></tm-input>
							</tm-calendar>

							<tm-pickers :default-value.sync="formData.decorationPriceObject" rang-key="dictLabel"
								:list="decorationPriceOptions">
								<tm-input name="decorationPriceObject" :vertical="true" required disabled
									title="4. 裝修預算" input-type="text"
									:value="obTDecorationPrice(formData.decorationPriceObject)"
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
		<occupation />
		<tabbar />
		<!-- 评价弹窗 -->
		<tm-dialog confirmText="確認" showCancel v-model="showScore" theme="split" title="報價成功,請給予評分"
			@confirm="confirmScore" @cancel="cancelScore" disabled>
			<template v-slot:default="{}">
				<view>
					<tm-rate v-model="scoreForm.score" color="yellow" show-num></tm-rate>
				</view>
				<view class="margin-top">
					<tm-input v-model="scoreForm.content" input-type="textarea" required :maxlength="30" :height="120"
						:border-bottom="false" :round="10" placeholder="評價內容" bg-color="grey-lighten-5"
						clear></tm-input>
				</view>
			</template>
		</tm-dialog>
	</view>
</template>

<script>
	import menubar from '@/components/menubar'
	import tabbar from '@/components/tabbar'
	import occupation from '@/components/occupation'
	import * as api from '@/api/api.js'
	import * as dict from '@/api/system/dict/data.js'
	import config from '@/config'

	export default {
		components: {
			menubar,
			tabbar,
			occupation
		},
		data() {
			return {
				formData: {},
				categoryOptions: [], // 分类
				decorationPriceOptions: [], // 装修预算
				productList: [], // 产品列表
				showScore: false, // 显示评分
				scoreForm: {},
			}
		},
		mounted() {
			this.getCategoryList()
			this.getDicts()
		},
		methods: {
			// 查询分类
			getCategoryList() {
				api.getCategoryList().then(res => {
					this.categoryOptions = res.data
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
					return
				}
				if (this.formData.categoryCheckedList.length === 0) {
					uni.$tm.toast("请填写必填项。")
				}
				this.formData.categoryId = this.formData.category[0].id
				this.formData.productId = this.formData.categoryCheckedList.map(m => m.value).join(",")
				this.formData.decorationPrice = this.formData.decorationPriceObject[0].dictLabel
				// console.log(this.formData)
				// 创建报价
				api.createQuote(this.formData).then(res => {
					this.formData = {}
					uni.$tm.toast("報價成功")
					setTimeout(() => {
						this.showScore = true
					}, 1000)
				}).catch(() => {
					this.formData = {}
					uni.$tm.toast("報價失敗")
				})
			},
			// 提价评价
			confirmScore() {
				if (!this.scoreForm.score) {
					uni.$tm.toast("請選擇評分")
					return
				}
				if (!this.scoreForm.content) {
					uni.$tm.toast("請輸入評價")
					return
				}
				api.addScore(this.scoreForm).then(res => {
					this.scoreForm = {}
					uni.$tm.toast("評價成功")
				}).catch(() => {
					this.scoreForm = {}
					uni.$tm.toast("評價失敗")
				})
				this.showScore = false
			},
			// 取消评价
			cancelScore() {
				this.scoreForm = {}
				this.showScore = false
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