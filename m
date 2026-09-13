From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: fix GTK3 GSettings schema lookup
Date: Sun, 13 Sep 2026 17:51:37 +0000
Message-ID: <562963.c5655001937@nixpkgs.nixlore.dev>
In-Reply-To: <562963@nixpkgs.nixlore.dev>
References: <562963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562963#issuecomment-5655001937
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we are not doing this for every Qt app that could possibly need it. This needs to be fixed at Qt platform plugin level.
