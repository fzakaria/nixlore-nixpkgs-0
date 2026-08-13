From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Package updates
Date: Thu, 13 Aug 2026 04:49:02 +0000
Message-ID: <547879.c5276094330@nixpkgs.nixlore.dev>
In-Reply-To: <547879@nixpkgs.nixlore.dev>
References: <547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547879#issuecomment-5276094330
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, Perl, my nemesis. Sorry about that.

In this PR, I also placed binutils at 2.47 while the top-level binutils is at 2.46. Also, patchelf has been ahead of the top-level counterpart since the beginning. If it would be useful, I can prepare patches to downgrade those later today.
