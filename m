From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catch2_3: 3.9.1 -> 3.10.0
Date: Thu, 04 Sep 2025 21:30:21 +0000
Message-ID: <439991.c3255791537@nixpkgs.nixlore.dev>
In-Reply-To: <439991@nixpkgs.nixlore.dev>
References: <439991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439991#issuecomment-3255791537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's reasonable to keep supporting that override. Instead, lokinet should bring its own version of spdlog.
cc @wyndon
