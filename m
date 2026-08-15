From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-static: patch to use ram over memory
Date: Sat, 15 Aug 2026 15:13:01 +0000
Message-ID: <552197.c5302849596@nixpkgs.nixlore.dev>
In-Reply-To: <552197@nixpkgs.nixlore.dev>
References: <552197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552197#issuecomment-5302849596
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplified the patch quite a bit. git-annex failure is unrelated (doesn't like `magic >= 2.0` working on a patch).
