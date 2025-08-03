From: "ms0503" <ms0503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp3: bundled python is not in PATH
Date: Sun, 03 Aug 2025 14:43:21 +0000
Message-ID: <430587.c3148470642@nixpkgs.nixlore.dev>
In-Reply-To: <430587@nixpkgs.nixlore.dev>
References: <430587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430587#issuecomment-3148470642
X-GitHub-Login: ms0503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugins in user directory (e.g. `$XDG_CONFIG_HOME/GIMP/3.0/plug-ins`) uses system python.
