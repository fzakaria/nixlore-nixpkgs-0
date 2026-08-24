From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shiboken6: don't propagate shiboken6-generator
Date: Mon, 24 Aug 2026 19:47:25 +0000
Message-ID: <556150.c5400461394@nixpkgs.nixlore.dev>
In-Reply-To: <556150@nixpkgs.nixlore.dev>
References: <556150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556150#issuecomment-5400461394
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You really should at least build pyside6 with this, and ideally some of the KDE stuff with Python bindings too (which should be trivial once you have pyside6).
