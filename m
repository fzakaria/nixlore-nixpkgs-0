From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Tue, 28 Oct 2025 09:46:24 +0000
Message-ID: <456151.c3455517246@nixpkgs.nixlore.dev>
In-Reply-To: <456151@nixpkgs.nixlore.dev>
References: <456151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456151#issuecomment-3455517246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GHC 9.4, HLS dropped support. I think we should just mark it as broken there.
