Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722617;
	b=fRCtz4iYYO1ICbkflNXxFLOFE1GgrKRJf1jt4H7pnrj9gfHUFMMauQTbEJ5kO80DG9Sx
	 3Af0rVEVQXzesYDMp7LzSkk4DYIP/heXANSoWmcv/LiCsaoJYlbNYeHopgJcSLg6owWH8
	 p+SSe+PwvniIJc2yKXsbzqbcjZlg+mtvx8D6QuRc77fuJWt/tHcybVT3/299Eax0+fINU
	 DDIyVf7ClNOMSRS7sBoCTgOuPzLzY1JjDnKnsFmRKqWepsSU7nsZy7mkzj+ps4MWeY1pl
	 gUfLn9R5iOaYv4eSoOzhKbCOk3KWU6MduTAo/y4wCBPcX77z4tCs1HOCYYyN5PrqP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722617;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iTlgVfSAdu8Ycx13PlM6IZ2rTY+HHXjYhWEXEW9v6XM=;
	b=a17nlGNFmlnt3XBFG/ZmtgZbQrcHG96kS6n3dpcVxscUs8bMIbHPJLyhHuXEDc8IqkG3
	 PHZpK9ZG24zYaJw/lQKleOip2OnhYaOrWWXfaDqecWzr3R30GmMd1QwY3kSrZdGUdtQ+E
	 0JC6ZGdoPsTiRPoSsMPbZu6yM8LwkBFY8FW+bqVW2IO25t5LGFSx+MpWd2X353PtfCJhP
	 JtgHOHsdg9E9N3Zx16hwjO2Q0NgmBKIKdr2M6+oNJMqErLa4y2sQkVLxsDF5Oh/kZxvUB
	 oBgxpFuzYg+QT7+vEeKr7gQbihTRXt2TRaD+vLaAF27afpH/ocyzXAX1itEyAE/JUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AEQLryEH;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA70606A32D;
	Tue,  8 Dec 2026 09:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AEQLryEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=iTlgVfSAdu8Ycx13PlM6IZ2rTY+HHXjYhWEXEW9v6XM=; b=AEQLryEHSA9Bb9IvDH7HmU7RtO
	Iofeb2B8PJpjGP5ESdT6BTFsD0HxBlBoptDoDftlHP/ujQ1Zzh+ETm8thMr9Wh54nKGGJjqYf8ZRx
	JdmwLpfseeryBithjR03A6nkT7O323OY6f33/+50JfRe7fxk1FMXa/8fE0fTVXk5hSlThpCLzUowH
	gAevPhS5kYPFESwpk4pFYh/tvKoXQvzj/hx0UJTuQ/Q9Zw8ucyT1rvlVjKxuszftfdEJzAZ/CNqw9
	VasIulEo3ghZWGbvfisTZ4jzD7nPiYd+MQ83k8PAOur782pPdG25xiVT6oIkBzNxE910tDa3L70BB
	cEex8HQQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarct-00000008B9D-0h5Q;
	Tue, 08 Dec 2026 09:36:47 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E6D41300323; Tue, 08 Dec 2026 10:36:45 +0100 (CET)
Date: Tue, 8 Dec 2026 10:36:45 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: yy d <dangyuyan0427@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: Re: [BUG] perf/core: refcount_t underflow / UAF in
 detach_task_ctx_data()
Message-ID: <20261208093645.GT2668564@noisy.programming.kicks-ass.net>
References: <CADCevRa+3A-b9_Ws1qzaXBpzpC5+o_ZbJ4MxUcK5GJ=3w8XYhg@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADCevRa+3A-b9_Ws1qzaXBpzpC5+o_ZbJ4MxUcK5GJ=3w8XYhg@mail.gmail.com>

On Tue, Dec 08, 2026 at 12:25:43PM +0800, yy d wrote:
> Hi perf/core maintainers,
> 
> While fuzzing upstream Linux v7.4-rc6 with Syzkaller, we hit a reliably
> reproducible refcount_t underflow / use-after-free triggering a kernel BUG
> in detach_task_ctx_data() (kernel/events/core.c:5590).
> 
> The issue reproduces within ~2 seconds on a clean v7.4-rc6 kernel
> (292ac9b693fa "Linux 7.4-rc6"), and the affected code in
> kernel/events/core.c is identical and still unfixed in linux-next
> (next-20261204, 29beb21c21ad).
> 
> ---
> 1. Crash report (Linux 7.4.0-rc6, commit 292ac9b693fa)
> ---
> 
> refcount_t: underflow; use-after-free.
> ------------[ cut here ]------------
> kernel BUG at lib/refcount.c:37!
> Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> CPU: 0 UID: 0 PID: 25207 Comm: syz.2.4259 Not tainted 7.4.0-rc6 #1 PREEMPT(full)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
> RIP: 0010:refcount_warn_saturate+0xb6/0x110 lib/refcount.c:37
> Call Trace:
>  <TASK>
>  __refcount_sub_and_test include/linux/refcount.h:400 [inline]
>  __refcount_dec_and_test include/linux/refcount.h:432 [inline]
>  refcount_dec_and_test include/linux/refcount.h:450 [inline]
>  detach_task_ctx_data+0x3ee/0x490 kernel/events/core.c:5590
>  __detach_global_ctx_data+0x272/0x470 kernel/events/core.c:5613
>  detach_global_ctx_data kernel/events/core.c:5629 [inline]
>  detach_perf_ctx_data kernel/events/core.c:5642 [inline]
>  __free_event+0xa04/0xc20 kernel/events/core.c:5807
>  __free___free_event kernel/events/core.c:5850 [inline]
>  perf_event_alloc.part.0+0x1ce4/0x4c50 kernel/events/core.c:13554
>  perf_event_alloc kernel/events/core.c:14101 [inline]
>  __do_sys_perf_event_open+0x71d/0x2ce0 kernel/events/core.c:14212
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x128/0x790 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> 
> ---
> 2. Root cause analysis (kernel/events/core.c)
> ---
> 
> (a) Race between perf_event_exit_task() and __detach_global_ctx_data():
> 
> In perf_event_exit_task() (lines 14925-14932), an exiting task detaches its
> global perf_ctx_data without holding global_ctx_data_rwsem and without
> clearing cd->global:
> 
>     /*
>      * Detach the perf_ctx_data for the system-wide event.
>      *
>      * Done without holding global_ctx_data_rwsem; typically
>      * attach_global_ctx_data() will skip over this task, but otherwise
>      * attach_task_ctx_data() will observe PF_EXITING.
>      */
>     detach_task_ctx_data(task);
> 
> Concurrently, when the last global event is torn down (e.g., via
> perf_event_alloc() error unwind -> __free_event() -> detach_perf_ctx_data()
> -> detach_global_ctx_data() -> __detach_global_ctx_data() at lines
> 5603-5616):
> 
>     for_each_process_thread(g, p) {
>         cd = rcu_dereference(p->perf_ctx_data);
>         if (cd && cd->global) {
>             cd->global = 0;
>             detach_task_ctx_data(p);
>         }
>     }
> 
> Because perf_event_exit_task() neither synchronizes with
> __detach_global_ctx_data() nor atomically clears cd->global, both paths can
> observe the same p->perf_ctx_data (with cd->global == 1) and both invoke
> detach_task_ctx_data(p) for the single global reference, causing a
> double-decrement of cd->refcount -> refcount_t underflow / UAF.
> 
> (b) Premature cd->global = 1 in attach_global_ctx_data() (lines 5528-5533):
> 
>     cd = rcu_dereference(p->perf_ctx_data);
>     if (cd && !cd->global) {
>         cd->global = 1;
>         if (!refcount_inc_not_zero(&cd->refcount))
>             cd = NULL;
>     }
> 
> Here cd->global is set to 1 *before* refcount_inc_not_zero(&cd->refcount)
> succeeds. If cd->refcount has already reached 0, cd->global remains 1 on
> the dying object, allowing a subsequent __detach_global_ctx_data() pass to
> decrement cd->refcount again.

perf_ctx_data can have two users:

 - per task events
 - per cpu events

task events count in cd->refcount
cpu events count in global_ctx_data_ref,
    which adds 1 to cd->refcount and marks this in cd->global

global_ctx_data_rwsem is purely used to serialize cpu events. It is held
in write for 0->1 or 1->0 transitions in attach_global_ctx_data() /
detach_global_ctx_data() resp. and read in perf_event_alloc_task_data()
<- perf_event_fork().

So event creation does attach_perf_ctx_data(), event destruction does
detach_perf_ctx_data().

Task creation does perf_event_alloc_task_data(), but then task exit does
detach_task_ctx_data(); *HOWEVER* on task exit we don't care about the
refcount, the task goes away, therefore the data can go away
unconditionally, irrespective of how many 'users' there are.

Does this help?

diff --git a/kernel/events/core.c b/kernel/events/core.c
index b9053434ad0a..eb70aa9bd10c 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5585,7 +5585,17 @@ detach_task_ctx_data(struct task_struct *p)
 
 	scoped_guard (rcu) {
 		cd = rcu_dereference(p->perf_ctx_data);
-		if (!cd || !refcount_dec_and_test(&cd->refcount))
+		if (!cd)
+			return;
+
+		/*
+		 * When called from perf_event_exit_task(); the refcount is
+		 * immaterial; simply free the cd.
+		 */
+		if (p == current && p->flags & PF_EXITING)
+			break;
+
+		if (!refcount_dec_and_test(&cd->refcount))
 			return;
 	}
 
