import request from '@/utils/request'

// 查询收藏列表
export function listProductCollect(query) {
  return request({
    url: '/eng/productCollect/list',
    method: 'get',
    params: query
  })
}

// 查询收藏详细
export function getProductCollect(id) {
  return request({
    url: '/eng/productCollect/' + id,
    method: 'get'
  })
}

// 新增收藏
export function addProductCollect(data) {
  return request({
    url: '/eng/productCollect',
    method: 'post',
    data: data
  })
}

// 修改收藏
export function updateProductCollect(data) {
  return request({
    url: '/eng/productCollect',
    method: 'put',
    data: data
  })
}

// 删除收藏
export function delProductCollect(id) {
  return request({
    url: '/eng/productCollect/' + id,
    method: 'delete'
  })
}
