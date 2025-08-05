From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: add passthru.quoteArgs
Date: Tue, 05 Aug 2025 12:20:57 +0000
Message-ID: <430131.c3154990777@nixpkgs.nixlore.dev>
In-Reply-To: <430131@nixpkgs.nixlore.dev>
References: <430131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430131#issuecomment-3154990777
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess leaving in integers etc. is fine because e.g. `escapeShellArgs` can deal with that…
