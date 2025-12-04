From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmpp: 1.11.3 -> 1.12.0
Date: Thu, 04 Dec 2025 09:55:42 +0000
Message-ID: <460354.r3539052425@nixpkgs.nixlore.dev>
In-Reply-To: <460354@nixpkgs.nixlore.dev>
References: <460354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460354#pullrequestreview-3539052425
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Kaidan fails because of compat issue with qt6.10, which has been fixed in https://github.com/NixOS/nixpkgs/pull/467792.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
