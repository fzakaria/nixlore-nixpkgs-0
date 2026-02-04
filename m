From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.weasyprint: 66.0 -> 68.0
Date: Wed, 04 Feb 2026 21:54:24 +0000
Message-ID: <481900.c3849944108@nixpkgs.nixlore.dev>
In-Reply-To: <481900@nixpkgs.nixlore.dev>
References: <481900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481900#issuecomment-3849944108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tinycss2 bump was not safe to backport and broke e.g. notebook with no fix in sight.
