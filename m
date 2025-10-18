From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Sat, 18 Oct 2025 10:28:10 +0000
Message-ID: <450240.c3418186861@nixpkgs.nixlore.dev>
In-Reply-To: <450240@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#issuecomment-3418186861
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> julia_112-bin builds fine on my aarch64-darwin machine

Probably disabling `Distributed` test helped

I will update to 1.12.1 then
