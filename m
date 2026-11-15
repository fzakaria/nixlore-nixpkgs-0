From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioquic_1_2: move to proper package; mitmproxy: use aioquic_1_2 properly
Date: Sun, 15 Nov 2026 08:56:08 +0000
Message-ID: <588368.r5909934627@nixpkgs.nixlore.dev>
In-Reply-To: <588368@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368#pullrequestreview-5909934627
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@mdaniels5757 it's know limitation of python ecosystem, only applications are allowed to override dependency versions, as for python3Packages version overrides not allowed

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
