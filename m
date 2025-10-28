From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: fix md5hash and dbus
Date: Tue, 28 Oct 2025 02:54:40 +0000
Message-ID: <456204.c3454316210@nixpkgs.nixlore.dev>
In-Reply-To: <456204@nixpkgs.nixlore.dev>
References: <456204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456204#issuecomment-3454316210
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the crash, though I guess it might be due to the dbus dependency. I have patched it, and you can try it again.
