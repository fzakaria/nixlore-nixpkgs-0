From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 141.0.3-1 -> 142.0.1
Date: Wed, 20 Aug 2025 08:24:45 +0000
Message-ID: <435116.c3204804467@nixpkgs.nixlore.dev>
In-Reply-To: <435116@nixpkgs.nixlore.dev>
References: <435116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435116#issuecomment-3204804467
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. We do have some guidelines about commit messages, but github is notoriously bad for reviewing commit messages and our guidelines are incomplete. I believe the point of a review process is to keep code maintainable and high-quality, part of that is documenting why changes happen and why they are relevant. `git log --grep` is a nice tool for later code-archaeology, and so i believe the extra documentation does help. Of course as long as no written requirement exists somewhere, i can't reasonably hard-block a PR on it, but i can (and will) petition for documentation to be added.
