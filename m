From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 14:26:10 +0000
Message-ID: <563253.rc4016690691@nixpkgs.nixlore.dev>
In-Reply-To: <563253@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4016690691
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/skip-sandbox-netnum-tests.patch b/pkgs/by-name/nt/ntpsec/skip-sandbox-netnum-tests.patch
> @@ -0,0 +1,15 @@
> +--- a/tests/libntp/decodenetnum.c

can be dropped, see comments above
