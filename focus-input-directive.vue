<template>
  <div class="focus-directive-demo">
    <h1>Vue 自定义聚焦指令示例</h1>
    <p>下方的输入框会自动获得焦点</p>
    
    <div class="input-group">
      <label for="auto-focus-input">自动聚焦输入框:</label>
      <input 
        id="auto-focus-input"
        v-focus 
        type="text" 
        placeholder="这个输入框会自动获得焦点"
      />
    </div>
    
    <div class="input-group">
      <label for="normal-input">普通输入框:</label>
      <input 
        id="normal-input"
        type="text" 
        placeholder="这个输入框没有聚焦指令"
      />
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      // 元素挂载到DOM后执行
      mounted(el) {
        el.focus();
        
        // 可选：添加一些视觉反馈
        el.style.boxShadow = '0 0 5px rgba(0, 123, 255, 0.5)';
        setTimeout(() => {
          el.style.boxShadow = '';
        }, 1000);
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  max-width: 600px;
  margin: 2rem auto;
  padding: 2rem;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  line-height: 1.6;
}

h1 {
  color: #2c3e50;
  text-align: center;
  margin-bottom: 2rem;
}

.input-group {
  margin-bottom: 1.5rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #34495e;
}

input {
  width: 100%;
  padding: 0.75rem;
  border: 2px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

input:focus {
  outline: none;
  border-color: #3498db;
}
</style>