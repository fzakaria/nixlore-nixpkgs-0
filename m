From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: stremio 4.4.168 -> stremio-linux-shell v1.0.0-beta.13
Date: Wed, 11 Feb 2026 08:59:03 +0000
Message-ID: <489227.c3883125478@nixpkgs.nixlore.dev>
In-Reply-To: <489227@nixpkgs.nixlore.dev>
References: <489227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489227#issuecomment-3883125478
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically a replacement, not a straight update. I think i would prefer a new package, and the drop of the old package having a throw which refers to the new package. The question is whether we want to update users implicitly, and i think the answer to that should be "no".
