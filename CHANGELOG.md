# Context Custodians - Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.1] - 2026-01-01

### Fixed
- **Critical**: Added missing `vmw/core/__init__.py` file that was causing `ModuleNotFoundError` during installation
- Fixed package structure to include all required `__init__.py` files for proper Python package installation

## [0.1.0] - 2026-01-01

### Added
- Initial release of Context Custodians (Vitruvyan Memory Warden)
- Multi-agent architecture with 5 specialized agents:
  - FileWatcherAgent: SHA256-based file change detection
  - VitalExtractorAgent: Information extraction from various file types
  - ContextUpdaterAgent: Automatic context file updates
  - HealthMonitorAgent: System and agent health monitoring
  - CoordinatorAgent: Workflow orchestration
- CLI interface with comprehensive commands (init, start, stop, status, scan, config, install-service)
- YAML-based configuration management
- JSON state persistence
- Systemd service integration for always-on operation
- Docker containerization support
- PyPI packaging and distribution
- Comprehensive documentation and examples

### Features
- Autonomous file monitoring with configurable intervals
- Vital information extraction from Markdown, YAML, Python, and other formats
- Real-time context updates for AI assistants
- Health monitoring and diagnostics
- Containerized deployment options
- Service management with automatic restarts

### Technical Details
- Python 3.8+ compatibility
- Dependencies: PyYAML, psutil, watchdog
- Event-driven agent communication
- Threading-based concurrent operations
- Comprehensive error handling and logging

### Documentation
- Complete README with usage examples
- Architecture documentation
- Configuration guide
- Troubleshooting section
- Development setup instructions

---

## Development Roadmap

### Planned for v0.2.0
- [ ] Custom extractor plugins system
- [ ] Webhook notifications for context updates
- [ ] Advanced pattern matching for vital information
- [ ] Performance metrics dashboard
- [ ] Integration with popular IDEs

### Planned for v0.3.0
- [ ] Multi-workspace support
- [ ] Cloud storage integration (AWS S3, Google Cloud Storage)
- [ ] Advanced NLP for better information extraction
- [ ] REST API for external integrations
- [ ] GUI monitoring interface

### Planned for v1.0.0
- [ ] Production hardening and scalability improvements
- [ ] Comprehensive test suite with CI/CD
- [ ] Plugin ecosystem
- [ ] Enterprise features (audit logging, compliance)
- [ ] Multi-language support for documentation

---

## Contributing

When contributing to this project, please:
1. Update the changelog in the same pull request
2. Follow the existing format
3. Add entries under the "Unreleased" section
4. Move items to a new version section when releasing

### Types of Changes
- **Added** for new features
- **Changed** for changes in existing functionality
- **Deprecated** for soon-to-be removed features
- **Removed** for now removed features
- **Fixed** for any bug fixes
- **Security** in case of vulnerabilities