<template>
  <div id="app">
    <h1>Vue Computed Property Filter Example</h1>
    
    <div>
      <label for="categoryFilter">Filter by category: </label>
      <select id="categoryFilter" v-model="filterCategory">
        <option value="">All</option>
        <option value="fruit">Fruit</option>
        <option value="vegetable">Vegetable</option>
      </select>
    </div>
    
    <h2>Original List ({{ items.length }} items)</h2>
    <ul>
      <li v-for="item in items" :key="item.id">
        {{ item.name }} - {{ item.category }} - ${{ item.price }}
      </li>
    </ul>
    
    <h2>Filtered List ({{ filteredItems.length }} items)</h2>
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }} - {{ item.category }} - ${{ item.price }}
      </li>
    </ul>
    
    <button @click="saveFilteredList">Save Filtered List to File</button>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'App',
  setup() {
    // Sample list data
    const items = ref([
      { id: 1, name: 'Apple', category: 'fruit', price: 1.20 },
      { id: 2, name: 'Carrot', category: 'vegetable', price: 0.80 },
      { id: 3, name: 'Banana', category: 'fruit', price: 0.90 },
      { id: 4, name: 'Broccoli', category: 'vegetable', price: 1.50 },
      { id: 5, name: 'Orange', category: 'fruit', price: 1.10 },
      { id: 6, name: 'Spinach', category: 'vegetable', price: 2.00 }
    ])

    // Filter criteria
    const filterCategory = ref('fruit')
    
    // Computed property to filter the list
    const filteredItems = computed(() => {
      if (!filterCategory.value) {
        return items.value
      }
      return items.value.filter(item => item.category === filterCategory.value)
    })

    // Function to generate a random filename
    const generateRandomFilename = () => {
      const randomString = Math.random().toString(36).substring(2, 10);
      return `filtered-list-${randomString}.json`;
    }

    // Function to save filtered list to a file with random name
    const saveFilteredList = () => {
      const filename = generateRandomFilename();
      const content = JSON.stringify({
        filterCategory: filterCategory.value,
        filteredItems: filteredItems.value,
        timestamp: new Date().toISOString()
      }, null, 2);
      
      // Create a Blob and download the file
      const blob = new Blob([content], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      document.body.appendChild(a);
      a.click();
      
      // Clean up
      setTimeout(() => {
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
      }, 0);
    }

    return {
      items,
      filterCategory,
      filteredItems,
      saveFilteredList
    }
  }
}
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  padding: 20px;
}

h1 {
  color: #2c3e50;
}

h2 {
  color: #42b983;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 5px;
  margin: 5px 0;
  background-color: #f5f5f5;
  border-radius: 4px;
}

button {
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin-top: 10px;
}

button:hover {
  background-color: #359c6d;
}

select {
  padding: 5px;
  margin: 10px 0;
}
</style>