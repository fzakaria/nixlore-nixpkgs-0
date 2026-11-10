From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient-cli: fix build with system aws-lc
Date: Tue, 10 Nov 2026 21:40:35 +0000
Message-ID: <586394.c6779984943@nixpkgs.nixlore.dev>
In-Reply-To: <586394@nixpkgs.nixlore.dev>
References: <586394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586394#issuecomment-6779984943
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[#585194](https://github.com/haylinmoore/nixpkgs/issues/585194) only added aws-lc to gradient; gradient-cli is a different derivation that just inherits version/src
