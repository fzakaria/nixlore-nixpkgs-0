From: "cremarch" <cremarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: pin invoke to 2.2.1
Date: Thu, 22 Oct 2026 13:00:58 +0000
Message-ID: <576742.c6341384585@nixpkgs.nixlore.dev>
In-Reply-To: <576742@nixpkgs.nixlore.dev>
References: <576742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576742#issuecomment-6341384585
X-GitHub-Login: cremarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and Thank you for the review and for pointing me to the `overridePythonAttrs` policy in pkgs/README.md. I wasn't aware new uses are prohibited, and I appreciate you taking the time to open #576874 with the proper fix at the fabric level rather than just leaving this one blocked.

@michaelglass Thanks for leaving the pointer to #576874 here so anyone landing on this PR finds the right one.

This was my first nixpkgs contribution, and the quick, clear feedback made it a good experience. I'll be following #576874 and will test it on aarch64-darwin once it lands.
