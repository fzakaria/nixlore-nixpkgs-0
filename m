From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Sun, 25 Jan 2026 21:09:59 +0000
Message-ID: <481464.c3797242963@nixpkgs.nixlore.dev>
In-Reply-To: <481464@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#issuecomment-3797242963
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rocks failure doesn't seem related, could be a lua bug or upstream builder bug

https://github.com/lumen-oss/rocks.nvim/blob/691f0a72f499df923b12e8ee79cbe546b2ef223c/spec/operations/pin_commands_spec.lua#L31
