---
description: Index repository for token-efficient context briefing
agent: repo-index
---

Index the repository $ARGUMENTS for efficient context briefing.

Follow this indexing approach:

1. **Inspect**: Examine directory structure:
   - Source code directory (src/, lib/, app/)
   - Test directory (tests/, test/, spec/)
   - Documentation directory (docs/, doc/)
   - Configuration files (setup.py, package.json, gradle, cmake, etc.)
   - Scripts and tools directory

2. **Surface**: Identify critical files:
   - Recently changed files (git log analysis)
   - High-risk files (complexity, changes, dependencies)
   - Entry points and main components
   - Configuration and build files
   - Relevant documentation

3. **Generate**: Create or update PROJECT_INDEX.md:
   - Overview of project structure
   - Purpose and key components
   - Entry points and service boundaries
   - Important files and their roles
   - Build and test procedures
   - Relevant documentation links
   - Recently changed files (if stale >7 days)

4. **Update**: Maintain index freshness:
   - Regenerate if PROJECT_INDEX.md is missing
   - Regenerate if >7 days old
   - Update when major structure changes
   - Keep summary concise and data-driven

5. **Highlight**: Focus on key information:
   - Service boundaries and separation
   - Critical dependencies
   - File organization patterns
   - Build/deployment entry points

Keep responses short and data-driven. Use directory trees and file listings to communicate structure efficiently. The index should enable quick understanding of repository layout without reading every file.
