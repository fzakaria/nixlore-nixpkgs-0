From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.22.5 -> 0.23.0
Date: Fri, 09 Jan 2026 06:18:17 +0000
Message-ID: <477740.c3727379644@nixpkgs.nixlore.dev>
In-Reply-To: <477740@nixpkgs.nixlore.dev>
References: <477740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477740#issuecomment-3727379644
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I believe not, nixpkgs-review started to build clang and it failed, looks like nixpkgs/platform issue, though is don't have darwin to.test properly. I'll rerun nixpkgs-review-gha.
