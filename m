From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: detect systemd-run version
Date: Mon, 05 Oct 2026 06:36:11 +0000
Message-ID: <569087.c5989401135@nixpkgs.nixlore.dev>
In-Reply-To: <569087@nixpkgs.nixlore.dev>
References: <569087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569087#issuecomment-5989401135
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug did not prevent the building of system. It prevented the installation of it. Syncing the channel should be enough to fix it (if I read https://status.nixos.org/ correctly it should be in)
