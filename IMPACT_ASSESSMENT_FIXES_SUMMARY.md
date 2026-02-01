# Impact Assessment Fixes - Multiple Incidents Support

## Issues Fixed

### 1. ✅ Multiple Impact Assessment Sections Not Showing
**Problem:** Only the first Impact Assessment section was being processed and displayed as a tile.

**Solution:** 
- Changed from single `indexOf()` to a `while` loop that processes ALL Impact Assessment sections
- Each section is now extracted, formatted as a tile, and inserted back into the report

**Code Change:**
```javascript
// OLD: Only processed first occurrence
if (report.includes(impactStartMarker) && report.includes(impactEndMarker)) {
    // ... only first one processed
}

// NEW: Processes ALL occurrences
while (true) {
    const startIndex = formatted.indexOf(impactStartMarker, lastIndex);
    if (startIndex === -1) break;
    // ... process each one
    lastIndex = endIndex + impactEndMarker.length;
}
```

---

### 2. ✅ Impact Assessment Displayed Twice
**Problem:** The Impact Assessment header and content were showing both as a tile AND as regular text.

**Solution:**
- Removed the "🎯 **Impact Assessment**" header from the text before the markers
- Used multiple regex patterns to catch the header in various formats
- Ensured Impact Assessment bullets are not formatted as list items

**Code Change:**
```javascript
// Remove the header before Impact Assessment markers
const headerPatterns = [
    /🎯\s*\*\*Impact Assessment\*\*\s*\n\n?/g,
    /🎯\s*\*\*Impact Assessment\*\*\s*\n/g,
    /🎯\s*\*\*Impact Assessment\*\*\s*/g,
    /\*\*Impact Assessment\*\*\s*\n\n?/g,
    /Impact Assessment\s*\n\n?/g
];
headerPatterns.forEach(pattern => {
    cleanedBefore = cleanedBefore.replace(pattern, '');
});
```

---

### 3. ✅ No Gap Between Multiple Incidents
**Problem:** Multiple incidents were displayed without visual separation.

**Solution:**
- Added CSS styling for incident separators (`.incident-separator`)
- Format "---" separators as visual dividers with gradient styling
- Added proper spacing (40px margin) between incidents

**CSS Added:**
```css
.incident-separator {
    height: 2px;
    background: linear-gradient(90deg, transparent 0%, var(--primary-color) 20%, var(--primary-color) 80%, transparent 100%);
    margin: 40px 0;
    border-radius: 1px;
}
```

**Code Change:**
```javascript
// Format incident separators (---) with visual spacing
formatted = formatted.replace(/^---\s*$/gm, '<div class="incident-separator"></div>');
```

---

### 4. ✅ All Incidents Display Correctly
**Problem:** Multiple incidents needed to display with proper categorization and formatting.

**Solution:**
- Ensured all Impact Assessment sections are processed individually
- Each incident maintains its own Impact Assessment tile
- All other sections (Failure Classification, Key Findings, etc.) display correctly
- Proper bullet point formatting for non-Impact Assessment content

**Key Changes:**
- Impact Assessment bullets are skipped during list formatting (already in tiles)
- Other bullets are properly formatted as list items
- Headers and paragraphs format correctly for all incidents

---

## Technical Implementation

### Processing Flow

1. **Extract All Impact Assessment Sections**
   - Loop through report to find all `<!-- IMPACT_ASSESSMENT_START -->` markers
   - Extract content between start and end markers
   - Remove header text before markers

2. **Format Each Section**
   - Convert each Impact Assessment section to a highlighted tile
   - Insert formatted tiles back into the report

3. **Format Rest of Report**
   - Format incident separators (---)
   - Format headers, bold text, bullet points
   - Format paragraphs
   - Skip formatting inside Impact Assessment tiles

4. **Display**
   - All incidents show with proper spacing
   - Each Impact Assessment appears as a highlighted tile
   - Visual separators between incidents

---

## Files Modified

### `src/main/resources/static/index-enhanced.html`

1. **`formatIncidentReport()` function** (lines ~1962-2037)
   - Changed to process ALL Impact Assessment sections
   - Improved header removal logic
   - Added incident separator formatting

2. **Bullet point formatting** (lines ~2050-2104)
   - Skip Impact Assessment bullets (already in tiles)
   - Format other bullets as list items
   - Track Impact Assessment tiles to avoid double-formatting

3. **Paragraph formatting** (lines ~2109-2160)
   - Skip formatting inside Impact Assessment tiles
   - Skip Impact Assessment headers (🎯)
   - Proper handling of all HTML elements

4. **CSS styling** (lines ~689-688)
   - Added `.incident-separator` styling
   - Dark mode support for separators

---

## Testing Scenarios

### Test Case 1: Single Incident
- ✅ Impact Assessment displays as one highlighted tile
- ✅ No duplicate Impact Assessment
- ✅ All sections display correctly

### Test Case 2: Multiple Incidents
- ✅ Each incident has its own Impact Assessment tile
- ✅ Visual separator between incidents (40px gap)
- ✅ All incidents display with proper categorization
- ✅ No duplicate Impact Assessments

### Test Case 3: Multiple Impact Assessments in One Incident
- ✅ All Impact Assessment sections display as tiles
- ✅ No duplicates
- ✅ Proper spacing between tiles

---

## Visual Result

### Before Fixes:
- ❌ Only first Impact Assessment shown as tile
- ❌ Impact Assessment displayed twice (tile + text)
- ❌ No spacing between multiple incidents
- ❌ Some incidents not displaying correctly

### After Fixes:
- ✅ All Impact Assessment sections shown as highlighted tiles
- ✅ Impact Assessment shown only once (as tile)
- ✅ Visual separators with 40px spacing between incidents
- ✅ All incidents display correctly with proper categorization

---

## Summary

All issues have been resolved:
1. ✅ Multiple Impact Assessment sections now all display as tiles
2. ✅ Impact Assessment no longer duplicated
3. ✅ Proper spacing between multiple incidents
4. ✅ All incidents display correctly with proper categorization

The application now correctly handles:
- Single incidents
- Multiple incidents
- Multiple Impact Assessment sections
- Proper visual separation and formatting

