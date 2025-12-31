From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiskaltdcpp: fix build by adding minimum version policy to cmakeFlags
Date: Wed, 31 Dec 2025 15:17:07 +0000
Message-ID: <471534.r3621041981@nixpkgs.nixlore.dev>
In-Reply-To: <471534@nixpkgs.nixlore.dev>
References: <471534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471534#pullrequestreview-3621041981
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Setting minimum version policy to cmakeFlags is a last resort technique with should avoid if possible. Please follow the step from the tracking and look into shipping the patch upstream.

- part of https://github.com/NixOS/nixpkgs/issues/445447
