# JIRA CSV Import Instructions

## Files Created
1. `jira_epics_import.csv` - 9 Epics for Phase 3 migration
2. `jira_stories_import.csv` - 571 Stories with detailed selenium3 references

## Import Order
**IMPORTANT**: Import Epics FIRST, then Stories (Stories link to Epics)

### Step 1: Import Epics
1. Go to JIRA → Settings → System → Import & Export → CSV Import
2. Upload `jira_epics_import.csv`
3. Map fields:
   - Issue Type → Epic
   - Summary → Summary
   - Description → Description
   - Epic Name → Epic Name
   - Labels → Labels
   - Components → Components
4. Complete import and note the Epic Keys (e.g., EP-851, EP-852, etc.)

### Step 2: Import Stories  
1. Upload `jira_stories_import.csv`
2. Map fields:
   - Issue Type → Story
   - Summary → Summary  
   - Description → Description
   - Epic Link → Epic Link (links to imported Epics)
   - Story Points → Story Points
   - Labels → Labels
   - Components → Components
3. Complete import

## Custom Fields (Optional)
If you want to create custom fields for better tracking:
- **Account Types**: Multi-select (DIRECT, CUSTODY, CLEARING, FICA)
- **Fund Types**: Multi-select (VNAV, SNAV, MMF)
- **Test Types**: Multi-select (Purchase, Redemption, Exchange)
- **Selenium3 Files**: Text field
- **Selenium3 Tags**: Text field
- **Scenario Count**: Number field

## Validation
After import, verify:
- All 9 Epics imported successfully
- All 571 Stories imported and linked to correct Epics
- Story Points totaling 1,638 points
- Epic descriptions contain selenium3 references

## Troubleshooting
- If Epic Links fail: Manually link Stories to Epics using bulk edit
- If special characters cause issues: Open CSV in Excel and re-save as UTF-8
- If import fails: Try importing in smaller batches (100 stories at a time)

## Sprint Planning
- Average story size: 2.9 points
- Recommended sprint capacity: 20-25 points per developer
- Epic completion time: 4-8 sprints per Epic depending on team size
