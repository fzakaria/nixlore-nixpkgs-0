From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flightgear: remove unused pcre dependency
Date: Fri, 24 Jul 2026 08:15:20 +0000
Message-ID: <545043.r4771447730@nixpkgs.nixlore.dev>
In-Reply-To: <545043@nixpkgs.nixlore.dev>
References: <545043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545043#pullrequestreview-4771447730
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i checked mainline openscenegraph with diffoscope just now, that one indeed doesn't need pcre. Makes sense this one doesn't need it either.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
