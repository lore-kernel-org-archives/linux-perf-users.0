Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317242;
	b=EP0OuBe9IIhzLcj3ZitlxvlavhqT9wbzAdoTHLPHgl31/1Y1FCRCy9tmMRxmkguEE6LO
	 plUPvCTFo5f7Jn+Zfy2Ps8PFO8nP/snDBzkzHxKKAkr02y95HRohPqxT+E6/JKddmaveo
	 JCgr12sWvC+VEqJOkU7izQAC+WRP/BaHweGHlzAwTOWPKIkF+DDAp8pnn+pJ3m4hXvt3n
	 RR+u4GToMeQeuZiHeMfnqSJjrE5tOIip59PxVAJYYX/+EyLHQJyrSwJ5TBB1YHor3+LJM
	 /UFyj3GshQbMxzGWn4y8asyRi/ckJaMtkLKX0E9PpsZVYPEdxJgPRMrDgsykF2YoogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317242;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=rDEboGVeUUDPcR81qslcJPYdwq8+i36knLnQNgH5ZjY=;
	b=ESaE52RLKJMUXW7Sey+l/t2dDQahOk2DkMlirpM/MCJUuUbk+fMZsytIit8nRB5fd58e
	 9IMjewun4KFyNvmqBlyiRwb1rUTfFaDSz0ANPlvyHy8ffOXqSyCJriS+qQtDVahv+nj5J
	 aD4y0LDmgeI0TY5gUyaFCngMqMM6JX93LzQGLaae7cUq2wy5XQos7FYdipruq1m5vWN/K
	 +eKiJ8/O6n98a38CiI6vgjxi1DnaafcUoYcfHyQLwvjCo/+3UfArlQjjuavj6fbjyxXzq
	 JoOgyRaJZpmd/w087eNk4pNXrUM3le3+ginyUTld7zWzvTtwo72ZBDNN9/qRbsfDHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lFW35H6n;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05937606A31F;
	Tue, 15 Dec 2026 06:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05937606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lFW35H6n
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jpSK14tlnzMkvn;
	Tue, 15 Dec 2026 07:47:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797317237;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rDEboGVeUUDPcR81qslcJPYdwq8+i36knLnQNgH5ZjY=;
	b=lFW35H6nuoIVrplvSDWzpWP2R+m5LEZXciUq9wSFyYik6ItESmEONYbn+Qy5dSOUKK2ONQ
	DlJ7yqt/Dt8faTDjF6y97ToOGLkw2OtzozA7ztPO/wvx8GiQ1i/MNBD1ThygBFeUbpEh+6
	MuZSDA3DXloG9X5E6Jvlbv/u+7mf7XDv7GXRS/joirc4BUF37tV97P3TLHCS+NL1v41UI6
	Byn7J2dfqqMwXFOTSIwFQqZtYBvBb9PT4y0LNtAKwbxKsQnSrQthc7CgTAWkk1qbbT5vRe
	EPALwhrWaiXhjFWn1cv8XEjiRuc52zYk2MEAPskZNX24LLagrI8plwbQ9l+Wpw==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v7 0/4] perf/core: Throttle a group outside the PMU interrupt handler
Date: Tue, 15 Dec 2026 08:47:08 +0200
Message-ID: <20261215064712.2176-1-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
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
X-MBO-RS-META: dntw6rghznwz7iiocma788edtwkncqax
X-MBO-RS-ID: 44a934bf465a5494071

Since 9734e25fbf5a ("perf: Fix the throttle logic for a group") a
throttle stops the whole group, from inside the PMU interrupt handler.
The x86 handlers test cpuc->active_mask while they walk the counters,
so they skip a group member which was just stopped, also when its
overflow is pending in the same interrupt:

 - amd_pmu_v2_handle_irq() warns "New overflows for inactive PMCs";
 - x86_pmu_handle_irq() notices the overflow in a later NMI, or never;
 - handle_pmi_common() does not set the period up again, and the event
   stops sampling until it is scheduled in again.

An unprivileged task gets there with a group of two sampling events
on itself.

Patch 2 throttles a group from an irq_work instead, as in the sketch
which Peter sent in review of v5:
https://lore.kernel.org/all/20261207120612.GO2668564@noisy.programming.kicks-ass.net/
The event which reaches the limit counts on until the irq_work runs,
and the irq_work stops the whole group. A software event throttles
its group in the overflow path, as today.

Patch 1 gives the throttle mark a field of its own. With patch 2 a
group can be throttled in part, and the mark tells which events to
start.

Patches 3 and 4 keep perf_adjust_period() and __perf_event_stop()
from starting an event which a throttle has stopped.

v6 5/5 is dropped. An event which overflows a second time before the
irq_work has run is stopped at once, ahead of its group, and counts
less than its siblings until the irq_work stops them. v6 5/5 started
such an event again with the longest period. That relies on the PMU
restarting an event from inside its own overflow handler, which the
review questions for the AMD handler without PerfMonV2 and for P6:
https://lore.kernel.org/all/sashiko-outbox-257676@kernel.org/

So that difference is back. It needs a period short enough to
overflow again before the irq_work. On the i7 below, a kernel cycles
leader at one sample per tick and a counting kernel cycles sibling,
10 seconds:

  period   leader      sibling
    2000   10290364    16513742
    8000   21979035    22024248
   20000   50122433    50122433

On mainline the two are equal at all three periods.

v7:
 - v6 5/5 is dropped, see above.
 - Patch 2: a software event which reaches the limit throttles its
   group in the overflow path, as today. In v6 it ran on until the
   irq_work: a cpu-clock or task-clock event armed its hrtimer again
   (Sashiko), and in a large group of software events every event
   queued an irq_work which walked the group.
 - Patch 2: the irq_work takes ctx->lock for the group throttle. A
   sibling can be added to a group from another CPU.
 - Patch 2: PERF_EVENT_IOC_PERIOD also unthrottles a group which
   waits for the irq_work. Otherwise the irq_work throttles the group
   which the ioctl has just started (Sashiko).
 - Patch 2: the leader of a group has a flag which says that one of
   its events is throttled or waits for the irq_work. The tick and
   the ioctl read it. In v6 the tick walked the siblings of every
   group to find that out (Sashiko).
 - Patch 2: the tick starts an event in frequency mode which the
   irq_work has stopped with PERF_EF_RELOAD in every case, not only
   when its count has grown (Sashiko).
 - Patches 1, 3 and 4 are as in v6.
 - Rebased to 09a36f3815fa and tested again.

v6: https://lore.kernel.org/all/20261208231707.58243-1-john3@mailbox.org/
v5: https://lore.kernel.org/all/20261205133221.3294-1-john3@mailbox.org/
v4: https://lore.kernel.org/all/20261203113922.77972-1-john3@mailbox.org/
v3: https://lore.kernel.org/all/20261203062703.15346-1-john3@mailbox.org/
v2: https://lore.kernel.org/all/20261201163432.44692-1-john3@mailbox.org/
v1: https://lore.kernel.org/all/20261124211146.61378-1-john3@mailbox.org/

Tested on 09a36f3815fa:

 - Ryzen 9 7945HX as a KVM host, guest with KASAN and lockdep, with
   the PerfMonV2 handler and the generic one (clearcpuid=perfmon_v2).
   With the PerfMonV2 handler mainline warns "New overflows for
   inactive PMCs" with the reproducer as root and as uid 65534
   (perf_event_paranoid at 2). With the series there is no warning in
   20 boots, 10 with each handler.
 - Same guest: groups with hardware and software leaders, groups of
   up to 4097 software events, periods from 50 to 20000, frequency
   mode, and PERF_EVENT_IOC_PERIOD in a loop. With the series there
   is no kernel warning, no group left stopped and no THROTTLE record
   without an UNTHROTTLE after it, with either handler. Mainline with
   the PerfMonV2 handler gives 3 warnings and 63 THROTTLE records
   without an UNTHROTTLE.
 - Core i7-14700T, bare metal: groups of two events on general and
   fixed counters, on an E-core, in frequency mode, with PEBS and
   with a BTS leader. Mainline loses samples of a group member in
   handle_pmi_common() (99987 and 24716 samples per second for two
   cycles events with periods of 20000 and 20011); with the series
   both get the same (99890 and 99835). No kernel warning.
 - The same Ryzen without a guest, with both handlers. Mainline
   warns "New overflows for inactive PMCs" with the reproducer as
   uid 65534 (PerfMonV2) and leaves groups with a software leader
   stopped (both handlers). With the series there is no kernel
   warning and no group left stopped.
 - Patch 4 was tested with Intel PT on the i7. I have no machine
   with CoreSight.

The tests of v6 which force the windows an NMI still has were
repeated, in the guest and on the i7.

One thing seen on the Ryzen with the generic handler is not addressed
here. It is in mainline, without the series, and the series neither
causes nor fixes it. That handler leaves the counters running while it
works. A kernel cycles event with a period near the cost of the
handler can overflow again between x86_perf_event_set_period() and the
x86_pmu_stop() of the throttle. The tick then starts the counter past
its overflow, and the event is silent until it is scheduled in again.
It needs no group: one such event with a period of 4000 took 65744
samples in 10 seconds on mainline and 55633 with the series, where the
limit allows 1000000. Which periods are hit depends on what else the
handler does (a sibling, the NMI watchdog). With a tracepoint leader
mainline loses most samples at 3000 and 4000, and the series at 5000.

Only x86 was tested.

Oancea Catalin (4):
  perf/core: Keep the throttle mark out of hwc->interrupts
  perf/core: Throttle a group from an irq_work
  perf/core: Do not start a throttled event from perf_adjust_period()
  perf/core: Do not start a throttled event from __perf_event_stop()

 include/linux/perf_event.h |  10 +++
 kernel/events/core.c       | 179 ++++++++++++++++++++++++++++++++-----
 2 files changed, 168 insertions(+), 21 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

