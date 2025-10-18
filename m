From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Trim trailing newline from secretSettings file contents
Date: Sat, 18 Oct 2025 10:32:00 +0000
Message-ID: <453162.c3418191058@nixpkgs.nixlore.dev>
In-Reply-To: <453162@nixpkgs.nixlore.dev>
References: <453162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453162#issuecomment-3418191058
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd vote to pivot to `utils.genJqSecretsReplacementSnippet`

I'm all for that as soon as `LoadCredential` is supported.
