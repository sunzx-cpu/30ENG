<template>
	<view>
		<tm-bottomnavigation icon-color-grey="grey" bg-theme="black" position="bottom" icon-color="white"
			:list="tabList" :safe="false"></tm-bottomnavigation>
	</view>
</template>

<script>
	export default {
		name: "tabbar",
		data() {
			return {
				tabList: [{
						iconSize: 36,
						icon: 'icon-home',
						value: 'Home',
						path: "/pages/index"
					},
					{
						iconSize: 36,
						icon: 'icon-news',
						value: '案例',
						path: "/pages/case/index"
					},
					{
						iconSize: 36,
						icon: 'icon-like',
						value: '報價',
						path: "/pages/quote/index"
					},
					{
						iconSize: 36,
						icon: 'icon-user',
						value: 'Profile',
						path: "/pages/contact/index"
					}
				],
			};
		},
		methods: {}
	}
</script>

<style>

</style>