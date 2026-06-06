From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-matter-server: OTA update fails due to `chip-ota-provider-app` dependency missing from path
Date: Sat, 06 Jun 2026 13:53:37 +0000
Message-ID: <528763.c4639064978@nixpkgs.nixlore.dev>
In-Reply-To: <528763@nixpkgs.nixlore.dev>
References: <528763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528763#issuecomment-4639064978
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, looks like we "just" need to add this as a binary in the python-matter-server package.
