# home/git.nix

# chezmoi との二重管理になっています。
# 設定変更の際はお忘れなきよう。

{ ... }:
{
  # git, gh, delta
  # 未: jj, oyui

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "monapo";
        email = "mopapo@the.quietest.linux";
      };
      pull.rebase = false;
      core.editor = "nvim";
      merge.conflictStyle = "zdiff3";
      diff.colorMoved = "default";
    };
  };

  programs.delta = {
    enable = true;
    # diffFilter などは自動で設定される
    enableGitIntegration = true;
    options = {
      navigate = true;
      dark = true;
      side-by-side = true;
    };
  };

  programs.gh = {
    enable = true;
    # credential の設定を自動生成(デフォルトで true)
    gitCredentialHelper.enable = true;
  };
}
