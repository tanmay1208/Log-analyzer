# Correlation Fields in Incident Analysis - Explanation

## What is Correlation?

**Correlation** means grouping related errors together. Instead of showing each error separately, the tool groups errors that belong to the same order, activity, or workflow together.

## Correlation Fields Displayed

In the **Incident Analysis** tab, you'll see a section called **"Correlation Information"** that includes:

### 1. **Correlation ID**
- **What it is**: The main identifier that groups errors together
- **Examples**: 
  - `orderId` (e.g., `1060159704_0`)
  - `ROOT_ORDER_ID` (e.g., `1074140240_0`)
  - `EXTERNAL_ORDER_ID`
- **Purpose**: All errors with the same Correlation ID are analyzed together as one incident
- **Why it matters**: If you have 5 errors for the same order, you get ONE incident report instead of 5 separate reports

### 2. **Activity Name**
- **What it is**: The name of the activity/workflow step where the error occurred
- **Examples**: 
  - `Send Closure request to Sigma`
  - `ShipmentPODProvisioningActivity`
- **Purpose**: Shows which business process step failed

### 3. **Activity ID**
- **What it is**: Unique identifier for the specific activity instance
- **Examples**: `019B8D62B209701A95351D1B1488068F`
- **Purpose**: Helps track the exact activity instance that failed

### 4. **Primary Component**
- **What it is**: The main application component where the error occurred
- **Examples**: 
  - `dop-backend`
  - `ziggo-listener-app`
- **Purpose**: Identifies which service/component is responsible

### 5. **Downstream Component** (if applicable)
- **What it is**: External system or component that the primary component interacts with
- **Examples**: `Sigma`, `ODO`, `SOM`
- **Purpose**: Shows if the error involves external system integration

## How Correlation Works

### Example Scenario:

**Without Correlation:**
```
Error 1: orderId=123, activity=Send to Sigma
Error 2: orderId=123, activity=Send to Sigma  
Error 3: orderId=123, activity=Send to Sigma
```
→ You get 3 separate error reports (confusing!)

**With Correlation:**
```
Correlation ID: 123
Activity: Send to Sigma
→ ONE incident report analyzing all 3 errors together
```
→ You get 1 unified incident report (clear!)

## Priority Order for Correlation

The tool uses this priority to determine the Correlation ID:

1. **First Priority**: `orderId` or `ROOT_ORDER_ID` (if found)
2. **Second Priority**: `activityId` + `activityName` (if orderId not found)
3. **Third Priority**: `planId` (if neither above found)
4. **Fourth Priority**: Component name (if nothing else found)

## Why This Matters

### Benefits:
1. **Unified Analysis**: All related errors analyzed together
2. **Better Context**: See the full picture of what went wrong
3. **Retry Detection**: Can detect if the same error is repeating
4. **Root Cause**: Easier to find the actual root cause when errors are grouped
5. **Action Items**: Clear recommendations for the entire incident, not individual errors

### Example:

If you have these logs:
```
{"orderId": "123", "activity": "Send to Sigma", "Severity": "ERROR"}
{"orderId": "123", "activity": "Send to Sigma", "Severity": "ERROR"}
{"orderId": "123", "activity": "Send to Sigma", "Severity": "ERROR"}
```

**Correlation Analysis Shows:**
- **Correlation ID**: `123`
- **Activity**: `Send to Sigma`
- **Retry Loop Detected**: Yes (3 retries)
- **Analysis**: All 3 errors are for the same order and activity → This is a retry loop, not 3 separate issues

## In Simple Terms

**Correlation = "These errors belong together"**

Just like grouping all complaints about the same customer together, correlation groups all errors about the same order/activity together so you can:
- See the full picture
- Understand the pattern
- Get better recommendations
- Avoid duplicate analysis

