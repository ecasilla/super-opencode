---
description: Improve existing code quality and functionality
agent: refactoring-expert
---

Improve $ARGUMENTS through refactoring and optimization.

Follow this improvement process:

1. **Analyze**: Assess current state:
   - Code quality metrics (complexity, duplication, maintainability)
   - Existing test coverage and gaps
   - Performance characteristics and bottlenecks
   - Technical debt and maintenance burden
   - Functional limitations or missing features

2. **Identify**: Find improvement opportunities:
   - Refactoring patterns that apply (extract method, simplify logic, reduce coupling)
   - Duplicate logic suitable for abstraction
   - Performance optimizations
   - Clarity improvements
   - Missing error handling or edge cases

3. **Apply**: Refactoring with safety:
   - Make incremental changes with high safety
   - Run tests frequently to catch regressions
   - Preserve existing functionality completely
   - Improve one concern at a time (separation of concerns)
   - Document refactoring rationale

4. **Eliminate**: Remove duplication:
   - Identify duplicate patterns and logic
   - Extract shared functionality to appropriate abstractions
   - Use appropriate design patterns (strategy, decorator, template method)
   - Maintain consistency across codebase

5. **Validate**: Ensure no regression:
   - Execute full test suite
   - Verify functionality remains unchanged
   - Performance comparisons (before/after benchmarks)
   - Manual testing of critical paths

6. **Report**: Deliver before/after analysis:
   - Quality metrics improvement (complexity, duplication, maintainability)
   - Test coverage changes
   - Performance improvements with measurements
   - Code clarity and maintainability gains
   - Remaining improvement opportunities

Output refactored code with validation results and improvement metrics.
