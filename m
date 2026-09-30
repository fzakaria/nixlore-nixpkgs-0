From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_3: remove as end of life
Date: Wed, 30 Sep 2026 13:44:59 +0000
Message-ID: <564269.c5912559355@nixpkgs.nixlore.dev>
In-Reply-To: <564269@nixpkgs.nixlore.dev>
References: <564269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564269#issuecomment-5912559355
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack, 3.5 is the way to go as of now. It still contains engines, so we have more time for all packages to update to 4.x, which only contains providers.
