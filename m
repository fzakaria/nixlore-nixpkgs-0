From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] six-sines: init at 1.1.0
Date: Sun, 15 Feb 2026 22:01:20 +0000
Message-ID: <478389.c3905262085@nixpkgs.nixlore.dev>
In-Reply-To: <478389@nixpkgs.nixlore.dev>
References: <478389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478389#issuecomment-3905262085
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After changing the src hash to ``sha256-L+92yrsPY0SOTzLZZ36va3PVPrhd+KsfMUJ9+wfYleM=``, I was able to build this and run the plugin, but the standalone would only open audio ports, but did not show the gui.
