From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: set pname and version
Date: Mon, 09 Feb 2026 12:14:34 +0000
Message-ID: <488668.c3871365236@nixpkgs.nixlore.dev>
In-Reply-To: <488668@nixpkgs.nixlore.dev>
References: <488668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488668#issuecomment-3871365236
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things like `bundlerEnv` also don't directly support `pname` and `version` right, so we probably need to apply some changes there.
