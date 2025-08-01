From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] orca-slicer, wxGTK31: remove dependency on libsoup2
Date: Fri, 01 Aug 2025 23:44:17 +0000
Message-ID: <430171.c3146016441@nixpkgs.nixlore.dev>
In-Reply-To: <430171@nixpkgs.nixlore.dev>
References: <430171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430171#issuecomment-3146016441
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

It's much simpler than my approach.
I think it's a better approach too.
For my part, I didn't just replace webkit2gtk_4_0 with webkit2gtk_4_1, but also wxGTK31 with wxGTK32.
Which is quite complicated and requires work done rather early on.

In any case, thank you for your PR.

Best Regards
