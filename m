From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.10.1 -> 0.11.2
Date: Fri, 25 Sep 2026 19:17:28 +0000
Message-ID: <566927.rc4107859351@nixpkgs.nixlore.dev>
In-Reply-To: <566927.patch.0fb04990a736@nixpkgs.nixlore.dev>
References: <566927@nixpkgs.nixlore.dev> <566927.patch.0fb04990a736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566927#discussion_r4107859351
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix

Looks like `src/updates/macos.rs` was removed in this update: https://github.com/crmne/spotifast/compare/v0.10.1...v0.10.2
