import upload from '@/utils/upload'
import request from '@/utils/request'

// 获取公司配置详细信息
export function getCompanyConfig() {
  return request({
    url: '/eng/companyConfig/1',
    method: 'get'
  })
}

// 查询产品分类列表
export function getCategoryList(data) {
  return request({
    url: '/eng/category/list',
    method: 'get',
	params: data
  })
}

// 查询产品列表
export function getProductList(data) {
  return request({
    url: '/eng/product/list',
    method: 'get',
	params: data
  })
}

// 查询产品详情
export function getProductInfo(id) {
  return request({
    url: '/eng/product/' + id,
    method: 'get'
  })
}

// 加入收藏
export function addCollect(data) {
  return request({
    url: '/eng/productCollect/addCollect',
    method: 'post',
	data: data
  })
}

// 取消收藏
export function cancelCollect(data) {
  return request({
    url: '/eng/productCollect/cancelCollect',
    method: 'post',
	data: data
  })
}