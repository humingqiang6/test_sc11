// Vue component with computed property to filter a list
import { ref, computed } from 'vue'

export default {
  setup() {
    // Sample list data
    const items = ref([
      { id: 1, name: 'Apple', category: 'fruit', price: 1.20 },
      { id: 2, name: 'Carrot', category: 'vegetable', price: 0.80 },
      { id: 3, name: 'Banana', category: 'fruit', price: 0.90 },
      { id: 4, name: 'Broccoli', category: 'vegetable', price: 1.50 },
      { id: 5, name: 'Orange', category: 'fruit', price: 1.10 }
    ])

    // Filter criteria
    const filterCategory = ref('fruit')
    
    // Computed property to filter the list
    const filteredItems = computed(() => {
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
      const content = JSON.stringify(filteredItems.value, null, 2);
      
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