From: "Joibel" <Joibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Argo Workflows: Unauthenticated Memory Exhaustion (DoS) in Webhook Interceptor
Date: Sat, 16 May 2026 14:14:03 +0000
Message-ID: <518748.c4467096258@nixpkgs.nixlore.dev>
In-Reply-To: <518748@nixpkgs.nixlore.dev>
References: <518748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518748#issuecomment-4467096258
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI component shipped in nixos is not intended for use as the argo-server, which is where this CVE lies.
