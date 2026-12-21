Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813841;
	b=yFX/py4vGbVaAVyG5jivcI2FgW6ROHi7DokgpJly0+XlF0yV4enzSv5T0jlWw2aTIPJG
	 iyiFNG61P0Q962FLTrlvGWFwR/28iki95JeAx1vU9VcBrcthgzLiVEVJkTx5+cajYuI8G
	 1jjmVULe7il4ozl57MkoHPcEG4wpdeGme9Kp1RGCUaPa56Ep1O5W6h/2ZeuCCNyaziJdK
	 81i7k95BbbFR1cBzzAyQZh08sxIYZOESQnvPEfm0WzlMAsWqVTxKgRhXRRRhS7e9NjAL7
	 vHACmw4hFeLVC9cuOpihjopIfSg2TmiYLUkckuqlqt3RogC6pKyj/2/MU+dxKOV+0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813841;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=FpJXpZTKrKAFjsoiAYzWRZqh/4cevb3N7vYFJVi9CSU=;
	b=ltwYkD7hTSeGmCF3RaDq0o8U9xKQMEyKZEBlkRzC5e/Qv3TrSbp18rsyrDO0HON1koYD
	 jQFn1DsKpm9sHVix7NoZ6bdAnO78ZNslRbB5qDbxLX6s+pNJVcVGqRBdm64t+twR5/JSQ
	 aYiwtCjIlxZoE3EUdYISMbxILdCbPsRuPceMLJ8RjKPfgOyUupkW6dI5+ukO7BqobmLg5
	 6DS/78yNl0AQNLhbqt2gKvUYPIeer8NQmSxtUI+F6oHycL3luk5bMXnE6W6/ysFPyTl8Q
	 m2sTRr0H0mZZgPvUoJ4s9hrg9kSGenPxi1VkrIj1yNJVujj4ofUBUlEZoJkIiptyJPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3259F606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 00:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3259F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86520115f81so1631277a34.0
        for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 16:44:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813840; x=1798418640;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpJXpZTKrKAFjsoiAYzWRZqh/4cevb3N7vYFJVi9CSU=;
        b=UM9D95fV7HTYTYMOnIDcqdSib2RZWGtOXDsmcxsBaegd+MOW2AEYdpslaxsJY3SdFv
         1BKvYU2Gp5QsrOgiaTde0F4083xL3dpWL02XavmsYQOiDPkNm79z87ywxVsTLTr/oznk
         VDjXXMUay8xXXg0A/C3BfgOE376z3QJX6woL9AQ5SV1i9Zlk34KgvY6gcSGGtfNT/MaF
         LiOh0PYRhBpec4QDXtGvRsWKcZIxCeLlFeowmH47FqmSKqqYTZpbtvYpeSWDsBcvCtS4
         Hw2lVfc1ZbRVSfSkCg1+j7w+V3Qv5Nd/7PTMRBMUJNnbaQ3kroBz5lkyrf3u2z1yst+7
         7wcg==
X-Forwarded-Encrypted: i=1; AL+hErEAaAMBtgAPPcMqgeZGMHRYkGykc3dqguP2W0vqxZurMgXY4WPw/EkjsyVKbZ2tZg0MASz3o+wOiNZZeI8x8V4I@vger.kernel.org
X-Gm-Message-State: AB4q+uECYbxvlZHHnsM5HER09U6XUJ01PNFqqMTyV4TH3DQAIoWxQnsS
	8mXA1I15tt8ZcF6ApPH7/Awbu2XAwytBXxVwFR91S3/cs1qrvpQoVk0Sn3KwCHbgSGXad0Jcor4
	sDFn66MLK29lx1GND3ff6OqoL9TYL7DvjWl5AC3uKfpVz1kt0KGGkfjZb2Gk=
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2391:b0:582:4a0d:8cd3 with SMTP id
 5614622812f47-58542f1d96cmr4923014b6e.44.1797813840135; Sun, 20 Dec 2026
 16:44:00 -0800 (PST)
Date: Sun, 20 Dec 2026 16:44:00 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b287650.17e21be8.380889.01f6.GAE@google.com>
Subject: [syzbot] [perf?] WARNING in hrtimer_forward (5)
From: syzbot <syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com>
To: acme@kernel.org, anna-maria@linutronix.de, frederic@kernel.org, 
	irogers@google.com, kan.liang@linux.intel.com, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, mingo@redhat.com, namhyung@kernel.org, 
	netdev@vger.kernel.org, peterz@infradead.org, syzkaller-bugs@googlegroups.com, 
	tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    db76e4b3b62c Merge tag 'bpf-fixes' of git://git.kernel.org..
git tree:       bpf
console output: https://syzkaller.appspot.com/x/log.txt?x=10bec9e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=ef889e7199356cfa917c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/376daf5ef9ad/disk-db76e4b3.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/a518ed4c047a/vmlinux-db76e4b3.xz
kernel image: https://storage.googleapis.com/syzbot-assets/169c13118afe/bzImage-db76e4b3.xz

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
WARNING: kernel/time/hrtimer.c:1099 at hrtimer_forward+0x1c2/0x290 kernel/time/hrtimer.c:1099, CPU#0: syz.8.5908/31049
Modules linked in:
CPU: 0 UID: 0 PID: 31049 Comm: syz.8.5908 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:hrtimer_forward+0x1c2/0x290 kernel/time/hrtimer.c:1099
Code: 4c 89 33 48 8b 04 24 eb 07 e8 0a 17 14 00 31 c0 48 83 c4 08 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 ef 16 14 00 90 <0f> 0b 90 eb df 48 89 e8 4c 09 f8 48 c1 e8 20 74 0a 48 89 e8 31 d2
RSP: 0018:ffffc90000007b40 EFLAGS: 00010002
RAX: ffffffff81b53e81 RBX: ffff8880505eadf8 RCX: ffff88807e118000
RDX: 8000000001000001 RSI: 0000000001000001 RDI: 0000000000000000
RBP: 00000000000013d8 R08: 0000000001000001 R09: 0000000000000000
R10: ffffc900000078e0 R11: ffffffffa0406688 R12: 0000000000002710
R13: 0000010e5e9c2dac R14: 1ffff1100a0bd5c4 R15: ffff8880505eae30
FS:  00007fc9d07b76c0(0000) GS:ffff8881233eb000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000000000000000 CR3: 000000004e122000 CR4: 00000000003526f0
DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000600
Call Trace:
 <IRQ>
 hrtimer_forward_now include/linux/hrtimer.h:331 [inline]
 perf_swevent_hrtimer+0x4dc/0x650 kernel/events/core.c:12501
 __run_hrtimer kernel/time/hrtimer.c:2079 [inline]
 __hrtimer_run_queues+0x371/0xa10 kernel/time/hrtimer.c:2136
 hrtimer_interrupt+0x4cd/0xaa0 kernel/time/hrtimer.c:2255
 local_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1051 [inline]
 __sysvec_apic_timer_interrupt+0x102/0x430 arch/x86/kernel/apic/apic.c:1068
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0xa1/0xc0 arch/x86/kernel/apic/apic.c:1062
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0010:lock_is_held_type+0x106/0x150 kernel/locking/lockdep.c:6021
Code: 1c 00 00 b8 ff ff ff ff 65 0f c1 05 ac 2e d7 08 83 f8 01 75 25 9c 58 a9 00 02 00 00 75 39 41 f7 c4 00 02 00 00 74 01 fb 89 d8 <5b> 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc 90 0f 0b 90 48 c7
RSP: 0018:ffffc9000d277068 EFLAGS: 00000206
RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000046
RDX: 0000000000000000 RSI: ffffffff8e93d2fa RDI: ffffffff8c8eba80
RBP: 00000000ffffffff R08: ffffc9000d276def R09: 0000000000000000
R10: ffffc9000d276de0 R11: ffffffffa0406688 R12: 0000000000000246
R13: ffff88807e118000 R14: ffffffff909bd928 R15: ffff88807e118000
 lock_is_held include/linux/lockdep.h:249 [inline]
 depot_fetch_stack+0x31/0xa0 lib/stackdepot.c:503
 inc_stack_record_count mm/page_owner.c:227 [inline]
 __set_page_owner+0x140/0x4c0 mm/page_owner.c:363
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
 get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
 alloc_pages_mpol+0x21e/0x390 mm/mempolicy.c:2520
 alloc_frozen_pages_noprof mm/mempolicy.c:2591 [inline]
 alloc_pages_noprof+0xb1/0x2b0 mm/mempolicy.c:2611
 get_free_pages_noprof+0xf/0x80 mm/page_alloc.c:5581
 __kasan_populate_vmalloc_do mm/kasan/shadow.c:364 [inline]
 __kasan_populate_vmalloc+0x38/0x1c0 mm/kasan/shadow.c:424
 kasan_populate_vmalloc include/linux/kasan.h:587 [inline]
 alloc_vmap_area+0xd10/0x1410 mm/vmalloc.c:2154
 __get_vm_area_node+0x200/0x2f0 mm/vmalloc.c:3289
 __vmalloc_node_range_noprof+0x36e/0x16f0 mm/vmalloc.c:4120
 __vmalloc_node_noprof mm/vmalloc.c:4221 [inline]
 __vmalloc_noprof+0xd2/0x120 mm/vmalloc.c:4237
 bpf_prog_alloc_no_stats+0x47/0x550 kernel/bpf/core.c:112
 bpf_prog_alloc+0x3c/0x1a0 kernel/bpf/core.c:158
 bpf_prog_load+0x81e/0x1e20 kernel/bpf/syscall.c:3078
 __sys_bpf+0xd86/0xe00 kernel/bpf/syscall.c:6483
 __do_sys_bpf kernel/bpf/syscall.c:6605 [inline]
 __se_sys_bpf kernel/bpf/syscall.c:6602 [inline]
 __x64_sys_bpf+0xba/0xd0 kernel/bpf/syscall.c:6602
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fc9cf9a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fc9d07b7028 EFLAGS: 00000246 ORIG_RAX: 0000000000000141
RAX: ffffffffffffffda RBX: 00007fc9cfc36478 RCX: 00007fc9cf9a9c99
RDX: 0000000000000094 RSI: 0000200000000300 RDI: 0000000000000005
RBP: 00007fc9cfa3c203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fc9cfc36510 R14: 00007fc9cfc36478 R15: 00007ffee78fcdb8
 </TASK>
----------------
Code disassembly (best guess):
   0:	1c 00                	sbb    $0x0,%al
   2:	00 b8 ff ff ff ff    	add    %bh,-0x1(%rax)
   8:	65 0f c1 05 ac 2e d7 	xadd   %eax,%gs:0x8d72eac(%rip)        # 0x8d72ebc
   f:	08
  10:	83 f8 01             	cmp    $0x1,%eax
  13:	75 25                	jne    0x3a
  15:	9c                   	pushf
  16:	58                   	pop    %rax
  17:	a9 00 02 00 00       	test   $0x200,%eax
  1c:	75 39                	jne    0x57
  1e:	41 f7 c4 00 02 00 00 	test   $0x200,%r12d
  25:	74 01                	je     0x28
  27:	fb                   	sti
  28:	89 d8                	mov    %ebx,%eax
* 2a:	5b                   	pop    %rbx <-- trapping instruction
  2b:	41 5c                	pop    %r12
  2d:	41 5d                	pop    %r13
  2f:	41 5e                	pop    %r14
  31:	41 5f                	pop    %r15
  33:	5d                   	pop    %rbp
  34:	c3                   	ret
  35:	cc                   	int3
  36:	cc                   	int3
  37:	cc                   	int3
  38:	cc                   	int3
  39:	cc                   	int3
  3a:	90                   	nop
  3b:	0f 0b                	ud2
  3d:	90                   	nop
  3e:	48                   	rex.W
  3f:	c7                   	.byte 0xc7


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
