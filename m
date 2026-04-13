From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Mon, 13 Apr 2026 13:39:40 +0000
Message-ID: <508571.c4236809864@nixpkgs.nixlore.dev>
In-Reply-To: <508571@nixpkgs.nixlore.dev>
References: <508571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508571#issuecomment-4236809864
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gerg-L @teutat3s I presume the stripDebugList isn't needed? finalAttrs missing is fine, please confirm then we can silence the check and merge.
