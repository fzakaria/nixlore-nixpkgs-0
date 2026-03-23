From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: include razor extensions
Date: Mon, 23 Mar 2026 02:10:29 +0000
Message-ID: <472357.c4107543928@nixpkgs.nixlore.dev>
In-Reply-To: <472357@nixpkgs.nixlore.dev>
References: <472357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472357#issuecomment-4107543928
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@ksladowski you might be getting that error due to using an older version of ms-dotnettools (nixpkgs has not updated to the latest (2.120.3)). In my config, I've overriden the input to use ms-dotnettools version 2.120.3~~
sry, didnt read the log trace. seems that you've installed the latest ms-dotnettools.
I don't know how to fix this either, sry.
