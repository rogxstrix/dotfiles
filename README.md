# Tools Installed

- **WezTerm** (Terminal Emulater) use config files in this repo

- **Starship** (Shell Prompt)

    `curl -sS https://starship.rs/install.sh | sh`

- **herdr** (terminal multiplexer + agents orchestrator)

    `curl -fssl https://herdr.dev/install.sh | sh`

- **LazyGit** (Git GUI) install via

    `curl -fsSL https://raw.githubusercontent.com/jesseduffield/lazygit/HEAD/install.sh | sh`

- **Neovim** (Vim latest from its repo)

    ```
    curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
    tar -C ~/.local -xzf nvim-linux-x86_64.tar.gz
    mv ~/.local/nvim-linux-x86_64 ~/.local/nvim
    ln -sf ~/.local/nvim/bin/nvim ~/.local/bin/nvim
    rm nvim-linux-x86_64.tar.gz
    ```

- **LazyVim** - [Installation](https://www.lazyvim.org/installation)

- Neovim - Fix MarkDown Preview

    **Make sure that you forwarded port: 8084 on ssh using local forawrding.**

    **Add the following to ssh/.config**

    ```
    Host ubuntu-srv
      HostName 192.168.100.2
      User hslim
      LocalForward 8084 127.0.0.1:8084
    ```

    ```
    cat ~/.config/nvim/lua/plugins/markdown.lua
    return {
      {
        "iamcco/markdown-preview.nvim",
        init = function()
          vim.g.mkdp_filetypes = { "markdown" }
          vim.g.mkdp_port = "8084"
          vim.g.mkdp_open_to_the_world = 1
          vim.g.mkdp_open_ip = "127.0.0.1"

          -- Print the preview URL in Neovim instead of failing silently
          vim.g.mkdp_echo_preview_url = 1

        end,
      },
    }
    ```
