From: "acrobertson" <acrobertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: twiggy-language-server
Date: Wed, 16 Jul 2025 17:14:09 +0000
Message-ID: <425846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425846
X-GitHub-Login: acrobertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Twiggy is a language server for the Twig templating language.

### Upstream homepage

https://github.com/moetelo/twiggy

### Source URL

https://github.com/moetelo/twiggy

### License

Mozilla Public License Version 2.0

### Platforms

- aarch64-darwin
- aarch64-linux
- i686-linux
- x86_64-darwin
- x86_64-linux

### Additional context

Not to be confused with [twiggy](https://rustwasm.github.io/twiggy/), a wasm profiler already in nixpkgs.

Also not to be confused with [twig-language-server](https://github.com/kaermorchen/twig-language-server), which is already in nixpkgs. Twiggy is a fork of that LSP and has become the more popular option in the Twig ecosystem. For example, Twiggy is the only Twig LSP with an [entry in nvim-lspconfig](https://github.com/neovim/nvim-lspconfig/blob/master/lua/lspconfig/configs/twiggy_language_server.lua).

For what it's worth, the [binary is also available on the npm registry](https://www.npmjs.com/package/twiggy-language-server).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425846
