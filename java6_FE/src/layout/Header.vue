<script setup>
import { ref, onMounted } from "vue"
import { useRouter } from "vue-router"

const router = useRouter()

const isLoggedIn = ref(false)
const role = ref("")

const syncAuth = () => {
  isLoggedIn.value = !!localStorage.getItem("token")
  role.value = localStorage.getItem("role") || ""
}

onMounted(() => {
  syncAuth()
  router.afterEach(() => syncAuth())
})

const logout = () => {
  localStorage.removeItem("token")
  localStorage.removeItem("role")
  syncAuth()
  router.push("/login")
}
</script>

<template>
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
      <router-link class="navbar-brand" to="/homepage">
        Beer Shop
      </router-link>

      <button
        class="navbar-toggler"
        type="button"
        data-bs-toggle="collapse"
        data-bs-target="#navbarContent"
      >
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse" id="navbarContent">
        <!-- Left menu -->
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <router-link class="nav-link" to="/homepage">
              Trang chủ
            </router-link>
          </li>

          <li class="nav-item" v-if="isAdmin">
            <router-link class="nav-link" to="/admin">
              Quản trị
            </router-link>
          </li>

          <li class="nav-item">
            <router-link class="nav-link" to="/orders">
              Đơn hàng
            </router-link>
          </li>
        </ul>

        <!-- Right menu -->
        <ul class="navbar-nav">
          <!-- Nếu chưa login -->
          <li v-if="!isLoggedIn" class="nav-item">
            <router-link class="nav-link" to="/login">
              Đăng nhập
            </router-link>
          </li>

          <!-- Nếu đã login -->
          <li v-else class="nav-item dropdown">
            <a
              class="nav-link dropdown-toggle"
              href="#"
              role="button"
              data-bs-toggle="dropdown"
            >
              Xin chào
            </a>
            <ul class="dropdown-menu dropdown-menu-end">
              <li>
                <button class="dropdown-item" @click="logout">
                  Đăng xuất
                </button>
              </li>
            </ul>
          </li>
        </ul>
      </div>
    </div>
  </nav>
</template>