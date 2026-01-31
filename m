From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: fix build after 3.0.19 patch update
Date: Sat, 31 Jan 2026 19:12:42 +0000
Message-ID: <485046.c3829106137@nixpkgs.nixlore.dev>
In-Reply-To: <485046@nixpkgs.nixlore.dev>
References: <485046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485046#issuecomment-3829106137
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I already merged essentially the same change as this with #485501. This was easier, as we typically use automatic backports `master` -> `release-xx.xx` and also because CI / treefmt failes here. Thank you for your effort!
