<script setup lang="ts">
const skillCategories = [
  {
    title: '前端开发',
    skills: [
      { name: 'Vue.js', level: 95 },
      { name: 'React', level: 90 },
      { name: 'TypeScript', level: 90 },
      { name: 'HTML/CSS', level: 95 },
      { name: 'Tailwind CSS', level: 85 }
    ]
  },
  {
    title: '后端开发',
    skills: [
      { name: 'Node.js', level: 90 },
      { name: 'Python', level: 85 },
      { name: 'PostgreSQL', level: 88 },
      { name: 'MongoDB', level: 80 },
      { name: 'Redis', level: 75 }
    ]
  },
  {
    title: 'DevOps',
    skills: [
      { name: 'Docker', level: 85 },
      { name: 'Kubernetes', level: 75 },
      { name: 'AWS', level: 80 },
      { name: 'CI/CD', level: 85 },
      { name: 'Linux', level: 88 }
    ]
  }
]
</script>

<template>
  <section id="skills" class="skills section">
    <div class="container">
      <div class="section-title">
        <h2>专业技能</h2>
        <p class="subtitle">全栈技术能力，覆盖从设计到部署的完整开发流程</p>
      </div>

      <div class="skills-grid">
        <div v-for="category in skillCategories" :key="category.title" class="skill-category">
          <h3>{{ category.title }}</h3>
          <div class="skill-list">
            <div v-for="skill in category.skills" :key="skill.name" class="skill-item">
              <div class="skill-header">
                <span class="skill-name">{{ skill.name }}</span>
                <span class="skill-percent">{{ skill.level }}%</span>
              </div>
              <div class="skill-bar">
                <div class="skill-progress" :style="{ width: skill.level + '%' }"></div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<style scoped>
.skills {
  background-color: var(--bg-light);
}

.skills-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 40px;
}

.skill-category {
  background: var(--bg-white);
  padding: 40px;
  border-radius: 16px;
  box-shadow: var(--shadow-sm);
  border: 1px solid var(--border);
}

.skill-category h3 {
  font-size: 1.4rem;
  margin-bottom: 32px;
  color: var(--primary);
  padding-bottom: 16px;
  border-bottom: 2px solid;
  border-image: linear-gradient(90deg, var(--primary) 0%, var(--primary-light) 100%) 1;
}

.skill-list {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.skill-item {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.skill-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.skill-name {
  font-weight: 600;
  color: var(--text-primary);
}

.skill-percent {
  font-size: 0.9rem;
  color: var(--text-muted);
  font-weight: 500;
}

.skill-bar {
  height: 8px;
  background: var(--bg-gray);
  border-radius: 4px;
  overflow: hidden;
}

.skill-progress {
  height: 100%;
  background: linear-gradient(90deg, #0284c7 0%, #38bdf8 50%, #0ea5e9 100%);
  border-radius: 4px;
  transition: width 1s ease-out;
  box-shadow: 0 0 10px rgba(14, 165, 233, 0.3);
}

@media (max-width: 768px) {
  .skills-grid {
    grid-template-columns: 1fr;
  }

  .skill-category {
    padding: 28px;
  }
}
</style>
