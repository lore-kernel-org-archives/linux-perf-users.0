Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369949;
	b=iUozdHV3XwdwV7di42EklAkPW62WenS0TZl5KT7VyWId7gpS/tbzh5Ok3Qfutd2T8xGu
	 pLuKd/qBn5qZWzOva1GbSpp/+24MGJz6SOEwreCoWDUcMmzBK2N3Jk8q2hp0y0T0Eez32
	 c2pEHIbL28Y0QT2vOsfFCKp86TGSIIu8cuw3RRbLm8QybKgL/Zo/f1ayzif786GgbQ6d/
	 pf262S4fqpUTIDgFgKvzJqyl1r3u46wTgziWAoDqWotyDRm9pahvDmvAxPOZCPXvKPDuC
	 KZLSA6azYgNtZriP9SHh63iVo9P4k6cNc8actkCeYrn6Ud3obPAOO+stoLWF4sceb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gx+Ikb4Dc8G9/ToKCYFT6fKQmKFSb2wj2CziNIY6E5g=;
	b=D3e9SFcImBx8DK74JPGSb9uZ1DSgv/f4gXZh+AI6CyiG/4O2dZTzeeupjgXQ0pDwOVPp
	 ETMlOI/qu0Ol74k2ToWmDNFV1OY1I+hv6kXSkaf27Ruy4xB5A7EvuAnsToFzmD9vpa9Qx
	 NrTOKACIiWiCs/g3wgydkjxHot9OmZe/he21UtTSURYIa2aYqPeXMh9taqnORad93W/UK
	 5k5yQPLtYQ9B1F9wjAfwh+AbSyf1R5hU6dZEQAZW4ZKfKOGGlZl9jkT4Uu/sqUIETOb0v
	 nI392dHjOWVvWoo+0nh4sBmPQszncTb1R0rBrXSOqz/lpDKolP+9z0cLAlHWtM2IphQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZM8ibFa;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB2A606A31F
	for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 11:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZM8ibFa
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so6913645eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 03:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369948; x=1798974748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gx+Ikb4Dc8G9/ToKCYFT6fKQmKFSb2wj2CziNIY6E5g=;
        b=tZM8ibFancKt/AVxSjDThL3dLcFUvOKojUtASnMysxn3B3DfkCPh0Boo9UzWYGmi+W
         8IAyJxNf/ZTzbdID3kVJLTB7VVQDJfkqo9G46F7FfU1+USZjpUuOA/e2so3gavdFPmVv
         rQL9rWk0peHWmBe6VbMI//FtXfOD+v4gSROc2QbthzM1QnXulLJ9Q5Eg299wvqUeWM5f
         LRRPh1NB8oanspa/doLJwQj78CUqa0nI7eMzNtrvAY7DVU2qHVP96g7w8hgsje8Zz+sh
         9QMx08xNSoTlim3Gb5W+wYtYjxRu8CeMEnfuiVphsHfBoaSYv3UgQ+zjR1YtCjFyIp6Z
         OiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369948; x=1798974748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gx+Ikb4Dc8G9/ToKCYFT6fKQmKFSb2wj2CziNIY6E5g=;
        b=SCLTXA2wvcquh/mIPtIFnERqVP5QCQJ7Eu7CYTtkgv1pA2OgXkYqdOJ7N9o3shKFH2
         MBg38M6pEjIxWcEZjgaXJ/urBuB3oCknzKIYfGr0sIRXtu2vkURkvPJ5reJV5mkeFoeU
         iZFPmq5tQrPyOX7B9tQaaxGHfxTjdj7WovwkexFp3m1dWWLuSqj5eMoNczVsGBJSQBYL
         n/kv55an5jb2Satil8Joosfp+mGio2oghCWpMIMusQVzico8TYM66d96i787E0fP3eiY
         87hT5WytS3RwgDXoyvwgKtFdWf0qkNUdmuY5MHAhKRHuRowokRB2ebDa6IRmst6DdIZu
         PARg==
X-Forwarded-Encrypted: i=1; AL+hErH7q6RQzc/16d0tl+fIfyt3s8QEQzEwLIt74UBcSpMeu2zpjaBbM05gB7nzbQIpfOmxBHL5c1KdNtCnT0Bsl3TD@vger.kernel.org
X-Gm-Message-State: AB4q+uFHPXB6GrogMH1/bk5kROpAzEL+o9JEksmtGhoKsZFZ7WMNIqbL
	T4wGJ04hN7eRdcLPU51aJpODN0629AgijRjuOt2XAtxry6DelnDt74KF
X-Gm-Gg: AZFdTZcXHDXBvsW/KbDi+GxaYb8uvNCkjyqGlSuxBdri12JZO+WZiu1Z+UmoN+N97vz
	7VNblqx9GH5gUIGUx290bRD71550c23UXJUZVp+t8/C7pVoVG2trMCKRRVEk/5SgjkWsDz7RXos
	PRe2Es7C3HMtWgYjyJaTvZagBezQ9gbIKVzS86/nSimIku7sIWotbYR3StMq30alEd6BdQX+N0+
	/hrfm9yYWFud+ZiI8KVOiTKURlJz3ru2vZ/549M3bGzK38Z/3fa8L36hDcjVg/spEangYN6t7VT
	SAUFb/xEkQH4C/gCO74ykuRwX2QScy/OB3AxojOahJRe0ZA7cF0iuIdCyV+9iPcuUZX5oWoyOad
	+Bi/YVqSUsmdieZOwKje/w+9a3lfl8srjHDXOeFFJGTsHjNR1Q31dYwQk2xJvmv+WZSnx2KFTF1
	2xpOVzg06dUchBhXzLo87HaHabCHgYtUsKL3tbk4S6esBTrLpjO7ZpEI8Nx27XOmlYiPCeALI8f
	sHX/lvfjQsxr+DLgKknaLZ5YX98Mk8Vc0wj24Un+ubhVJeiEFpJN7cxxId+1jUlH/GrtjVJn4TX
	PEpxEtImt8fuqa6YfLHvCn0LCUHyTM1g3SzlAmOTkD7ZLAm/Dp8v49P5HgwhRboxFnNAa8xCojE
	+uVVHPyp+s/IAd4z8Rgo1XAI5HZr7lD7AqpDrM6pIuP+nRbwBbPpHC2GY75yumHkMr8s=
X-Received: by 2002:a05:7300:bb04:b0:376:6530:248f with SMTP id 5a478bee46e88-38b278d5298mr24521639eec.24.1798369947677;
        Sun, 27 Dec 2026 03:12:27 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm57093732eec.15.2026.12.27.03.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:12:27 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Oancea Catalin <john3@mailbox.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>
Subject: Re: [PATCH v7 2/4] perf/core: Throttle a group from an irq_work
Date: Sun, 27 Dec 2026 19:12:16 +0800
Message-ID: <20261227111217.3340261-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2d32ad16-e423-4d5a-b20d-461e19d48bae@linux.intel.com>
References: 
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

On Wed, 16 Dec 2026 15:07:12 +0800 "Mi, Dapeng" <dapeng1.mi@linux.intel.com> wrote:

> 
> On 12/15/2026 2:47 PM, Oancea Catalin wrote:
> > An event which reaches the sample rate limit stops its whole group
> > from the overflow path. For a hardware event that is the interrupt
> > handler of the PMU, and the x86 handlers skip a counter which is not
> > active any more, also when it has overflowed in the same interrupt:
> >
> >  - amd_pmu_v2_handle_irq() leaves the status bit set and warns (see
> >    below);
> >  - x86_pmu_handle_irq() notices the overflow in a later NMI, or never;
> >  - handle_pmi_common() acks the overflow and does not set the period
> >    up again, and the event delivers no samples until it is scheduled
> >    in again.
> >
> >   New overflows for inactive PMCs: 2
> >   WARNING: arch/x86/events/amd/core.c:1031 at amd_pmu_v2_handle_irq+0x86e/0x9a0
> >
> > An unprivileged task can trigger this with perf_event_paranoid at its
> > default of 2: a group of two sampling events with short periods on
> > the task itself, which spins in user space.
> >
> > Throttle a group from an irq_work, with ctx->lock held and the PMU
> > disabled. The event which reached the limit asks for the irq_work and
> > counts on until it runs, so the events of the group still stop
> > together. If it overflows again before the irq_work has run, it is
> > stopped in the overflow path and the irq_work stops the rest of its
> > group: with a short period, or with interrupts disabled, it would
> > keep the CPU in its handler.
> >
> > A software event throttles its group in the overflow path, as today.
> > It reaches the limit in its hrtimer or in a tracepoint of the
> > scheduler, not in the interrupt handler of a PMU. A group can hold
> > thousands of software events, and each of them can reach the limit
> > before an irq_work runs.
> >
> > So a group can be throttled in part. perf_event_unthrottle() starts
> > only events which a throttle has stopped. The leader has a flag which
> > says that an event of its group is throttled or waits for the
> > irq_work, and the tick and PERF_EVENT_IOC_PERIOD unthrottle the group
> > then. So far the tick looks at the mark of the leader only, and the
> > ioctl at that of its own event.
> >
> > A tick can come before the irq_work. It begins a new period of the
> > limit, so the irq_work does nothing unless its event is still at the
> > limit. A request is dropped when its event is scheduled out.
> >
> > The irq_work stops events while they run, not from their own handler,
> > which has set the next period up. So it stops a sampling hardware
> > event with PERF_EF_UPDATE, and the unthrottle starts it with
> > PERF_EF_RELOAD. The tick starts an event in frequency mode itself:
> > let it reload such an event also when its count has not grown.
> >
> > Where an architecture has no interrupt for irq_work, the irq_work
> > runs from the tick, which unthrottles right after it. Throttle the
> > group in the overflow path there, as today.
> >
> > The problem was found with syzkaller. An AI coding assistant (Claude
> > Code) was used in the analysis and in writing the reproducer and the
> > patch.
> >
> > Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
> > Signed-off-by: Oancea Catalin <john3@mailbox.org>
> > Cc: stable@vger.kernel.org
> > ---
> > Changes since v6. The clock event, the ioctl and the tick are points
> > of the review of v6 2/5:
> > https://lore.kernel.org/all/sashiko-outbox-257684@kernel.org/
> >
> >  - A software event which reaches the limit throttles its group in
> >    the overflow path, as it does today. In v6 it asked for the
> >    irq_work like a hardware event and ran on. That was wrong in two
> >    ways:
> >
> >    A cpu-clock event armed its hrtimer again, and the stop from the
> >    irq_work did not cancel it. A group of two cpu-clock events, the
> >    leader with a period of 10 us, at 10 samples per tick for 3
> >    seconds: perf_swevent_hrtimer() ran 33014 times for 30025 samples
> >    with v6 1/5 to 4/5, and 30030 times for 30030 samples with this
> >    version (mainline: 30040 for 30040).
> >
> >    In a large group every event reached the limit by itself, took
> >    its samples and queued its irq_work, and every irq_work walked the
> >    group. A task with a group of 4097 sched:sched_stat_runtime events
> >    (period 1) which plays ping-pong with another task over two
> >    pipes, for 3 seconds: with v6 1/5 to 4/5 one round took
> >    27 seconds; 2180 rounds with this version, the longest of 3.1 ms
> >    (mainline: 2496, 2.8 ms). The same with 4097 cpu-clock events as
> >    uid 65534, at one sample per tick: the task was held up for up to
> >    376 ms with v6 1/5 to 4/5 and 10.2 ms with this version
> >    (mainline: 9.7 ms).
> >
> >  - The irq_work takes ctx->lock for the group throttle. A disabled
> >    sibling can be added to a group from another CPU without an IPI
> >    (perf_install_in_context()), so interrupts off do not keep the
> >    list still. The group throttle in the overflow path walks the
> >    list without the lock, as it does today: it can run in NMI. With
> >    a group of two cycles events throttled in every tick on one CPU
> >    and a thread on the other CPU which opens a disabled sibling in
> >    that group and closes it, 529997 times in 20 seconds, lockdep and
> >    KASAN reported nothing.
> >
> >  - PERF_EVENT_IOC_PERIOD unthrottles a group which waits for the
> >    irq_work, as it unthrottles a throttled one. In v6 the irq_work
> >    then throttled the group which the ioctl had just started: in 20
> >    runs the ioctl came before the irq_work 25 times with v6 1/5 to
> >    4/5, and the irq_work stopped the group each time. With this
> >    version it came first 17 times and the irq_work stopped nothing.
> >
> >  - The leader of a group has a flag, group_throttled, which says
> >    that an event of the group is throttled or waits for the
> >    irq_work. The tick and the ioctl read it. In v6 the tick walked
> >    the siblings of every group to find that out, in every tick which
> >    walks the active events. With a group of 8193 counting events
> >    and one event in frequency mode,
> >    perf_adjust_freq_unthr_context() took 11.3 us on average with
> >    v6 1/5 to 4/5 and 0.7 us with this version (mainline:
> >    0.8 us).
> >
> >  - The tick starts an event in frequency mode which the irq_work has
> >    stopped with PERF_EF_RELOAD in every case. In v6 it did so only if
> >    the count of the event had grown since the tick before, and after
> >    PERF_EVENT_IOC_RESET the count is below the tick's last value. That
> >    is from the code: no test showed a wrong count on x86. A user-only
> >    cycles leader in frequency mode, with a sibling which is throttled
> >    at every tick, took 519 samples in one second, none in a second
> >    which its task spent in read(), and 414 in the second after.
> >
> > The other points of that review changed nothing:
> >
> >  - A clock event which is throttled as the sibling of another event
> >    has its hrtimer fire once more. Mainline does the same: with a
> >    cycles leader and a cpu-clock sibling, the callback ran 5996 times
> >    for 2992 samples and 3004 throttles on mainline, and 5794 times
> >    for 2795 samples and 3000 throttles with the series (6001 for 3000
> >    and 6007 for 3005 in two more runs). Chris Mason
> >    has sent a patch for that timer:
> >    https://lore.kernel.org/all/20261210193553.31788-1-mason@kernel.org/
> >
> >  - event_sched_out() drops the request, and an irq_work which is
> >    still queued then finds nothing to do. If the event runs on
> >    another CPU by then, the irq_work sends itself there once, as it
> >    does on mainline after pending_disable was cleared. With the task
> >    moved between two CPUs every 200 us that did not happen in 3913
> >    requests.
> >
> > What did not change since v6 (the second overflow, a tick before the
> > irq_work, the order inside the irq_work, PERF_EF_UPDATE and
> > PERF_EF_RELOAD, architectures without an interrupt for irq_work) is
> > explained in the notes of v6 2/5, with the tests behind it:
> > https://lore.kernel.org/all/20261208231707.58243-3-john3@mailbox.org/
> > Those tests ran on 292ac9b693fa. The ones which force these windows
> > with a test-only patch were repeated with this version, in the guest
> > and on the i7: no group left stopped, no event counting while
> > throttled, no warning.
> >
> > The numbers above are from a KVM guest on a Ryzen 9 7945HX with KASAN
> > and lockdep (the syzkaller config), on 09a36f3815fa, one run each.
> > The warning of the changelog also comes with a non-debug config, in
> > the same guest on 6.18.67 and 7.3.8, as uid 65534.
> >
> > The series applies to tip perf/urgent (4ce5a917c2c0). On tip
> > perf/core the hunk of this patch in event_sched_out() needs its
> > context adjusted after 9798c6fa273e ("perf/core: Add
> > PERF_EVENT_STATE_ON to fix filtered event enabled time").
> >
> > The reproducer, reduced from a syzkaller program:
> >
> > ---- repro.c ----
> > // Reproducer for "WARNING in amd_pmu_v2_handle_irq" (New overflows for inactive PMCs).
> > // Reduced from a program found by syzkaller.
> > //
> > // Each worker opens a group of two hardware sampling events on its own task,
> > // both with a short fixed period, enables them and burns CPU in user space
> > // for a moment, then exits. NPROC workers do this in a loop.
> > //
> > // Build: gcc -O2 -static -o repro repro.c        Run: ./repro   (stop with ^C)
> > #define _GNU_SOURCE
> > #include <linux/perf_event.h>
> > #include <string.h>
> > #include <sys/prctl.h>
> > #include <sys/syscall.h>
> > #include <sys/wait.h>
> > #include <unistd.h>
> >
> > #define NPROC 6
> >
> > static int ev(unsigned long long config, unsigned long long period, int group)
> > {
> > 	struct perf_event_attr a;
> >
> > 	memset(&a, 0, sizeof(a));
> > 	a.type = PERF_TYPE_RAW;		/* CPU hardware counter */
> > 	a.size = sizeof(a);
> > 	a.config = config;
> > 	a.sample_period = period;	/* short fixed period: many interrupts per tick */
> > 	a.sample_type = PERF_SAMPLE_IP;
> > 	a.disabled = 1;
> > 	a.exclude_kernel = 1;		/* what an unprivileged user may ask for */
> > 	return syscall(SYS_perf_event_open, &a, 0 /* this task */, -1 /* any CPU */, group, 0);
> > }
> >
> > static void once(void)
> > {
> > 	volatile unsigned long n;
> > 	int leader = ev(0x76, 20000, -1);	/* 0x76: CPU cycles */
> >
> > 	ev(0x76, 20011, leader);
> > 	prctl(PR_TASK_PERF_EVENTS_ENABLE, 0, 0, 0, 0);
> > 	for (n = 0; n < 30000000; n++)
> > 		;
> > }
> >
> > int main(void)
> > {
> > 	int i;
> >
> > 	for (i = 0; i < NPROC; i++) {
> > 		if (fork())
> > 			continue;
> > 		for (;;) {
> > 			pid_t p = fork();
> >
> > 			if (p == 0) {
> > 				once();
> > 				_exit(0);
> > 			}
> > 			waitpid(p, NULL, 0);
> > 		}
> > 	}
> > 	pause();
> > 	return 0;
> > }
> > ---- end of repro.c ----
> >
> >  include/linux/perf_event.h |   9 ++-
> >  kernel/events/core.c       | 155 +++++++++++++++++++++++++++++++++----
> >  2 files changed, 146 insertions(+), 18 deletions(-)
> >
> > diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> > index 32b4ebb7ee17..c331e2010fa3 100644
> > --- a/include/linux/perf_event.h
> > +++ b/include/linux/perf_event.h
> > @@ -231,9 +231,9 @@ struct hw_perf_event {
> >  	int				state;
> >  
> >  	/*
> > -	 * Set while the event is throttled. It is not kept in 'interrupts',
> > -	 * which an overflow handler updates even if an NMI has throttled the
> > -	 * event in the meantime.
> > +	 * Not zero while the event is throttled, see perf_event_throttle().
> > +	 * It is not kept in 'interrupts', which an overflow handler updates
> > +	 * even if an NMI has throttled the event in the meantime.
> >  	 */
> >  	unsigned int			throttled;
> >  
> > @@ -882,6 +882,9 @@ struct perf_event {
> >  	unsigned int			pending_wakeup;
> >  	unsigned int			pending_kill;
> >  	unsigned int			pending_disable;
> > +	unsigned int			pending_throttle;
> > +	/* leader: an event of the group is throttled or has asked for it */
> > +	unsigned int			group_throttled;
> >  	unsigned long			pending_addr;	/* SIGTRAP */
> >  	struct irq_work			pending_irq;
> >  	struct irq_work			pending_disable_irq;
> > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > index 48ca4d9b9c76..ffb52184a65c 100644
> > --- a/kernel/events/core.c
> > +++ b/kernel/events/core.c
> > @@ -2528,6 +2528,9 @@ event_sched_out(struct perf_event *event, struct perf_event_context *ctx)
> >  	event->pmu->del(event, 0);
> >  	event->oncpu = -1;
> >  
> > +	/* A throttle request is for this run of the event only. */
> > +	WRITE_ONCE(event->pending_throttle, 0);
> > +
> >  	if (event->pending_disable) {
> >  		event->pending_disable = 0;
> >  		perf_cgroup_event_disable(event, ctx);
> > @@ -2813,32 +2816,73 @@ void perf_event_disable_inatomic(struct perf_event *event)
> >  static void perf_log_throttle(struct perf_event *event, int enable);
> >  static void perf_log_itrace_start(struct perf_event *event);
> >  
> > +/*
> > + * hw_perf_event::throttled says how the event was stopped, which is how
> > + * the unthrottle starts it, see perf_event_throttle().
> > + */
> > +#define PERF_THROTTLED_STOP	1	/* stop(0), start(0) */
> > +#define PERF_THROTTLED_UPDATE	2	/* PERF_EF_UPDATE, PERF_EF_RELOAD */
> 
> I'm not sure if it's worthy to distinguish where the events are throttled
> from. This makes the whole throttling implementation becomes over
> complicated. Per my understanding, In most cases (maybe > 99%) the events
> should be throttled from the irq_work. So could we just carry the
> PERF_EF_UPDATE/PERF_EF_RELOAD flags for the stop()/start() helpers by
> default? Even in the worst case, the events are throttled from PMI handler,
> the PERF_EF_UPDATE/PERF_EF_RELOAD flags only trigger once redundant count
> update and set_period, the overhead should be negligible. Is it true?

I'd keep stop(0) in the overflow path.

Consider a standalone s390 cpum_sf event in basic sampling mode
with max_samples_per_tick == 1.

By the time perf_push_sample() calls perf_event_overflow() for
the first entry of a full block, hw_collect_samples() has already
counted it. sample->def is still set and the SDBT cursor hasn't
advanced yet.

With PERF_EF_UPDATE, cpumsf_pmu_stop() can re-enter
hw_perf_event_update() and count that entry twice.

> 
> 
> > +
> >  static void perf_event_unthrottle(struct perf_event *event, bool start)
> >  {
> > +	unsigned int throttled;
> > +
> >  	if (event->state != PERF_EVENT_STATE_ACTIVE)
> >  		return;
> >  
> >  	event->hw.interrupts = 0;
> > +
> > +	/*
> > +	 * A group can be throttled in part: an event which overflows again
> > +	 * before the irq_work has stopped its group is stopped at once.
> > +	 * Start only what a throttle has stopped.
> > +	 */
> > +	throttled = READ_ONCE(event->hw.throttled);
> > +	if (!throttled)
> > +		return;
> > +
> >  	WRITE_ONCE(event->hw.throttled, 0);
> >  	if (start)
> > -		event->pmu->start(event, 0);
> > +		event->pmu->start(event, throttled == PERF_THROTTLED_UPDATE ?
> > +					 PERF_EF_RELOAD : 0);
> >  	if (event == event->group_leader)
> >  		perf_log_throttle(event, 1);
> >  }
> >  
> > -static void perf_event_throttle(struct perf_event *event)
> > +/*
> > + * The overflow handler of an event has set its next period up, and the
> > + * event is started again as it is.
> > + *
> > + * With @reload the event is stopped from outside its handler, while it runs,
> > + * and its counter can be past an overflow which no handler has seen: on
> > + * Intel the interrupt of an overflow can get lost when the period is short.
> > + * Started as it is, the event would count on without a period. So a
> > + * sampling event of a hardware PMU is stopped as the tick stops an event in
> > + * frequency mode, and the unthrottle has its period set up again.
> > + *
> > + * Software events have no period of that kind, nor have the AUX events,
> > + * which are in the software context too: they are stopped as before.
> > + */
> > +static void perf_event_throttle(struct perf_event *event, bool reload)
> >  {
> > +	int flags = 0;
> > +
> >  	if (event->state != PERF_EVENT_STATE_ACTIVE)
> >  		return;
> >  
> > +	if (reload && is_sampling_event(event) && !is_software_event(event))
> > +		flags = PERF_EF_UPDATE;
> > +
> >  	/*
> > -	 * An NMI can throttle the group while a throttle from another context
> > -	 * is half way through it. Each event is stopped by one of them only.
> > +	 * An event can reach the limit in an NMI while its group is being
> > +	 * throttled. Stop each event only once.
> >  	 */
> > -	if (xchg(&event->hw.throttled, 1))
> > +	if (cmpxchg(&event->hw.throttled, 0, flags ? PERF_THROTTLED_UPDATE :
> > +						     PERF_THROTTLED_STOP))
> >  		return;
> >  
> > -	event->pmu->stop(event, 0);
> > +	WRITE_ONCE(event->group_leader->group_throttled, 1);
> > +	event->pmu->stop(event, flags);
> >  	if (event == event->group_leader)
> >  		perf_log_throttle(event, 0);
> >  }
> > @@ -2847,18 +2891,32 @@ static void perf_event_unthrottle_group(struct perf_event *event, bool skip_star
> >  {
> >  	struct perf_event *sibling, *leader = event->group_leader;
> >  
> > +	WRITE_ONCE(leader->group_throttled, 0);
> >  	perf_event_unthrottle(leader, skip_start_event ? leader != event : true);
> >  	for_each_sibling_event(sibling, leader)
> >  		perf_event_unthrottle(sibling, skip_start_event ? sibling != event : true);
> >  }
> >  
> > -static void perf_event_throttle_group(struct perf_event *event)
> > +static void perf_event_throttle_group(struct perf_event *event, bool reload)
> >  {
> >  	struct perf_event *sibling, *leader = event->group_leader;
> >  
> > -	perf_event_throttle(leader);
> > +	perf_event_throttle(leader, reload);
> >  	for_each_sibling_event(sibling, leader)
> > -		perf_event_throttle(sibling);
> > +		perf_event_throttle(sibling, reload);
> > +}
> > +
> > +/*
> > + * A group can be throttled in part, with a leader which is not, and it can
> > + * have a throttle requested which the irq_work has not done yet. The leader
> > + * has a flag for both. An event which has lost its leader has its own mark
> > + * and its own request.
> > + */
> > +static bool perf_event_group_throttled(struct perf_event *event)
> > +{
> > +	return READ_ONCE(event->hw.throttled) ||
> > +	       READ_ONCE(event->pending_throttle) ||
> > +	       READ_ONCE(event->group_leader->group_throttled);
> >  }
> >  
> >  static int
> > @@ -2891,6 +2949,7 @@ event_sched_in(struct perf_event *event, struct perf_event_context *ctx)
> >  	 */
> >  	if (unlikely(READ_ONCE(event->hw.throttled)))
> >  		perf_event_unthrottle(event, false);
> > +	WRITE_ONCE(event->group_throttled, 0);
> >  
> >  	perf_pmu_disable(event->pmu);
> >  
> > @@ -4508,6 +4567,7 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
> >  	struct hw_perf_event *hwc;
> >  	u64 now, period = TICK_NSEC;
> >  	s64 delta;
> > +	bool reload;
> >  
> >  	list_for_each_entry(event, event_list, active_list) {
> >  		if (event->state != PERF_EVENT_STATE_ACTIVE)
> > @@ -4519,7 +4579,9 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
> >  
> >  		hwc = &event->hw;
> >  
> > -		if (READ_ONCE(hwc->throttled))
> > +		/* The irq_work has stopped it while it ran, see perf_event_throttle() */
> > +		reload = READ_ONCE(hwc->throttled) == PERF_THROTTLED_UPDATE;
> > +		if (perf_event_group_throttled(event))
> >  			perf_event_unthrottle_group(event, is_event_in_freq_mode(event));
> >  
> >  		if (!is_event_in_freq_mode(event))
> > @@ -4536,7 +4598,8 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
> >  
> >  		/*
> >  		 * restart the event
> > -		 * reload only if value has changed
> > +		 * reload only if value has changed, or if the event was
> > +		 * throttled while it ran
> >  		 * we have stopped the event so tell that
> >  		 * to perf_adjust_period() to avoid stopping it
> >  		 * twice.
> > @@ -4544,7 +4607,7 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
> >  		if (delta > 0)
> >  			perf_adjust_period(event, period, delta, false);
> >  
> > -		event->pmu->start(event, delta > 0 ? PERF_EF_RELOAD : 0);
> > +		event->pmu->start(event, delta > 0 || reload ? PERF_EF_RELOAD : 0);
> >  	}
> >  }
> >  
> > @@ -6618,7 +6681,7 @@ static void __perf_event_period(struct perf_event *event,
> >  		 * event/group now to avoid the next tick trying to unthrottle
> >  		 * while we already re-started the event/group.
> >  		 */
> > -		if (READ_ONCE(event->hw.throttled))
> > +		if (perf_event_group_throttled(event))
> >  			perf_event_unthrottle_group(event, true);
> >  		perf_pmu_enable(event->pmu);
> >  	}
> > @@ -7741,6 +7804,41 @@ static void __perf_pending_disable(struct perf_event *event)
> >  	 * Yay, we hit home and are in the context of the event.
> >  	 */
> >  	if (cpu == smp_processor_id()) {
> > +		if (READ_ONCE(event->pending_throttle)) {
> > +			struct pmu *pmu = event->group_leader->pmu_ctx->pmu;
> > +			struct perf_event_context *ctx = event->ctx;
> > +			struct hw_perf_event *hwc = &event->hw;
> > +
> > +			/*
> > +			 * ctx->lock keeps the group as it is: a sibling can
> > +			 * be added from another CPU.
> > +			 */
> > +			raw_spin_lock(&ctx->lock);
> > +			/*
> > +			 * Clear the request first: the event can reach the
> > +			 * limit again in an NMI right here.
> > +			 */
> > +			WRITE_ONCE(event->pending_throttle, 0);
> > +			perf_pmu_disable(pmu);
> > +			/*
> > +			 * Nothing to do if a tick has begun a new period or
> > +			 * the event was unthrottled since the request. The
> > +			 * tick may have used up the count which makes it
> > +			 * unthrottle, so count again.
> > +			 */
> > +			if (hwc->interrupts_seq == __this_cpu_read(perf_throttled_seq) &&
> > +			    hwc->interrupts >= max_samples_per_tick) {
> > +				__this_cpu_inc(perf_throttled_count);
> > +				tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
> > +				perf_event_throttle_group(event, true);
> > +			}
> > +			perf_pmu_enable(pmu);
> > +			raw_spin_unlock(&ctx->lock);
> > +		}
> > +		/*
> > +		 * Throttle before the disable, as the overflow path did: the
> > +		 * disable schedules the event out, which drops the request.
> > +		 */
> >  		if (event->pending_disable) {
> >  			event->pending_disable = 0;
> >  			perf_event_disable_local(event);
> > @@ -10824,8 +10922,35 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
> >  	if (unlikely(throttle && hwc->interrupts >= max_samples_per_tick)) {
> >  		__this_cpu_inc(perf_throttled_count);
> 
> Should this be moved to the places where the event is really throttled?
> Otherwise it could be counted twice if the throttle is deferred into the
> irq_work.
> 
> 
> >  		tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
> > -		perf_event_throttle_group(event);
> > -		ret = 1;
> > +		/*
> > +		 * The events of a group are stopped together, from an
> > +		 * irq_work: the interrupt handler of a PMU does not expect
> > +		 * other counters to be stopped under it. This event runs on
> > +		 * until then. If it overflows again before the irq_work has
> > +		 * run, it is stopped here: with a short period, or with
> > +		 * interrupts disabled, it would keep the CPU in its handler.
> > +		 *
> > +		 * A software event is not throttled from the interrupt
> > +		 * handler of a PMU and throttles its group here: a group can
> > +		 * hold thousands of them, and each can reach the limit before
> > +		 * an irq_work runs. So does every event where the irq_work
> > +		 * has no interrupt: it would run from the tick, which
> > +		 * unthrottles right after it.
> > +		 */
> > +		if (!event->group_leader->nr_siblings ||
> > +		    is_software_event(event) ||
> > +		    !arch_irq_work_has_interrupt()) {
> > +			perf_event_throttle_group(event, false);
> > +			ret = 1;
> > +		} else {
> > +			WRITE_ONCE(event->pending_throttle, 1);
> > +			WRITE_ONCE(event->group_leader->group_throttled, 1);
> > +			irq_work_queue(&event->pending_disable_irq);
> > +			if (hwc->interrupts > max_samples_per_tick) {
> > +				perf_event_throttle(event, false);
> 
> Throttling event in PMI handler could still cause race condition on event
> stop() and start() if the PMI handler is in a NMI context. I'm not sure
> it's worthy to handle this race condition since it's really rare, but we
> definitely don't hope this happens. Could we add a WARN_ONCE() here to warn
> users to enlarge the sample period if it really happens?
> 
> Thanks.
> 
> 
> > +				ret = 1;
> > +			}
> > +		}
> >  	}
> >  
> >  	if (event->attr.freq) {
> 

