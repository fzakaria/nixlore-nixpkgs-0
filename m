From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libation: fails to launch, no error messages
Date: Wed, 13 Aug 2025 11:10:40 +0000
Message-ID: <433269.c3183358916@nixpkgs.nixlore.dev>
In-Reply-To: <433269@nixpkgs.nixlore.dev>
References: <433269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433269#issuecomment-3183358916
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected this issue down to https://github.com/NixOS/nixpkgs/pull/420536
