From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.21 -> 3.0.22
Date: Sat, 20 Sep 2025 15:33:24 +0000
Message-ID: <444671.c3315056781@nixpkgs.nixlore.dev>
In-Reply-To: <444671@nixpkgs.nixlore.dev>
References: <444671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444671#issuecomment-3315056781
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allegedly Qt 6 is supported now, but it appears that only means some usages of things deprecated in Qt 6 have been removed, without actually being wired up in the build system. We'll see if this changes in the final release.
