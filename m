From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Fri, 13 Nov 2026 01:11:31 +0000
Message-ID: <586468.c6840781314@nixpkgs.nixlore.dev>
In-Reply-To: <586468@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#issuecomment-6840781314
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comments about the test failing (`test_with_detached_io_buffer`) were wrong, Renode has an override that pins robotframework to version 6.1

All tests are completing fine!
