From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.16.0 -> 8.17.0
Date: Sun, 09 Nov 2025 17:26:22 +0000
Message-ID: <458808.c3508548036@nixpkgs.nixlore.dev>
In-Reply-To: <458808@nixpkgs.nixlore.dev>
References: <458808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458808#issuecomment-3508548036
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped some feature and build flags, but it seems like our derivation doesn't need any changes, as we didn't support those.
