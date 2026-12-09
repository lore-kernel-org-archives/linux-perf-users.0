Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802809;
	b=SWWGhBPfT9t3ypnlAHmjeqCMiBw2XbIUHMRbgVfhB/EmdHgD0FlqfDngCADtCkiQTHUn
	 dRKrXZzwpquIebgIFqSvWmDjxaDgctxe7+aU87LTdfC+1HlimWMhumBF9y69tugn6tiKb
	 CvvVeDvzolNe/oYP5rKZTcONxHOAkRaZIJoOUMSHx2cMcCxW1Jd/SFJsp3SUp1vvd65Ap
	 M1qL8/1XAw6TJ057QXs5yvvFZMY1UqwwwKIJkLzALrPTMewhvsIkm8xwcnggjrtCAxgJw
	 xNjDzwfh0YDfLgSQul8AIplO/gj1hko19nzusyj09ZfFS3np+c7fOqIu5LDcVXcmIuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
	b=3dcilTtIo73b9Jo1Jait+ktc8mFIHX0/ZCzdOwwTUluBJyA3LoWpgLUZsue5vSQc8c12
	 6+jYecxyjsxSSYsN2nOWwQtoxgup6ZUFW/pV3a0RFH6I4T9P9rzhj3Br7QpxABRSdM+G3
	 88hD8mFt6v7SeI6PBKJVWbDnFPnlwHa4hLXUvEzn28g9aXPLY6NWP1EeieWEp4IBj8Dxt
	 /xI2GqcMNV3qq8uTuneupQevXmV5g47Fd8sL+NXKnLbO7GrURiNlwKZYEu/c3tGeIkeEj
	 g9mGWhVZfqYUzwU1qNXHDX1+xM1VppAead+lQnXCWMIDkfIvVzlHNa++ykTpUOvUu5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDLZ8n2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B4F606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 07:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDLZ8n2u
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d9537bcso467846b6e.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 23:53:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802808; cv=none;
        d=google.com; s=arc-20260327;
        b=RyXAPVpxd293hE+ZGZkNyMLMoOjaLY0uSWEMGdZ4mDqzWZvZ6iDk+EVVACHMpE6Ufs
         I4cExE40sx3Vfd/eJMIjUcL+a5OvIX3P8EKIPJuyBU4NtBYVgAcdffLIDguZb9ZHAG7K
         r7CifOmR2k079s/QX3tNZzhktfWhHF+jEd44hzLXEA6Qv/6yroTYVx9JBkZu+yHPleJY
         qDZsbeehl0AgSud2fK6dsiNhkgtpFnIEtivxQYv9j/1AY4A+Vge5WF2CX5V3Kzmxy/pv
         STkBamAiOGxmTSCYop+aqFk3ypxQEtjxoHbXmss4AZpQogVrhO5gmZVnby49/CHKCV0o
         6cWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
        fh=lkXNPM3oCMndpvrdtSsSsljbAyzzFNtnoNpmKb0X0KU=;
        b=C2elFyurT4vka3sSi3hmc+8QI12/WLiiO3hbZB9E/NMviCO7gnYBngwEArqmr0wDQT
         wLJITMdXE26d1R3KgEdYENIeWeW4KkL9kE13VnmCfD4bSnZmiP3JjBqxrYeO7ltyx6H9
         XtcVzk0uYTExofVN86/jL9vq7x6SzMJP1m8EuaPwJ5cC0qqBpVpJxgPBf9Y2sqj18C/O
         QiA+oo3ECI+LN7QbiRoliYAEOycLTmC5TzX3z7yH3NQylmCJrekTZMyCu4/EVqacHs7Z
         +wurIF4PbjQqoIO7QdtU2H17gIPm5Tq+s8LHb1gvmpyMBkyCLcLW7ofzXmXmoPY84GXl
         /BTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802808; x=1797407608; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
        b=WDLZ8n2ulptSfEytxtvCboxsRDyFKyJymd/8cNriKinGwhSSkzCc1qMiqTylW136Ur
         4MRWVx3ZMZ630toHRhXCmkMo04r+bq0x5dpo/SJw/nsCm7XYUlHY/ZeiqaizNf6xdmkw
         AoI7BeQNfZEWKyrhViAyOx8j7PwyjnmVzQ1jcRMAzu3ozWSKRfuN9Khq0NmjRlTJq/Id
         2GZyiBB3KvoTpzbBJGj/y49ByVdiK8jXQN7V17fnELrpdZYF9ANe+peBxkAhG1iX3iJo
         e7jDoTjCUoIduU2tZhgr4IyX9q89ND5dsn7JYv0UFgt0Kw2aF9HDWDMDB4rfKKTmZN5F
         wmrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802808; x=1797407608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u99nHIlAX+vlTpfJM3BUQWJfOnoYm2Zu6c9BTH7LGQs=;
        b=N9bRMn1/fq/orEOuI60jRNz2spljRMMtgdQDVL1TIfetFSrDH5Z/iypyiV5kzKcFdQ
         gWSTQNQJcnJSQxssUUnbcwh2+MEqv5ExTOT5EjUOA5tlZhLowUQvqm1nkRkGl398SxkB
         kEeSb9Fl/dKHiwka1r5I/3yAqD7hqOPFXgyxDXcflo9EBkKV3LmAT07y7M0CduOla8Qz
         34ADEgzxfURL4N8jsTUjsh7w/yWPNlXOGKQxD18hdOaesdpn/lkl7xqRi3QjeZXv1JOK
         xNrJbjoKYp0iTRfgLHeeM5o85fEVzTO8gyfGBPf3/EJwnf4ChlrTXnzinWYIQMAfdyoh
         U6GQ==
X-Forwarded-Encrypted: i=1; AL+hErG3naSWV0heaBoqeTdST6HrlWoJbrs7tr9uwsVRLpsMTNvazDXRcdZs5C1lBH9MQM1gFEd5EBn2t4IG7RuDnF10@vger.kernel.org
X-Gm-Message-State: APuU4Z+4XdcmUyIfBgLaWHh2AsMCKqxilpDSlmRwOr3aQZuOWHiDPWtF
	rwy47Z6we+1qihjZr0O3AXM65uV3VoIwSEp3DgGZoaljCcdpIQ54/uPh4PxNB0rFv9cmKZySJaj
	IQ0mzGHw1sO8kt7SELzSo1TnhTBq7WA==
X-Gm-Gg: AZFdTZc+JHcUogdnJ9d5/fsznDTnJ6AuQi2p6xYhd/bxsuwOsUxGLlZ1sJ2sxfVIQ2Q
	aBGtotAXVWOUIaMyR5swx7Fkmxq7ouYFEFrJDOCDotGED4GNKXKIRTkPl8XxOYqlfs8kXk0en5H
	eN1gLiV74xcaphUd4sidA9SylA/Ar/KCSWwrgLrhN/ysx4t3yO6xdTOMLJYGtbsmdBOz+u2cxa3
	rJImKkxaJlztjr6r5OhvapT7KXyjXUmPJSAye1CHz86qrS7TGkgE8wLbM2ggghNCFXuyO0H5uxk
	BT7oI6OhuT3fwGbDbCWyNgu0r+aP5YzeBtqyyPouiXaxZj7SfOSVeXTZzhHGNOP9UkSR5suNARu
	ENQbcG/vZWuH5nSNdr0qHsNT4DO34MiVgglo=
X-Received: by 2002:a05:6808:1585:b0:4b8:4703:db97 with SMTP id
 5614622812f47-57f7af4007bmr3876522b6e.32.1796802808210; Tue, 08 Dec 2026
 23:53:28 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Wed, 9 Dec 2026 15:53:17 +0800
X-Gm-Features: Aa3M54ooOANWCnF_BUZwJkmvh7j0qKchk9pp8UhzdCDo8LAyksATr1fPlYBPGz0
Message-ID: <CADCevRZeaYh4F-xVsagsPnkSPzne3vaZRsBZBVU-1krEhE002g@mail.gmail.com>
Subject: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi netdev maintainers,

While fuzzing linux-next (next-20261204, commit 29beb21c21ad), we found
a reproducible bug in drivers/net/veth.c where a failed GRO enable
(veth_set_features() returning -ENOMEM) leaves dev->wanted_features and
dev->features out of sync, causing a NULL pointer dereference GPF in
napi_disable() on linux-next and a permanent rtnl_lock deadlock on
mainline v7.4-rc6 when the interface is subsequently brought down.

=== Summary ===

1. On a fresh UP veth device (GRO initially off), enabling NETIF_F_GRO
   via SIOCETHTOOL (ETHTOOL_SGRO) calls:
     __netdev_update_features()
       -> veth_set_features()
         -> veth_napi_enable()
           -> veth_napi_enable_range()
             -> veth_create_page_pool()
               -> page_pool_create_percpu()

2. If page_pool_create_percpu() fails with -ENOMEM, veth_set_features()
   returns -ENOMEM. __netdev_update_features() logs:
     "set_features() failed (-12); wanted ..., left ..."
   and returns without updating dev->features. As a result:
     - (dev->features & NETIF_F_GRO)        == 0 (NAPI is NOT enabled)
     - (dev->wanted_features & NETIF_F_GRO) == 1 (stale wanted flag)

3. When the veth device is later closed (ip link set <dev> down or
   cleanup_net), veth_close() checks veth_gro_requested(dev):

     static bool veth_gro_requested(const struct net_device *dev)
     {
         return !!(dev->wanted_features & NETIF_F_GRO);
     }

   Because dev->wanted_features still has NETIF_F_GRO set, veth_close()
   erroneously calls veth_napi_del(dev) -> veth_napi_del_range() ->
   napi_disable(&rq->xdp_napi) on a NAPI instance that was never enabled:

   - On linux-next (next-20261204), netif_napi_add_config() is called
     after veth_create_page_pool(), so rq->xdp_napi.dev is still NULL.
     napi_disable() -> netdev_lock(NULL) immediately crashes with a
     KASAN null-ptr-deref GPF.
   - On mainline v7.4-rc6 (and on linux-next if GRO had previously been
     enabled and disabled once on that device), rq->xdp_napi.dev is
     non-NULL while NAPI_STATE_SCHED | NAPI_STATE_DISABLE remain set, so
     napi_disable() spins forever while holding rtnl_lock(), deadlocking
     the networking stack.

   Other callers of veth_gro_requested() (veth_enable_xdp(),
   veth_disable_xdp(), veth_disable_range_safe(),
   veth_enable_range_safe(), veth_set_xdp_features()) suffer from the
   same state mismatch after a failed veth_set_features().

=== Crash Log (linux-next: 7.4.0-rc5-next-20261204) ===

[   51.698403][ T9572] vqa_7a: set_features() failed (-12); wanted
0x0000612e4fdd49e9, left 0x0000612e4fdd09e9
[   51.815100][ T9584] Oops: general protection fault, probably for
non-canonical address 0xdffffc00000001ce: 0000 [#1] SMP KASAN NOPTI
[   51.817331][ T9584] KASAN: null-ptr-deref in range
[0x0000000000000e70-0x0000000000000e77]
[   51.818862][ T9584] CPU: 3 UID: 0 PID: 9584 Comm: ip Not tainted
7.4.0-rc5-next-20261204 #1 PREEMPT(full)
[   51.820625][ T9584] Hardware name: QEMU Standard PC (i440FX + PIIX,
1996), BIOS 1.15.0-1 04/01/2014
[   51.822281][ T9584] RIP: 0010:__mutex_lock+0x124/0x1dd0
[   51.824986][ T9584] RSP: 0018:ffa000001362ec20 EFLAGS: 00010202
[   51.824986][ T9584] RAX: dffffc0000000000 RBX: 0000000000000000
RCX: 0000000000000001
[   51.824986][ T9584] RDX: 00000000000001ce RSI: 0000000000000000
RDI: 0000000000000e70
[   51.824986][ T9584] RBP: ffa000001362ed90 R08: ffffffff8904e16b
R09: 0000000000000000
[   51.824986][ T9584] R10: ffa000001362eda8 R11: 0000000000000000
R12: 0000000000000000
[   51.824986][ T9584] R13: dffffc0000000000 R14: ff1100002e6fa000
R15: 0000000000000e18
[   51.824986][ T9584] Call Trace:
[   51.824986][ T9584]  <TASK>
[   51.824986][ T9584]  napi_disable+0x3b/0x80
[   51.824986][ T9584]  veth_napi_del_range+0xd0/0x8b0
[   51.824986][ T9584]  veth_close+0x147/0x200
[   51.824986][ T9584]  __dev_close_many+0x34b/0x720
[   51.824986][ T9584]  __dev_change_flags+0x301/0x860
[   51.824986][ T9584]  netif_change_flags+0x8e/0x170
[   51.824986][ T9584]  do_setlink.constprop.0+0xac0/0x4060
[   51.824986][ T9584]  </TASK>

=== Minimal Reproducer ===

With CONFIG_FAILSLAB=y and CONFIG_FAULT_INJECTION_DEBUG_FS=y:

1. Helper program (veth_gro_repro.c):

#include <errno.h>
#include <fcntl.h>
#include <linux/ethtool.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

int main(int argc, char **argv)
{
struct ethtool_value val = { .cmd = ETHTOOL_SGRO, .data = 1 };
struct ifreq ifr = {};
int s, ffd, nth;
char buf[32];

if (argc < 3)
return 1;
nth = atoi(argv[2]);

s = socket(AF_INET, SOCK_DGRAM, 0);
if (s < 0)
return 1;
strncpy(ifr.ifr_name, argv[1], IFNAMSIZ - 1);
ifr.ifr_data = (char *)&val;

ffd = open("/proc/self/fail-nth", O_WRONLY);
if (ffd >= 0) {
int n = snprintf(buf, sizeof(buf), "%d\n", nth);
(void)write(ffd, buf, n);
}
ioctl(s, SIOCETHTOOL, &ifr);
if (ffd >= 0) {
(void)write(ffd, "0\n", 2);
close(ffd);
}
close(s);
return 0;
}

2. Steps to reproduce (100% deterministic):

  mount -t debugfs none /sys/kernel/debug 2>/dev/null || true
  echo 0 > /sys/kernel/debug/failslab/ignore-gfp-wait
  echo 0 > /sys/kernel/debug/failslab/cache-filter

  for nth in 5 6 7 8 9 10 11 12; do
      ip link add "vqa_${nth}a" type veth peer name "vqa_${nth}b"
      ip link set "vqa_${nth}a" up
      ip link set "vqa_${nth}b" up
      dmesg -C
      ./veth_gro_repro "vqa_${nth}a" "$nth"
      if dmesg | grep -q "set_features() failed"; then
          # Triggers instant NULL-ptr-deref GPF on linux-next,
          # or permanent rtnl_lock deadlock in napi_disable() on v7.4-rc6:
          ip link set "vqa_${nth}a" down
          break
      fi
      ip link del "vqa_${nth}a"
  done

=== Possible Fix ===

Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
XDP"), XDP attachment/detachment no longer modifies NETIF_F_GRO in
dev->features. Checking dev->features instead of dev->wanted_features
in veth_gro_requested() (or renaming it to veth_gro_enabled()) ensures
veth only tears down or assumes GRO NAPI when NETIF_F_GRO actually took
effect (when the device is down, veth_set_features() returns 0 so
__netdev_update_features() still updates dev->features before
veth_open()):

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index XXXXXXX..XXXXXXX 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1168,7 +1168,7 @@ static void veth_napi_del(struct net_device *dev)

 static bool veth_gro_requested(const struct net_device *dev)
 {
- return !!(dev->wanted_features & NETIF_F_GRO);
+ return !!(dev->features & NETIF_F_GRO);
 }

Please let us know if you would like a formal patch submitted against
net.git, or any additional testing/information.

Best regards,
<Your Name>
