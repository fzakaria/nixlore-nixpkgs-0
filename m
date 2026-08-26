From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_20: init at 1.20.3
Date: Wed, 26 Aug 2026 21:57:01 +0000
Message-ID: <512881.c5431589398@nixpkgs.nixlore.dev>
In-Reply-To: <512881@nixpkgs.nixlore.dev>
References: <512881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512881#issuecomment-5431589398
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally this would modify `generic` to set `__structuredAttrs = true`, if that doesn't break anything (or can be made to not break anything easily enough).
