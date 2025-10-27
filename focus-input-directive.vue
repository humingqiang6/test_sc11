<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="This input will be focused automatically"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="This input will not be focused automatically"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // Directive definition
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>