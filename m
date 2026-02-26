From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: 1.11.3 -> 1.12.0
Date: Thu, 26 Feb 2026 11:37:02 +0000
Message-ID: <494261.c3966066394@nixpkgs.nixlore.dev>
In-Reply-To: <494261@nixpkgs.nixlore.dev>
References: <494261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494261#issuecomment-3966066394
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to overwrite OCR_TESSERACT_CMD in [meson.build](https://github.com/AlexanderVanhee/Gradia/blob/main/meson.build#L65C1-L65C41)
