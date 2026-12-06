From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodecode: init at 0.1.22
Date: Sun, 06 Dec 2026 18:14:15 +0000
Message-ID: <594340.c7462307475@nixpkgs.nixlore.dev>
In-Reply-To: <594340@nixpkgs.nixlore.dev>
References: <594340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594340#issuecomment-7462307475
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! Only two more things:

- Make sure your commits are squashed, so there's only one commit in maintainers.nix and another initting the package
- Add any LLM disclosures to the commit trailers, i.e. `Assisted-by: <tool> (<model>)`
