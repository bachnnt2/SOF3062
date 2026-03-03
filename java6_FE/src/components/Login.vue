<script setup>
import { ref } from "vue"
import { useRouter } from "vue-router"
import api from "../service/api"

const router = useRouter()

const username = ref("")
const password = ref("")
const error = ref("")

const login = async () => {
  try {
    const res = await api.post("/api/auth/login", {
      username: username.value,
      password: password.value
    })

    const { token, role } = res.data

    localStorage.setItem("token", token)
    localStorage.setItem("role", role)

    router.push("/homepage")
  } catch (err) {
    error.value = "Sai username hoặc password!"
  }
}
</script>

<template>
  <div class="d-flex align-items-center justify-content-center bg-light min-vh-100">
    <div class="card shadow p-4" style="width: 350px;">
      <h2 class="text-center mb-4">Login</h2>

      <form @submit.prevent="login">
        <div class="mb-3">
          <label class="form-label">Username</label>
          <input v-model="username" type="text" class="form-control" required />
        </div>

        <div class="mb-3">
          <label class="form-label">Password</label>
          <input v-model="password" type="password" class="form-control" required />
        </div>

        <button type="submit" class="btn btn-primary w-100">
          Login
        </button>
      </form>

      <p v-if="error" class="text-danger text-center mt-3">
        {{ error }}
      </p>
    </div>
  </div>
</template>