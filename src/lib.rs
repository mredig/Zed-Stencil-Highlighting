use zed::LanguageServerId;
use zed_extension_api::{self as zed, Result};

struct StencilExtension {
    cached_binary_path: Option<String>,
}

impl StencilExtension {
    fn language_server_binary_path(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<String> {
        if let Some(path) = &self.cached_binary_path {
            if std::fs::metadata(path).map_or(false, |stat| stat.is_file()) {
                return Ok(path.clone());
            }
        }

        // For now, we'll use a simple HTML language server since Stencil often contains HTML
        // In the future, you might want to implement a dedicated Stencil language server
        // or configure an existing one that supports template languages
        
        // Try to find html-languageserver (from npm)
        if let Some(path) = worktree.which("html-languageserver") {
            self.cached_binary_path = Some(path.clone());
            return Ok(path);
        }

        // Try to find vscode-html-language-server
        if let Some(path) = worktree.which("vscode-html-language-server") {
            self.cached_binary_path = Some(path.clone());
            return Ok(path);
        }

        // Fallback: try to install html-languageserver via npm
        let install_output = worktree.shell_env().run_command("npm", ["install", "-g", "vscode-langservers-extracted"]);
        if install_output.is_ok() {
            if let Some(path) = worktree.which("vscode-html-language-server") {
                self.cached_binary_path = Some(path.clone());
                return Ok(path);
            }
        }

        Err("HTML language server not found. Please install vscode-langservers-extracted via npm.".to_string())
    }
}

impl zed::Extension for StencilExtension {
    fn new() -> Self {
        Self {
            cached_binary_path: None,
        }
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        let binary_path = self.language_server_binary_path(language_server_id, worktree)?;
        
        Ok(zed::Command {
            command: binary_path,
            args: vec!["--stdio".to_string()],
            env: Default::default(),
        })
    }

    fn label_for_completion(
        &self,
        _language_server_id: &LanguageServerId,
        completion: zed::lsp::Completion,
    ) -> Option<zed::CodeLabel> {
        // Customize completion labels for Stencil-specific constructs
        match completion.kind? {
            zed::lsp::CompletionKind::Keyword => {
                // Highlight Stencil keywords differently
                Some(zed::CodeLabel {
                    spans: vec![zed::CodeLabelSpan::literal(completion.label, Some("keyword".into()))],
                    filter_range: 0..completion.label.len(),
                    code: completion.label,
                })
            }
            zed::lsp::CompletionKind::Variable => {
                // Style template variables
                Some(zed::CodeLabel {
                    spans: vec![zed::CodeLabelSpan::literal(completion.label, Some("variable".into()))],
                    filter_range: 0..completion.label.len(),
                    code: completion.label,
                })
            }
            zed::lsp::CompletionKind::Function => {
                // Style template functions/filters
                Some(zed::CodeLabel {
                    spans: vec![
                        zed::CodeLabelSpan::literal(completion.label.clone(), Some("function".into())),
                        zed::CodeLabelSpan::literal("()".to_string(), Some("punctuation".into())),
                    ],
                    filter_range: 0..completion.label.len(),
                    code: format!("{}()", completion.label),
                })
            }
            _ => None,
        }
    }

    fn label_for_symbol(
        &self,
        _language_server_id: &LanguageServerId,
        symbol: zed::lsp::Symbol,
    ) -> Option<zed::CodeLabel> {
        // Customize symbol labels in the outline/symbol view
        match symbol.kind {
            zed::lsp::SymbolKind::Function => {
                // For Stencil macros and functions
                Some(zed::CodeLabel {
                    spans: vec![
                        zed::CodeLabelSpan::literal("macro ".to_string(), Some("keyword".into())),
                        zed::CodeLabelSpan::literal(symbol.name, Some("function".into())),
                    ],
                    filter_range: "macro ".len()..symbol.name.len() + "macro ".len(),
                    code: symbol.name,
                })
            }
            zed::lsp::SymbolKind::Variable => {
                // For template variables
                Some(zed::CodeLabel {
                    spans: vec![zed::CodeLabelSpan::literal(symbol.name, Some("variable".into()))],
                    filter_range: 0..symbol.name.len(),
                    code: symbol.name,
                })
            }
            _ => None,
        }
    }
}

zed::register_extension!(StencilExtension);