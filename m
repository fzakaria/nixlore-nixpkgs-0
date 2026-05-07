From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.hass-web-proxy-lib: 0.0.7 -> 0.0.8
Date: Thu, 07 May 2026 01:29:04 +0000
Message-ID: <517493.rc3198439697@nixpkgs.nixlore.dev>
In-Reply-To: <517493.patch.8f0b6b5ad1d4@nixpkgs.nixlore.dev>
References: <517493@nixpkgs.nixlore.dev> <517493.patch.8f0b6b5ad1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517493#discussion_r3198439697
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/frigate/llmcontext-user-prompt.patch b/pkgs/servers/home-assistant/custom-components/frigate/llmcontext-user-prompt.patch
> @@ -0,0 +1,24 @@
> +From 5178a8f2c6c471e8d8c7d65cac85cce3845715a9 Mon Sep 17 00:00:00 2001
> +From: Martin Weinelt <hexa@darmstadt.ccc.de>
> +Date: Thu, 7 May 2026 03:13:53 +0200
> +Subject: [PATCH] Drop user_prompt from LLMContext invocaction
> +
> +Dropped in 2025.5.3.

Shouldn't that be 2025.7.0?
