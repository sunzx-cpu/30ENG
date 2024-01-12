import request from '@/utils/request'

// 查询报价列表
export function listQuoteOrder(query) {
  return request({
    url: '/eng/quoteOrder/list',
    method: 'get',
    params: query
  })
}

// 查询报价详细
export function getQuoteOrder(id) {
  return request({
    url: '/eng/quoteOrder/' + id,
    method: 'get'
  })
}

// 新增报价
export function addQuoteOrder(data) {
  return request({
    url: '/eng/quoteOrder',
    method: 'post',
    data: data
  })
}

// 修改报价
export function updateQuoteOrder(data) {
  return request({
    url: '/eng/quoteOrder',
    method: 'put',
    data: data
  })
}

// 删除报价
export function delQuoteOrder(id) {
  return request({
    url: '/eng/quoteOrder/' + id,
    method: 'delete'
  })
}
