From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfium: 8066 -> 8110; devendorize more libraries
Date: Sun, 25 Oct 2026 14:44:40 +0000
Message-ID: <575442.c6399049211@nixpkgs.nixlore.dev>
In-Reply-To: <575442@nixpkgs.nixlore.dev>
References: <575442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575442#issuecomment-6399049211
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks. I assume you mean paperless-ngx? I wonder if there's anything we can do in test suite to raise our confidence in these bumps. I could add paperless nixos test to passthru, but does it cover the relevant functionality?
