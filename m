From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] croc: fix passthrough tests [10.4.6 -> 10.4.13]
Date: Fri, 10 Jul 2026 05:30:33 +0000
Message-ID: <539964.c4932297403@nixpkgs.nixlore.dev>
In-Reply-To: <539964@nixpkgs.nixlore.dev>
References: <539964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539964#issuecomment-4932297403
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime upstream has fixed the race condition: https://github.com/schollz/croc/pull/1162/changes
And there's no need for the tests update. 

Would you like me to squash the commits, or is it okay to be kept for historical reference?
