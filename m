From: "vejeta" <vejeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Fri, 20 Feb 2026 22:03:43 +0000
Message-ID: <468728.c3937374685@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3937374685
X-GitHub-Login: vejeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged this for Debian, and I had to introduce several patches, I don't know exactly what is the cause in your case, but might be one of the patches that I had to make can give you a clue: https://salsa.debian.org/mendezr/stremio-gtk/-/tree/master/debian/patches?ref_type=heads
