import { createRouter } from "vue-router";
import { createWebHistory } from "vue-router";
import Login from "../components/Login.vue";
import Trangchu from "../components/Trangchu.vue";

// định nghĩa các route
const routes = [
    { path: "/", redirect: "/login" },
    { path: "/login", component: Login, name: "Dangnhap" },
    { path: "/homepage", component: Trangchu, name: "Trangchu" }
]

// định nghĩa router
const router = createRouter({
    history: createWebHistory(),
    routes
})

// public cho cả project sử dụng
export default router