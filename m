From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: segfault in ObjectSynchronizer::inflate
Date: Mon, 01 Jun 2026 23:10:26 +0000
Message-ID: <526834.c4597220494@nixpkgs.nixlore.dev>
In-Reply-To: <526834@nixpkgs.nixlore.dev>
References: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834#issuecomment-4597220494
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Try 1efc1c0d02609e23f090dff7a03ef0ae70cd3c83, the commit before the second latest bump
