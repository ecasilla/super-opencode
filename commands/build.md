---
description: Project building, compilation, and packaging
agent: devops-architect
---

Build the project $ARGUMENTS.

Follow this systematic approach:

1. **Analyze**: Inspect project structure and build configurations (Makefile, package.json, setup.py, gradle, cmake, etc.). Identify build tools and dependencies.

2. **Validate**: Check environment setup, tool versions, and required dependencies. Verify pre-build conditions (linting passes, tests are available).

3. **Execute**: Run build process with monitoring and verbose output. Track build stages and resource usage. Handle intermediate outputs.

4. **Optimize**: Analyze build artifacts for size and efficiency. Remove unnecessary artifacts. Optimize compilation flags and output.

5. **Package**: Create distribution packages if applicable. Generate checksums and manifests. Prepare deployment artifacts.

6. **Report**: Document build results with:
   - Success/failure status
   - Build time and resource metrics
   - Artifact locations and sizes
   - Any warnings or diagnostic messages
   - Next steps for testing or deployment

Handle build errors with detailed diagnostic analysis. Provide solutions for common issues.
