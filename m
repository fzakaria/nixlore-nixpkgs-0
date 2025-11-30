From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.5.0 -> 2.0.2
Date: Sun, 30 Nov 2025 22:15:18 +0000
Message-ID: <466665.c3593629451@nixpkgs.nixlore.dev>
In-Reply-To: <466665@nixpkgs.nixlore.dev>
References: <466665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466665#issuecomment-3593629451
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Chaostheorie, thx for the PR.

Hashes are OK, package build and start correctly.
Though WebUI does not work on my end, I get [this issue](https://github.com/Stirling-Tools/Stirling-PDF/issues/5016). The  issue, [dev guide](https://github.com/Stirling-Tools/Stirling-PDF/blob/main/devGuide/DeveloperGuide.md) says the JAR should contain the frontend resources, and I see them in the JAR, so not sure what is missing here.
