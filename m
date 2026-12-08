Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771196;
	b=DkvXbTBxj0LPl1jsC02tPFNJPXt/1t6jVeLkuMbpt676tmGouOzREXPMk4nLJuaHuB9k
	 UVqHc81bOPEVCRyy27JDTR3qQIO87GkkExoGonYh8i8s26JzCh44l9qt5kt2GvQBJkgBH
	 tXn+AQQS2tLoWySNhpLz5ccIxOtPozL51mbglcfFAzlrJGygClzB7avY4Va/aOF0EB/Yb
	 Ba4yoErJZw/eVIPRdiGHhRBqgWWtf8/xxulyq3XIZkQzX5aNp5kR4iHcdFhoaZ58DmBA3
	 QeliiOT3AeF6j66caQfr/6vsJQhQ7lnqpOXsdBI2ZfnBAOBD2IPryaePuFhOgVPdUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+ql7TbK0OQZox9GZbXENstREJAgwVuXMs2DB5u7uesI=;
	b=BQMBvi4cZ7rdLPfQ4vBFFaAUAy3NO3AeG0qFwEMlmWb/EDCsW4TIEpF30zKziAQV3LMd
	 UXVTr9djBGPOjElFuTuDi4rfLdkGvQXg12yninAqCUUoQRpi2N0VivulFM3q2GVDjG6EW
	 n6JVLJgAOeFgMN0zx6cNGeVvnYszO2ewv+e61xWmPKzyp8dWEJoNkNbN3xLV8Y/gJk7bj
	 ZOlgpBfh9msDx4vv1PY0TSXe9T8PYjBOgjqIopfZuD11g1Lb3MHlcmdQUl4fxWNUyG2u8
	 xYv+VP24AWRvaCw2B758LoOWI0ASzjX7CgPk/YDv+UPd5QfnQoe4i/ZWBwhaeeIkpzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RZJV4VN3;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F63606A31D;
	Tue,  8 Dec 2026 23:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RZJV4VN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796771195; x=1828307195;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+ql7TbK0OQZox9GZbXENstREJAgwVuXMs2DB5u7uesI=;
  b=RZJV4VN3ZBK3ZhC6kPEcyteXInO8WsqVz6Y2okgIdHiVN3iskUCSNzfm
   tlRQzgN0t/gpVQLxKp5tetZhtRpMLFyPc4LEJXQcBYqtG5chbl/g0YBjl
   UOJzXaWf29X9FfyBhHH8X/LmyP5GNtWGn77V5t0nxfRTDVqU63FBm2k9s
   w1jz9j3vNQqdMY/VBW2U36XscDwOaDL4/8DEds2N0Fs8B/N4f3ckN2Db7
   q40TxmZW+aPfEbUex025MkTbuskQJ70kYeXJgPxehH0hSDHujd/T5oXw+
   2winGvM+mMDsRK+FSMJvM9/firIx6BOa6DYRncD+zeQzWEPdTR48zyJeL
   g==;
X-CSE-ConnectionGUID: jhdMg3miSYmDXcj+/fPLXA==
X-CSE-MsgGUID: S2qHmsw9R4WwwoQZodyhzw==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36396862"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:06:35 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:31734]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 1b94203d-10e9-4e15-8de1-47c54ca52d45; Tue, 8 Dec 2026 23:06:34 +0000 (UTC)
X-Farcaster-Flow-ID: 1b94203d-10e9-4e15-8de1-47c54ca52d45
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 23:06:34 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.179.6) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 23:06:32 +0000
From: Haris Okanovic <harisokn@amazon.com>
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
CC: Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
	<jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
	<adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <harisokn@amazon.com>
Subject: [PATCH v3 0/3] perf: Manage single-CPU PMU affinity in perf core
Date: Tue, 8 Dec 2026 17:06:12 -0600
Message-ID: <20261208230615.2475762-1-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

About 25 PMU drivers, nearly all under drivers/perf, drive their PMU from
a single CPU, and each implements the same logic independently: pick a CPU
at probe with cpumask_local_spread(), cpumask_any(), cpumask_any_and() or
similar, register a CPUHP state to handle hotplug migration, bind every
event to that CPU in event_init(), and publish it via a 'cpumask'
attribute.

Besides the duplicated code, that has two costs. On systems with many
PMUs, the arbitrary choice tends to land all of them on the same CPU,
concentrating overhead there. The chosen CPU also cannot be changed
afterwards, except via hotplug, which is awkward on systems that confine
background kernel work to housekeeping CPUs or otherwise isolate PMUs
from latency sensitive work.

These patches move the choice into perf core as a new "device" pmu::scope.
A driver describes which CPUs are eligible with an optional
filter_allowed_cpus() callback; core intersects that with the online CPUs,
picks one from a rotating cursor so instances spread out, migrates
events on hotplug, and reports the result through an optional migrate_cpu()
so the driver can follow with interrupt affinity.

'cpumask' is made writable for device scope, so users can also choose the
owning CPU deliberately, e.g. to move a PMU onto a housekeeping CPU. The
attribute is read-only or absent in other scopes. Reusing it was the
minimal change, and I'm happy to add a separate attribute instead if you
would rather 'cpumask' stayed read-only everywhere.

Only arm-cmn is converted in this series, as an example and because it is
what I can test today. I have prototype conversions for the other 24
drivers locally and will post them if the core approach looks right, but I
have no access to most of that hardware and will need help testing.

The series also carries a synchronization change for events left behind
by migration: the sequence counter mechanism in patch 1. The problem is
not new. Under hotplug, leftover events are torn down with the dying CPU,
which limits the damage. Migrating between two online CPUs leaves nothing
to clean them up, so it matters more once users can request migration. I'm
open to suggestions on different or better ways to close this race.

Tested arm-cmn on two platforms with CONFIG_PROVE_LOCKING=y:

  AWS m9g.metal-48xl CMN S3,  one mesh,   192 CPUs
  AWS m8g.metal-48xl CMN-700, two meshes, 192 CPUs

  - Events multiplex on the configured CPU, and the two meshes are placed
    on distinct CPUs at registration.
  - Offlining the owning CPU migrates every open event and updates the
    attribute; nothing is left behind on the dying CPU.
  - Writing 'cpumask' migrates open events, and offlining the vacated CPU
    afterwards strands nothing. Bad input is rejected with EINVAL, ERANGE
    or ENODEV without moving the PMU.
  - Hammering perf_event_open() from 64 threads while flipping 'cpumask'
    between two CPUs does not strand events.
  - No lockdep reports on either platform.

This supersedes the arm-cmn-only approach, following Robin Murphy's
suggestion that CPU affinity be generalized into perf core:

  https://lore.kernel.org/linux-arm-kernel/2d70be7b-12c0-46e0-b308-744a3159388a@arm.com/

Haris Okanovic (3):
  perf/core: Add PERF_PMU_SCOPE_DEVICE
  perf/core: Allow userspace to select a device PMU's CPU
  perf/arm-cmn: Convert to PERF_PMU_SCOPE_DEVICE

 drivers/perf/arm-cmn.c     | 106 +++----------
 include/linux/perf_event.h |  39 +++++
 kernel/events/core.c       | 313 +++++++++++++++++++++++++++++++++++--
 3 files changed, 363 insertions(+), 95 deletions(-)

Changes since v2, all from the Sashiko bot review of v2:
  - Leave the PMU unplaced when none of its allowed CPUs is online,
    rather than advertising an offline CPU, and reject events with
    -ENODEV until a later hotplug event places it again.
  - Pick the CPU from a cursor under pmus_lock, since
    cpumask_any_distribute() uses this_cpu accessors and splats under
    CONFIG_DEBUG_PREEMPT when called from probe or a sysfs write.
  - Do not migrate a device PMU once the system is shutting down, which
    cost an O(N) migration storm on reboot and kexec.
  - Call migrate_cpu() and update pmu::cpu from inside
    perf_pmu_migrate_context(), where the events are stopped and both
    contexts are held.
  - Pick the initial CPU before pmu_dev_alloc() creates the device, so a
    reader of 'cpumask' never sees an unplaced PMU.
  - Check whether the PMU moved before checking cpuctx->online, so a
    concurrent migration reports -EBUSY rather than -ENODEV.
  - Annotate pmu::cpu with WRITE_ONCE() and read it once with
    READ_ONCE() in both lockless readers.
  - Take pmus_lock with mutex_trylock() in cpumask_store() and return
    -EAGAIN when it is contended, which avoids an ABBA deadlock against
    the kernfs active reference held across the write.
  - Check that the PMU is still its pmu_idr entry before calling into
    the driver from cpumask_store(), so a write cannot reach a PMU that
    is unregistering or whose registration failed.
  - Follow irq_set_affinity() with synchronize_irq() in arm-cmn's
    migrate_cpu(), so a handler still running on the CPU being left
    finishes before the counters are touched from the new one.
  - Document the locking context and call order of
    filter_allowed_cpus() and migrate_cpu().
  - One reported issue is not fixed: a double read of dtc->counters[i]
    in arm_cmn_handle_irq() that was said to allow a NULL dereference,
    which I could not reproduce because the compiler emits a single
    load here.
  - Retested on both platforms above, with CONFIG_DEBUG_PREEMPT=y added.

  Sashiko bot review:
  https://sashiko.dev/#/patchset/20261207195206.1641865-1-harisokn@amazon.com

  v2: https://lore.kernel.org/linux-arm-kernel/20261207195206.1641865-1-harisokn@amazon.com/

Changes since v1:
  - Dropped patch 1; it is now upstream as e76b36b4be71 ("perf: Fix
    perf_pmu_migrate_context() leaving events behind"). The remaining
    three patches are rebased on top of it, unchanged.
  - Rebased onto v7.4-rc6 and retested on both platforms above.

  v1: https://lore.kernel.org/linux-arm-kernel/20261013185603.1347265-1-harisokn@amazon.com/

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
Haris Okanovic
AWS Graviton

