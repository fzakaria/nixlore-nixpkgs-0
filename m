From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] kdePackages: various: split `doc` and `man` outputs (from `out`) for some applicable packages
Date: Fri, 05 Jun 2026 22:38:56 +0000
Message-ID: <528199.c4636128625@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199#issuecomment-4636128625
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look, I understand what the PR is doing. What I don't understand is how much closure size we'll be gaining for the additional maintenance costs. The ISO is a good proxy for that, because it is 1) fairly large and 2) compressed.
