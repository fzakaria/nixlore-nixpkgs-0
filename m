From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Tue, 23 Jun 2026 23:27:26 +0000
Message-ID: <533026.c4784394805@nixpkgs.nixlore.dev>
In-Reply-To: <533026@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#issuecomment-4784394805
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fleshed out the idea; renamed `enablePam` to `defaultPamAuth` since there are three options now.
