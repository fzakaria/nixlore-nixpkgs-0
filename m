From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Mon, 21 Jul 2025 16:01:57 +0000
Message-ID: <426616.c3097355326@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3097355326
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which ones btw? I only ran Deadnix on files touched in the previous `remove 'disabled'` commits

Hm, so did I. Maybe my validation of the "remove" commits wasn't bidirectional. My test commits might have removed more cases than your commits did. I will run the same commands *after* your commits next time, too, this should show this difference.
