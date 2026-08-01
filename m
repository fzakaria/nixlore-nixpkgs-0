From: "alden" <alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: 0.9.2 -> 0.11.1
Date: Sat, 01 Aug 2026 22:54:58 +0000
Message-ID: <504583.c5153853723@nixpkgs.nixlore.dev>
In-Reply-To: <504583@nixpkgs.nixlore.dev>
References: <504583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504583#issuecomment-5153853723
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! I created an overlay based on this diff to use locally for the time being. The latest fooyin 0.12.1 also works after updating hash to `sha256-TdmMnfR4duRDIApOQ5U3H3KwTVnlPKZG0sM3obpSU2w=` and adding `libpulseaudio` to the buildInputs.
