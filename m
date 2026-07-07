From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: set __structuredAttrs = true for result package
Date: Tue, 07 Jul 2026 18:23:48 +0000
Message-ID: <539303.c4907133608@nixpkgs.nixlore.dev>
In-Reply-To: <539303@nixpkgs.nixlore.dev>
References: <539303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539303#issuecomment-4907133608
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra shows that the package `schleuder` is already failing to build on x86_64-linux and aarch64-linux on the unstable channel, so this is not a regression of this PR.
