From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Thu, 23 Oct 2025 07:10:33 +0000
Message-ID: <450240.c3435471533@nixpkgs.nixlore.dev>
In-Reply-To: <450240@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#issuecomment-3435471533
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg failed to build due to `Profile` test, happened a couple of times before, probably we should disable it and mark flaky
