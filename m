From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Mon, 24 Nov 2025 14:38:32 +0000
Message-ID: <460624.c3571119647@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#issuecomment-3571119647
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am completely swamped, sorry. This is broken on nixos-unstable anyway so it is not technically a blocker. We need to fix this and backport the fix to 25.11. I assume this could be fixed by allowInconsistentDeps. A better solution would be … better.
