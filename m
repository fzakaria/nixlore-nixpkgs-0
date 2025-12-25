From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: "Run as a Program" silently fails when using ptyxis as GNOME terminal
Date: Thu, 25 Dec 2025 17:46:15 +0000
Message-ID: <474115.c3691633749@nixpkgs.nixlore.dev>
In-Reply-To: <474115@nixpkgs.nixlore.dev>
References: <474115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474115#issuecomment-3691633749
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into distros that ship ptyxis by default they carry patches for the hardcoded paths.
Fedora: https://src.fedoraproject.org/rpms/nautilus/blob/rawhide/f/default-terminal.patch

Thank you for your links. This is an upstream issue.
