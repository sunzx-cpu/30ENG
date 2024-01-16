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