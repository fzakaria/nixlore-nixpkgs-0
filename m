From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pay-respects: enable structuredAttrs
Date: Tue, 03 Nov 2026 10:16:19 +0000
Message-ID: <582463.r5750413237@nixpkgs.nixlore.dev>
In-Reply-To: <582463@nixpkgs.nixlore.dev>
References: <582463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582463#pullrequestreview-5750413237
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the commits for each change. One of them enabled `structuredAttrs` (and we should probably enable `strictDeps` while we're at it) and the other changes the flags.
