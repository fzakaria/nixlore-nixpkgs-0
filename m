From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.nvim-treesitter: incomplete queries for javascript/typescript
Date: Sat, 10 Jan 2026 22:41:01 +0000
Message-ID: <478561.c3733638064@nixpkgs.nixlore.dev>
In-Reply-To: <478561@nixpkgs.nixlore.dev>
References: <478561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478561#issuecomment-3733638064
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Query dependencies can be picked up using the optional `requires` field: https://github.com/lumen-oss/nurr/blob/cee5ebf22c561f63c36328b1b128468756be0527/tree-sitter-parsers.json#L25
