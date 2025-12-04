From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.14.0 -> 0.14.1
Date: Thu, 04 Dec 2025 08:07:48 +0000
Message-ID: <467536.c3610784900@nixpkgs.nixlore.dev>
In-Reply-To: <467536@nixpkgs.nixlore.dev>
References: <467536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467536#issuecomment-3610784900
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it fetching data during the build? How come nixpkgs-review had no issue ?

Fetching data during build is ok, cargo vendor is a fixed-output derivation.

@IanHollow looking at the logs it seems the problem is on your end with github not working 🤣 Nothing we can do.
Try again later 🤷🏻‍♀️
