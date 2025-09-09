From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix superfluous use of pname
Date: Tue, 09 Sep 2025 07:42:51 +0000
Message-ID: <441345.c3269346832@nixpkgs.nixlore.dev>
In-Reply-To: <441345@nixpkgs.nixlore.dev>
References: <441345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441345#issuecomment-3269346832
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `pkgs/games` scope would be more appropriate, although i find that it makes it harder to deal with in automated scripts
