From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Mon, 02 Nov 2026 09:59:19 +0000
Message-ID: <580508.c6574262939@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#issuecomment-6574262939
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the review and the helpful comments. Only had time today to incorporate them, but now I did.

vectorcode will still not build, because of the dependency on broken posthog, but maybe I can try to build / test it locally with together with the other PR. Let's see if I have time for that.
