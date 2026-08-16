From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll-krunner: init at ${recoll.version}
Date: Sun, 16 Aug 2026 17:54:44 +0000
Message-ID: <541568.c5308843708@nixpkgs.nixlore.dev>
In-Reply-To: <541568@nixpkgs.nixlore.dev>
References: <541568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541568#issuecomment-5308843708
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 fixed again. Don't really know why it failed like this but I just removed the `rm` it's not actually needed.
