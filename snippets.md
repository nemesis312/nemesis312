# 🎨 Snippets and Customizations

## 📊 GitHub Stats Widgets

### Basic Statistics

```markdown
![GitHub Stats](https://github-readme-stats.vercel.app/api?username=nemesis312&show_icons=true&theme=tokyonight)
```

### Most Used Languages

```markdown
![Top Langs](https://github-readme-stats.vercel.app/api/top-langs/?username=nemesis312&layout=compact&theme=tokyonight)
```

### Streak Stats

```markdown
![GitHub Streak](https://github-readme-streak-stats.herokuapp.com/?user=nemesis312&theme=tokyonight)
```

## 🏆 GitHub Trophies

```markdown
![trophy](https://github-profile-trophy.vercel.app/?username=nemesis312&theme=onedark)
```

## ⚡ Activity Graph

```markdown
![Activity Graph](https://github-readme-activity-graph.vercel.app/graph?username=nemesis312&theme=react-dark)
```

## 🎭 Text Animations

### Typing Effect

```markdown
![Typing SVG](https://readme-typing-svg.herokuapp.com?font=Fira+Code&pause=1000&color=2E9EF7&center=true&vCenter=true&width=435&lines=Full+Stack+Developer;.NET+Specialist;Cloud+Enthusiast;Always+Learning)
```

### Rotating Text

```markdown
<img src="https://readme-typing-svg.herokuapp.com?color=%2336BCF7&lines=Computer+Science+Student;Full+Stack+Web+Developer;Experienced+UI%2FUX+Designer;Active+Learner%2FResearcher;Love+to+learn+new+stuffs">
```

## 📱 Custom Badges

### Technologies

```markdown
<!-- Frontend -->

![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-007ACC?style=for-the-badge&logo=typescript&logoColor=white)

<!-- Backend -->

![.NET](https://img.shields.io/badge/.NET-512BD4?style=for-the-badge&logo=.net&logoColor=white)
![C#](https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=c-sharp&logoColor=white)

<!-- Cloud -->

![Azure](https://img.shields.io/badge/Microsoft_Azure-0089D0?style=for-the-badge&logo=microsoft-azure&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
```

### Social Media

```markdown
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/your-profile)
[![Twitter](https://img.shields.io/badge/Twitter-1DA1F2?style=for-the-badge&logo=twitter&logoColor=white)](https://twitter.com/your-username)
```

## 🎨 Available Themes

### GitHub Stats Themes

- `default`
- `dark`
- `radical`
- `merko`
- `gruvbox`
- `tokyonight`
- `onedark`
- `cobalt`
- `synthwave`
- `highcontrast`
- `dracula`

### Streak Themes

- `default`
- `dark`
- `highcontrast`
- `radical`
- `merko`
- `gruvbox`
- `tokyonight`
- `onedark`

## 🛡️ Profile Visitors Counter

```markdown
![Profile Views](https://komarev.com/ghpvc/?username=nemesis312&color=brightgreen)
```

## 📈 Contribution Snake

```markdown
![Snake animation](https://github.com/nemesis312/nemesis312/blob/output/github-contribution-grid-snake.svg)
```

## 🎯 Creative Sections

### About Me with Emojis

```markdown
## 🚀 About Me

- 🔭 I'm currently working on **Enterprise Applications with .NET**
- 🌱 I'm currently learning **Azure Architecture**
- 👯 I'm looking to collaborate on **Open Source Projects**
- 💬 Ask me about **.NET, Azure, React**
- 📫 How to reach me: **your-email@example.com**
- ⚡ Fun fact: **I think I'm funny**
```

### Skills Progress Bars

```markdown
## 💻 Skills

**Programming Languages**

![C#](https://img.shields.io/badge/C%23-90%25-blue)
![JavaScript](https://img.shields.io/badge/JavaScript-85%25-yellow)
![Python](https://img.shields.io/badge/Python-75%25-green)

**Frameworks & Technologies**

![.NET](https://img.shields.io/badge/.NET-95%25-purple)
![React](https://img.shields.io/badge/React-80%25-blue)
![Azure](https://img.shields.io/badge/Azure-70%25-blue)
```

## 🎪 Project Showcase

### Project Format

```markdown
### 🚀 [Project Name](https://github.com/nemesis312/project)

<div align="left">

**Stack:** `.NET 8` `Azure` `React` `SQL Server`

**Description:** Brief project description and purpose.

**Key Features:**

- ✅ Clean architecture and SOLID principles
- ✅ CQRS and Event Sourcing patterns
- ✅ CI/CD with GitHub Actions
- ✅ API documentation with Swagger

[🌐 Live Demo](https://demo.com) | [📚 Documentation](https://docs.com) | [🎥 Video Demo](https://video.com)

</div>
```

## 🌈 Recommended Color Palette

### Microsoft Theme

- Primary: `#0078D4`
- Secondary: `#106EBE`
- Accent: `#FFB900`
- Success: `#107C10`
- Error: `#D13438`

### GitHub Theme

- Primary: `#0969DA`
- Secondary: `#656D76`
- Accent: `#FD7E14`
- Success: `#1A7F37`
- Background: `#0D1117`

## 📅 Useful Automations

### Auto-update Blog Posts

Already included in `.github/workflows/blog-post-workflow.yml`

### Weekly README Update

```yaml
name: Update README
on:
  schedule:
    - cron: "0 0 * * 0" # Every Sunday
  workflow_dispatch:

jobs:
  update-readme:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Update README
        run: |
          # Your update script
```

### Profile Views Update

```yaml
name: Profile Views Counter
on:
  schedule:
    - cron: "0 */12 * * *" # Every 12 hours
  workflow_dispatch:

jobs:
  update-views:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      # Update views counter
```
