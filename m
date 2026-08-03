From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.4 -> 1.22.1
Date: Mon, 03 Aug 2026 09:15:58 +0000
Message-ID: <544674.c5164474745@nixpkgs.nixlore.dev>
In-Reply-To: <544674@nixpkgs.nixlore.dev>
References: <544674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544674#issuecomment-5164474745
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it correctly, most DE/WMs besides Plasma and GNOME break because of this, we might want to apply the linked patch. Not sure if we should apply it always and technically break Plasma and GNOME or only apply what it does when using a desktop environment with the "broken" behaviour
