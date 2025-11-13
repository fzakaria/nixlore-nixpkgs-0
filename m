From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: fix 0.3.209 source hash
Date: Thu, 13 Nov 2025 11:24:03 +0000
Message-ID: <461191.c3527356286@nixpkgs.nixlore.dev>
In-Reply-To: <461191@nixpkgs.nixlore.dev>
References: <461191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461191#issuecomment-3527356286
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea! I'll look into adding an `passthru.updateScript` in a follow-up PR. Need to check out how other similar packages handle it first. 

For now, let's get this hash fix merged first. 👍
