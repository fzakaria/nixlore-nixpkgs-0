From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: fix reproducibility
Date: Mon, 30 Nov 2026 20:17:29 +0000
Message-ID: <595768.r6119810640@nixpkgs.nixlore.dev>
In-Reply-To: <595768@nixpkgs.nixlore.dev>
References: <595768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595768#pullrequestreview-6119810640
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built it and ran diffoscope. Timestams are either `1970-01-01 00:00:00 UTC` or gone completely, so it looks good and reproducible now!

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
