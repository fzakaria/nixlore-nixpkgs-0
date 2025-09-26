From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 19:41:28 +0000
Message-ID: <446207.c3340228826@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207#issuecomment-3340228826
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, amazing work! That would certainly be great for us if upstream is open to it – but until then I’m happy to go with the current approach here if you still think it’s the best short‐term option, especially with the potential wins for Darwin bootstrap 😅

(I thought we did some funny thing with the monorepo sources that avoided relying on the standalone build infrastructure, but I could be totally wrong there.)
