From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libclang: add enableClangToolsExtra flag
Date: Fri, 26 Sep 2025 02:38:55 +0000
Message-ID: <446207.c3336576592@nixpkgs.nixlore.dev>
In-Reply-To: <446207@nixpkgs.nixlore.dev>
References: <446207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446207#issuecomment-3336576592
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a separate output not an option here? That would generally be cleaner, I think. (But of course require going through `staging`.)
