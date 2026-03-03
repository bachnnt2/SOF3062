<template>
  <div class="container py-4">
    <!-- ===== FORM UPDATE BEER ===== -->
    <div v-if="selectedBeer" class="card mb-4">
      <div class="card-header fw-bold fs-4 text-center">
        Thông tin beer
      </div>

      <div class="card-body">
        <div class="mb-2">
          <label class="form-label">ID</label>
          <input class="form-control" :value="selectedBeer.id" disabled />
        </div>

        <div class="mb-2">
          <label class="form-label">Tên</label>
          <input v-model="beerForm.name" class="form-control" />
        </div>

        <div class="mb-2">
          <label class="form-label">Giá</label>
          <input v-model.number="beerForm.price" type="number" class="form-control" />
        </div>

        <button class="btn btn-success" @click="updateBeer()">
          Update
        </button>
      </div>
    </div>
    <h3 class="mb-3">Danh sách sản phẩm</h3>

    <div v-if="loading" class="text-center py-4">
      <div class="spinner-border"></div>
    </div>

    <div v-else-if="error" class="alert alert-danger">
      {{ error }}
    </div>

    <div v-else>
      <table class="table table-bordered table-hover align-middle">
        <thead class="table-dark">
          <tr>
            <th>ID</th>
            <th>Hình ảnh</th>
            <th>Tên</th>
            <th>Loại</th>
            <th>Giá</th>
            <th>Hành động</th>
          </tr>
        </thead>

        <tbody>
          <tr v-for="p in products" :key="p.id" @click="selectBeer(p)">
            <td>{{ p.id }}</td>

            <td>
              <img :src="p.image" style="width: 80px; height: 60px; object-fit: cover" />
            </td>

            <td>{{ p.name }}</td>
            <td>{{ p.categoryId }}</td>
            <td>{{ money(p.price) }}</td>
            <td class="text-center">
              <button class="btn btn-danger" type="button" @click="deleteBeer(p)">
                Xoá
              </button>
            </td>
          </tr>

          <tr v-if="products.length === 0">
            <td colspan="5" class="text-center text-muted">
              Không có sản phẩm
            </td>
          </tr>
        </tbody>
      </table>

      <div class="text-muted small">
        Tổng: {{ products.length }} sản phẩm
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from "vue"
import api from "../service/api"
import axios from "axios"

const products = ref([])
const loading = ref(false)
const error = ref("")

const load = async () => {
  loading.value = true
  error.value = ""
  try {
    const res = await api.get("/api/products")

    products.value = Array.isArray(res.data)
      ? res.data
      : (res.data.items || [])
  } catch (e) {
    error.value = "Không tải được sản phẩm"
    console.log(e)
  } finally {
    loading.value = false
  }
}

const selectedBeer = ref(null)

const beerForm = ref({
  name: "",
  price: 0
})

const selectBeer = (p) => {
  selectedBeer.value = p

  // fill dữ liệu lên form
  beerForm.value = {
    name: p.name ?? "",
    price: p.price ?? 0
  }
}

const deleteBeer = async (p) => {
  if (confirm('Mày chắc chắn bỏ nhậu nhẹt chưa ?')) {
    try {
      await api.delete(`/api/products/${p.id}`)
      load()
    }
    catch (e) {
      console.log(e);
      error.value = "Không xoá được sản phẩm"
    }
  }
}

const updateBeer = async () => {

  try {

    const requestBody = {
      "name": beerForm.value.name,
      "price": beerForm.value.price
    }
    await api.put(`/api/products/${selectedBeer.value.id}`, requestBody)
    load()
  }
  catch (e) {
    error.value = "Không update được sản phẩm"
  }

}

const money = (v) => Number(v || 0).toLocaleString("vi-VN") + " đ"

onMounted(load)
</script>