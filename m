From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: 0.20260526.0 -> 0.20260803.0
Date: Mon, 03 Aug 2026 10:56:01 +0000
Message-ID: <548746.c5165443026@nixpkgs.nixlore.dev>
In-Reply-To: <548746@nixpkgs.nixlore.dev>
References: <548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548746#issuecomment-5165443026
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to patch trusttunnel to use a more recent version, it's not actually using the deprecated APIs.
