From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: enable firewalld support
Date: Thu, 20 Nov 2025 15:45:09 +0000
Message-ID: <463498.c3558749800@nixpkgs.nixlore.dev>
In-Reply-To: <463498@nixpkgs.nixlore.dev>
References: <463498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463498#issuecomment-3558749800
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the reason we didn't include this with the main PR is because it seems to cause a rebuild of all NixOS tests.  I'm not sure if things have changed since then.
