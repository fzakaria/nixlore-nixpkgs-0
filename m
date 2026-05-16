From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sat, 16 May 2026 17:09:02 +0000
Message-ID: <521006.c4467554222@nixpkgs.nixlore.dev>
In-Reply-To: <521006@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#issuecomment-4467554222
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a module for netdata that sets the required systemd.packages option alongside adding netdata to systemPackages? (this can also be in another pr later)
