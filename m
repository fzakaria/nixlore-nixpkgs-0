From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.4.2 -> 12.5.0
Date: Sun, 19 Jul 2026 08:50:41 +0000
Message-ID: <543445.c5015095267@nixpkgs.nixlore.dev>
In-Reply-To: <543445@nixpkgs.nixlore.dev>
References: <543445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543445#issuecomment-5015095267
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` failure in the review by @ryand56 seems to be misconfigured nix (missing kvm flag).
