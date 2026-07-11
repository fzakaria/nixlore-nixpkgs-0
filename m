From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 23.0.0 -> 24.0.0
Date: Sat, 11 Jul 2026 12:41:24 +0000
Message-ID: <524340.c4945979311@nixpkgs.nixlore.dev>
In-Reply-To: <524340@nixpkgs.nixlore.dev>
References: <524340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524340#issuecomment-4945979311
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to build `pyarrow`, I had to add these changes:
> 
>     * First, change the build backend of pyarrow: https://github.com/b-rodrigues/nixpkgs/commit/0c659e4a2b0d9a2dd0422988ff70fd4563d67216.diff
> 
>     * Second, update python-sh: https://github.com/b-rodrigues/nixpkgs/commit/fbf0139729059ebce29b87b94c6983f2cd9aa2d5.diff

Do you mean I should include these patches in the PR? Or they are already done?
