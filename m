From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: move ed from nativeCheckInputs to nativeBuildInputs
Date: Wed, 18 Nov 2026 22:33:57 +0000
Message-ID: <590031.r5966285726@nixpkgs.nixlore.dev>
In-Reply-To: <590031@nixpkgs.nixlore.dev>
References: <590031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590031#pullrequestreview-5966285726
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this is correct for cross-compiling. I have some changes locally, I'll test them soon.

(Edit: this is confirmed to break cross-compiling.)
