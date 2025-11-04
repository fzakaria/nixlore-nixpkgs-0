From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cant add drive
Date: Tue, 04 Nov 2025 12:19:11 +0000
Message-ID: <458086.c3485698781@nixpkgs.nixlore.dev>
In-Reply-To: <458086@nixpkgs.nixlore.dev>
References: <458086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458086#issuecomment-3485698781
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue. The issue was an invalid fuse config.... After removing the config it works greak!
