From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_joplin-desktop_3.6.15_=E2=86=92_3.7.0+?=
Date: Tue, 11 Aug 2026 15:59:30 +0000
Message-ID: <551039.c5255595825@nixpkgs.nixlore.dev>
In-Reply-To: <551039@nixpkgs.nixlore.dev>
References: <551039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551039#issuecomment-5255595825
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that this would then in turn break any other client distributions that have not updated to the pre-release. You can however try using joplin-desktop v3.7.10 from this branch for now: `nix run github:fugidev/nixpkgs/joplin-desktop-v3.7-pre#joplin-desktop`
Build fails for me however, and I don't have time to investigate further right now.
