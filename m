Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442905;
	b=t5MLRVMZTnfNAFWKSepz9vXt2mNFMFwUgnR1BBK7SV5UvqTX1VVLSPBarv2Qu6XZrRt4
	 qrBn4mfB1Ml950u0NjcYoCn5Zp+XgCCJxjfcisRyALXNIlDnUKx1JNnroH7wqOfpMVW1J
	 dS+XhqIV1s74RF0H4eTp0lXW+r88HJgz+gsByWAy6Wp0nct8t/qndceB8f+8/rc2V/Dtt
	 zyZke9x4+qq+UPm8K2+EBiYyBYc2OAPFdWLc6Ik3m1kSTaocQNCw5+ZwQFznKpzyUSOhY
	 zPlRUK7yPIr7JUu3BY6qfashD8Vb9ORtG8yHDU4D2vGgEdm3oDDzp2kH0hFHk2yLX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=yT4R4ihQnbD5czuoRqoa9DELnWOiZLTxI590+nnhjrw=;
	b=nTXI7y9xnrHxrSeuSnXUCKcxYD69DkzOMUm21ysOhLdmFB9nZWeL2PcPjzzQRylm4D/l
	 63N0//aqvAU6UvTRhEWtAAMPRTlZofBlB0zLGJsGZqmblaRpF1r2WxBHSRyTwEC2POBun
	 +KZmuzh/OUTtyfNKkmJomo9YUUfVkniGjnOAiSZNxb0WCxZLmTVax0IgILtqrePh41TK1
	 a4CFgVoDetHh43X2i+WRnA7o4AuhcpzJzETJFmplM3OeSdNWdtXAQhD2tKLZ0HhjzQSkI
	 xk7IckTEvxRGcy5O325kBpPwa22QWwJ6DpKxiXSRMGXWOUup3etJvGsE/IXbj+PWczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RQjb3aQt;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35584606A320;
	Wed, 16 Dec 2026 17:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35584606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RQjb3aQt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442903; x=1828978903;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yT4R4ihQnbD5czuoRqoa9DELnWOiZLTxI590+nnhjrw=;
  b=RQjb3aQtrSrVfETzysOOsyh6zFDmHlphr9WT/NCQfB3/f7OKhkx+2iQS
   HHfI4dc1Gkqn9YcAGAwGE0bqjYvEDkwtkROeqhJnXZ1D/2QRtr/cYqWhq
   LmkizYAVk7plGoxf3dDSEqdwVNCLvbvMqHHv1WDWAB1hxlZ/4CG07H+4v
   5I7Qq0EnGyh9RwVahroJ5/42fK6MxwPds3J7B/iVE1em5dsyVobiRTTZF
   /8CugXDdCyuEVlGH6u1b/h9mXD9NPPOqbKXCtNaLACmg0UvwExb8bPPnA
   nSrj3U9+ifJSfa3ckQfA4z+rtw5pgW8t36N9GwtH4RHzwmNEnWX2iEA7w
   Q==;
X-CSE-ConnectionGUID: nQ1QsIMiR4+UBH0u7thVfQ==
X-CSE-MsgGUID: AcH6dxUQROiY/7JtJ/Nabw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551306"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551306"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:42 -0800
X-CSE-ConnectionGUID: gd/UCkFKQu6rWTQiBd7lLg==
X-CSE-MsgGUID: E13lKcctRYSMAV7yGdiq7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517301"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:36 -0800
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
Subject: [PATCH V2 12/14] perf/x86/intel/pt: Reset stale MSR state on CPU start and resume
Date: Wed, 16 Dec 2026 19:39:56 +0200
Message-ID: <20261216173958.102826-13-adrian.hunter@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216173958.102826-1-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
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

The Intel PT driver caches the last values written to
IA32_RTIT_OUTPUT_BASE, IA32_RTIT_OUTPUT_MASK_PTRS and
IA32_RTIT_ADDRn_A/B, and skips a WRMSR when the value has not changed.
However, the cached values are not invalidated when the MSRs change
outside the driver's control:

 - After S3, hibernation, or similar events, the MSRs
   may be reset while the cached copies keep their old values.

 - After warm reboot, kexec or kdump, the MSRs may keep values from a
   previous kernel while the cached copies start at zero.

In either case, the cached state no longer matches the hardware state,
and the driver can wrongly skip WRMSRs that must be issued.

In particular, after resume the driver can restart tracing with
OUTPUT_BASE left at its reset value of 0.  Depending on the output mode,
this may cause Intel PT to write trace data to unintended physical
addresses (typically page 0) and corrupt arbitrary physical memory,
including kernel memory or MMIO.

IA32_RTIT_STATUS can be stale too.  It can keep Error or Stopped bits
from a previous kernel.  The driver clears STATUS on an event's first
start, and clears those bits whenever it updates the AUX buffer, but
neither happens when an event that was first started on another CPU
starts tracing on this one.  Until the first update on this CPU, stale
bits can suppress packet generation and stop a paused event from
resuming, and that update then reports a stale Error bit as a spurious
"ToPA ERROR".

Add intel_pt_reset_cpu_state() to invalidate all cached PT MSR values
and clear stale STATUS bits.  Call it from:

 - intel_pmu_cpu_starting(), so that PT state is reinitialized whenever
   a CPU comes online

 - perf_restore_processor_state(), to handle the boot CPU which, unlike
   the other CPUs, is not hotplugged across suspend

Mark a cached value invalid with PT_MSR_INVALID, which is BIT_ULL(63),
because that is not a valid value for any of the affected PT MSRs.

Notes:

 - intel_pmu_cpu_starting() runs provided x86 PMU initialization
   succeeded, which it does on any CPU with Intel PT unless the PMU is
   broken or, in a guest, not virtualized.

 - An event that remains active on the boot CPU across S3 or hibernation
   is not addressed here.

Example showing page 0 corruption with S3:

 After S3, when Intel PT is scheduled back in, the MSRs match the
 saved values, so are not updated, but IA32_RTIT_OUTPUT_BASE is 0.

 # cat /sys/power/mem_sleep
 s2idle [deep]
 # dd if=/dev/mem bs=4096 count=1 | od -t x1 -A x
 1+0 records in
 1+0 records out
 4096 bytes (4.1 kB, 4.0 KiB) copied, 0.000237849 s, 4.1 MB/s
 000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 *
 001000
 # perf record -e intel_pt// -- rtcwake -m mem -s 10
 rtcwake: wakeup from "mem" using /dev/rtc0 at Mon Oct 26 18:04:26 2026
 [ perf record: Woken up 1 times to write data ]
 [ perf record: Captured and wrote 5.343 MB perf.data ]
 # dd if=/dev/mem bs=4096 count=1 | od -t x1 -A x
 1+0 records in
 1+0 records out
 4096 bytes (4.1 kB, 4.0 KiB) copied, 0.000236374 s, 4.1 MB/s
 000000 80 d2 06 59 03 b2 c8 dc be ae ce c0 ec 82 b4 0c
 000010 59 04 82 9a c0 e8 84 cc e6 92 b8 fc de 04 59 05
 000020 bc 86 b0 8a d4 82 b4 c0 ac d0 8a d4 82 b4 c0 59
 000030 06 ac d0 8a d4 82 b4 c0 ac 34 59 07 82 b4 c0 ac
 ...

Fixes: 295c52ee1485 ("perf/x86/intel/pt: Prevent redundant WRMSRs")
Fixes: eadf48cab4b6 ("perf/x86/intel/pt: Add support for address range filtering in PT")
Fixes: 9a6694cfa239 ("perf/x86/intel/pt: Do not force sync packets on every schedule-in")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org # rdmsrq() needs adjustments for <= 7.4
---
 arch/x86/events/intel/core.c |  3 +++
 arch/x86/events/intel/pt.c   | 26 ++++++++++++++++++++++++++
 arch/x86/events/perf_event.h |  2 ++
 3 files changed, 31 insertions(+)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index c7c1bda59146..97759a8b2e8f 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -6494,6 +6494,8 @@ static void intel_pmu_cpu_starting(int cpu)
 	int core_id = topology_core_id(cpu);
 	int i;
 
+	intel_pt_reset_cpu_state();
+
 	if (is_hybrid() && !init_hybrid_pmu(cpu))
 		return;
 
@@ -6586,6 +6588,7 @@ static void intel_pmu_cpu_starting(int cpu)
 void perf_restore_processor_state(void)
 {
 	perf_restore_debug_store();
+	intel_pt_reset_cpu_state();
 }
 
 static void free_excl_cntrs(struct cpu_hw_events *cpuc)
diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 5a508b34f621..41ef215ca4cb 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1952,6 +1952,32 @@ void cpu_emergency_stop_pt(void)
 		pt_event_stop(pt->handle.event, PERF_EF_UPDATE);
 }
 
+/*
+ * Intel PT MSRs may have been reset, or left set by a previous kernel, so
+ * invalidate the cached copies and clear stale STATUS bits.
+ */
+void intel_pt_reset_cpu_state(void)
+{
+	struct pt *pt = this_cpu_ptr(&pt_ctx);
+	int i;
+
+	/* Can run before pt_init(), so check the feature bit */
+	if (!boot_cpu_has(X86_FEATURE_INTEL_PT))
+		return;
+
+	pt->output_base = PT_MSR_INVALID;
+	pt->output_mask = PT_MSR_INVALID;
+	for (i = 0; i < PT_FILTERS_NUM; i++) {
+		pt->addr_a[i] = PT_MSR_INVALID;
+		pt->addr_b[i] = PT_MSR_INVALID;
+	}
+
+	if (rdmsrq(MSR_IA32_RTIT_STATUS) & (RTIT_STATUS_ERROR | RTIT_STATUS_STOPPED)) {
+		/* Fails if a previous kernel left TraceEn set */
+		wrmsrq_safe(MSR_IA32_RTIT_STATUS, 0);
+	}
+}
+
 int is_intel_pt_event(struct perf_event *event)
 {
 	return event->pmu == &pt_pmu.pmu;
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index 9d129f97a42c..e7ddb27dccb8 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -2037,6 +2037,8 @@ int intel_pmu_setup_lbr_filter(struct perf_event *event);
 
 void intel_pt_interrupt(void);
 
+void intel_pt_reset_cpu_state(void);
+
 int intel_bts_interrupt(void);
 
 void intel_bts_enable_local(void);
-- 
2.53.0

