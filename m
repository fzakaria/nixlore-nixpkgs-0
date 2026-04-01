From: "jon-peel" <jon-peel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Wed, 01 Apr 2026 07:21:02 +0000
Message-ID: <474746.c4168072179@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4168072179
X-GitHub-Login: jon-peel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @rnope-idk-how-to-code.
I am curious to know if you found a working solution to this?

When I try and connect, I get this in the terminal:
```
QIODevice::read (QNetworkReplyHttpImpl): device not open
timeout occurred
QNetworkReply::TimeoutError
QNetworkReply::ContentAccessDenied
403
go to the next storage endpoint
QNetworkReply::ContentNotFoundError
404
go to the next storage endpoint
QNetworkReply::ContentAccessDenied
403
go to the next storage endpoint
QNetworkReply::ContentNotFoundError
404
go to the next storage endpoint
QNetworkReply::TimeoutError
```
