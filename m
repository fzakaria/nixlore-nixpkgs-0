From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] d2: 0.8.1 -> 0.9.0
Date: Wed, 16 Sep 2026 08:06:38 +0000
Message-ID: <563115.c5694168435@nixpkgs.nixlore.dev>
In-Reply-To: <563115@nixpkgs.nixlore.dev>
References: <563115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563115#issuecomment-5694168435
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also be able to get rid of playwright dependency:
https://github.com/d2lang/d2/issues/2865#issuecomment-5528038462
> Closing as resolved by https://github.com/d2lang/d2/pull/2868: D2 no longer uses Playwright or Chromium for PNG, GIF, PDF, or PPTX rendering.
