From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 17 -> 18
Date: Mon, 24 Aug 2026 04:54:45 +0000
Message-ID: <498220.c5390904989@nixpkgs.nixlore.dev>
In-Reply-To: <498220@nixpkgs.nixlore.dev>
References: <498220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498220#issuecomment-5390904989
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supercedes #549739, Have merged upstream libcurlshim / curl-impersonate etc. changes into this pr. Original v17 -> 18 code written by @paczek654321 whose work has also massively sped up build times and made it clearer during builds that a binary is being fetched instead of builds just hanging quietly.
