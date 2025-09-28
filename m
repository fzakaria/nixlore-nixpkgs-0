From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symphony: 5.7.2 -> 5.7.3
Date: Sun, 28 Sep 2025 14:48:07 +0000
Message-ID: <446066.c3343623509@nixpkgs.nixlore.dev>
In-Reply-To: <446066@nixpkgs.nixlore.dev>
References: <446066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446066#issuecomment-3343623509
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've switched from `rec` to `finalAttrs` and also split the `nativeBuildInputs`
