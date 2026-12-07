Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673146;
	b=Ofdw2pKeAnnXr3LyUijV0LL2Z5hrzlBOAbmmNNCNanXLC6rq5AWUpJ+FmtnqXecDfcCS
	 BPJLl40RtaCsUqK5JahMUY1LbAllx/7j5N77ZAMN6lIOnKjPWjF/mtYXbfqb1MUnq1wv9
	 jkrjwxK7Et+w/UXt/yRM4rdvILGoOx6mILlnsP5SfYPp+xjePZkelgc8kdZFMfex6YKln
	 i12yxs+xZGTGdE+bhXm1jHm75j2bnUtN2e79mVVOZKdhi/2ViYPGIN1GEC0A6DIRbh1c5
	 y1mUBE37P/RuBkKQ6nC/8uS08Zj5z2Qo1nyGHmcqr/I6PYt9lYOz0rN6OIEcsl+8SjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673146;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/GZBhQpdTCgwgYc7SQ7RMPo09xtdKksQpTOEL5br3hQ=;
	b=BOuQGpaHlLfVcEC6t2EbpzZDFoSg4oPFDZ3w2HhxwGho7uWBpX3DYLMY8zJC8lpbXYy7
	 nan6N/I0w8njZQAqVJyEhFhbKbawlaAPFDOddoKe798x88uTKtV7W4xDygVQEaSMHi1i9
	 J3Z3i5QqEG6FlwPnspHFZ2KyVmbfnu+krypHTTTVtnd8JCQ5YTZjIiit+LWHbWI/n6npe
	 aQV6VGiCkYd/hYtk+u6XUCAEywDdtRt+qRKWGpKXtZSao6XoKx66jVSqnxLoeNj62rD3d
	 Xj4AFxvy+2mxxV5iwWpnBZcRuj2ancDPQTTW38cSCU1vysFSwvSeSMc+K+34B/7eJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QXKSCpnX;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54C3606A336;
	Mon,  7 Dec 2026 19:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54C3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QXKSCpnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796673145; x=1828209145;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/GZBhQpdTCgwgYc7SQ7RMPo09xtdKksQpTOEL5br3hQ=;
  b=QXKSCpnX5SRWbs8FiWlppYa9extfgEKykPJObh54uhzI9m9zhS1D9dYS
   PUpKFF+hnZZRpASfeWaVBCX3bdyQ8Yjw1OrfnXzsDNKx9ZcAa35OeuWOl
   7RmJAxP6RMN8nmPRMxfmYI7GxLLJ2U4rJgEqA3CzkexpR3SxfaV3h0FET
   ZVT96s9C9rrQFfkxeM9EHfxoDZ3plZcmRtlXxUYqGC0s0QYB4ljN1N7VT
   Mvw0Sahye0eRAwAXyWK4ifvc6R79SyPjk9pWaa+AxzYROOdLY+c/SonFb
   AEjgSFJTSyCbc6pmNQ6wOO7yXrSRBUuletpksXg9IEN0bdzLVoDDj/qTz
   Q==;
X-CSE-ConnectionGUID: nLDHftmLRTuMhHGMnEXTMw==
X-CSE-MsgGUID: lM7LtKOER8eQic5bIUzBCg==
X-IronPort-AV: E=Sophos;i="6.29,84,1794873600"; 
   d="scan'208";a="36151726"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:52:23 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:29244]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.59.220:2525] with esmtp (Farcaster)
 id 91aa4a0a-f2ee-491c-b3b4-29ea1d603f82; Mon, 7 Dec 2026 19:52:23 +0000 (UTC)
X-Farcaster-Flow-ID: 91aa4a0a-f2ee-491c-b3b4-29ea1d603f82
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 19:52:23 +0000
Received: from u34cccd802f2d52.amazon.com (10.252.141.14) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 19:52:20 +0000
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
Subject: [PATCH v2 0/3] perf: Manage single-CPU PMU affinity in perf core
Date: Mon, 7 Dec 2026 13:52:03 -0600
Message-ID: <20261207195206.1641865-1-harisokn@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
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
picks one with cpumask_any_distribute() so instances spread out, migrates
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

 drivers/perf/arm-cmn.c     | 104 ++++-------------
 include/linux/perf_event.h |  26 +++++
 kernel/events/core.c       | 227 +++++++++++++++++++++++++++++++++++--
 3 files changed, 267 insertions(+), 90 deletions(-)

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

