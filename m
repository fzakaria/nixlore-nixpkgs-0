From: "Flygrounder" <Flygrounder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinta: segmentation fault when selecting text tool
Date: Sat, 29 Aug 2026 09:30:30 +0000
Message-ID: <527173.c5461559655@nixpkgs.nixlore.dev>
In-Reply-To: <527173@nixpkgs.nixlore.dev>
References: <527173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527173#issuecomment-5461559655
X-GitHub-Login: Flygrounder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out, that adding pango dependency fixes the text tool.
