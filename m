From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcemu: fix build with gcc 15
Date: Fri, 06 Feb 2026 21:33:57 +0000
Message-ID: <485561.r3765199173@nixpkgs.nixlore.dev>
In-Reply-To: <485561@nixpkgs.nixlore.dev>
References: <485561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485561#pullrequestreview-3765199173
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

![Image](https://github.com/user-attachments/assets/058ac6a5-fa27-48ac-aba4-6df16c051c95)
LGTM
- Checked prior breakage
- New build succeeds
- This is indeed the latest version

We might want to consider contacting one of the maintainers. The best bet is probably by email since they seem to use their own mercurial instance. 
Also the source being http only is also slightly concerning.

Reviewed-by: kuflierl <kuflierl@users.noreply.github.com>
