From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6134 -> 6202
Date: Wed, 08 Oct 2025 11:06:09 +0000
Message-ID: <434947.c3381001692@nixpkgs.nixlore.dev>
In-Reply-To: <434947@nixpkgs.nixlore.dev>
References: <434947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434947#issuecomment-3381001692
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the PR bot and hydra aren't building with `vulkanSupport` enabled so if it did break it wouldn't catch it. Worth checking

Depending on how the patch applies to the existing updated code I could also see it just continuing.

I'll close this if that's ok. It's still possible to comment if needed.
