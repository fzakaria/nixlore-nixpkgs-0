From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 08 Jun 2026 20:38:40 +0000
Message-ID: <526688.c4653319106@nixpkgs.nixlore.dev>
In-Reply-To: <526688@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#issuecomment-4653319106
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lost my documentation update somewhere in the process of rebasing and cherry-picking - re-added it as a separate commit.

EDIT: Also added better handling of the new `wrapGAppsInOutputs` array with an additional test.
