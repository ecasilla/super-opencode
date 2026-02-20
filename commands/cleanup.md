---
description: Code and project cleanup with safety validation
agent: refactoring-expert
---

Clean up $ARGUMENTS with systematic safety validation.

Follow this approach:

1. **Analyze**: Identify cleanup opportunities:
   - Dead code and unreachable sections
   - Unused imports and dependencies
   - Duplicate logic and redundant structures
   - Empty files and stale configuration
   - Deprecated patterns and outdated practices

2. **Plan**: Develop cleanup strategy:
   - Safe cleanup: Low-risk changes with zero side effects
   - Aggressive cleanup: Changes requiring careful validation
   - Sequencing: Order changes to minimize interdependencies

3. **Execute**: Systematic cleanup with progressive validation:
   - Remove unused imports and dead code with zero references
   - Consolidate duplicate logic through safe abstraction
   - Eliminate empty code blocks and redundant structures
   - Improve organization and naming consistency
   - Validate no functionality loss after each change

4. **Validate**: Ensure no functional regression:
   - Run existing test suites
   - Verify all expected functionality remains
   - Check for new warnings or errors

5. **Report**: Summarize cleanup with:
   - Files modified and lines of code removed
   - Categories of cleanup performed
   - Validation results and confidence level
   - Recommendations for future maintainability

Auto-fix without approval:
- Unused imports
- Dead code with zero references
- Empty code blocks

Require approval before:
- Changes affecting indirect references
- Modifications to external exports/APIs
- Alterations to test fixtures
- Changes to configuration values
