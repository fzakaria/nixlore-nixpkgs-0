From: "kayskayskays" <kayskayskays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats/plist: support base64 encoded binary data
Date: Thu, 04 Jun 2026 12:21:48 +0000
Message-ID: <518660.c4622077389@nixpkgs.nixlore.dev>
In-Reply-To: <518660@nixpkgs.nixlore.dev>
References: <518660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518660#issuecomment-4622077389
X-GitHub-Login: kayskayskays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I've been wanting this for the `macos-terminal` Home Manager module I've been working on.

I've tested the plist generator, plist format and the `mkPlistData` function out while configuring the background colour and font for some terminal profiles - all seems to be working well.
