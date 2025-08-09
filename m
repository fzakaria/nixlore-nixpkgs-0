From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sat, 09 Aug 2025 19:01:08 +0000
Message-ID: <432020.c3172040733@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#issuecomment-3172040733
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fine, then now I am a bit lost... Why were your patches required initially then ?

The official gemini-cli has not updated package-lock, resulting in unsuccessful packaging. We have submitted a patch to gemini-cli, but it has not yet been merged. We have only submitted a patch for version v0.1.15, so currently, we can only upgrade to this version.
