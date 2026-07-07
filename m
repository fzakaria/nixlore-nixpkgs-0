From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: set __structuredAttrs = true for result package
Date: Tue, 07 Jul 2026 18:25:08 +0000
Message-ID: <539303.c4907144091@nixpkgs.nixlore.dev>
In-Reply-To: <539303@nixpkgs.nixlore.dev>
References: <539303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539303#issuecomment-4907144091
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still hard to build all the changed packages, but at least we now builds all the packages constructed with `bundledApp` (based on the `master` branch).

Now, let's switch the base branch to `staging`.
