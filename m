From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laszip: 3.4.4 -> 3.5.0, adopt
Date: Wed, 13 May 2026 20:59:47 +0000
Message-ID: <515979.c4445168303@nixpkgs.nixlore.dev>
In-Reply-To: <515979@nixpkgs.nixlore.dev>
References: <515979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515979#issuecomment-4445168303
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 sorry if I haven't communicated this clearly but the build is currently broken on darwin (this is a regression). Due to some `cflags`. Could you remove it from the merge-queue please?
