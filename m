From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: Apply upstream patch to raise functional2 test timeout
Date: Tue, 30 Jun 2026 12:54:37 +0000
Message-ID: <532989.c4843684657@nixpkgs.nixlore.dev>
In-Reply-To: <532989@nixpkgs.nixlore.dev>
References: <532989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532989#issuecomment-4843684657
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 added to the condition for now. Need me to check for `stdenv.hostPlatform.isLinux` as well?
