From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_28: 28.2 -> 28.3
Date: Thu, 11 Dec 2025 00:29:35 +0000
Message-ID: <469734.c3639503461@nixpkgs.nixlore.dev>
In-Reply-To: <469734@nixpkgs.nixlore.dev>
References: <469734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469734#issuecomment-3639503461
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469734 --additional-package mobilizon.tests --additional-package couchdb.tests --additional-package pleroma.tests --additional-package plausible.tests --additional-package ejabberd.tests --additional-package rabbitmq-server.tests`
Commit: `cdebe056990f2a9bf7e07caf073405b1ec82d085`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- couchdb.tests

  :x: 1 package failed to build:

- plausible.tests.plausible

  :white_check_mark: 49 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver
- cl
- couchdb3
- ejabberd
- ejabberd.tests.ejabberd
- gleam
- lexical
- mercury
- mix2nix
- mobilizon.tests.mobilizon
- next-ls
- notmuch-bower
- pinchflat
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server.tests.vm-test
- sonic-pi
- tsung
- wings
- yaws

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- couchdb.tests

  :x: 1 package failed to build:

- plausible.tests.plausible

  :white_check_mark: 49 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver
- cl
- couchdb3
- ejabberd
- ejabberd.tests.ejabberd
- gleam
- lexical
- mercury
- mix2nix
- mobilizon.tests.mobilizon
- next-ls
- notmuch-bower
- pinchflat
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server.tests.vm-test
- sonic-pi
- tsung
- wings
- yaws

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- couchdb.tests

  :x: 2 packages failed to build:

- plausible.tests.plausible
- rabbitmq-server.tests.vm-test

  :white_check_mark: 40 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver
- ejabberd.tests.ejabberd
- gleam
- lexical
- mercury
- mix2nix
- mobilizon.tests.mobilizon
- next-ls
- pinchflat
- protoc-gen-elixir
- tsung

---

Error logs: `x86_64-linux`

plausible.tests.plausible
<pre>machine # [   34.440514] systemd[1]: plausible.service: Failed with result &#x27;exit-code&#x27;.
machine # [   34.443606] systemd[1]: plausible.service: Consumed 9.234s CPU time, 469.7M memory peak, 421.9K incoming IP traffic, 6.7M outgoing IP traffic.
machine # [  311.719204] postgres[1473]: [1473] LOG:  checkpoint starting: time
machine # [  433.432038] postgres[1473]: [1473] LOG:  checkpoint complete: wrote 1219 buffers (7.4%); 1 WAL file(s) added, 0 removed, 0 recycled; write=121.530 s, sync=0.120 s, total=121.714 s; sync files=665, longest=0.008 s, average=0.001 s; distance=7332 kB, estimate=7332 kB; lsn=0/1C15F10, redo lsn=0/1C15E80
machine # [  907.116626] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  907.216889] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  907.218693] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_open_port(8000)
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>

---

Error logs: `aarch64-linux`

plausible.tests.plausible
<pre>machine # [   82.804185] systemd[1]: plausible.service: Consumed 7.603s CPU time, 467.6M memory peak, 437.4K incoming IP traffic, 6.7M outgoing IP traffic.
machine # [  333.417515] postgres[982]: [982] LOG:  checkpoint starting: time
machine # [  454.796743] postgres[982]: [982] LOG:  checkpoint complete: wrote 1203 buffers (7.3%); 0 WAL file(s) added, 0 removed, 0 recycled; write=121.018 s, sync=0.212 s, total=121.380 s; sync files=664, longest=0.052 s, average=0.001 s; distance=7196 kB, estimate=7196 kB; lsn=0/1BF4050, redo lsn=0/1BF3FA8
machine # [  916.693493] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  916.837512] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  916.849658] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_open_port(8000)
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.03 seconds)
vde_switch: Caught signal 15, cleaning up and exiting
vde_switch: Could not remove ctl socket &#x27;/build/vde1.ctl&#x27;: No such file or directory</pre>

---

Error logs: `aarch64-darwin`

plausible.tests.plausible
<pre>machine # [  166.735590] systemd[1]: plausible.service: Consumed 11.914s CPU time, 460.4M memory peak, 440.8K incoming IP traffic, 6.6M outgoing IP traffic.
machine # [  378.536875] postgres[1024]: [1024] LOG:  checkpoint starting: time
machine # [  524.714526] postgres[1024]: [1024] LOG:  checkpoint complete: wrote 1211 buffers (7.4%); 1 WAL file(s) added, 0 removed, 0 recycled; write=145.060 s, sync=0.994 s, total=146.181 s; sync files=665, longest=0.112 s, average=0.002 s; distance=7281 kB, estimate=7281 kB; lsn=0/1C09268, redo lsn=0/1C091D8
machine # [  903.764247] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  903.978989] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  903.980498] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_open_port(8000)
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 82418)
qemu-system-aarch64: terminating on signal 15 from pid 81989 (&lt;unknown process&gt;)
vde_switch: EOF data port: Interrupted system call
vde_switch: Reading  data: Connection reset by peer
kill vlan (pid 82416)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>

rabbitmq-server.tests.vm-test
<pre>machine # /nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash: /nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash: cannot execute binary file
machine # [ 1472.040364] su[7778]: pam_unix(su:session): session closed for user rabbitmq
machine # [ 1473.222709] su[7785]: Successful su for rabbitmq by root
machine # [ 1473.228340] su[7785]: pam_unix(su:session): session opened for user rabbitmq(uid=85) by (uid=0)
machine # /nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash: /nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash: cannot execute binary file
machine # [ 1473.248393] su[7785]: pam_unix(su:session): session closed for user rabbitmq
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
!!!     machine.wait_until_succeeds(
!!!
!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
cleanup
kill machine (pid 81854)
qemu-system-aarch64: terminating on signal 15 from pid 81700 (&lt;unknown process&gt;)
vde_switch: EOF data port: Interrupted system call
vde_switch: Reading  data: Connection reset by peer
kill vlan (pid 81818)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>
