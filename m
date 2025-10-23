From: "jart" <jart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Thu, 23 Oct 2025 18:28:17 +0000
Message-ID: <454770.c3438518114@nixpkgs.nixlore.dev>
In-Reply-To: <454770@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3438518114
X-GitHub-Login: jart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's perfectly fine to shade double conversion, so long as there's no namespace conflicts if other libraries in the Nix ecosystem are using it.
