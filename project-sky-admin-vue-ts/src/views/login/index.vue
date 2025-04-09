<template >
  <div class="login">
    
    <div class="login-box">
      <img src="@/assets/login/login-l.png" alt="" />
      <div class="login-form">
        <el-form ref="loginForm" :model="loginForm" :rules="loginRules">
          <div class="login-form-title">
            <img
              src="@/assets/login/icon_logo.png"
              style="width: 280px; height: 110px"
              alt=""
            />
            <!-- <span class="title-label">吃货雷达</span> -->
          </div>
          <el-form-item prop="username">
            <el-input
              v-model="loginForm.username"
              type="text"
              auto-complete="off"
              placeholder="账号"
              prefix-icon="iconfont icon-user"
            />
          </el-form-item>
          <el-form-item prop="password">
            <el-input
              v-model="loginForm.password"
              type="password"
              placeholder="密码"
              prefix-icon="iconfont icon-lock"
              @keyup.enter.native="handleLogin"
            />
          </el-form-item>
          <el-form-item style="width: 100%">
            <el-button
              :loading="loading"
              class="login-btn"
              size="medium"
              type="primary"
              style="width: 100%"
              @click.native.prevent="handleLogin"
            >
              <span v-if="!loading">登录</span>
              <span v-else>登录中...</span>
            </el-button>
          </el-form-item>
        </el-form>
      </div>
    </div>
  </div>
</template>

<script lang="ts">
import { Component, Vue, Watch } from 'vue-property-decorator'
import { Route } from 'vue-router'
import { Form as ElForm, Input } from 'element-ui'
import { UserModule } from '@/store/modules/user'
import { isValidUsername } from '@/utils/validate'

@Component({
  name: 'Login',
})
export default class extends Vue {
  private validateUsername = (rule: any, value: string, callback: Function) => {
    if (!value) {
      callback(new Error('请输入用户名'))
    } else {
      callback()
    }
  }
  private validatePassword = (rule: any, value: string, callback: Function) => {
    if (value.length < 6) {
      callback(new Error('密码必须在6位以上'))
    } else {
      callback()
    }
  }
  private loginForm = {
    username: 'admin',
    password: '123456',
  } as {
    username: String
    password: String
  }

  loginRules = {
    username: [{ validator: this.validateUsername, trigger: 'blur' }],
    password: [{ validator: this.validatePassword, trigger: 'blur' }],
  }
  private loading = false
  private redirect?: string

  @Watch('$route', { immediate: true })
  private onRouteChange(route: Route) {}

  // 登录
  private handleLogin() {
    ;(this.$refs.loginForm as ElForm).validate(async (valid: boolean) => {
      if (valid) {
        this.loading = true
        await UserModule.Login(this.loginForm as any)
          .then((res: any) => {
            if (String(res.code) === '1') {
              this.$router.push('/')
            } else {
              // this.$message.error(res.msg)
              this.loading = false
            }
          })
          .catch(() => {
            // this.$message.error('用户名或密码错误！')
            this.loading = false
          })
      } else {
        return false
      }
    })
  }
}
</script>

<style lang="scss">
.login {
  position: relative;
  height: 100vh;
  // 新增flex布局实现居中（推荐方案）
  display: flex;
  justify-content: center; // 水平居中
  align-items: center;      // 垂直居中

  background: {
    image: url('~@/assets/login/login_back.png');
    size: cover;    // 背景图自适应容器
    position: center; // 居中显示
    repeat: no-repeat; // 禁止重复
    
  }

  .login-box {
    width: 900px;
    height: 520px;
    border-radius: 20px;
    box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
    display: flex;
    overflow: hidden;
    background-color: white;
    opacity: 0.6;

    img {
      width: 60%;
      height: 100%;
      object-fit: cover; // 防止变形
    }

    .login-form {
      width: 40%;
      padding: 40px;
      background-color: #fff6fc; // 柔粉底
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;

      .el-form {
        width: 100%;
      }

      .login-form-title {
        margin-bottom: 40px;
        img {
          width: 160px;
        }
      }

      .el-form-item {
        margin-bottom: 25px;
      }

      .el-input__inner {
        border-radius: 12px;
        border: 1px solid #ccc;
        padding-left: 36px;
        height: 40px;
        font-size: 14px;
        background-color: #ffffffee;
        &:focus {
          border-color: #74aefc;
        }
      }

      .el-input__prefix {
        color: #74aefc;
      }

      .login-btn {
        width: 100%;
        border-radius: 20px;
        padding: 12px 0;
        background-color: #74aefc;
        color: white;
        font-size: 14px;
        font-weight: bold;
        transition: background-color 0.3s ease;
        &:hover {
          background-color: #5091f9;
        }
      }
    }
  }
}

</style>
