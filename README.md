# Energy Monitoring System (EMS) MVP

A modern, responsive web application built with Next.js for monitoring and analyzing energy consumption data across multiple sites.

## 🚀 Features

- **Interactive Dashboard** - Real-time energy consumption visualization
- **Site Comparison** - Multi-site energy usage analysis
- **Data Export** - CSV export functionality for reporting
- **Settings Management** - Site, user, and tariff management
- **Responsive Design** - Optimized for desktop, tablet, and mobile
- **Dark Mode Support** - Toggle between light and dark themes
- **Keyboard Navigation** - Full keyboard accessibility support

## 🛠️ Tech Stack

- **Framework**: Next.js 14+ with App Router
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **UI Components**: shadcn/ui
- **Charts**: Recharts
- **State Management**: Zustand
- **Date Handling**: date-fns
- **Icons**: Lucide React

## 📋 Prerequisites

- Node.js 18.0 or later
- npm or yarn
- Git

## 🔧 Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd nextjs-ems
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Set up environment variables**

   ```bash
   cp .env.example .env.local
   ```

   Edit `.env.local` with your specific configuration.

4. **Run the development server**

   ```bash
   npm run dev
   ```

5. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

## 📝 Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Create production build
- `npm run start` - Start production server
- `npm run lint` - Run ESLint
- `npm run lint:fix` - Fix ESLint issues
- `npm run type-check` - Run TypeScript type checking
- `npm run format` - Format code with Prettier
- `npm run format:check` - Check code formatting

## ⌨️ Keyboard Shortcuts

- `Ctrl/Cmd + 1` - Navigate to Dashboard
- `Ctrl/Cmd + 2` - Navigate to Analysis
- `Ctrl/Cmd + 3` - Navigate to Reporting
- `Ctrl/Cmd + 4` - Navigate to Settings
- `Ctrl/Cmd + B` - Toggle Sidebar
- `?` - Show keyboard shortcuts help

## 📁 Project Structure

```
nextjs-ems/
├── app/                    # Next.js App Router pages
├── components/             # Reusable UI components
│   ├── ui/                # shadcn/ui components
│   ├── layout/            # Layout components (Sidebar, Header)
│   ├── dashboard/         # Dashboard-specific components
│   ├── analysis/          # Analysis page components
│   ├── reporting/         # Reporting components
│   ├── settings/          # Settings components
│   ├── charts/            # Chart components
│   └── common/            # Common components
├── lib/                   # Utility functions
├── hooks/                 # Custom React hooks
├── store/                 # State management (Zustand stores)
├── types/                 # TypeScript type definitions
├── data/                  # Mock data files
├── public/                # Static assets
└── styles/                # Global styles
```

## 🎨 Design System

The application uses a comprehensive design system built on:

- **Color Palette**: Custom energy monitoring color scheme
- **Typography**: Inter font family with responsive scales
- **Components**: shadcn/ui component library
- **Spacing**: Consistent spacing using Tailwind CSS
- **Responsive**: Mobile-first responsive design

## 📊 Mock Data

The application uses mock data to simulate real energy monitoring scenarios:

- **Sites**: 6 different facility types (offices, manufacturing, data center)
- **Users**: Admin, manager, and viewer roles
- **Energy Data**: Realistic consumption patterns with hourly/daily variations
- **AI Summaries**: Contextual insights based on consumption patterns

## 🧭 Navigation Features

- **Responsive Sidebar**: Collapsible navigation with icons and tooltips
- **Site Selector**: Dynamic site switching with persistent selection
- **User Profile**: Role-based user information display
- **Active States**: Visual indicators for current page
- **Mobile Support**: Touch-friendly mobile navigation
- **Keyboard Navigation**: Full accessibility support

## 🔄 Development Workflow

1. **Feature Development**: Follow the implementation stages in `/Docs/Implementation.md`
2. **Code Quality**: All code must pass ESLint and TypeScript checks
3. **Testing**: Test components across different screen sizes
4. **Documentation**: Update relevant documentation for new features

## 🌐 Environment Variables

```env
# Application Configuration
NEXT_PUBLIC_APP_NAME="Energy Monitoring System"
NEXT_PUBLIC_APP_VERSION="0.1.0"
NEXT_PUBLIC_COMPANY_NAME="EMS Corp"

# Development Configuration
NODE_ENV=development
NEXT_PUBLIC_API_URL=http://localhost:3000/api

# Feature Flags
NEXT_PUBLIC_ENABLE_ANALYTICS=false
NEXT_PUBLIC_ENABLE_DARK_MODE=true
```

## 🚀 Deployment

### Vercel (Recommended)

1. Push code to GitHub repository
2. Connect repository to Vercel
3. Deploy automatically on push to main branch

### Manual Deployment

1. **Build the application**

   ```bash
   npm run build
   ```

2. **Start production server**
   ```bash
   npm run start
   ```

## 🤝 Contributing

1. Create a feature branch from `main`
2. Make your changes following the coding standards
3. Run tests and ensure all checks pass
4. Submit a pull request with a clear description

## 📚 Documentation

- [Implementation Plan](./Docs/Implementation.md)
- [Project Structure](./Docs/project_structure.md)
- [UI/UX Guidelines](./Docs/UI_UX_doc.md)
- [Bug Tracking](./Docs/Bug_tracking.md)

## 📄 License

This project is licensed under the MIT License.

## 🆘 Support

For support and questions:

- Check the documentation in `/Docs`
- Review the implementation plan
- Create an issue for bugs or feature requests

---

**Stage 1: Foundation & Setup** - ✅ Complete
**Stage 2: Core Navigation & Layout** - ✅ Complete

The responsive navigation system with sidebar, header, site selector, and keyboard navigation is now fully functional and ready for Stage 3: Dashboard Implementation.
