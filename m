Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771836;
	b=tjKusoHzyJYqNAhx7VRdf8ErmlOz2v8aCCK42DO0IBlRG0IspoJTvgx50oTyTCBXOvDN
	 ocjgD676EhftlAEI8ZrGKHUBTCBXmVUvhCEkQY9KVmllFD4q5zAVGApX1xxCT5+WxH0hj
	 4L2a5zVUCESa0HoUr4amztgbDvoWUuFFQqvP+PtlshsS5pFZ+LB/KiLA0L4L7spe81aoA
	 EaMqErrVZJbiBUWlqaOOvPYXQJ/ZlPRyczw4kNt56v3EMth0/1EnngYM8iC39DXcuW6ZI
	 G0H+Kr2CtDY5SZyMeenVbpp20eo9DLt1hbcaEGlxv4gDm1kYGHWDZEFH4YiQKDvwWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771836;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=Km17M6e7VQ+bMDl/DPcyvS8CDwxURFNgkPw18pnk09U=;
	b=zFcBA+0A6Dk3LdB6TfAoobrcy5+Dq9aedEoHNT+dljD1gGE+ehmFczS4bTrXqXEnlIiw
	 m1Y/ScdDQlhC+n6UVGJXsDqvqxrhwNqaFdLYuINdwRh3eCYsHk6d1VAxmdtI7axox/JYp
	 jEUJ2NliNgtoIAjU7fSt6H27LEK26lPAvjbDTe8rZ2E7G1PD/H8kBds4jt31KNqrHgYr5
	 GJdn3ea7tm8SO8f13rk89kAghwYuQpngDdvH7iGx5bDXCSiuOTsyLsiihOn5PZGOInd7H
	 3YxuACCyEmZ/8d5j6nB/xaFzfJiWuy7/QteUKxNVV0R47z+mQEeu9qrR+iZa2KR11/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DLFZHyku;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5318E606A31D;
	Tue,  8 Dec 2026 23:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5318E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DLFZHyku
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkZcR0FpdzKqW2;
	Wed, 09 Dec 2026 00:17:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796771831;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Km17M6e7VQ+bMDl/DPcyvS8CDwxURFNgkPw18pnk09U=;
	b=DLFZHykuUSautp1AEowrK9QvOJtHWg/xUFdeK+dgTUKGdYZHojzveNeX/cZQe9DOKEYL7S
	ZRKqOKfWFLcOL4pDYPH99PZ9P0WSLs4ZtC8aKf3ergUMkZQP2F5eEjAFVyvFf0nlyBgDS0
	OCLuSPhv2TWckGqYTgGZecQwuFUcVGVRRhpQQx+Xb+mbQJ+rO3wztE92DySAM9D57Dlsq9
	vEWdpiN/XXa1zNY42b4QNQKjl8Gx9eYnvD0ENzJ3FrrlqkTOsw8Cp46iy73X0OLuvwIiFf
	PNIotrt7kb9gaZ2h8MWlVJd5gN1JyZ0i3qA2inV9b63ynCuSKCcNgRlSzkB+Sg==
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
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v6 0/5] perf/core: Throttle a group outside the PMU interrupt handler
Date: Wed,  9 Dec 2026 01:17:02 +0200
Message-ID: <20261208231707.58243-1-john3@mailbox.org>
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
X-MBO-RS-META: i1y6ju1knx7d7gdp7znu14bw7cmbbuxw
X-MBO-RS-ID: c37cf0fa3d3b24b5f28

Since 9734e25fbf5a ("perf: Fix the throttle logic for a group") a
throttle stops the whole group, from inside the PMU interrupt handler.
The x86 handlers test cpuc->active_mask while they walk the counters,
so they skip a group member which was just stopped, also when its
overflow is pending in the same interrupt:

 - amd_pmu_v2_handle_irq() warns "New overflows for inactive PMCs";
 - x86_pmu_handle_irq() notices the overflow in a later NMI, or never;
 - handle_pmi_common() does not set the period up again, and the event
   stops sampling until it is scheduled in again.

v5 changed the three handlers. Peter asked for a fix which does not
depend on the drivers and sent a sketch which throttles the group
from an irq_work. This version is built on that sketch.

Patch 2 is that change. As in the sketch, the event which reaches the
limit counts on until the irq_work, and the irq_work stops the whole
group. I had planned to stop that event at once. Dapeng pointed out
that the events of a group have to stop together, which is what
9734e25fbf5a was for:
https://lore.kernel.org/all/65b360c3-32f4-4c91-9d8c-b3b658943acc@linux.intel.com/

It differs from the sketch in five points. An event which overflows a
second time before the irq_work has run is stopped at once: with a
short period it would keep the CPU in its handler, as Dapeng wrote.
A tick can come before the irq_work: the irq_work then does nothing
if a new period of the limit has begun, and it counts the throttle
again, because the tick may have used up the count. The tick
unthrottles a group when any of its events is throttled, not only
the leader. A sampling hardware event which the irq_work stops gets
its period set up again at the unthrottle (PERF_EF_UPDATE and
PERF_EF_RELOAD): it was stopped while it ran, and on the i7 below its
counter is now and then past an overflow whose interrupt got lost.
And where there is no interrupt for irq_work the group is throttled
in the overflow path as today, because the irq_work would run from
the tick, which unthrottles right after it.

Patch 1 gives the throttle mark a field of its own. A group can be
throttled in part now, and the mark tells which events to start.

Patch 3 keeps the period adjustment from starting an event which was
throttled a moment before.

Patch 4 does the same for __perf_event_stop(), which starts an Intel
PT or CoreSight event again when its address filters change.

Patch 5 is for the event which patch 2 stops at once. Stopped ahead
of its group, it counts less than its siblings, which is again what
Dapeng objected to. With a kernel cycles leader at a period of 2000
and one sample per tick, a counting cycles sibling counted 26.2
million in 10 seconds in the guest below and its leader 19.5 million.
Patch 5 starts such an event again with the longest period, so that
it counts on without interrupting until the irq_work stops the group.
The two then count the same, as on mainline. The PMU has to say which
events can be restarted like this, and only x86 does so far. It
leaves out PEBS events and events with an auto counter reload mask,
whose counters the hardware reloads. With the generic AMD handler the
two differ on mainline too, and still do; the numbers are in the
notes of patch 5.

v6:
 - Redone on Peter's sketch. v5 2/8 to 5/8 (the check in the
   accounting and the three handlers) and 8/8 are gone.
 - v5 1/8 is gone too. The group throttle and the unthrottle in
   __perf_event_period() both run with interrupts off now, so the
   first cannot come in the middle of the second.
 - Patch 1 is v5 6/8 with READ_ONCE() and WRITE_ONCE() (Sashiko,
   Dapeng), the field in a hole of the struct, and the xchg() of
   v5 7/8.
 - Patch 3 is new, for a case Dapeng found in review of v5 2/8.
 - Patches 4 and 5 are new.
 - No Reviewed-by is carried over: the patches which had one are gone
   or merged.
 - Rebased to 7.4-rc6 and tested again.

v5: https://lore.kernel.org/all/20261205133221.3294-1-john3@mailbox.org/
v4: https://lore.kernel.org/all/20261203113922.77972-1-john3@mailbox.org/
v3: https://lore.kernel.org/all/20261203062703.15346-1-john3@mailbox.org/
v2: https://lore.kernel.org/all/20261201163432.44692-1-john3@mailbox.org/
v1: https://lore.kernel.org/all/20261124211146.61378-1-john3@mailbox.org/

Tested on 292ac9b693fa (7.4-rc6):

 - Ryzen 9 7945HX as a KVM host, guest with KASAN and lockdep, with
   the PerfMonV2 handler and the generic one (clearcpuid=perfmon_v2).
   Mainline warns "New overflows for inactive PMCs" with the
   reproducer as root and as uid 65534 (perf_event_paranoid at 2);
   with the series there is no warning in 6 boots.
 - Same guest: groups with hardware and software leaders, periods
   from 1 to 20000, frequency mode, and PERF_EVENT_IOC_PERIOD in a
   loop. No kernel warning, no group left stopped, no THROTTLE
   record without an UNTHROTTLE after it.
 - Core i7-14700T, bare metal: the same group tests, PEBS and BTS
   leaders, perf test. Mainline loses samples of a group member in
   handle_pmi_common() (99974 and 27001 samples per second for two
   cycles events with periods of 20000 and 20011); with the series
   both get the same (100158 and 100103). No kernel warning.
 - Ryzen 9 7945HX, bare metal, one boot per kernel and handler.
   Mainline warns "New overflows for inactive PMCs" with the
   PerfMonV2 handler and gives the warnings in x86_pmu_stop() and
   x86_pmu_start() with both. With the series there is no kernel
   warning in either boot and no group is left stopped.
 - The windows which an NMI still has were forced with a test-only
   change, in the guest and on the i7; the numbers are in the notes
   of patches 2 and 5.
 - Patch 4 was tested with Intel PT on the i7. I have no machine
   with CoreSight.

Only x86 was tested.

Oancea Catalin (5):
  perf/core: Keep the throttle mark out of hwc->interrupts
  perf/core: Throttle a group from an irq_work
  perf/core: Do not start a throttled event from perf_adjust_period()
  perf/core: Do not start a throttled event from __perf_event_stop()
  perf/core: Do not stop an event ahead of its group at the rate limit

 arch/x86/events/core.c     |  18 +++
 include/linux/perf_event.h |  18 +++
 kernel/events/core.c       | 239 +++++++++++++++++++++++++++++++++----
 3 files changed, 254 insertions(+), 21 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

