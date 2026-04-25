From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher-unwrapped: 0.6.19 -> 0.6.20
Date: Sat, 25 Apr 2026 07:40:35 +0000
Message-ID: <512905.c4318472436@nixpkgs.nixlore.dev>
In-Reply-To: <512905@nixpkgs.nixlore.dev>
References: <512905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512905#issuecomment-4318472436
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not very keen on adding large lock files to the tree, is it possible to fetch it?

The only way I could imagine this work is to fetch `https://raw.githubusercontent.com/NoRiskClient/noriskclient-launcher/937b275341191552a08757c9b4e5eb7802d54945/yarn.lock` but I don't know if this is allowed? The other option would be to wait for the next update to come out which could take a little while.
