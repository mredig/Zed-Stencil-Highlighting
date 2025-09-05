# Stencil Language Extension for Zed

This extension provides syntax highlighting and language support for Stencil template files in the Zed editor.

## What is Stencil?

Stencil is a simple and powerful template language for Swift. It provides a syntax for Django-inspired template inheritance and is commonly used with tools like Sourcery for code generation.

## Features

- Syntax highlighting for Stencil template syntax
- Bracket matching for template delimiters (`{{`, `{%`, `{#`)
- Auto-indentation for block structures
- Code outline/navigator support
- Mixed HTML/Stencil content support
- Language server integration (HTML-based for now)

## Installation

### From Zed Extensions (Future)

Once published, you'll be able to install this extension directly from Zed's extension marketplace.

### Manual Installation (Development)

1. Clone or download this repository
2. Open Zed and go to Extensions
3. Click "Install Dev Extension" and select this folder
4. The extension should now be active

## Supported File Extensions

- `.stencil` - Stencil template files

## Language Server

This extension currently uses the HTML language server for basic functionality since Stencil templates often contain HTML. To get the best experience:

1. Install the HTML language server:
   ```bash
   npm install -g vscode-langservers-extracted
   ```

2. The extension will automatically detect and use the language server

## Stencil Syntax Support

The extension recognizes the following Stencil constructs:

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

### Includes
```stencil
{% include "partial.stencil" %}
```

### Macros
```stencil
{% macro button(title, url) %}
  <a href="{{ url }}">{{ title }}</a>
{% endmacro %}

{{ button("Click me", "/link") }}
```

## Development

### Prerequisites

- Rust (latest stable)
- Zed editor

### Building

1. Make sure you have Rust installed
2. Run `cargo build --release` to build the extension
3. The extension will be built as a WebAssembly module

### Tree-sitter Grammar

Currently, this extension uses the HTML tree-sitter grammar as a base. For full Stencil support, you might want to:

1. Create a dedicated Stencil tree-sitter grammar
2. Update the `extension.toml` to reference the new grammar
3. Adjust the syntax highlighting queries accordingly

### Customizing Syntax Highlighting

Edit the files in `languages/stencil/` to customize the language support:

- `config.toml` - Basic language configuration
- `highlights.scm` - Syntax highlighting rules
- `brackets.scm` - Bracket matching rules
- `outline.scm` - Code outline structure
- `indents.scm` - Indentation rules
- `injections.scm` - Mixed content support

### Testing

Create test `.stencil` files to verify the syntax highlighting and features work correctly. The extension should automatically activate when opening `.stencil` files.

## Contributing

1. Fork this repository
2. Make your changes
3. Test with various Stencil template files
4. Submit a pull request

## Known Limitations

- Uses HTML tree-sitter grammar instead of a dedicated Stencil grammar
- Language server support is basic (HTML-focused)
- Some advanced Stencil features may not be fully supported

## Future Improvements

- [ ] Create a dedicated Stencil tree-sitter grammar
- [ ] Implement a Stencil-specific language server
- [ ] Add snippet support for common Stencil patterns
- [ ] Improve mixed content handling (HTML + Stencil)
- [ ] Add template validation and error checking
- [ ] Support for StencilSwiftKit extensions

## License

MIT License - see LICENSE file for details

## References

- [Stencil Documentation](https://stencil.fuller.li/)
- [Zed Extension Documentation](https://zed.dev/docs/extensions)
- [Tree-sitter Documentation](https://tree-sitter.github.io/tree-sitter/)