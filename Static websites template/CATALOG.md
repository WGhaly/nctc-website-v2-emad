# Website Component & Section Catalog

This catalog provides a comprehensive index of all available components and sections for building advanced static websites. Each entry includes metadata to help with selection and integration.

## How to Use This Catalog

- **Category**: The type/purpose of the component
- **Complexity**: Simple (minimal dependencies), Moderate (some animation/state), Advanced (complex interactions)
- **Dependencies**: Key libraries required (all assume React, TypeScript, Tailwind CSS, and shadcn/ui)
- **Best For**: Recommended use cases

---

## 📦 COMPONENTS

### Navigation Components

#### 1. Simple Nav
- **File**: `Template components/Nav/Simple Nav.md`
- **Complexity**: Simple
- **Dependencies**: lucide-react, shadcn/ui (Sheet, Button, MenuToggle)
- **Description**: Clean header with logo, responsive mobile menu, and ghost button links
- **Best For**: Clean corporate sites, SaaS landing pages, portfolios
- **Features**: Sticky header, backdrop blur, mobile-responsive sheet menu

#### 2. Nav Dropdowns
- **File**: `Template components/Nav/Nav Dropdowns.md`
- **Complexity**: Moderate
- **Dependencies**: lucide-react, shadcn/ui, React state management
- **Description**: Navigation with dropdown menus for complex site structures
- **Best For**: Multi-page websites, documentation sites, platforms with nested navigation
- **Features**: Hover dropdowns, keyboard navigation, mobile-friendly

#### 3. Nav Hover Menu
- **File**: `Template components/Nav/Nav hover menu.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, lucide-react, shadcn/ui
- **Description**: Animated navigation with hover effects and smooth transitions
- **Best For**: Modern agencies, creative portfolios, design-forward brands
- **Features**: Smooth hover animations, visual feedback, responsive design

#### 4. Nav Buttons Phone
- **File**: `Template components/Nav/Nav buttons phone.md`
- **Complexity**: Simple
- **Dependencies**: lucide-react, shadcn/ui
- **Description**: Mobile-optimized navigation with prominent CTA buttons
- **Best For**: Mobile-first apps, conversion-focused landing pages
- **Features**: Mobile-optimized, prominent CTAs, touch-friendly

---

### Card Components

#### 5. Cards for Services
- **File**: `Template components/Cards/Cards for services.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, shadcn/ui Card
- **Description**: Animated service cards with expandable descriptions on hover
- **Best For**: Service pages, feature showcases, product listings
- **Features**: Hover-triggered animations, expandable content, image support

#### 6. Meteor Card
- **File**: `Template components/Cards/Mateior card.md`
- **Complexity**: Advanced
- **Dependencies**: Framer Motion, custom canvas animations
- **Description**: Eye-catching cards with meteor/particle effects
- **Best For**: Premium product showcases, highlighted features, hero CTAs
- **Features**: Particle animations, attention-grabbing effects, customizable

---

### Button Components

#### 7. Shining Border Buttons
- **File**: `Template components/Buttons/Shining border buttons.md`
- **Complexity**: Moderate
- **Dependencies**: class-variance-authority, custom CSS gradients
- **Description**: Neon-style buttons with animated glowing borders
- **Best For**: CTAs, hero sections, premium features, modern tech brands
- **Features**: Animated glow effects, multiple variants (default, solid, ghost), customizable colors

---

### Image Components

#### 8. Expanding Images
- **File**: `Template components/Images/Expanding images.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, React state
- **Description**: Image gallery with expand-on-click functionality
- **Best For**: Portfolios, product galleries, case studies
- **Features**: Click-to-expand, smooth animations, grid layouts

#### 9. Horizontal Split
- **File**: `Template components/Images/Horizontal split.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, React interactions
- **Description**: Split-screen image comparison with draggable divider
- **Best For**: Before/after showcases, product comparisons, visual transformations
- **Features**: Interactive split control, smooth transitions, responsive

---

### Map Components

#### 10. Connecting Map Dots
- **File**: `Template components/Maps/connecting map dots.md`
- **Complexity**: Advanced
- **Dependencies**: Custom SVG animations, canvas rendering
- **Description**: Interactive map with animated connection lines between locations
- **Best For**: Global presence displays, network visualizations, location showcases
- **Features**: Animated connections, interactive markers, customizable locations

#### 11. Rotating Globe
- **File**: `Template components/Maps/Rotating Globe.md`
- **Complexity**: Advanced
- **Dependencies**: Three.js or Canvas, complex 3D rendering
- **Description**: 3D rotating globe with location markers
- **Best For**: International companies, global services, tech demos
- **Features**: 3D rotation, location pins, interactive controls

---

### Pricing Components

#### 12. Pricing 3 Cards + Hero
- **File**: `Template components/Pricing/Pricing 3 cards + hero.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, @number-flow/react, canvas-confetti
- **Description**: Complete pricing section with 3 tiers, toggle, and celebratory effects
- **Best For**: SaaS pricing pages, product tiers, subscription models
- **Features**: Monthly/yearly toggle, animated numbers, confetti on toggle, popular badge

---

### Special Effect Components

#### 13. Announcement Bar
- **File**: `Template components/Announcement.md`
- **Complexity**: Simple
- **Dependencies**: Basic React
- **Description**: Top banner for announcements, updates, or promotional messages
- **Best For**: Product launches, updates, limited-time offers
- **Features**: Dismissible, sticky positioning, customizable styling

#### 14. Funky Phone
- **File**: `Template components/Funcky phone.md`
- **Complexity**: Moderate
- **Dependencies**: CSS animations, React
- **Description**: Animated phone mockup for showcasing mobile apps
- **Best For**: Mobile app landing pages, app showcases, feature demos
- **Features**: Screen animations, realistic phone frame, interactive display

#### 15. Particles Words
- **File**: `Template components/Particles words.md`
- **Complexity**: Advanced
- **Dependencies**: Canvas API, particle systems
- **Description**: Text that dissolves into particle effects
- **Best For**: Hero sections, attention-grabbing headlines, creative agencies
- **Features**: Particle animations, text morphing, performance-optimized

---

## 📄 SECTIONS

### Hero Sections

#### 16. Hero Section (with Text Rotate)
- **File**: `Template sections/Hero sections/Hero section.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, custom TextRotate component
- **Description**: Dynamic hero with rotating text animation
- **Best For**: Multi-purpose homepages, value proposition displays
- **Features**: Rotating text animation, customizable timing, smooth transitions

#### 17. Beams Background Hero
- **File**: `Template sections/Hero sections/Beams.md`
- **Complexity**: Advanced
- **Dependencies**: Canvas API, Framer Motion, complex animations
- **Description**: Hero with animated light beam background effects
- **Best For**: Tech products, AI/ML companies, modern SaaS
- **Features**: Animated light beams, intensity controls, performant rendering

#### 18. Gradient Hero
- **File**: `Template sections/Hero sections/Gradient.md`
- **Complexity**: Simple
- **Dependencies**: CSS gradients, Tailwind CSS
- **Description**: Clean hero with animated gradient background
- **Best For**: Minimalist brands, clean designs, fast-loading pages
- **Features**: CSS gradient animations, lightweight, responsive

#### 19. Fading Lines Hero
- **File**: `Template sections/Hero sections/Fading lines.md`
- **Complexity**: Moderate
- **Dependencies**: SVG animations, CSS
- **Description**: Hero with subtle animated line patterns
- **Best For**: Professional services, B2B SaaS, corporate sites
- **Features**: Subtle animations, professional aesthetic, clean design

#### 20. Hero Shifting Statement
- **File**: `Template sections/Hero sections/Hero shifting statment.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, text animations
- **Description**: Hero with shifting/sliding text statements
- **Best For**: Dynamic messaging, multiple value propositions, storytelling
- **Features**: Text sliding animations, multiple messages, auto-rotation

---

### Footer Sections

#### 21. Taped Design Footer
- **File**: `Template sections/Footers/Footer.md`
- **Complexity**: Simple
- **Dependencies**: Next.js Link, lucide-react, custom SVG
- **Description**: Creative footer with decorative tape elements
- **Best For**: Creative agencies, design studios, modern brands
- **Features**: Unique tape decoration, social links, responsive layout

---

### General/Feature Sections

#### 22. Shinning Edge Cards (Horizontal)
- **File**: `Template sections/General sections/shinning edge cards Horizontal.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, gradient effects
- **Description**: Horizontal card layout with glowing edge effects
- **Best For**: Feature highlights, benefits sections, service showcases
- **Features**: Glowing borders, horizontal scrolling, modern aesthetics

#### 23. Shinning Edge Cards (Vertical)
- **File**: `Template sections/General sections/Shinning edge cards Verticle.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, gradient effects
- **Description**: Vertical card grid with glowing edge effects
- **Best For**: Feature grids, product benefits, capabilities showcase
- **Features**: Glowing borders, grid layout, hover effects

#### 24. Dotted Waves
- **File**: `Template sections/General sections/Dotted Waves.md`
- **Complexity**: Advanced
- **Dependencies**: Canvas/SVG, wave animations
- **Description**: Animated dotted wave background pattern
- **Best For**: Section dividers, background effects, modern designs
- **Features**: Animated waves, dotted pattern, customizable colors

---

### Customer/Social Proof Sections

#### 25. Floating Customers Bar
- **File**: `Template sections/Customers/floading customers bar.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, auto-scroll animations
- **Description**: Auto-scrolling logo carousel for customer/partner logos
- **Best For**: Social proof, partner showcases, client lists
- **Features**: Auto-scroll, infinite loop, pause on hover

#### 26. 3 Changing Customers
- **File**: `Template sections/Customers/3 changing customers.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, state management
- **Description**: Featured customer showcase with rotating highlights
- **Best For**: Case study highlights, featured clients, testimonial rotation
- **Features**: Auto-rotation, 3-up layout, smooth transitions

---

### Testimonial Sections

#### 27. Floating Cards Testimonials
- **File**: `Template sections/Testimonials/floating cards.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, 3D transforms
- **Description**: Testimonial cards with floating/3D hover effects
- **Best For**: Trust building, review showcases, social proof
- **Features**: 3D hover effects, floating animations, quote styling

---

### People Sections

#### 28. Floating Cards (Team)
- **File**: `Template sections/People/Floating cards.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, 3D transforms
- **Description**: Team member cards with floating hover effects
- **Best For**: About pages, team showcases, leadership displays
- **Features**: 3D hover effects, profile info, social links

---

### Blog Sections

#### 29. Shifting News
- **File**: `Template sections/Blog/shifting news.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, layout animations
- **Description**: Blog/news section with shifting layout animations
- **Best For**: Blog listings, news feeds, content showcases
- **Features**: Layout animations, article previews, dynamic grid

#### 30. Vertical Carousel Cards
- **File**: `Template sections/Blog/Verticle carosell cards.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, carousel logic
- **Description**: Vertical scrolling carousel for blog posts
- **Best For**: Featured articles, blog highlights, content rotation
- **Features**: Vertical carousel, auto-scroll, navigation controls

---

### Comparison Sections

#### 31. Shifting Line Comparison
- **File**: `Template sections/Comparisons/shifting line.md`
- **Complexity**: Moderate
- **Dependencies**: Framer Motion, SVG animations
- **Description**: Animated comparison section with shifting line indicators
- **Best For**: Feature comparisons, before/after, product tiers
- **Features**: Animated indicators, comparison tables, visual highlights

---

### Image Sections

#### 32. Parallax Images
- **File**: `Template sections/Images/Paralex images.md`
- **Complexity**: Moderate
- **Dependencies**: Scroll animations, transform calculations
- **Description**: Image section with parallax scrolling effects
- **Best For**: Visual storytelling, portfolios, immersive experiences
- **Features**: Parallax scrolling, depth effects, smooth animations

#### 33. Rainbow Images
- **File**: `Template sections/Images/Rainbow images.md`
- **Complexity**: Moderate
- **Dependencies**: CSS filters, gradient overlays
- **Description**: Images with animated rainbow/gradient overlay effects
- **Best For**: Creative portfolios, art showcases, vibrant brands
- **Features**: Gradient animations, color overlays, hover effects

#### 34. Scroll Images
- **File**: `Template sections/Images/scroll images.md`
- **Complexity**: Moderate
- **Dependencies**: Intersection Observer, scroll-triggered animations
- **Description**: Images that animate on scroll into view
- **Best For**: Long-form content, storytelling, progressive reveal
- **Features**: Scroll-triggered, fade/slide animations, optimized loading

---

### Analytics Sections

#### 35. Heatmap Analytics
- **File**: `Template sections/Analytics/heatmap analytics.md`
- **Complexity**: Advanced
- **Dependencies**: Data visualization libraries, Canvas/SVG
- **Description**: Visual heatmap display for analytics/data
- **Best For**: Dashboard showcases, data-driven products, analytics platforms
- **Features**: Heatmap visualization, interactive, customizable data

---

## 🎯 Quick Selection Guide

### By Website Type

**SaaS Landing Page**: 
- Simple Nav (#1), Beams Hero (#17), Pricing 3 Cards (#12), Cards for Services (#5), Floating Customers Bar (#25), Footer (#21)

**Portfolio Site**:
- Nav Hover Menu (#3), Gradient Hero (#18), Expanding Images (#8), Parallax Images (#32), Floating Cards Team (#28), Footer (#21)

**Agency Website**:
- Simple Nav (#1), Hero Shifting Statement (#20), Shinning Edge Cards Horizontal (#22), Shifting News (#29), Testimonials (#27), Footer (#21)

**E-commerce/Product**:
- Nav Dropdowns (#2), Fading Lines Hero (#19), Meteor Cards (#6), Horizontal Split (#9), Comparison (#31), Footer (#21)

**Tech/AI Product**:
- Simple Nav (#1), Beams Hero (#17), Particles Words (#15), Heatmap Analytics (#35), Rotating Globe (#11), Footer (#21)

### By Complexity Level

**Simple Projects** (Fast development):
- Components: #1, #7, #13, #14
- Sections: #18, #19, #21

**Moderate Projects** (Balanced features):
- Components: #2, #3, #5, #8, #9, #12
- Sections: #16, #20, #22, #23, #25, #26, #27, #28, #29, #30, #31, #32, #33, #34

**Advanced Projects** (Full features):
- Components: #6, #10, #11, #15
- Sections: #17, #24, #35

---

## 📋 Technical Requirements

### Base Stack (All Components)
- React 18+
- TypeScript
- Tailwind CSS 3+
- shadcn/ui components
- Node.js 18+

### Common Additional Dependencies
- **Framer Motion**: Animation library (used in ~70% of components)
- **lucide-react**: Icon library
- **class-variance-authority**: Component variants
- **next/link**: Next.js routing (can be replaced with React Router)

### Specialized Dependencies
- **@number-flow/react**: Animated numbers (Pricing)
- **canvas-confetti**: Celebration effects (Pricing)
- **Three.js**: 3D effects (Rotating Globe)
- **Canvas API**: Custom animations (Particles, Beams, Dotted Waves)

---

## 🔄 Version Information
- Catalog Version: 1.0
- Last Updated: January 2026
- Total Components: 15
- Total Sections: 20
- Total Templates: 35

---

## 📝 Notes

1. All components are designed for shadcn/ui project structure
2. All components include setup instructions within their files
3. Components can be customized via props and Tailwind classes
4. Mobile responsiveness is built into all components
5. Performance considerations are documented where relevant
6. Accessibility features are included in most components

For integration instructions, see [INSTRUCTIONS.md](INSTRUCTIONS.md)
For usage guide, see [README.md](README.md)
