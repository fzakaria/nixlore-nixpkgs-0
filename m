From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: group members filter by enabled
Date: Fri, 18 Jul 2025 22:24:36 +0000
Message-ID: <426495.c3090942092@nixpkgs.nixlore.dev>
In-Reply-To: <426495@nixpkgs.nixlore.dev>
References: <426495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426495#issuecomment-3090942092
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it might also be worth adding a nixosTest that checks that `grpck -r` is happy.
