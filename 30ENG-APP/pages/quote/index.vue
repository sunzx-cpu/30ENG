<template>
	<view>
		<menubar ref="menubar" />
		<view></view>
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
				
			}
		},
		methods: {
			
		}
	}
</script>

<style>

</style>
