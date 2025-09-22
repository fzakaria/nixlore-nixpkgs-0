From: "sorairolake" <sorairolake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tombi: Shell completions are missing
Date: Mon, 22 Sep 2025 13:56:12 +0000
Message-ID: <445228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445228
X-GitHub-Login: sorairolake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tombi can generate shell completions, but `package.nix` does not generate them. `tombi completion SHELL` will generate shell completions for the specified _SHELL_ to standard output.

See also <https://github.com/NixOS/nixpkgs/blob/ae41c334a4504c6a8575583e57719f4b664687e6/pkgs/by-name/to/tombi/package.nix>.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445228
