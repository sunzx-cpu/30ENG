import upload from '@/utils/upload'
import request from '@/utils/request'

// 获取公司配置详细信息
export function getCompanyConfig() {
  return request({
    url: '/app/api/getCompanyConfig/1',
    method: 'get'
  })
}

// 查询产品分类列表
export function getCategoryList(data) {
  return request({
    url: '/app/api/getCategoryList',
    method: 'get',
	params: data
  })
}

// 查询产品列表
export function getProductList(data) {
  return request({
    url: '/app/api/getProductList',
    method: 'get',
	params: data
  })
}

// 查询产品详情
export function getProductInfo(id) {
  return request({
    url: '/app/api/getProductInfo/' + id,
    method: 'get'
  })
}

// 加入收藏
export function addCollect(data) {
  return request({
    url: '/app/api/addCollect',
    method: 'post',
	data: data
  })
}

// 取消收藏
export function cancelCollect(data) {
  return request({
    url: '/app/api/cancelCollect',
    method: 'post',
	data: data
  })
}

// 添加留言
export function addMessage(data) {
  return request({
    url: '/app/api/addMessage',
    method: 'post',
	data: data
  })
}

// 创建报价
export function createQuote(data) {
  return request({
    url: '/app/api/createQuote',
    method: 'post',
	data: data
  })
}

// 添加评分
export function addScore(data) {
  return request({
    url: '/app/api/addScore',
    method: 'post',
	data: data
  })
}

// 查询评分列表
export function getScoreList() {
  return request({
    url: '/app/api/getScoreList',
    method: 'get'
  })
}

// 账户注销
export function deleteUser() {
  return request({
    url: '/app/api/deleteUser',
    method: 'get'
  })
}