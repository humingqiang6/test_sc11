<template>
  <div class="container">
    <h2>Vue 3 自定义聚焦指令示例</h2>
    
    <div class="form-group">
      <label>用户名:</label>
      <input 
        v-focus 
        type="text" 
        placeholder="点击按钮后此输入框会获得焦点" 
        v-model="username"
      />
    </div>
    
    <div class="form-group">
      <label>密码:</label>
      <input 
        type="password" 
        placeholder="普通输入框" 
        v-model="password"
      />
    </div>
    
    <button @click="setFocus">聚焦到用户名输入框</button>
    
    <div class="form-group">
      <label>邮箱:</label>
      <input 
        v-focus-once
        type="email" 
        placeholder="此输入框只在首次渲染时聚焦" 
        v-model="email"
      />
    </div>
  </div>
</template>

<script>
import { ref, nextTick } from 'vue';

export default {
  name: 'VueFocusDirectiveExample',
  directives: {
    // 基础聚焦指令 - 每次元素更新时都会聚焦
    focus: {
      mounted(el) {
        el.focus();
      },
      updated(el) {
        el.focus();
      }
    },
    // 只在元素首次挂载时聚焦的指令
    focusOnce: {
      mounted(el) {
        // 添加一个短暂的延迟，确保DOM完全渲染
        setTimeout(() => {
          el.focus();
        }, 0);
      }
    }
  },
  setup() {
    const username = ref('');
    const password = ref('');
    const email = ref('');
    
    const setFocus = async () => {
      // 清空用户名后聚焦到用户名输入框
      username.value = '';
      // 使用nextTick确保DOM更新后再聚焦
      await nextTick();
      // 为了演示目的，这里获取第一个输入框并聚焦
      const firstInput = document.querySelector('input[type="text"]');
      if (firstInput) {
        firstInput.focus();
      }
    };
    
    return {
      username,
      password,
      email,
      setFocus
    };
  }
};
</script>

<style scoped>
.container {
  max-width: 500px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.form-group {
  margin-bottom: 15px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

input:focus {
  outline: 2px solid #409eff;
  border-color: #409eff;
}

button {
  background-color: #409eff;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
  margin-bottom: 15px;
}

button:hover {
  background-color: #66b1ff;
}
</style>