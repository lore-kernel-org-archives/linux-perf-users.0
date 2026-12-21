Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828282;
	b=hsGpiPVCTRdVydQWXvdy2NJCEdsH5KuHklWCv/Ft5UdhdJJEg5u+zxH1uvVcSxgnJarD
	 Vkh2anhw2mFXTYOkN1+sTc5DS6G5Ry7aELIC1bYGN6mKztiZG6Ft38LkvzUei+C/fgP8m
	 LOKG46ZVGdhhu5Dkpy/6rwo03x9oHBM7m6hULTvgyl7KbbklikG+cPGwsbU+4XPnRYRMJ
	 /soOBBOd9ryOz7Us5/ARqSebwj8c1fnmYCmgyXfsC6ApkT6pUuTpxoTzll0iTI+SxixSo
	 +DbagF1UYyTUodRuE1i/Gr/ckrzy0H03U+G1Wcj8qJhQgCk4OSdmAuG7aSzVpJXvMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828282;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=OKsdi3NdgQGSUs+V8TM6ucB9UzG57Yj1sD94DvnOvNA=;
	b=cMjOdBDySpaHxyBLsA7GSWV8DyFxkXNn75KBtmyFrn29JPTslPFQYeqoxtxS50ALiStR
	 O/EZXi1R5f3ajZ4/0W/5+dFNMaIbJAqg4mRFzwA7mBH2vH0Q8gzZ1UOEtYxDhiM71GYS8
	 FfdJ3LuyYbbStyNmO8gMcWSvfRN+o83tZCdQPcX8Ib9I5cW6/gYO4r0T4Tch28NHhYGbq
	 9IDfx4nESsrIVnZJI+0NWuilQ9H5U2LBiDOVS03UaaXB81g0vJ5E6af4jO09gwHTT3WIi
	 OB/MJwK9MoMyofcsFeXk+HRB4b69tfKLwVrOEMKVE/XLfcuqvHPflA55vOtMdrFBYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C473606A332
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 04:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C473606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab4f652f9bso3451389b6e.0
        for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 20:44:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828281; x=1798433081;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OKsdi3NdgQGSUs+V8TM6ucB9UzG57Yj1sD94DvnOvNA=;
        b=QeLAcRZzoZjrvKOyYydbWECdsZ+GC9G8npEDsseFSaz3XbIQgffopxr5JTZBxH1FOr
         VcxEK839LGjDAECazdfoQb1JaRBn0In34ns1Bf/JErGmlOYYL6ETnCMRA60XoNqnQul1
         K7XPuIfrfwn8rPIL6RMXpX9pyfiNHfJxZgx9FASdO8Ga3dROPlPNIeLvyNboIKteh31+
         k0rBLa3pUIVy+Ja3CknoTziHUTQat2+DAzFiJR/ITLt7yJf3nmhEWsoLdXETCCNmkf8/
         onSfAnV2yubcmQzQxGgqVSh0tPQFgeTD+U7ZPKkkjur+pilKvx3vcW4n+IP1RgQkWJwt
         bAbw==
X-Forwarded-Encrypted: i=1; AL+hErF7KTGFUnLvudC4gZu//HIXipHE6FT3VK1yQzINF1JobRnwZvJLHU2r5ukz2X5VuBhFGX+onK5jIuAgLkaldkhO@vger.kernel.org
X-Gm-Message-State: AB4q+uHV8955cBTywWvoLvnIv3s2A758ohzYbc50Pnyf6WrBKEY+sF8Q
	Oxy10xG1oZexhGWKkCG4PzEtKscRSSJ7f7U32+SEiv3mpkFwgb6SjU04pfS1EPJOwtnJEETm0SJ
	arxXuc0XRd+cA+hJK6zjzA9RKVNf7xdMIqkxYd7ej9nWt2QqY/Hpsj0tnv5g=
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6717:b0:573:1dfa:f0c6 with SMTP id
 5614622812f47-5856c721457mr5277830b6e.68.1797828281310; Sun, 20 Dec 2026
 20:44:41 -0800 (PST)
Date: Sun, 20 Dec 2026 20:44:41 -0800
In-Reply-To: <6b287650.17e21be8.380889.01f6.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b28aeb9.32eedea3.a494a.0004.GAE@google.com>
Subject: Re: [syzbot] [perf?] WARNING in hrtimer_forward (5)
From: syzbot <syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com>
To: acme@kernel.org, anna-maria@linutronix.de, frederic@kernel.org, 
	irogers@google.com, kan.liang@linux.intel.com, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, mingo@redhat.com, namhyung@kernel.org, 
	netdev@vger.kernel.org, peterz@infradead.org, syzkaller-bugs@googlegroups.com, 
	tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    db76e4b3b62c Merge tag 'bpf-fixes' of git://git.kernel.org..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git
console output: https://syzkaller.appspot.com/x/log.txt?x=13131f9b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=ef889e7199356cfa917c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=14609687580000

The issue was bisected by AI to:

commit bc4394e5e79cdda1b0997e0be1d65e242f523f02
Author: Kan Liang <kan.liang@linux.intel.com>
Date:   Fri Jun 6 19:25:46 2025 +0000

    perf: Fix the throttle error of some clock events

reasoning:      https://syzkaller.appspot.com/ai_job?id=f195c061-ecd6-49f6-9f61-ee2226d8917b

AI-generated root cause summary:
In `kernel/events/core.c`, `perf_swevent_cancel_hrtimer()` skips calling
`hrtimer_try_to_cancel(&hwc->hrtimer)` whenever `hwc->interrupts ==
MAX_INTERRUPTS`. If a sampling `task_clock` or per-task `cpu_clock` perf event
is throttled (for example via `perf_event_throttle_group()`), its hrtimer
remains queued on the old CPU even after the task schedules out and migrates to
another CPU. On the new CPU, `event_sched_in()` unthrottles the event, clears
`PERF_HES_STOPPED`, and calls `perf_swevent_start_hrtimer()` ->
`hrtimer_start()` concurrently with the stale hrtimer firing
`perf_swevent_hrtimer()` on the old CPU, causing `hrtimer_start()` to re-enqueue
the timer (`timer->is_queued = HRTIMER_STATE_ENQUEUED`) before
`perf_swevent_hrtimer()` calls `hrtimer_forward_now()` and hits
`WARN_ON(timer->is_queued)`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ef889e7199356cfa917c

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")

------------[ cut here ]------------
timer->is_queued
WARNING: kernel/time/hrtimer.c:1099 at hrtimer_forward+0x1c2/0x290 kernel/time/hrtimer.c:1099, CPU#0: syz-executor384/6063
Modules linked in:
CPU: 0 UID: 0 PID: 6063 Comm: syz-executor384 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:hrtimer_forward+0x1c2/0x290 kernel/time/hrtimer.c:1099
Code: 4c 89 33 48 8b 04 24 eb 07 e8 0a 17 14 00 31 c0 48 83 c4 08 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 ef 16 14 00 90 <0f> 0b 90 eb df 48 89 e8 4c 09 f8 48 c1 e8 20 74 0a 48 89 e8 31 d2
RSP: 0000:ffffc900036a7a80 EFLAGS: 00010002
RAX: ffffffff81b53e81 RBX: ffff88807af7baa8 RCX: ffff88807ec61f40
RDX: 8000000001000001 RSI: 0000000001000001 RDI: 0000000000000000
RBP: 0000000000012e2f R08: 0000000001000001 R09: 0000000000000001
R10: 000000000000000b R11: 8000000001000001 R12: 0000000000017318
R13: 000000211d99e07a R14: 1ffff1100f5ef75a R15: ffff88807af7bae0
FS:  00007f7c33c686c0(0000) GS:ffff8881233eb000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f7c33c68600 CR3: 0000000072dcc000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 hrtimer_forward_now include/linux/hrtimer.h:331 [inline]
 perf_swevent_hrtimer+0x4dc/0x650 kernel/events/core.c:12501
 __run_hrtimer kernel/time/hrtimer.c:2079 [inline]
 __hrtimer_run_queues+0x371/0xa10 kernel/time/hrtimer.c:2136
 hrtimer_interrupt+0x4cd/0xaa0 kernel/time/hrtimer.c:2255
 local_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1051 [inline]
 __sysvec_apic_timer_interrupt+0x102/0x430 arch/x86/kernel/apic/apic.c:1068
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0x52/0xc0 arch/x86/kernel/apic/apic.c:1062
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0033:0x7f7c33c7d390
Code: 24 08 48 c7 04 24 01 00 00 00 48 89 d7 48 89 e2 f3 48 ab 31 ff e8 e0 19 02 00 83 f8 ff 75 0b e9 76 ee ff ff 66 0f 1f 44 00 00 <8b> 05 6e 37 0c 00 85 c0 74 f6 31 c0 48 81 c4 88 00 00 00 c3 66 2e
RSP: 002b:00007f7c33c68190 EFLAGS: 00000246
RAX: 0000000000000000 RBX: 00007f7c33c68cdc RCX: 00007f7c33c9ed67
RDX: 00007f7c33c68190 RSI: 0000000000000080 RDI: 0000000000000000
RBP: 0000000000000021 R08: 0000000000000000 R09: 00007f7c33c686c0
R10: 0000000000000008 R11: 0000000000000246 R12: ffffffffffffffd0
R13: 0000000000000000 R14: 00007ffeeddfd4f0 R15: 00007ffeeddfd5d8
 </TASK>
