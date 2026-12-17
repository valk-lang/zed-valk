use zed_extension_api::{self as zed, settings::LspSettings, LanguageServerId, Result};

struct ValkExtension;

impl zed::Extension for ValkExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        let lsp_settings = LspSettings::for_worktree(language_server_id.as_ref(), worktree).ok();
        let binary_settings = lsp_settings.as_ref().and_then(|s| s.binary.as_ref());

        let command = binary_settings
            .and_then(|b| b.path.clone())
            .or_else(|| worktree.which("valk"))
            .ok_or_else(|| {
                "Could not find `valk` in PATH. Install Valk or set `lsp.valk.binary.path` in Zed settings."
                    .to_string()
            })?;

        let args = binary_settings
            .and_then(|b| b.arguments.clone())
            .unwrap_or_else(|| vec!["lsp".to_string(), "run".to_string()]);

        Ok(zed::Command {
            command,
            args,
            env: worktree.shell_env(),
        })
    }
}

zed::register_extension!(ValkExtension);
