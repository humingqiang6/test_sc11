# Vue Computed Property Filter Example

This project demonstrates how to use a computed property in Vue 3 to filter a list and save the filtered results to a file with a random name.

## Features

- **Computed Property**: The `filteredItems` computed property automatically updates when the filter criteria change
- **Dynamic Filtering**: Filter the list by category (fruit/vegetable) using the dropdown
- **File Export**: Save the filtered list to a JSON file with a randomly generated filename
- **Real-time Updates**: The filtered list updates in real-time as you change the filter

## Implementation Details

### Computed Property
The `filteredItems` computed property uses Vue's reactivity system to automatically update when either the `items` array or `filterCategory` changes:

```javascript
const filteredItems = computed(() => {
  if (!filterCategory.value) {
    return items.value
  }
  return items.value.filter(item => item.category === filterCategory.value)
})
```

### Random Filename Generation
The `generateRandomFilename` function creates a unique filename each time:

```javascript
const generateRandomFilename = () => {
  const randomString = Math.random().toString(36).substring(2, 10);
  return `filtered-list-${randomString}.json`;
}
```

### File Saving
The `saveFilteredList` function creates a downloadable JSON file containing the filtered data, filter criteria, and timestamp.

## Files

- `App.vue`: Complete Vue 3 component with template, script, and style
- `vue-filter-component.js`: Standalone Vue component with the filtering logic
- `index.html`: Standalone HTML file demonstrating the Vue application
- `README.md`: This file

## How to Use

1. Open `index.html` in a web browser
2. Select a category from the dropdown to filter the list
3. Click "Save Filtered List to File" to download the filtered results as a JSON file with a random name