# Stencil Language Extension for Zed

A minimal Zed extension that provides syntax highlighting for Stencil template files.

## What is Stencil?

Stencil is a simple and powerful template language for Swift. It provides a syntax for Django-inspired template inheritance and is commonly used with tools like Sourcery for code generation.

## Features

- Syntax highlighting for Stencil template syntax
- Support for `.stencil` file extensions
- No compilation required - pure Tree-sitter queries

## Installation

### Manual Installation (Development)

1. Clone or download this repository
2. Open Zed and go to Extensions
3. Click "Install Dev Extension" and select this folder
4. The extension should now be active for `.stencil` files

## Supported File Extensions

- `.stencil` - Stencil template files

## Stencil Syntax Highlighting

The extension highlights the following Stencil constructs:

### Template Expressions
```stencil
{{ variable }}
{{ object.property }}
{{ array.count }}
```

### Template Statements
```stencil
{% if condition %}
  Content here
{% endif %}

{% for item in items %}
  {{ item }}
{% endfor %}
```

### Comments
```stencil
{# This is a comment #}
```

### Template Inheritance
```stencil
{% extends "base.stencil" %}

{% block content %}
  Block content here
{% endblock %}
```

### Keywords and Operators
- Control flow: `if`, `endif`, `else`, `elif`, `for`, `endfor`, `in`
- Template structure: `block`, `endblock`, `extends`, `include`
- Operators: `==`, `!=`, `and`, `or`, `not`, etc.
- Literals: strings, numbers, booleans (`true`, `false`)

## File Structure

```
StencilLanguage/
├── extension.toml              # Main extension configuration
├── README.md                   # This file
└── languages/
    └── stencil/
        ├── config.toml         # Language configuration
        └── highlights.scm      # Syntax highlighting rules
```

## Development

### No Compilation Required

This extension uses only Tree-sitter queries for syntax highlighting, so no Rust compilation is needed. The extension works purely through:

1. `extension.toml` - Defines the extension and references the HTML tree-sitter grammar
2. `languages/stencil/config.toml` - Basic language configuration
3. `languages/stencil/highlights.scm` - Syntax highlighting rules

### Customizing Syntax Highlighting

Edit `languages/stencil/highlights.scm` to adjust the syntax highlighting rules. The file uses Tree-sitter query syntax to match different parts of Stencil templates.

### Testing

Create test `.stencil` files to verify the syntax highlighting works correctly. The extension should automatically activate when opening `.stencil` files in Zed.

## Tree-sitter Grammar

Currently uses the HTML tree-sitter grammar as a base since Stencil templates often contain HTML content. For more accurate parsing, a dedicated Stencil tree-sitter grammar could be created in the future.

## Contributing

1. Fork this repository
2. Make your changes to the highlighting rules
3. Test with various Stencil template files
4. Submit a pull request

## License

MIT License

## References

- [Stencil Documentation](https://stencil.fuller.li/)
- [Zed Extension Documentation](https://zed.dev/docs/extensions)
- [Tree-sitter Documentation](https://tree-sitter.github.io/tree-sitter/)