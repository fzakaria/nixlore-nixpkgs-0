From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: wrong scaling on KDE Plasma when NIXOS_OZONE_WL is set
Date: Wed, 10 Sep 2025 05:35:28 +0000
Message-ID: <440567.c3273384478@nixpkgs.nixlore.dev>
In-Reply-To: <440567@nixpkgs.nixlore.dev>
References: <440567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440567#issuecomment-3273384478
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not yet resolved by version 3.4.10, I actually solve the problem by using the upstream version of electron(electron_35). However, joplin 3.4.12 is out, which uses the latest electron, so I'll not reopen the issue.
