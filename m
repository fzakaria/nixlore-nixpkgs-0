From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: fix tray icons
Date: Fri, 09 Oct 2026 06:26:19 +0000
Message-ID: <571637.c6075619949@nixpkgs.nixlore.dev>
In-Reply-To: <571637@nixpkgs.nixlore.dev>
References: <571637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571637#issuecomment-6075619949
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, sounds reasonable to me.

Personally I'd like to see a separate patch file to be used to show some context (patch out the function to return a fixed icon name string) and propose the changes to upstream.  But we can also merge the current changes.
