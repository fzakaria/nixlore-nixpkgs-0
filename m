From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odiff: verified to work on darwin
Date: Mon, 09 Feb 2026 02:43:38 +0000
Message-ID: <488512.r3770924748@nixpkgs.nixlore.dev>
In-Reply-To: <488512@nixpkgs.nixlore.dev>
References: <488512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488512#pullrequestreview-3770924748
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

a common pattern in other files is `with lib.platforms; linux ++ darwin;` but this is also good and don't feel the need to change it. just wanted to put it out there

Reviewed-by: ethancedwards8 <ethancedwards8@users.noreply.github.com>
