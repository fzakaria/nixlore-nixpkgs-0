From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqt6: could not load the Qt platform plugin "wayland"
Date: Thu, 13 Nov 2025 14:01:37 +0000
Message-ID: <461255.c3527974753@nixpkgs.nixlore.dev>
In-Reply-To: <461255@nixpkgs.nixlore.dev>
References: <461255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461255#issuecomment-3527974753
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it happens only with `pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/0e6684e6c5755325f801bda1751a8a4038145d7d.tar.gz")` but not the newest version
