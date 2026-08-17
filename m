From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Mon, 17 Aug 2026 23:22:04 +0000
Message-ID: <553735.c5321389672@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5321389672
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to name it `mkEnabledOption` instead of `mkDisabledOption`? the naming is even more confusing as it is right now I think

It would be one `d` away from `mkEnableOption`, but I don't have any better name idea (open to suggestions)
