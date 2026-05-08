From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.3.2 -> 0.3.5
Date: Fri, 08 May 2026 15:46:49 +0000
Message-ID: <517901.c4407760753@nixpkgs.nixlore.dev>
In-Reply-To: <517901@nixpkgs.nixlore.dev>
References: <517901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517901#issuecomment-4407760753
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux does not build for me, as it uses way more memory than my build-vm has. @chillcicada do you think that is a problem worth investigating? the x86_64-linux build used _way_ less memory for me.
