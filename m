From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages_3_4.nokogiri: use llvmPackages_19.stdenv
Date: Fri, 10 Oct 2025 14:34:55 +0000
Message-ID: <450512.c3390505837@nixpkgs.nixlore.dev>
In-Reply-To: <450512@nixpkgs.nixlore.dev>
References: <450512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450512#issuecomment-3390505837
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those affected, you can use this PR as input in your flake and overlay `defaultGemConfig` from it to avoid the problem while this is being reviewed.
