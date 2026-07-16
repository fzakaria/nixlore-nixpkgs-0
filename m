From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Thu, 16 Jul 2026 13:53:18 +0000
Message-ID: <514050.c4992708507@nixpkgs.nixlore.dev>
In-Reply-To: <514050@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#issuecomment-4992708507
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests failed because running container tests in nixpkgs-review-gha is not possible.

>     error: feature 'uid-range' requires the setting 'auto-allocate-uids' to be enabled
