From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Wed, 01 Jul 2026 11:59:51 +0000
Message-ID: <505348.c4854411715@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4854411715
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and bumped 0.3.0 → 0.3.1 (still unmerged). Init commit amended in place — two clean commits (`maintainers: add aietes`, `smux: init at 0.3.1`), no merge commits. New hashes: src `sha256-mc7sspGN4Wf8Jn995S/jsZ0v1s5kgJ0ASn9iGbzH13U=`, cargoHash `sha256-nUJwIOdVmZR+inDz4kYpPTFXREyZyf891ATed6UFIJo=`. Rebuilt on aarch64-darwin: binary `smux 0.3.1`, 16 man1 (incl. new smux-detect/smux-skill) + smux-config.5, zsh completion, tmux/fzf/zoxide wrapper all verified; `nixfmt` passes.
