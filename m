From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql_{13,14,15,16,17,18}: minor version updates
Date: Tue, 11 Nov 2025 13:46:36 +0000
Message-ID: <460644.c3517009091@nixpkgs.nixlore.dev>
In-Reply-To: <460644@nixpkgs.nixlore.dev>
References: <460644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460644#issuecomment-3517009091
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, an LLVM-related error that affects both aarch64 platforms.

Edit: Seems like there is another patch in https://www.postgresql.org/message-id/flat/36a2b411-fc1f-413b-9a92-bfc5df4007cf%40eisentraut.org#e3a2afab5d187b8b57b3f0104ff9a147 - will see whether that fixes it.
