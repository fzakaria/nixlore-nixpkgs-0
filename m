From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roots: init at 0.4.1
Date: Sun, 25 Jan 2026 02:52:44 +0000
Message-ID: <483433.r3703113024@nixpkgs.nixlore.dev>
In-Reply-To: <483433@nixpkgs.nixlore.dev>
References: <483433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483433#pullrequestreview-3703113024
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this derivation looks really good to me. nice work and thanks for your contribution.

that being said, i'm worried that it doesn't meet new package guidelines: 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

given that it has only 9 stars and that go packages are a bit expensive to build, i'm not sure this package yet belongs in nixpkgs. i'm open for debate/feedback from other contributors, though
