<script setup lang="ts">
import Navbar from './components/Navbar.vue'
import Hero from './components/Hero.vue'
import About from './components/About.vue'
import Skills from './components/Skills.vue'
import Experience from './components/Experience.vue'
import Contact from './components/Contact.vue'
</script>

<template>
  <div class="app">
    <Navbar />
    <main>
      <Hero />
      <About />
      <Skills />
      <Experience />
      <Contact />
    </main>
  </div>
</template>

<style>
.app {
  min-height: 100vh;
}
</style>
