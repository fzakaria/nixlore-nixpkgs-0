From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey: relax hidapi python dep to fix build
Date: Sun, 14 Dec 2025 11:36:03 +0000
Message-ID: <470692.c3650747131@nixpkgs.nixlore.dev>
In-Reply-To: <470692@nixpkgs.nixlore.dev>
References: <470692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470692#issuecomment-3650747131
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are tests now, could you try to run them?

I think that's better done in a separate PR, I just want to have the build fixed so that no-one is blocked on this, since currently this package is broken in unstable (I couldn't rebuild my system this morning).
