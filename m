From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skytemple, armips: fix compilation and remove indirectly vulnerable webkitgtk_4_0
Date: Tue, 14 Oct 2025 17:38:15 +0000
Message-ID: <449192.r3336794319@nixpkgs.nixlore.dev>
In-Reply-To: <449192@nixpkgs.nixlore.dev>
References: <449192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449192#pullrequestreview-3336794319
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These four changes are totally disconnected and unrelated. I want both the cmake build fix as well as the `webkitgtk_4_0` drop, and the diff looks fine. Personally i'd have preferred this split across multiple PRs, but if the changes are okay i won't complain too much.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
