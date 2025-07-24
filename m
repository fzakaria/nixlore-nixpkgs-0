From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.195.5 -> 0.196.5
Date: Thu, 24 Jul 2025 08:01:19 +0000
Message-ID: <427937.r3050555049@nixpkgs.nixlore.dev>
In-Reply-To: <427937@nixpkgs.nixlore.dev>
References: <427937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427937#pullrequestreview-3050555049
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, we can get rid of `fetchCargoVendor = true` now.
Feel free to merge once we know this release builds fine on darwin.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
