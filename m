From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (4/4)
Date: Sun, 01 Nov 2026 23:06:22 +0000
Message-ID: <581958.c6565250883@nixpkgs.nixlore.dev>
In-Reply-To: <581958@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958#issuecomment-6565250883
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed
- gwyddion: broken in dependency gtk2
- motion: requires Linux video APIs
everything else runs fine
