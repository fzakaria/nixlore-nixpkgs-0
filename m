From: "AnthonyEnr1quez" <AnthonyEnr1quez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.25: Build of software fails with linking issues on macOS 15.6
Date: Thu, 28 Aug 2025 02:53:03 +0000
Message-ID: <433688.c3231557942@nixpkgs.nixlore.dev>
In-Reply-To: <433688@nixpkgs.nixlore.dev>
References: <433688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433688#issuecomment-3231557942
X-GitHub-Login: AnthonyEnr1quez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling CGO (`CGO_ENABLED=0`) also worked, but I need it 😅
