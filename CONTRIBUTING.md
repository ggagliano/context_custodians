# Contributing to Context Custodians

Thank you for your interest in contributing to Context Custodians! We welcome contributions from the community.

## Development Setup

### Prerequisites
- Python 3.8 or higher
- pip
- git

### Setup
```bash
# Clone the repository
git clone https://github.com/vitruvyan-ai/context-custodians.git
cd context-custodians

# Install in development mode
pip install -e .[dev]

# Run tests
pytest tests/

# Run linting
flake8 vmw/
black vmw/
```

## Development Workflow

1. **Fork the repository** on GitHub
2. **Create a feature branch** from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes** following the coding standards
4. **Add tests** for new functionality
5. **Run the test suite**:
   ```bash
   pytest tests/
   ```
6. **Update documentation** if needed
7. **Commit your changes**:
   ```bash
   git commit -m "Add: Brief description of your changes"
   ```
8. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```
9. **Create a Pull Request** on GitHub

## Coding Standards

### Python Style
- Follow [PEP 8](https://pep8.org/) style guidelines
- Use [Black](https://black.readthedocs.io/) for code formatting
- Use [Flake8](https://flake8.pycqa.org/) for linting
- Maximum line length: 88 characters (Black default)

### Commit Messages
Use conventional commit format:
```
type(scope): description

[optional body]

[optional footer]
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

Examples:
```
feat(agent): add new VitalExtractorAgent
fix(config): resolve YAML parsing issue
docs(readme): update installation instructions
```

### Documentation
- Update README.md for user-facing changes
- Add docstrings to all public functions and classes
- Update CHANGELOG.md for all changes
- Use Google-style docstrings

## Testing

### Running Tests
```bash
# Run all tests
pytest

# Run with coverage
pytest --cov=vmw --cov-report=html

# Run specific test file
pytest tests/test_basic.py

# Run tests in verbose mode
pytest -v
```

### Writing Tests
- Use `unittest` framework
- Place tests in `tests/` directory
- Name test files as `test_*.py`
- Use descriptive test method names: `test_should_do_something`
- Include docstrings for test classes and methods

### Test Coverage
- Aim for >80% code coverage
- Include tests for:
  - Happy path scenarios
  - Error conditions
  - Edge cases
  - Integration between components

## Agent Development

### Creating New Agents
1. Inherit from `BaseAgent` or `EventDrivenAgent`
2. Implement required methods:
   - `initialize()`: Setup agent state
   - `execute()`: Main agent logic
   - `shutdown()`: Cleanup resources
3. Register agent in `vmw/agents/__init__.py`
4. Add configuration in `config.example.yaml`

### Agent Communication
- Use the CoordinatorAgent for inter-agent communication
- Follow the event-driven pattern
- Handle errors gracefully and log them
- Respect the agent's enabled/disabled state

## Configuration

### Adding New Configuration Options
1. Update `config.example.yaml` with new options
2. Update `vmw/core/config.py` to handle new options
3. Add validation if needed
4. Update documentation

### Configuration Schema
- Use YAML format
- Include comments explaining each option
- Provide sensible defaults
- Validate configuration on load

## Documentation

### README Updates
- Keep installation instructions current
- Update feature lists
- Add examples for new functionality
- Maintain table of contents

### Code Documentation
- Use Google-style docstrings
- Document all parameters and return values
- Include examples where helpful
- Keep docstrings up to date with code changes

## Release Process

### Version Bumping
- Follow [Semantic Versioning](https://semver.org/)
- Update version in `vmw/__init__.py`
- Update CHANGELOG.md
- Create git tag

### PyPI Release
```bash
# Build distribution
python setup.py sdist bdist_wheel

# Upload to PyPI
twine upload dist/*
```

## Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help newcomers learn and contribute
- Follow the [Contributor Covenant](https://www.contributor-covenant.org/)

## Getting Help

- **Issues**: Use GitHub Issues for bugs and feature requests
- **Discussions**: Use GitHub Discussions for questions and ideas
- **Documentation**: Check the README and docs/ directory first

## Recognition

Contributors will be recognized in:
- CHANGELOG.md for their contributions
- GitHub repository contributors list
- Future acknowledgments section

Thank you for contributing to Context Custodians! 🚀