From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Strips SSH_AUTH_SOCK from the environment passed to SSH
Date: Tue, 03 Mar 2026 09:31:03 +0000
Message-ID: <495798.c3989766977@nixpkgs.nixlore.dev>
In-Reply-To: <495798@nixpkgs.nixlore.dev>
References: <495798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495798#issuecomment-3989766977
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reported multiple times and it is already fixed: https://github.com/NixOS/nixpkgs/pull/495610.

It will take a while to propagate to the unstable channels (https://nixpk.gs/pr-tracker.html?pr=495610), but there is nothing I can do to speed up the process.
