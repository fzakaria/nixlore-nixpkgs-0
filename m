From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS AMF nsmf-handler.c amf_nsmf_pdusession_handle_update_sm_context denial of service
Date: Wed, 09 Sep 2026 20:17:44 +0000
Message-ID: <515847.c5608139328@nixpkgs.nixlore.dev>
In-Reply-To: <515847@nixpkgs.nixlore.dev>
References: <515847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515847#issuecomment-5608139328
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4408 was fixed by fcebc6d4b9 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
