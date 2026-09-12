From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 19:27:39 +0000
Message-ID: <562447.c5648165281@nixpkgs.nixlore.dev>
In-Reply-To: <562447@nixpkgs.nixlore.dev>
References: <562447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562447#issuecomment-5648165281
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`22` failed because it landed on a macOS 27 machine and those need https://github.com/NixOS/nixpkgs/pull/562652
