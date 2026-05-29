From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openloco: migrate to by-name
Date: Fri, 29 May 2026 18:12:16 +0000
Message-ID: <500530.c4578396366@nixpkgs.nixlore.dev>
In-Reply-To: <500530@nixpkgs.nixlore.dev>
References: <500530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500530#issuecomment-4578396366
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a good chance `openloco` would just work without `pkgsi686Linux`, as upstream builds are 64-bit only on Linux. Could you check this?
