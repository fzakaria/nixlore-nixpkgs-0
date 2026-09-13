From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: fails with KeyError when radare2 is in PATH
Date: Sun, 13 Sep 2026 14:30:18 +0000
Message-ID: <553088.c5653888174@nixpkgs.nixlore.dev>
In-Reply-To: <553088@nixpkgs.nixlore.dev>
References: <553088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553088#issuecomment-5653888174
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have vendored a patch downstream in #562900 so that we don't have to wait for upstream to fix the issue. Please review.
