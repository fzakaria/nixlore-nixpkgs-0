From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.doctest: 0.8.0 -> 0.8.1
Date: Sun, 30 Nov 2025 05:06:15 +0000
Message-ID: <444357.r3520940404@nixpkgs.nixlore.dev>
In-Reply-To: <444357@nixpkgs.nixlore.dev>
References: <444357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444357#pullrequestreview-3520940404
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have no way of really testing this update, so I'm just going to approve it, and someone can open an issue about it later with a reproduction case.

```
Testing functions in package 'doctest':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   0.0s /    0.0s]
Summary:

  PASS                                0
  FAIL                                0

See the file /home/karljoad/Repos/nixpkgs/fntests.log for additional details.

1 (of 1) .m files have no tests.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
