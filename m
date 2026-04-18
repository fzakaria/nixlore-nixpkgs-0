From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 18 Apr 2026 18:05:55 +0000
Message-ID: <508474.c4274279909@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#issuecomment-4274279909
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it’s not possible to use the Git submodule approach in the bootstrap, I’m going to keep the interface as-is, so I can move forward with the PR to remove the workarounds and start updating the source releases.
