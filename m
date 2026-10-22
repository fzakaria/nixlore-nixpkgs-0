From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epubcheck: 5.3.0 -> 5.4.0
Date: Thu, 22 Oct 2026 17:20:04 +0000
Message-ID: <563517.c6346838452@nixpkgs.nixlore.dev>
In-Reply-To: <563517@nixpkgs.nixlore.dev>
References: <563517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563517#issuecomment-6346838452
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563517`
Commit: [`67dbb986c2864110cb7d6e74bb799f26e3954add`](https://github.com/NixOS/nixpkgs/commit/67dbb986c2864110cb7d6e74bb799f26e3954add) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67dbb986c2864110cb7d6e74bb799f26e3954add..pull/563517/head))
Merge: [`5f182227944bfb9aa278b537559f3ccf01e2b454`](https://github.com/NixOS/nixpkgs/commit/5f182227944bfb9aa278b537559f3ccf01e2b454)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39815295133/attempts/1

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- asciidoc-full
- asciidoc-full-with-plugins
- epubcheck
- rep (kakounePlugins.rep)
- luksmeta
- tang
- clevis
- disorderfs

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- asciidoc-full
- disorderfs
- epubcheck
- rep (kakounePlugins.rep)
- asciidoc-full-with-plugins
- tang
- luksmeta
- clevis

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- asciidoc-full
- asciidoc-full-with-plugins
- epubcheck
- rep (kakounePlugins.rep)
