From: "borisiua" <borisiua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Sat, 09 May 2026 18:52:55 +0000
Message-ID: <474746.c4413418629@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4413418629
X-GitHub-Login: borisiua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use unstable recent version of the client (see the number above). Yes it is
gui. The version switch will be available right under connection button

On Sat, May 9, 2026, 20:59 Anatol the Second ***@***.***>
wrote:

> *tolikzodrot* left a comment (NixOS/nixpkgs#474746)
> <https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4413219233>
>
> @sund3RRR <https://github.com/sund3RRR> thanks for the quick reply. omg.
> nevermind. all works well from the box! we just needed to select AmneziaWG
> VERSION 2 in gui server configuration. for some reason, differently to
> other platforms, by importing the same way as i always did (with vpn key
> string, and also with conf files too) - it selects Amnezia LEGACY type.
> once we just switch it - everything works well, nothing else tuned from
> what i had before, so it worked even without fresh restarts and reboots,
> just switch.
>
> Hello. I am having the same issue but can't seem to find where is the
> switch between legacy and version 2. Did I understand it right that you
> find it in the client gui? Can you please provide a screenshot.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4413219233>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/BKTXL6TYLFG4OV2W7I6CMBL4Z5WXDAVCNFSM6AAAAACQFB7EWOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DIMJTGIYTSMRTGM>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
