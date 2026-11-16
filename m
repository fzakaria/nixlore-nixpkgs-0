From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "CONTRIBUTING: ban most LLM prose""
Date: Mon, 16 Nov 2026 07:44:13 +0000
Message-ID: <588642.rc4583119773@nixpkgs.nixlore.dev>
In-Reply-To: <588642.rc4581324609@nixpkgs.nixlore.dev>
References: <588642@nixpkgs.nixlore.dev> <588642.rc4581324609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588642#discussion_r4583119773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -963,14 +968,22 @@ The following situations are fully or partially exempt:
>  * Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.

@mdaniels5757 Please put that up as a separate PR after merge, because we should not bikeshed about the policy itself here - this is just about the revert of the revert.

I think there are some other, still open, discussion threads from the original PR that can be picked up at the same time.
