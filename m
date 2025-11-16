From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: enable risc-v
Date: Sun, 16 Nov 2025 22:16:58 +0000
Message-ID: <461813.c3539419641@nixpkgs.nixlore.dev>
In-Reply-To: <461813@nixpkgs.nixlore.dev>
References: <461813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461813#issuecomment-3539419641
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified it on my ESWIN EIC7700X system and it seems to do fine. Now, the ASAN test issue a different thing but given there's the other PR which had moved checks out, this PR is fine.
