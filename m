From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linear-cli: init at 1.5.0
Date: Mon, 05 Jan 2026 05:19:48 +0000
Message-ID: <476537.r3625506281@nixpkgs.nixlore.dev>
In-Reply-To: <476537@nixpkgs.nixlore.dev>
References: <476537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476537#pullrequestreview-3625506281
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to use `buildFHSEnv` for Linux and pass the `gcc` dependency
