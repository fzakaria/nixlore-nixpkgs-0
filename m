From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Sat, 13 Jun 2026 13:15:21 +0000
Message-ID: <498572.c4698627202@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4698627202
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is, as far as I am concerned, ready to go. `update.mjs` has been updated, the `helium-linux` patches have been added, tests have been conducted on both `x86-64-linux` and `aarch64-linux`. All that remains is a review, and addressing the feedback.

cc: @networkException @emilylange @HeitorAugustoLN
