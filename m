From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Wed, 29 Apr 2026 08:29:01 +0000
Message-ID: <513984.c4342045803@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4342045803
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah you mentioned you are adding some python dependencies to krita, maybe it's worth checking your python dependency override actually combines with the custom krita source override
