From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Tue, 19 Aug 2025 18:56:57 +0000
Message-ID: <434361.c3201876333@nixpkgs.nixlore.dev>
In-Reply-To: <434361@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#issuecomment-3201876333
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you extend `xkb.extraLayouts` (i.e. xkeyboardconfig_custom) and use that, instead of implementing this ad-hoc for neolight?
