import request from '@/utils/request'

// 查询公司配置列表
export function listCompanyConfig(query) {
  return request({
    url: '/eng/companyConfig/list',
    method: 'get',
    params: query
  })
}

// 查询公司配置详细
export function getCompanyConfig(id) {
  return request({
    url: '/eng/companyConfig/' + id,
    method: 'get'
  })
}

// 新增公司配置
export function addCompanyConfig(data) {
  return request({
    url: '/eng/companyConfig',
    method: 'post',
    data: data
  })
}

// 修改公司配置
export function updateCompanyConfig(data) {
  return request({
    url: '/eng/companyConfig',
    method: 'put',
    data: data
  })
}

// 删除公司配置
export function delCompanyConfig(id) {
  return request({
    url: '/eng/companyConfig/' + id,
    method: 'delete'
  })
}
