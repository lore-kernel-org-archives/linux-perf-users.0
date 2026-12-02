Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235197;
	b=ZnhG33ztA237pHvbuzny0u9C8vLwugVzVkYdYRnbEqYxJNvZeR4nuJDldCC6BQ1cBjC+
	 TY5pPPIzUB1HjHuKK4JcQt5clqbWY00KYu7NAfAi9g0SeIujVvvXaCEkVe24gbiAAteA5
	 WTUp8sy1MwFjRUR0ABEGL+2A6/lRBvtTfzZAeVG1AI8FYpj2oenlIrA4qigO4FPwe1cI1
	 H9Je/K2EofNzaiNqaS/HQOLWRMIl2KA///D5Q0TBDHziWhGivuIDNK+NoKl3OyFwSwkZV
	 GNgafwEWWY4Ju+VXrZvfZ1p4mMy2dl6DhLCQ9MWJEjvke6rJ16SBqP6G9zQ5X0v3k2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GKIS1FgS9WmHIQ2ZDfADK/jjvk1Z+83SQzgC2QkWVTk=;
	b=WX72aSmEwF0CsKvyPaUpI876FYcAY+d8NZKkDGNpgtAcJg7phUwDm8ZFIfAEfnQwUzAr
	 kUmeMkDJstdBFL6VgucavPMNCLNzWv6FcAQT2OjWBnR3nqbntpK8M1j3YrxxPMXL/R07F
	 TZ7As1KTeyUhdv04XE4iQFuKHeii5pFILipTbWdLPTqTe9NBCl8VN0S1rErhIPVTJGdHQ
	 qIMiEPIIMEz8oK1Zz8CA3lsfQBQSCzhdbs60JP2WEr8Cbv7OGEFi0lM28Wfu588+Nsgcp
	 ICMn2OgmEZXfvK3PRyiZr37L6hsB/ahv/x4FIG9J43HQWxE4sUfEWFl2oZu5LDb6mGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2knvW2o;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96B3606A33C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96B3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2knvW2o
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so15185341eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 10:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235196; x=1796839996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKIS1FgS9WmHIQ2ZDfADK/jjvk1Z+83SQzgC2QkWVTk=;
        b=C2knvW2oALaBaYn2CX/m2PaHbW5sInVAoS47fHxf/azJo1LbJKpv/rFlcGREKNa0+P
         deg0Xis03FZrUCm+8JKUgquCxFp6izqrZwLisa3GT94qfHKBBrzieiNoNLupz7J3xiS0
         pvxufdg8T7Nwu8i4g4meOR8zp6JdShieN69gjX633c0FJZaNfrN+xFm/PIPOwhLwitaY
         TSYnbhIPE+i9uGdG8+8ugYmkU3nQGNO5JaKV7K9G/UH8+OBB4xnwMpOZel2x8Y4LEvmN
         PGGtqgpDL51VvM/CKJYkFMusSgKkHZD4BEgq30QhStFlvz3XMQ7nAldyxde9LIYFOwDf
         rdsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235196; x=1796839996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKIS1FgS9WmHIQ2ZDfADK/jjvk1Z+83SQzgC2QkWVTk=;
        b=CMEVjS23u2I31VsC6L7z2gYgAxkUrKpQCpeTnC0pGUjlm2vjCiLhaGkRCVm2N9aMrS
         h1ooN/vDFtOWyfCInvp+IaMVj/BRpwV7QG7/xwttzRgqL5C82Ey6j62MjYB2cVs8LLN/
         57RoSSMRQC2iEMgccgFddnTeGmtnlS69uQA+tXKrLy73F2ICzxwDkDJ8cFrvPvoYnRue
         4k5xYMJqX/+67L4QVsGIIQU8wxV17yW8BMus05K5w3E6rJU06aXxU7+KuZr5Ul15g+Wj
         Di5TYosQ9uA6Ig/0WVkYy5LVs0pfbRr3x4h5IiFuihPfEFgS9A9CwdxW1i13zbsyCzMF
         jlhA==
X-Forwarded-Encrypted: i=1; AL+hErFQ6zMFDgzmXzWPwc3nNiXg1iw5M+mTTh2YhBE+2plcXiV4jrc1PqdBEeNpTqFGc3/UY/LujZEl/hDrxgssJUHZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9InGoS6cQNiMTz4pzUqV/TGBHM7iJ7OSqepRKgRJV4RkncBWUo
	6KoQ4DnajAdDd5yLC9dp1pCkirsMsODeINU2Jom9jdqFt6sEEffdTfsC
X-Gm-Gg: AZFdTZfp4KowKA9wDfJZ/8OkoabJIy6JfMOVtazTQrJvTztA+ZPAP91cg7NOALYQhtZ
	VACWZdKWRfObrIEcthpetOFKu2/n7jMWJFzxQNA6N7+MUX2XKfqdpf3mFOrXxE9aCNGyFCETnjj
	IrpO6J7RHjqHX8EmOXXu6sjQbQQeYyO6C3DTL07R35bZUsLCvQ0Nd+y+TBGVqO16B//d8Fqb9oa
	Psggl1qLa+F+h+HzAvL0cFR+saSillHGm9yT2MYIbvStAt8hfWM/sdXlCOhB0sDfPZnSaXiGPF0
	0B5y/4xNpJEFhSdlnFQobw5byj9pmFvvna6K96Xvn3YnVqXK2uYSt4wNGXBciftfcJ3uGFkiUIA
	GfRW3Vbqayy1bzz/EMa+h8mANS4OeCthcyZaqauv5TgndqNXK/ZorDDSCXu8lu5XdewMRmFJEZm
	Z0nL3VZRDuZDJbfL3uGCjpjtVWu78rSheTjw+gqugBsZyogmdUUKw1hE2P3DDdrpa+BO0cAki/L
	g+hWmsFjqQWO+B4ahuXN/HP+TZVNfrkpwSkVMtit4dCxKsY89WJIXII/JZD9g30rWbWwgh6UQGC
	+7/FN0UQPMlsJMpz5d2g5P2eTZ0h0LXn7ENzMWisJ7waI6N5DucIsUx7ng==
X-Received: by 2002:a05:7300:c00f:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-3856c9a61c1mr48361260eec.4.1796235195663;
        Wed, 02 Dec 2026 10:13:15 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm33766280eec.22.2026.12.02.10.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:13:15 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+d2f5271536cfba9f371d@syzkaller.appspotmail.com,
	syzbot+ca170c97cd5de8125b23@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] perf/core: mark the lockless accesses to event->state
Date: Wed,  2 Dec 2026 18:13:03 +0000
Message-ID: <20261202181303.4161440-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

perf_event_set_state() changes event->state with WRITE_ONCE() when the
event's task is switched in or out, but perf_poll(), is_event_hup() and
perf_event_release_kernel() read the state with plain loads and without
ctx->lock. KCSAN reports both readers:

  BUG: KCSAN: data-race in event_sched_out / perf_poll

  write (marked) to 0xffff888126916da8 of 4 bytes by task 7004 on cpu 0:
   perf_event_set_state kernel/events/core.c:790 [inline]
   event_sched_out+0x534/0x740 kernel/events/core.c:2506
   ...
  read to 0xffff888126916da8 of 4 bytes by task 7006 on cpu 1:
   perf_poll+0x36/0x200 kernel/events/core.c:6322
   vfs_poll include/linux/poll.h:82 [inline]
   ...

  BUG: KCSAN: data-race in event_sched_in / perf_event_release_kernel

  write (marked) to 0xffff88814dc96928 of 4 bytes by task 20026 on cpu 1:
   perf_event_set_state kernel/events/core.c:790 [inline]
   event_sched_in+0x360/0xc70 kernel/events/core.c:2849
   ...
  read to 0xffff88814dc96928 of 4 bytes by task 20025 on cpu 0:
   perf_event_release_kernel+0x23f/0x550 kernel/events/core.c:5990
   perf_release+0x1f/0x30 kernel/events/core.c:6066
   ...

The races have no functional effect: the readers only compare the
state with PERF_EVENT_STATE_REVOKED or PERF_EVENT_STATE_EXIT, and the
scheduler only moves an event among ACTIVE, INACTIVE, OFF and ERROR,
which all lie above both. The plain loads still let the compiler tear or
reload them, and KCSAN reports them.

Read the state with READ_ONCE() in perf_poll(), is_event_hup() and
perf_event_release_kernel(), as perf_poll() already does for its other
check, and use WRITE_ONCE() for the two stores that do not go through
perf_event_set_state().

Fixes: da916e96e2de ("perf: Make perf_pmu_unregister() useable")
Reported-by: syzbot+d2f5271536cfba9f371d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d2f5271536cfba9f371d
Reported-by: syzbot+ca170c97cd5de8125b23@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ca170c97cd5de8125b23
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Both syzbot reports are in syzbot's moderation queue and were not sent
to the lists; the Closes: links show them.

syzbot has no reproducer for either report. Tested in QEMU (2 CPUs, the
syzbot config, kernel f802b6558eb8) with a test program in which two
threads pinned to different CPUs wake each other over pipes, a
software event (context switches) is attached to each, one thread
polls such an event and two threads open and close events on them in
a loop. KCSAN was switched on at run time with a report filter for the
functions on both sides. Without the patch all 5 instances reported a
race on event->state within about a minute (4 perf_poll, 1
perf_event_release_kernel; the kGym build does not inline
perf_event_set_state(), so the titles name it instead of
event_sched_in/out); with the patch none of 5 did in 10 minutes each.

AI tools assisted with the analysis, the code and the changelog.

 kernel/events/core.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919..74d5666 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3334,7 +3334,7 @@ out:
 		    event->group_leader == event)
 			goto out;
 
-		event->state = PERF_EVENT_STATE_OFF;
+		WRITE_ONCE(event->state, PERF_EVENT_STATE_OFF);
 	}
 	raw_spin_unlock_irq(&ctx->lock);
 
@@ -5993,10 +5993,10 @@ int perf_event_release_kernel(struct perf_event *event)
 	 * Thus this guarantees that we will in fact observe and kill _ALL_
 	 * child events.
 	 */
-	if (event->state > PERF_EVENT_STATE_REVOKED) {
+	if (READ_ONCE(event->state) > PERF_EVENT_STATE_REVOKED) {
 		perf_remove_from_context(event, DETACH_GROUP|DETACH_DEAD);
 	} else {
-		event->state = PERF_EVENT_STATE_DEAD;
+		WRITE_ONCE(event->state, PERF_EVENT_STATE_DEAD);
 	}
 
 	perf_event_ctx_unlock(event, ctx);
@@ -6263,7 +6263,7 @@ static bool is_event_hup(struct perf_event *event)
 {
 	bool no_children;
 
-	if (event->state > PERF_EVENT_STATE_EXIT)
+	if (READ_ONCE(event->state) > PERF_EVENT_STATE_EXIT)
 		return false;
 
 	mutex_lock(&event->child_mutex);
@@ -6325,12 +6325,12 @@ static __poll_t perf_poll(struct file *file, poll_table *wait)
 	struct perf_buffer *rb;
 	__poll_t events = EPOLLHUP;
 
-	if (event->state <= PERF_EVENT_STATE_REVOKED)
+	if (READ_ONCE(event->state) <= PERF_EVENT_STATE_REVOKED)
 		return EPOLLERR;
 
 	poll_wait(file, &event->waitq, wait);
 
-	if (event->state <= PERF_EVENT_STATE_REVOKED)
+	if (READ_ONCE(event->state) <= PERF_EVENT_STATE_REVOKED)
 		return EPOLLERR;
 
 	if (is_event_hup(event))
-- 
2.53.0

