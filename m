From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-authentication-service: 0.19.0 -> 0.20.0
Date: Wed, 06 Aug 2025 11:44:59 +0000
Message-ID: <431271.r3092153159@nixpkgs.nixlore.dev>
In-Reply-To: <431271@nixpkgs.nixlore.dev>
References: <431271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431271#pullrequestreview-3092153159
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the update!

For the darwin build, looks like OPA's test are not running well indeed.. (its test `TestECR` needs internet and could be disabled)

Reviewed-by: Videl <Videl@users.noreply.github.com>
