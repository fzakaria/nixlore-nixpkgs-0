From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Mon, 26 Jan 2026 17:18:26 +0000
Message-ID: <475732.c3800736877@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-3800736877
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec well i don't even know what aws-sam-translator is nor which of my packages uses it as a transitive dependency, nor how did hydra tests passed

edit: seeing the tracing logs, it's apparently `mcp-nixos` (see https://github.com/utensils/mcp-nixos/issues/70)
