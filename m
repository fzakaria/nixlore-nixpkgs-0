From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {phosh, phoc, phosh-mobile-settings}: 0.54.0 -> 0.59.0
Date: Mon, 30 Nov 2026 22:05:35 +0000
Message-ID: <572284.c7293336110@nixpkgs.nixlore.dev>
In-Reply-To: <572284@nixpkgs.nixlore.dev>
References: <572284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572284#issuecomment-7293336110
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`phosh-mobile-settings` fails to launch without `stevia` added to `buildInputs`, otherwise everything seems to be working properly.
