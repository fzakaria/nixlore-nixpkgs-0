From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-assistant: 2025.11.2 -> 2025.11.3
Date: Sat, 22 Nov 2025 05:23:55 +0000
Message-ID: <463875.c3565690825@nixpkgs.nixlore.dev>
In-Reply-To: <463875@nixpkgs.nixlore.dev>
References: <463875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463875#issuecomment-3565690825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> 
>     * home-assistant-component-tests.tuya

I won't fix that snapshot because https://github.com/home-assistant/core/commit/f2ef0503a010d19ffe0f3526b1d04dbcd63de6d7 doesn't apply cleanly.
