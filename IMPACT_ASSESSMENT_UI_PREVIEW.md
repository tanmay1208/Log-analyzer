# Impact Assessment UI Preview

## Current Display (Before Changes)
```
🎯 **Impact Assessment**

- Functional Impact: Order processing blocked
- Technical Impact: No application crash
- Blast Radius: Single order
- Technical Severity: LOW
- Functional Severity: MEDIUM
```

## New Display (After Changes)
```
┌─────────────────────────────────────────────────────────┐
│  🎯 Impact Assessment                                    │
│  ─────────────────────────────────────────────────────  │
│                                                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │ Functional Impact                                │  │
│  │ Order processing blocked - cannot retrieve      │  │
│  │ order data due to database connection failure    │  │
│  └──────────────────────────────────────────────────┘  │
│                                                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │ Technical Impact                                 │  │
│  │ No application crash - service continues        │  │
│  │ running but with degraded functionality         │  │
│  └──────────────────────────────────────────────────┘  │
│                                                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │ Blast Radius                                      │  │
│  │ Single order affected                            │  │
│  └──────────────────────────────────────────────────┘  │
│                                                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │ Technical Severity: LOW                           │  │
│  └──────────────────────────────────────────────────┘  │
│                                                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │ Functional Severity: MEDIUM                    │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
```

## Visual Design
- **Background**: Light gradient (blue/purple tint) to make it stand out
- **Border**: Highlighted border with rounded corners
- **Cards**: Each impact metric in its own card/tile
- **Severity Badges**: Color-coded severity indicators
  - CRITICAL: Red
  - HIGH: Orange
  - MEDIUM: Yellow
  - LOW: Green
- **Icons**: Visual indicators for each metric type
- **Spacing**: More padding and margin to create visual separation

