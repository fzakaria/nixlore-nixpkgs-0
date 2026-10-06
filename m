From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] gfal2: fix build with gcc 16 and fix enablePluginStatus.dcap
Date: Tue, 06 Oct 2026 21:57:17 +0000
Message-ID: <571074.c6026195942@nixpkgs.nixlore.dev>
In-Reply-To: <571074@nixpkgs.nixlore.dev>
References: <571074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571074#issuecomment-6026195942
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc 16 fix is probably harmless to backport, but gcc 16 isn't being backported so i don't know if it actually solves a problem. up to you.
