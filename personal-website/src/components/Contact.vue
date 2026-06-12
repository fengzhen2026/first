<script setup lang="ts">
import { ref } from 'vue'

const formData = ref({
  name: '',
  email: '',
  subject: '',
  message: ''
})

const handleSubmit = () => {
  alert('感谢您的留言！我会尽快回复您�?)
  formData.value = { name: '', email: '', subject: '', message: '' }
}

const contactInfo = [
  {
    icon: '📧',
    title: '电子邮件',
    value: 'fengzhen@outlook.com',
    link: 'mailto:fengzhen@outlook.com'
  },
  {
    icon: '📱',
    title: '联系电话',
    value: '请通过邮件联系',
    link: null
  },
  {
    icon: '📍',
    title: '所在城�?,
    value: '中国 · 北京',
    link: null
  }
]

const socialLinks = [
  { name: 'GitHub', icon: 'GH', link: 'https://github.com' },
  { name: 'LinkedIn', icon: 'IN', link: 'https://linkedin.com' },
  { name: 'Twitter', icon: 'TW', link: 'https://twitter.com' }
]
</script>

<template>
  <section id="contact" class="contact section">
    <div class="container">
      <div class="section-title">
        <h2>联系方式</h2>
        <p class="subtitle">期待与您合作，欢迎随时联系我</p>
      </div>

      <div class="contact-content">
        <div class="contact-info">
          <div v-for="info in contactInfo" :key="info.title" class="info-item">
            <span class="info-icon">{{ info.icon }}</span>
            <div class="info-content">
              <span class="info-title">{{ info.title }}</span>
              <a v-if="info.link" :href="info.link" class="info-value">{{ info.value }}</a>
              <span v-else class="info-value">{{ info.value }}</span>
            </div>
          </div>

          <div class="social-links">
            <h4>关注�?/h4>
            <div class="social-icons">
              <a v-for="social in socialLinks" :key="social.name"
                 :href="social.link" class="social-icon" :title="social.name">
                {{ social.icon }}
              </a>
            </div>
          </div>
        </div>

        <form class="contact-form" @submit.prevent="handleSubmit">
          <div class="form-row">
            <div class="form-group">
              <label for="name">姓名 *</label>
              <input
                id="name"
                v-model="formData.name"
                type="text"
                required
                placeholder="请输入您的姓�?
              >
            </div>
            <div class="form-group">
              <label for="email">邮箱 *</label>
              <input
                id="email"
                v-model="formData.email"
                type="email"
                required
                placeholder="请输入您的邮�?
              >
            </div>
          </div>

          <div class="form-group">
            <label for="subject">主题 *</label>
            <input
              id="subject"
              v-model="formData.subject"
              type="text"
              required
              placeholder="请输入留言主题"
            >
          </div>

          <div class="form-group">
            <label for="message">留言内容 *</label>
            <textarea
              id="message"
              v-model="formData.message"
              rows="5"
              required
              placeholder="请详细描述您的需�?.."
            ></textarea>
          </div>

          <button type="submit" class="btn btn-primary submit-btn">发送消�?/button>
        </form>
      </div>
    </div>
  </section>

  <footer class="footer">
    <div class="container">
      <p>&copy; {{ new Date().getFullYear() }} 冯震. 保留所有权利�?/p>
    </div>
  </footer>
</template>

<style scoped>
.contact {
  background-color: var(--bg-light);
}

.contact-content {
  display: grid;
  grid-template-columns: 1fr 1.5fr;
  gap: 60px;
}

.contact-info {
  display: flex;
  flex-direction: column;
  gap: 32px;
}

.info-item {
  display: flex;
  align-items: center;
  gap: 16px;
}

.info-icon {
  font-size: 1.5rem;
  width: 50px;
  height: 50px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--bg-white);
  border-radius: 12px;
  border: 1px solid var(--border);
}

.info-content {
  display: flex;
  flex-direction: column;
}

.info-title {
  font-size: 0.85rem;
  color: var(--text-muted);
  margin-bottom: 4px;
}

.info-value {
  font-weight: 600;
  color: var(--text-primary);
}

.social-links h4 {
  font-size: 1rem;
  margin-bottom: 16px;
  color: var(--text-primary);
}

.social-icons {
  display: flex;
  gap: 12px;
}

.social-icon {
  width: 44px;
  height: 44px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #0284c7 0%, #0ea5e9 100%);
  color: var(--bg-white);
  border-radius: 8px;
  font-size: 0.8rem;
  font-weight: 700;
  transition: var(--transition);
}

.social-icon:hover {
  background: linear-gradient(135deg, #0369a1 0%, #0284c7 100%);
  color: var(--bg-white);
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(14, 165, 233, 0.4);
}

.contact-form {
  background: var(--bg-white);
  padding: 40px;
  border-radius: 16px;
  box-shadow: var(--shadow-sm);
  border: 1px solid var(--border);
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: var(--text-primary);
  font-size: 0.95rem;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px 16px;
  border: 1px solid var(--border);
  border-radius: 8px;
  font-family: inherit;
  font-size: 0.95rem;
  color: var(--text-primary);
  background: var(--bg-light);
  transition: var(--transition);
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: var(--primary);
  background: var(--bg-white);
}

.form-group textarea {
  resize: vertical;
  min-height: 120px;
}

.submit-btn {
  width: 100%;
  padding: 14px;
  font-size: 1rem;
}

.footer {
  background: linear-gradient(135deg, #0c4a6e 0%, #0369a1 100%);
  padding: 30px 0;
  text-align: center;
}

.footer p {
  color: rgba(255, 255, 255, 0.8);
  font-size: 0.9rem;
}

@media (max-width: 768px) {
  .contact-content {
    grid-template-columns: 1fr;
  }

  .form-row {
    grid-template-columns: 1fr;
  }

  .contact-form {
    padding: 28px;
  }
}
</style>
