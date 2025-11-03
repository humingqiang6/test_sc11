// 定义全局Vue自定义聚焦指令
export const focusDirective = {
  mounted(el) {
    el.focus();
  }
}

// 如果在Vue应用入口文件中使用，可以这样注册：
/*
import { createApp } from 'vue'
import App from './App.vue'
import { focusDirective } from './globalFocusDirective'

const app = createApp(App)
app.directive('focus', focusDirective)
app.mount('#app')
*/