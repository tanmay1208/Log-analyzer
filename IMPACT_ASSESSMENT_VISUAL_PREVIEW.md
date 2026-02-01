# Impact Assessment UI - Visual Preview

## 🎨 New Design: Highlighted Impact Assessment Sub-Tile

### Visual Layout

```
┌─────────────────────────────────────────────────────────────────────┐
│  🧾 Domain-Aware Incident Analysis                                   │
│  ─────────────────────────────────────────────────────────────────  │
│                                                                      │
│  **Correlation Information:**                                        │
│  - Correlation ID: 1065572156                                        │
│  - Activity: Send Closure request to Sigma                           │
│  - Primary Component: dop-backend                                    │
│                                                                      │
│  🔍 **Observed Behavior**                                            │
│  - Retry loop detected: 3 retries within 5 minutes                  │
│  - External system integration failure (Sigma)                      │
│                                                                      │
│  🧠 **Failure Classification**                                        │
│  ASYNC_WORKFLOW_EXTERNAL_INTEGRATION_RETRY                          │
│                                                                      │
│  ┌───────────────────────────────────────────────────────────────┐ │
│  │  🎯 Impact Assessment                                          │ │
│  │  ─────────────────────────────────────────────────────────── │ │
│  │                                                               │ │
│  │  ┌─────────────────────┐  ┌─────────────────────┐         │ │
│  │  │ FUNCTIONAL IMPACT    │  │ TECHNICAL IMPACT     │         │ │
│  │  │ Order processing    │  │ No application crash │         │ │
│  │  │ blocked - cannot    │  │ - service continues  │         │ │
│  │  │ retrieve order data │  │   running but with   │         │ │
│  │  │ due to database     │  │   degraded           │         │ │
│  │  │ connection failure  │  │   functionality     │         │ │
│  │  └─────────────────────┘  └─────────────────────┘         │ │
│  │                                                               │ │
│  │  ┌─────────────────────┐  ┌─────────────────────┐         │ │
│  │  │ BLAST RADIUS         │  │ TECHNICAL SEVERITY  │         │ │
│  │  │ Single order         │  │ [LOW]               │         │ │
│  │  │ affected             │  │                     │         │ │
│  │  └─────────────────────┘  └─────────────────────┘         │ │
│  │                                                               │ │
│  │  ┌─────────────────────┐                                    │ │
│  │  │ FUNCTIONAL SEVERITY   │                                    │ │
│  │  │ [MEDIUM]             │                                    │ │
│  │  └─────────────────────┘                                    │ │
│  └───────────────────────────────────────────────────────────────┘ │
│                                                                      │
│  🔄 **Retry Loop Detected**                                         │
│  - Retry Count: 3                                                   │
│  - Time Gap: 5 minutes                                              │
│                                                                      │
│  ... (rest of the analysis)                                         │
└─────────────────────────────────────────────────────────────────────┘
```

## 🎨 Design Features

### 1. **Highlighted Container**
- **Background**: Gradient (light blue/purple tint)
- **Border**: 2px solid primary color
- **Border Radius**: 12px (rounded corners)
- **Shadow**: Subtle shadow for depth
- **Padding**: 20px for breathing room

### 2. **Header**
- **Icon**: 🎯 (target emoji)
- **Text**: "Impact Assessment" in bold
- **Style**: Larger font, colored border-bottom
- **Color**: Primary color (blue/purple)

### 3. **Metric Cards (Grid Layout)**
- **Layout**: Responsive grid (2-3 columns on desktop, 1 column on mobile)
- **Card Style**: White background, rounded corners, subtle border
- **Hover Effect**: Slight lift on hover
- **Spacing**: 15px gap between cards

### 4. **Severity Badges**
- **CRITICAL**: Red badge 🔴
- **HIGH**: Orange badge 🟠
- **MEDIUM**: Yellow badge 🟡
- **LOW**: Green badge 🟢
- **Style**: Rounded pill shape, uppercase text

### 5. **Responsive Design**
- Desktop: 2-3 columns
- Tablet: 2 columns
- Mobile: 1 column (stacked)

## 🌓 Dark Mode Support

- **Background**: Darker gradient with blue/purple tint
- **Cards**: Dark background (#2d2d44)
- **Text**: Light text (#e0e0e0)
- **Borders**: Lighter borders for visibility
- **Shadows**: Enhanced shadows for depth

## 📱 Mobile View

On mobile devices, the grid collapses to a single column:

```
┌─────────────────────────────┐
│  🎯 Impact Assessment       │
│  ─────────────────────────  │
│                             │
│  ┌───────────────────────┐ │
│  │ FUNCTIONAL IMPACT      │ │
│  │ Order processing      │ │
│  │ blocked...            │ │
│  └───────────────────────┘ │
│                             │
│  ┌───────────────────────┐ │
│  │ TECHNICAL IMPACT       │ │
│  │ No application crash   │ │
│  └───────────────────────┘ │
│                             │
│  ... (stacked vertically)  │
└─────────────────────────────┘
```

## ✨ Visual Highlights

1. **Standout Design**: The impact assessment section is visually distinct from other sections
2. **Easy Scanning**: Grid layout makes it easy to quickly see all impact metrics
3. **Color Coding**: Severity badges provide instant visual feedback
4. **Professional Look**: Modern card-based design with subtle animations
5. **Accessibility**: Clear labels and readable text sizes

