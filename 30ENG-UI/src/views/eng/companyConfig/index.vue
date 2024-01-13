<template>
  <div class="app-container">
    <el-form ref="form" inline :model="form" :rules="rules" label-width="80px">
      <el-form-item label="名称" prop="name">
        <el-input v-model="form.name" placeholder="请输入名称" />
      </el-form-item>
      <el-form-item label="logo" prop="logo">
        <image-upload v-model="form.logo" :limit="1" />
      </el-form-item>
      <el-form-item label="封面" prop="cover">
        <image-upload v-model="form.cover" :limit="1" />
      </el-form-item>
      <el-form-item label="轮播图" prop="carousel">
        <image-upload v-model="form.carousel" :limit="3" />
      </el-form-item>
      <el-form-item label="电话" prop="phone">
        <el-input v-model="form.phone" placeholder="请输入电话" />
      </el-form-item>
      <el-form-item label="电邮" prop="email">
        <el-input v-model="form.email" placeholder="请输入电邮" />
      </el-form-item>
      <el-form-item label="营业时间" prop="businessHours">
        <el-input v-model="form.businessHours" placeholder="请输入营业时间" />
      </el-form-item>
      <el-form-item label="地址" prop="address">
        <el-input type="textarea" v-model="form.address" placeholder="请输入地址" />
      </el-form-item>
      <el-form-item label="经度" prop="lng">
        <el-input v-model="form.lng" placeholder="请输入经度" />
      </el-form-item>
      <el-form-item label="纬度" prop="lat">
        <el-input v-model="form.lat" placeholder="请输入纬度" />
      </el-form-item>
      <el-form-item label="介绍">
        <editor v-model="form.intro" :min-height="192" />
      </el-form-item>
    </el-form>
    <div slot="footer" class="dialog-footer" style="text-align: center;">
      <el-button type="primary" @click="submitForm">确 定 修 改</el-button>
    </div>
  </div>
</template>

<script>
import { getCompanyConfig, addCompanyConfig, updateCompanyConfig } from "@/api/eng/companyConfig";

export default {
  name: "CompanyConfig",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        name: [
          { required: true, message: "名称不能为空", trigger: "blur" }
        ],
        logo: [
          { required: true, message: "logo不能为空", trigger: "blur" }
        ],
        cover: [
          { required: true, message: "封面不能为空", trigger: "blur" }
        ],
        carousel: [
          { required: true, message: "轮播图不能为空", trigger: "blur" }
        ],
        intro: [
          { required: true, message: "介绍不能为空", trigger: "blur" }
        ],
        phone: [
          { required: true, message: "电话不能为空", trigger: "blur" }
        ],
        email: [
          { required: true, message: "电邮不能为空", trigger: "blur" }
        ],
        businessHours: [
          { required: true, message: "营业时间不能为空", trigger: "blur" }
        ],
        address: [
          { required: true, message: "地址不能为空", trigger: "blur" }
        ],
        lng: [
          { required: true, message: "经度不能为空", trigger: "blur" }
        ],
        lat: [
          { required: true, message: "纬度不能为空", trigger: "blur" }
        ],
      }
    };
  },
  created() {
    this.getInfo();
  },
  methods: {
    /** 查询公司配置列表 */
    getInfo() {
      this.loading = true;
      getCompanyConfig(1).then(response => {
        this.form = response.data;
        this.loading = false;
      });
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        name: null,
        logo: null,
        cover: null,
        carousel: null,
        intro: null,
        phone: null,
        email: null,
        businessHours: null,
        address: null,
        lng: null,
        lat: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null
      };
      this.resetForm("form");
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          updateCompanyConfig(this.form).then(response => {
            this.$modal.msgSuccess("修改成功");
            this.getInfo();
          });
        }
      });
    },
  }
};
</script>
