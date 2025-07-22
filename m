From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hayabusa: renaming package to "hayabusa-rust"
Date: Tue, 22 Jul 2025 09:19:41 +0000
Message-ID: <427399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427399
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I am building a package called hayabusa from https://github.com/Yamato-Security/hayabusa that is used for threat hunting and forensic. This tool does not exist on Nixpkgs.

Currently Nixpkgs has a different tool called hayabusa that is a rust fetch program and it is with no maintainers.

Is it possible to rename the current `hayabusa` package name to `hayabusa-rust` so I can create the YamatoSecurity `hayabusa` package without adding any fancy suffix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427399
