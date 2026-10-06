From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: 0.0.116 -> 0.1.7
Date: Tue, 06 Oct 2026 14:11:22 +0000
Message-ID: <569334.r5429665245@nixpkgs.nixlore.dev>
In-Reply-To: <569334@nixpkgs.nixlore.dev>
References: <569334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569334#pullrequestreview-5429665245
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note this is a breaking change due to 0.0.x not having a clear stabilization policy, but the 0.0.36 -> 0.0.116 bump that was just merged was also breaking, so we may as well merge before branch-off (may also deserve a mention in release notes since 26.05 had 0.0.36).

(Also now sort of a superseding dup of #518671.)

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
