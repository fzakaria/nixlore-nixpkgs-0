From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: trampoline allocation asserts on macOS 27 beta, breaking python "import ctypes"
Date: Tue, 14 Jul 2026 23:10:18 +0000
Message-ID: <541367.c4974876536@nixpkgs.nixlore.dev>
In-Reply-To: <541367@nixpkgs.nixlore.dev>
References: <541367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541367#issuecomment-4974876536
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/541990.
