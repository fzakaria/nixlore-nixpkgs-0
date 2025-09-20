From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Sat, 20 Sep 2025 21:31:30 +0000
Message-ID: <435914.r3249288832@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#pullrequestreview-3249288832
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that `curl --http3-only https://google.com/` works on `aarch64-darwin`.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
