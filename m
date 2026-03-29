From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:35:54 +0000
Message-ID: <504078.c4151137877@nixpkgs.nixlore.dev>
In-Reply-To: <504078@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#issuecomment-4151137877
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> There is a v5.14.3 release of neotest, so perhaps updating that will fix it. If it doesn't I'll open an issue in neotest and suggest we disable the checks for now.

Issue exists:
https://github.com/nvim-neotest/neotest/issues/590

Fix:
https://github.com/nvim-neotest/neotest/pull/594

Not merged so possibly disable checks?
