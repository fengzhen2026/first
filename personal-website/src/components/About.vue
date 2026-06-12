<script setup lang="ts">
const features = [
  {
    icon: '🎯',
    title: '精准定位',
    description: '深入理解业务需求，提供精准的技术解决方案'
  },
  {
    icon: '⚡',
    title: '高效执行',
    description: '严格遵循项目管理流程，确保按时高质量交付'
  },
  {
    icon: '🤝',
    title: '良好沟通',
    description: '保持与客户的密切沟通，及时反馈项目进展'
  },
  {
    icon: '📈',
    title: '持续优化',
    description: '关注技术发展趋势，持续优化解决方案'
  }
]
</script>

<template>
  <section id="about" class="about section">
    <div class="container">
      <div class="section-title">
        <h2>关于我</h2>
        <p class="subtitle">专业、可靠、值得信赖的技术合作伙伴</p>
      </div>

      <div class="about-content">
        <div class="about-text">
          <h3>致力于创造卓越价值</h3>
          <p>
            我是一名拥有多年经验的技术专家，专注于为企业提供高质量的软件解决方案。
            我深谙现代技术栈，善于将复杂的技术问题转化为简洁高效的解决方案。
          </p>
          <p>
            在过去的职业生涯中，我与众多企业合作，帮助他们实现数字化转型，
            提升业务效率，创造可持续的商业价值。我相信技术的力量在于解决实际问题，
            为客户创造真正的价值。
          </p>
          <div class="about-tags">
            <span class="tag">全栈开发</span>
            <span class="tag">系统架构</span>
            <span class="tag">技术咨询</span>
            <span class="tag">项目管理</span>
          </div>
        </div>

        <div class="features-grid">
          <div v-for="feature in features" :key="feature.title" class="feature-card">
            <span class="feature-icon">{{ feature.icon }}</span>
            <h4>{{ feature.title }}</h4>
            <p>{{ feature.description }}</p>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<style scoped>
.about {
  background-color: var(--bg-white);
}

.about-content {
  display: grid;
  gap: 60px;
}

.about-text {
  max-width: 800px;
  margin: 0 auto;
  text-align: center;
}

.about-text h3 {
  font-size: 1.75rem;
  margin-bottom: 24px;
  color: var(--primary);
}

.about-text p {
  margin-bottom: 20px;
  font-size: 1.05rem;
}

.about-tags {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 12px;
  margin-top: 32px;
}

.tag {
  padding: 8px 20px;
  background: var(--bg-light);
  border: 1px solid var(--border);
  border-radius: 50px;
  font-size: 0.9rem;
  color: var(--text-secondary);
  font-weight: 500;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 24px;
}

.feature-card {
  padding: 32px;
  background: var(--bg-light);
  border-radius: 12px;
  text-align: center;
  transition: var(--transition);
  border: 1px solid var(--border);
}

.feature-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 10px 30px -5px rgba(14, 165, 233, 0.2);
  background: var(--bg-white);
  border-color: rgba(14, 165, 233, 0.3);
}

.feature-icon {
  font-size: 2.5rem;
  display: block;
  margin-bottom: 16px;
}

.feature-card h4 {
  font-size: 1.2rem;
  margin-bottom: 12px;
  color: var(--primary);
}

.feature-card p {
  font-size: 0.95rem;
  color: var(--text-secondary);
}

@media (max-width: 768px) {
  .features-grid {
    grid-template-columns: 1fr;
  }

  .about-text h3 {
    font-size: 1.5rem;
  }
}
</style>
