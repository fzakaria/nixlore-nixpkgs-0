From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Sun, 24 Aug 2025 17:23:47 +0000
Message-ID: <435407.r3149447897@nixpkgs.nixlore.dev>
In-Reply-To: <435407@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#pullrequestreview-3149447897
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd still like to have a proper discussion with the systemd folks about whether we should align `KillUserProcesses` with upstream systemd defaults, but as a 1:1 migration this PR looks pretty good. That discussion can happen elsewhere. Thank you :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
