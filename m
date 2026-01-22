From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Thu, 22 Jan 2026 05:06:15 +0000
Message-ID: <481833.r3690591311@nixpkgs.nixlore.dev>
In-Reply-To: <481833@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#pullrequestreview-3690591311
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This builds for me now on `aarch64-darwin`. Could you squash the changes to packages into the commits updating them, and move the `watchman` commit to the end, to keep the history bisectable? Otherwise this LGTM with a few nits.
