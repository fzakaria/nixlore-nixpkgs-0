From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: add back splice fix
Date: Fri, 26 Dec 2025 13:12:13 +0000
Message-ID: <474096.c3692849366@nixpkgs.nixlore.dev>
In-Reply-To: <474096@nixpkgs.nixlore.dev>
References: <474096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474096#issuecomment-3692849366
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi This should fix cross for you (`pkgsLLVM` is somehow identical to cross as it sets `crossSystem` to get some bootstapping trick). Also you are not in the organization? You can reach out to #org_owners:nixos.org to ask for an invite
