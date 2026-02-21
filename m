From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Removing python2 leftovers
Date: Sat, 21 Feb 2026 17:50:52 +0000
Message-ID: <479927.c3939163957@nixpkgs.nixlore.dev>
In-Reply-To: <479927@nixpkgs.nixlore.dev>
References: <479927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479927#issuecomment-3939163957
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another interesting question is, how was it ever allowed into nixpkgs as a Python 2.7 package. It seems it was added after the 2020 sunset of Python 2 (which was [announced for 2015 in 2008](https://www.python.org/doc/sunset-python-2/) btw.). Shouldn't the community make an effort to port it, instead of keeping unsafe, unmaintained software around?
