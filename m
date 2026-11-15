From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [Backport release-26.05] opencode{,-desktop}: 1.15.10 -> 1.19.3
Date: Sun, 15 Nov 2026 23:51:20 +0000
Message-ID: <584289.c6903459645@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289#issuecomment-6903459645
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's true. We switched to v2 before that was released. Accordingly, 1.19.3 is the latest version to cherry-pick. Also, in the v2 PR we decided to not maintain a v1 and v2 package separately but instead go foward with v2.
