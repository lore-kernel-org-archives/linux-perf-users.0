Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442818;
	b=BLjbjL3gusuNULfew+dAIRKKWEKDVQvkJhEPFxMT9szFqSfww1i/dYkaFr43PxqbbZ9u
	 IGTY6jPQsjK5VVP3re4k5/vyEg06G8Qub9ETvcPhkVZe4x3eEZSCHlxjTBgT2isej8cM8
	 LMR0CCfcD5oc36CYbZWirW0NO+rRyNlyqDKCwij32i98WgoMTTiVQ8J2xOOA4PDj44/3g
	 Ud0JStBd5OFh5qZm3aGmPJgkOwlSmGk9ULv7Il9Za4cnTD5IaOdewQ6ltok02xotTW6+A
	 W1mfhmOJInj2+qHniLMjIsuBRgJEfnMQ+TQyOCL++jXm6bJL4zQDuZBlmxrrEA2EkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442818;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=rN9/yUO/W9JZq2/N4k/dzhOsD0TB+0NfTGQt01KKIlE=;
	b=J3ylhJJB9QFvHLGYGCeXOICRhWq6+NzmsnGMBZJnRYw4aZbeBQ1Jdv12kE3xqog823xt
	 uF6gEQ3yVKd+Jzl8O7j+Iw9DtO61rc+XrC1Z96DEalk29aGWO1mOJRJRwpBth29vSJ8uZ
	 x2Mfv3Uhp+jegdv2TfKT5ayipFvfMwOuZ/P0jU3h9v+7LhIJeyJV3T4/RFuwlcU6nVe1c
	 l1wFQDqaljsnVO851rJbq8hysoOCJUbBMWduBtT0Vo9VJ1x2cxWuzTvxirzBqy3UVZ4zr
	 rF2gyhuTiHGEq0gPszSU8/O5w6Qi+4q7xsMdVNVm+6QJR+LHgx36DZ/tX+X3VH/UJSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ENYlTAcu;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77920606A31D;
	Wed, 16 Dec 2026 17:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77920606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ENYlTAcu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442817; x=1828978817;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=rN9/yUO/W9JZq2/N4k/dzhOsD0TB+0NfTGQt01KKIlE=;
  b=ENYlTAcuIMDCIx/wffHKzZAMhj9kSXvyiMb1VJwUUrSqZ+abIgKN7Ia7
   HXgRqohBMF6BA9lQPE8QrD9/0ACkIZ86PrTjlLKk+3KmKPZdxXsj+2KOD
   3xg7Z6G02o4lOEz3k7pLV503OzXTOZSD5OKu/mm5O7dgoQqPCJVLHoaHe
   5uqeKwXVdbK+tUoIFl531E72MlSKHt7c8l8+b4OAD/49Ff2zAhViRVyv4
   n8uMDXY1/4xsIGz3yDRh6gKZjLdGm/ewibYueE50Ys61BsC0eRIRA4jB/
   nElIr4oDgF4qs0jJ6qwVOp23tyXgg8NxZNTTgR7fPN47jY5sxNn0lwwxI
   g==;
X-CSE-ConnectionGUID: 8NBGzY3HSR+H3K2TXNmF3Q==
X-CSE-MsgGUID: QPmwVRkWT2KSaQA159O0rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6550946"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6550946"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:16 -0800
X-CSE-ConnectionGUID: WNE5s3OnShefco56QAeY4A==
X-CSE-MsgGUID: SJdx6AccTxu1pv72wj0y1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17516745"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:10 -0800
From: Adrian Hunter <adrian.hunter@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Julian Vetter <julian.vetter@vates.tech>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	"Vineeth Pillai (Google)" <vineeth@bitbyteword.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Andi Kleen <ak@linux.intel.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH V2 00/14] perf/x86/intel/pt: Fix tracing across kexec, kdump and suspend
Date: Wed, 16 Dec 2026 19:39:44 +0200
Message-ID: <20261216173958.102826-1-adrian.hunter@intel.com>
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
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606 - 4, Domiciled in Helsinki
Content-Transfer-Encoding: 8bit

Hi

I wasn't able to respond to V1 in a timely manner, but here belatedly
is V2 in case anyone has time to look at it before the next release
cycle.

Intel PT writes trace data directly to physical memory, so tracing must
be stopped whenever the trace buffers or the hardware state describing
them can no longer be relied on.  This series fixes several cases where
that does not currently happen:

 - tracing can survive kexec and kdump.  After kexec, Intel PT
   continues writing into buffers configured by the old kernel,
   corrupting memory that the new kernel may have reused

 - suspend-related state loss can leave the driver's cached PT MSR
   state out of sync with hardware, allowing tracing to restart with
   reset output registers and corrupt memory (typically beginning at
   page 0)

 - races can leave TraceEn set in hardware after perf believes tracing
   has stopped, preventing tracing from being reliably disabled and
   potentially causing subsequent PT MSR accesses to #GP

 - an NMI, for a throttle of the event's group or for an AUX sample,
   can interrupt the event being started or stopped, which is not
   NMI-safe

The patches are:

 - Patch 1 is a general irq_work fix, not specific to Intel PT.  It
   re-raises a lost irq_work self-interrupt after resume, preventing
   irq_work from remaining permanently pending if the interrupt state
   is lost across suspend.  Patch 13 depends on it.

 - Patches 2 to 6 fix races between NMIs and starting and stopping
   tracing, including around VMXON and VMXOFF.

 - Patches 7 to 9 fix AUX samples taken when there is no AUX
   transaction open, from a full-trace buffer, or while the event is
   being started or stopped.

 - Patches 10 to 13 deal with suspend.  Patches 10 and 11 are
   preparation.  Patch 12 invalidates the cached PT MSR state whenever
   hardware state may have been lost.  Patch 13 stops and restarts
   active tracing across suspend on the CPU that remains online.

 - Patch 14 is a perf core fix.  It takes task events off the hardware
   at reboot, as is already done for CPU events, so that they are not
   still running when kexec starts the new kernel.

All patches are marked for stable.  Patches 2 and 12 need a small
adjustment for kernels that predate the conversion of rdmsrq() from a
macro to an inline function.  Patches from 6 onwards depend on commit
2e17bf3a469a ("perf/x86/intel/pt: Fix stop/start with no update") and
its two preparatory patches, which are listed as prerequisites in
patch 6.

Changes in V2:

  irq_work: Re-raise pending irq_work after system resume

    Unchanged, apart from adding Julian's Tested-by.

    Peter was torn, preferring a WARN, with suspend pausing and
    resuming perf in a more controlled manner.  However, perf is not
    the only source of irq_work in that window.  Julian reported the
    same hang after Xen live migration, where the irq_work is queued by
    printk(), and tested that this patch fixes it:

      https://lore.kernel.org/all/c479d14a-aedf-4815-b191-a5ebf41c1844@outer-limits.org/

    Sebastian suggested flushing irq_work before suspend, but irq_work
    can still be queued after that, from NMI context or between syscore
    suspend and resume.  He then suggested a more elegant solution,
    processing raised_list from the tick as well:

      https://lore.kernel.org/all/20261106153647.F7ld02De@linutronix.de/

    but it would mean the context of irq_work might occasionally change
    to the tick context.  The current approach seemed slightly safer,
    and so a better choice for a fix for stable.

  perf/x86/intel/pt: Stop tracing if VMXON has not yet happened

    Open-code the RDMSR instead of adding a helper.

  perf/x86/intel/pt: Stop tracing at syscore shutdown

    Dropped in favour of handling it in perf core.  The new patch is
    "perf/core: Stop task events at reboot", which extends the existing
    perf reboot notifier.  Like syscore shutdown, reboot notifiers are
    not called on the panic path.

  perf/x86/intel/pt: Clear TraceEn in hardware in cpu_emergency_stop_pt()

    Dropped, because other fixes made it unnecessary.  Both scenarios
    in its commit message are now prevented by "perf/x86/intel/pt:
    Always clear TraceEn in pt_config_stop()" and "perf/x86/intel/pt:
    Do not enable tracing for a stopped event".  Those replace the fix
    that I proposed in reply to V1, of writing aux_config both before
    and after the WRMSR.

  New patches 3 to 9

    Peter pointed out that pmu::stop() is reachable from NMI context,
    through things like throttling, so it is a problem in itself that
    it does not work correctly when it interrupts pmu::start().
    Patches 3 to 6 fix the cases found for a throttle, a PT PMI and
    VMXOFF.  Patches 7 to 9 fix the cases found for AUX sampling.

  perf/x86/intel/pt: Reset stale MSR state on CPU start and resume

    Split into 3 patches (10 to 12).

  perf/x86/intel/pt: Stop tracing across system suspend

    Renamed to "perf/x86/intel/pt: Stop and restart the event across
    syscore suspend", and reworked.  The event is now stopped with
    PERF_EF_UPDATE, which ends the AUX transaction, so the restart is
    always a full start that reprograms the MSRs.  The saved output
    offsets, and the special cases for them in pt_read_offset() and
    pt_event_start(), are gone.

    Sashiko pointed out that a throttled event was restarted on resume,
    and then started again when it was unthrottled.  An event that is
    already stopped at suspend is no longer restarted on resume.  Its
    restart is left to the unthrottle, which is now a full start.  That
    replaces the fix that I proposed in reply to V1.

    Peter suggested handling suspend in perf core, for all PMUs, but
    that did not work out - see the section "Why suspend is handled in
    the PMU driver and not in perf core" below.

Link to V1:

  https://lore.kernel.org/all/20261102074039.26983-1-adrian.hunter@intel.com/

Why suspend is handled in the PMU driver and not in perf core:

 For S3, hibernation and kexec jump, the CPU that stays online keeps its
 events active, while its PMU state may be lost. perf core could try to
 handle that for all PMUs at once, from syscore ops, by scheduling events
 out before suspend and back in on resume. That has several problems:

 - perf core cannot tell which PMUs it may call. syscore_suspend() runs
   after dpm_suspend_noirq(), and syscore_resume() before
   dpm_resume_noirq(), so a device may already be powered down. For
   example, xe puts the GPU into D3cold from its ->suspend() callback,
   and its PMU ->add() and ->del() read GPU registers, such as for the
   GT C6 residency event. Nothing reliably identifies such PMUs.
   struct pmu has an optional parent device, but arm_pmu, a CPU PMU,
   sets it, and the Intel uncore, i915 and xe PMUs do not.
   perf_invalid_context is wrong both ways too: RAPL and cstate use it
   but only access MSRs, whereas hisi_ptt is a PCI device that uses
   perf_sw_context. PMUs could instead opt in with a new capability,
   but most of the problems below would remain.

 - PMUs cannot be skipped cleanly. perf core schedules events one PMU
   context at a time, and each group as a whole. An event of a software
   context PMU, such as Intel PT, that is grouped with another PMU's
   event, is in that PMU's context and is skipped along with it. So
   even a PMU that is handled is not handled for all of its events.

 - Stopping and starting events one at a time instead is not an option.
   ->add() and ->del() are documented to reserve all the hardware
   resources that an event needs, but ->start() and ->stop() only to
   start and stop a counter that is present on the PMU. So ->start() is
   not required to program anything else. For example, on x86,
   hw_breakpoint ->start() and ->stop() only change a software flag,
   and the debug registers are written from ->add(). Nor can perf core
   tell which events were running: PERF_HES_STOPPED is maintained by
   each driver, and some do not use it, for example the cstate and msr
   PMUs.

 - perf core does not know what was lost. Drivers cache register values
   to avoid writing them again, for example the Intel PT output and
   address filter MSRs, and the adaptive PEBS data configuration MSR
   (MSR_PEBS_DATA_CFG). A register whose cached value still matches is
   not written when an event is scheduled back in. Drivers also have
   state that belongs to no event, for example the DS area or the IBS
   APIC setup. So the driver has to take part anyway.

 - syscore ops do not suit every PMU. As above, they are too late for a
   device that its driver has already powered down. They are also not
   called for CPU idle states, which arm_pmu and the RISC-V SBI PMU
   handle with the same code as system suspend (see below).

 - Software events are affected. A software event that is in a group
   with hardware events is scheduled out with its group, so it counts
   and records nothing on that CPU between syscore suspend and resume.

 Leaving it to the PMU driver avoids those problems:

 - The driver knows what state its hardware loses, and which cached
   values to invalidate.

 - The driver can use the hook that suits its hardware: syscore ops,
   CPU PM notifiers, or its device's own PM callbacks.

 - The driver knows what its own ->stop() and ->start() do, and what
   states its events can be in, so it can stop and restart exactly the
   events that need it, however they are grouped.

 - Only that PMU is affected. Other PMUs, software events and other
   architectures behave as before.

 - Each driver's fix can carry its own Fixes tag.

 It is also what is done already. arm_pmu, the RISC-V SBI PMU and the
 StarFive StarLink PMU stop and reload their counters from CPU PM
 notifiers, and CoreSight saves and restores its state from one. Those
 notifiers are called for CPU idle states and, via syscore ops, for
 system suspend. i915 updates its PMU when the GT is parked and
 unparked. On x86, as Peter noted, IBS redoes its APIC setup from
 syscore ops, and restore_processor_state() calls into the Intel PMU
 driver to restore the DS area.

 This series does the same for Intel PT only. Other x86 PMUs, such as
 PEBS and BTS, are left for later, for two reasons. The series is
 already quite big and almost entirely Intel PT. And the approach has
 not been agreed yet, so it seems better to agree it for Intel PT first,
 and then do the same for the others.

AI disclosure: all issues addressed by this series were identified using
AI assistance, and AI was also used in development of the patches.  All
of the issues were reproduced, in some cases with instrumentation to
artificially widen race windows, and then tested again with the fix.


Adrian Hunter (14):
      irq_work: Re-raise pending irq_work after system resume
      perf/x86/intel/pt: Stop tracing if VMXON has not yet happened
      perf/x86/intel/pt: Always clear TraceEn in pt_config_stop()
      perf/x86/intel/pt: Do not enable tracing for a stopped event
      perf/x86/intel/pt: Do not restore tracing after VMXOFF if it was stopped
      perf/x86/intel/pt: Fix throttle NMI racing with event start and stop
      perf/x86/intel/pt: Zero-fill AUX samples with no AUX transaction open
      perf/x86/intel/pt: Zero-fill AUX samples from full-trace buffers
      perf/x86/intel/pt: Fix AUX sample NMI racing with event start and stop
      perf/x86/intel: Add perf_restore_processor_state()
      perf/x86/intel/pt: Cache address filter MSRs in u64 arrays
      perf/x86/intel/pt: Reset stale MSR state on CPU start and resume
      perf/x86/intel/pt: Stop and restart the event across syscore suspend
      perf/core: Stop task events at reboot

 arch/x86/events/intel/core.c      |  13 +++
 arch/x86/events/intel/pt.c        | 237 +++++++++++++++++++++++++++++++++-----
 arch/x86/events/intel/pt.h        |  10 +-
 arch/x86/events/perf_event.h      |   4 +
 arch/x86/include/asm/perf_event.h |   3 +
 arch/x86/power/cpu.c              |   3 +-
 drivers/base/syscore.c            |  10 ++
 include/linux/irq_work.h          |   2 +
 include/linux/perf_event.h        |   6 -
 kernel/events/core.c              |  28 +++++
 kernel/irq_work.c                 |  12 ++
 11 files changed, 288 insertions(+), 40 deletions(-)

base-commit: 7e22d14989b09b4db1f8dcc137c3a2c050be9301


Regards
Adrian
