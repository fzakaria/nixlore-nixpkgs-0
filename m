From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 31 Dec 2025 17:18:18 +0000
Message-ID: <473846.c3702551316@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3702551316
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DieracDelta here's an idea: run your script on master branch first, and then on this branch. By diffing both results we can clearly see if this PR broke anything new

Thank you for the suggestion, this is next! I will (likely overnight) run this again with a false positive marker.

In the mean time: the rest of the src attributes are unrelated to this PR AFAICT.
