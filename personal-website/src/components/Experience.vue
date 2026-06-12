<script setup lang="ts">
const experiences = [
  {
    period: '2022 - 至今',
    title: '高级软件工程�?,
    company: '知名科技公司',
    description: '负责核心产品架构设计与开发，带领团队完成多个大型项目，优化系统性能提升40%�?,
    tags: ['架构设计', '团队管理', '性能优化']
  },
  {
    period: '2019 - 2022',
    title: '全栈开发工程师',
    company: '创新型互联网企业',
    description: '参与多个产品从零到一的开发，负责前后端技术选型和核心模块开发�?,
    tags: ['全栈开�?, '产品迭代', '技术选型']
  },
  {
    period: '2018 - 2019',
    title: '前端开发工程师',
    company: '数字营销公司',
    description: '负责客户网站开发和维护，与设计师紧密配合，确保交付高质量的用户界面�?,
    tags: ['前端开�?, '响应式设�?, '客户协作']
  }
]

const projects = [
  {
    title: '企业级电商平�?,
    description: '为大型零售企业开发的B2B电商平台，支持百万级SKU管理和复杂的价格策略�?,
    tags: ['Vue.js', 'Node.js', 'PostgreSQL'],
    
  },
  {
    title: '智能数据分析系统',
    description: '基于AI的数据可视化分析平台，帮助客户实时洞察业务数据�?,
    tags: ['React', 'Python', 'TensorFlow'],
    
  },
  {
    title: '企业协作平台',
    description: '支持远程办公的协作工具，集成即时通讯、任务管理和文档协作功能�?,
    tags: ['TypeScript', 'WebSocket', 'MongoDB'],
    
  }
]
</script>

<template>
  <section id="experience" class="experience section">
    <div class="container">
      <div class="section-title">
        <h2>工作经历</h2>
        <p class="subtitle">多年行业经验，服务过多家知名企业</p>
      </div>

      <div class="timeline">
        <div v-for="(exp, index) in experiences" :key="exp.title"
             class="timeline-item" :class="{ 'reverse': index % 2 === 1 }">
          <div class="timeline-content">
            <span class="period">{{ exp.period }}</span>
            <h3>{{ exp.title }}</h3>
            <span class="company">{{ exp.company }}</span>
            <p>{{ exp.description }}</p>
            <div class="tags">
              <span v-for="tag in exp.tags" :key="tag" class="tag">{{ tag }}</span>
            </div>
          </div>
          <div class="timeline-dot"></div>
        </div>
      </div>

      <div class="section-title projects-title">
        <h2>项目案例</h2>
        <p class="subtitle">精选项目展示，体现专业实力</p>
      </div>

      <div class="projects-grid">
        <div v-for="project in projects" :key="project.title" class="project-card">
          <h3>{{ project.title }}</h3>
          <p>{{ project.description }}</p>
          <div class="project-tags">
            <span v-for="tag in project.tags" :key="tag" class="tech-tag">{{ tag }}</span>
          </div>
          <a v-if="project.link" :href="project.link" class="project-link">了解更多 �?/a>
        </div>
      </div>
    </div>
  </section>
</template>

<style scoped>
.experience {
  background-color: var(--bg-white);
}

.timeline {
  position: relative;
  max-width: 900px;
  margin: 0 auto 100px;
}

.timeline::before {
  content: '';
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
  width: 2px;
  height: 100%;
  background: var(--border);
}

.timeline-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 50px;
  position: relative;
}

.timeline-item.reverse {
  flex-direction: row-reverse;
}

.timeline-item.reverse .timeline-content {
  text-align: right;
}

.timeline-item.reverse .tags {
  justify-content: flex-end;
}

.timeline-content {
  width: 45%;
  padding: 30px;
  background: var(--bg-light);
  border-radius: 12px;
  border: 1px solid var(--border);
  transition: var(--transition);
}

.timeline-content:hover {
  border-color: rgba(14, 165, 233, 0.3);
  box-shadow: 0 10px 25px -5px rgba(14, 165, 233, 0.15);
}

.timeline-content .period {
  font-size: 0.9rem;
  background: linear-gradient(90deg, #0284c7 0%, #0ea5e9 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  font-weight: 700;
  display: block;
  margin-bottom: 8px;
}

.timeline-content h3 {
  font-size: 1.3rem;
  margin-bottom: 4px;
  color: var(--text-primary);
}

.timeline-content .company {
  font-size: 0.95rem;
  color: var(--text-muted);
  display: block;
  margin-bottom: 12px;
}

.timeline-content p {
  font-size: 0.95rem;
  margin-bottom: 16px;
}

.timeline-dot {
  width: 16px;
  height: 16px;
  background: var(--primary);
  border-radius: 50%;
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
  border: 4px solid var(--bg-white);
  box-shadow: var(--shadow-sm);
}

.tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  padding: 4px 12px;
  background: linear-gradient(135deg, #0284c7 0%, #0ea5e9 100%);
  color: var(--bg-white);
  border-radius: 4px;
  font-size: 0.8rem;
  font-weight: 500;
}

.projects-title {
  margin-top: 80px;
}

.projects-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 30px;
}

.project-card {
  padding: 32px;
  background: var(--bg-light);
  border-radius: 12px;
  border: 1px solid var(--border);
  transition: var(--transition);
}

.project-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 15px 30px -5px rgba(14, 165, 233, 0.2);
  background: var(--bg-white);
  border-color: rgba(14, 165, 233, 0.3);
}

.project-card h3 {
  font-size: 1.25rem;
  margin-bottom: 12px;
  color: var(--primary);
}

.project-card p {
  font-size: 0.95rem;
  margin-bottom: 20px;
  color: var(--text-secondary);
}

.project-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 20px;
}

.tech-tag {
  padding: 4px 12px;
  background: var(--bg-white);
  border: 1px solid var(--border);
  border-radius: 4px;
  font-size: 0.8rem;
  color: var(--text-secondary);
}

.project-link {
  font-weight: 600;
  color: var(--primary);
}

@media (max-width: 768px) {
  .timeline::before {
    left: 20px;
  }

  .timeline-item,
  .timeline-item.reverse {
    flex-direction: column;
    align-items: flex-start;
    padding-left: 50px;
  }

  .timeline-content,
  .timeline-item.reverse .timeline-content {
    width: 100%;
    text-align: left;
  }

  .timeline-item.reverse .tags {
    justify-content: flex-start;
  }

  .timeline-dot {
    left: 20px;
    transform: none;
  }

  .projects-grid {
    grid-template-columns: 1fr;
  }
}
</style>
