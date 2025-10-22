From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: expose some comments as longDescription
Date: Wed, 22 Oct 2025 17:01:35 +0000
Message-ID: <452516.c3433345970@nixpkgs.nixlore.dev>
In-Reply-To: <452516@nixpkgs.nixlore.dev>
References: <452516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452516#issuecomment-3433345970
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

longDescription is used in place of description in some places, if present. That means you probably want to add back the actual description.
