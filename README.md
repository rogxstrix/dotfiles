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
