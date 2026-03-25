From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosmic-settings-daemon
Date: Wed, 25 Mar 2026 16:22:35 +0000
Message-ID: <503421.c4127953149@nixpkgs.nixlore.dev>
In-Reply-To: <503421@nixpkgs.nixlore.dev>
References: <503421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503421#issuecomment-4127953149
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you verify if the latest merged fix to de-dup the inputs fix it for you? The merged commit is`e16110f94595321a3fa1cd2776bfed236d28eee4` and the PR is https://github.com/NixOS/nixpkgs/pull/502494.
