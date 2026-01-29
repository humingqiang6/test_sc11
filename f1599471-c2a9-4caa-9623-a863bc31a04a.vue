<template>
  <div>
    <h1>Filtro de Lista</h1>
    <input 
      v-model="filtro" 
      type="text" 
      placeholder="Digite para filtrar..."
    />
    <ul>
      <li v-for="item in itensFiltrados" :key="item.id">
        {{ item.nome }}
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'FiltroLista',
  data() {
    return {
      filtro: '',
      itens: [
        { id: 1, nome: 'Maçã' },
        { id: 2, nome: 'Banana' },
        { id: 3, nome: 'Laranja' },
        { id: 4, nome: 'Abacaxi' },
        { id: 5, nome: 'Uva' }
      ]
    };
  },
  computed: {
    itensFiltrados() {
      return this.itens.filter(item => 
        item.nome.toLowerCase().includes(this.filtro.toLowerCase())
      );
    }
  }
};
</script>

<style scoped>
h1 {
  color: #42b983;
}

input {
  padding: 8px;
  margin: 16px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
  width: 100%;
  max-width: 300px;
}

ul {
  list-style: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f5f5f5;
  border-radius: 4px;
}
</style>
