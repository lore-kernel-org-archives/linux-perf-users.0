Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442910;
	b=vjRlEvLGIcl3B8QXBDfwME6TkoXCKpmtfC7BeTwz4g0Wr9PoWLblN43B/zcqCFNlXoGu
	 mD3Y6zygxti9LQ6wd+aO6NuLuOrSAsn61qxKfuxeMBCU+I7hVGCmM5aURA83yFSxoi6bN
	 SHz9EyhvgvgXm7oqWqMqUj9332EKG5LIpZxvOk+C98KUwbwohie4/CYo5t9BFgOTXm9ZN
	 ZTJMvkpsZXc2MugViDeloT/GX+yYqiV3xjed3QYHX7nxMxPAbU4I7cM13pg5KjGzP0ZAq
	 qxJbbLfINZD7LC4nz0RMdoeUNluIUZ7HUZlXMjRfeAskLr7G/AHZtc/MJZlo770BH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442910;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=d2hwEvwGC1HJtxOdcCqPeKqLTLa+4CPk3OfaV7f4qao=;
	b=tFzLXyHQDkAAC2id0sdtyGSZK3BvFDhJKQqUaHjqqz8+iNmg+HmXuYBC8vs+9dHP63E9
	 EPLajo8bWNt+UZjt/HB8PeA7/Tv+aai+xztc3I4xC9FwZRZF+xUNtzxnq2IQVnd886gws
	 n2c5dtG4I0OSbtpibY+dGFL81I9KErUtMfhNe3oPEw89GPRaVIoq30XvMY/5CF2WeemHC
	 HpuqBTN9zfCbJuv8fUOSn3etIWWhHhM3W1X+aWLuzjneBV6VoH4aOI3mtAAcEFs7nFdj4
	 FI3KHMnRI/+mfFyGlP+cbL31iHBlpbVilhdVmDUZ5iwwvfyXKrytbzHVXTGXcvVPCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JZFMmSEz;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18894606A329;
	Wed, 16 Dec 2026 17:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18894606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JZFMmSEz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442910; x=1828978910;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d2hwEvwGC1HJtxOdcCqPeKqLTLa+4CPk3OfaV7f4qao=;
  b=JZFMmSEztVy2b4URRIQZkkBOmbSSXHU7qkdkeY9PNmXWG17CkAqhc1I0
   +FObNViOg44VVK1SjmdCmFE7ZK9NQLU/aEq+fln7G9BSnscm0gDJR702U
   5vUNh9uZ50CNT6m2A+OlJd4+RwNVQjcwq6LweyYclgWeqr/GPlY3giXfU
   RqsNynK6apHrm9aaihvUsW5z7Zp7vaB7Vt+Fugn9IMkYP0N5lvIDBIRqX
   4QZoUhpQ76TQCOr3eDOA6Y9VMYulAQGrCLrrC24hCgM6X0r5qnIQgN1ur
   hZnAuzpWQVUrsf63akUGVxcTW0Yc7Jqlnd9rRsDwOmesnskNo6H/rayfP
   g==;
X-CSE-ConnectionGUID: IdAGaPnQRh+m1XqHRlth0w==
X-CSE-MsgGUID: IVHiu7HNSIKaVKhAGBDdaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551329"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551329"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:49 -0800
X-CSE-ConnectionGUID: RiQZNwzzRdy9PTeU047k6w==
X-CSE-MsgGUID: FCwlQ5QHTTOanHdkvJOtyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517341"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:43 -0800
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
Subject: [PATCH V2 13/14] perf/x86/intel/pt: Stop and restart the event across syscore suspend
Date: Wed, 16 Dec 2026 19:39:57 +0200
Message-ID: <20261216173958.102826-14-adrian.hunter@intel.com>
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

For S3, hibernation and kexec jump, all CPUs except one are taken
offline, which stops their events.  The CPU that stays online keeps its
Intel PT event active, even though its Intel PT MSRs may be reset when
power is removed, or left set by the boot kernel on hibernation restore.
Tracing has then stopped without the driver knowing.

The driver can later restart tracing by setting TraceEn without
reprogramming the output MSRs, so with IA32_RTIT_OUTPUT_BASE at its
reset value of 0.  Depending on the output mode, Intel PT then writes
trace data to page 0, or to wherever the entries of a ToPA table read
from page 0 point, corrupting physical memory.

The paths that restart tracing that way are:

 - pt_event_start() with PERF_EF_RESUME
 - the restart in pt_event_snapshot_aux()
 - intel_pt_handle_vmx() after VMXOFF
 - the unthrottle of a snapshot-mode event

pt_event_stop() and pt_event_snapshot_aux() also compute the AUX head
from the reset output MSRs.

perf_restore_processor_state() invalidates the cached MSR values, so a
full pt_event_start() would reprogram the MSRs, but nothing restarts the
event.

Add syscore ops, which run on the CPU that stays online, with interrupts
disabled, late in suspend and early in resume.  Before suspend, stop the
event with PERF_EF_UPDATE while the hardware state is still valid, so
that the trace so far is kept.  On resume, start it again, which
reprograms the MSRs from software state.

The rest of this message covers design choices and side effects.

Throttled snapshot-mode event:
A throttled snapshot-mode event is stopped, but still has its AUX
transaction open.  If the transaction stayed open across suspend, the
unthrottle would restart tracing via pt_config_enable(), without
reprogramming the output MSRs.  So end the transaction at suspend.  The
unthrottle then does a full start, which reprograms them.

Ordering against perf_restore_processor_state():
S3, hibernation and kexec jump all call save_processor_state() and
restore_processor_state() between syscore_suspend() and
syscore_resume(), so the restart comes after
perf_restore_processor_state() has invalidated the cached MSR values.

Ordering against the local APIC, TDX and KVM:
Register the ops from pt_init(), an arch_initcall.  Syscore suspend
callbacks run in reverse registration order and resume callbacks in
order, so this suspends before, and resumes after, the local APIC
(core_initcall, restores LVTPC).  TDX (subsys_initcall) and KVM (at run
time) register later, so their VMXOFF comes before the stop, and their
VMXON after the restart.

NMIs while the event is stopped:
They do nothing, as after any other stop.  pt_event_stop() clears
handle_nmi, pause_allowed, resume_allowed and snapshot_allowed, and with
no AUX transaction open, an AUX sample is zero-filled.  A pause or resume
meanwhile still updates aux_paused, which pt_config_start() honours when
the event is restarted.

irq_work:
Ending the AUX transaction can queue irq_work, for a wakeup or for a
deferred disable.  Its self-IPI does not survive S3 or hibernation
restore, but syscore_resume() raises it again afterwards with
irq_work_resend(), added by "irq_work: Re-raise pending irq_work after
system resume".  A deferred disable is then processed after the restart,
as it would be without suspend.

kexec jump and hibernation restore:
This also stops the CPU that stays online from tracing the other kernel
during a kexec jump.  A Linux kernel would otherwise find TraceEn set at
boot and not use Intel PT.  Likewise, on hibernation restore, an event of
the boot kernel is stopped before swsusp_arch_resume() copies the image
into place, so trace data cannot be written over the restored image.

s2idle:
Not affected.  s2idle does not run syscore ops, and does not lose PMU
state.

Example showing page 0 corruption with S3:

 After S3, Intel PT event may unthrottle which restarts the trace
 without amending the configuration - but IA32_RTIT_OUTPUT_BASE is 0.

 # cat /sys/power/mem_sleep
 s2idle [deep]
 # dd if=/dev/mem bs=4096 count=1 | od -t x1 -A x
 000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 *
 001000
 # perf record -C 0 --aux-sample -c10000 -e '{intel_pt//,cycles}' -- rtcwake -m mem -s 10
 rtcwake: wakeup from "mem" using /dev/rtc0 at Mon Oct 26 19:17:35 2026
 [ perf record: Woken up 6 times to write data ]
 [ perf record: Captured and wrote 2.781 MB perf.data ]
 # dd if=/dev/mem bs=4096 count=2 | od -t x1 -A x
 000000 bc 9c 1e 59 1e 22 59 1f 08 59 20 06 4d 20 c4 97
 000010 96 06 4d b0 9f 56 96 59 21 18 5d 8b c3 5f 96 01
 000020 53 8a 77 73 59 11 6d 80 00 20 96 ff ff 02 43 00
 000030 30 88 00 00 00 e0 90 80 04 59 12 e0 8c 59 13 de
 ...

Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 55 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 54 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 41ef215ca4cb..9e1311828ae9 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -18,6 +18,7 @@
 #include <linux/slab.h>
 #include <linux/device.h>
 #include <linux/kvm_types.h>
+#include <linux/syscore_ops.h>
 
 #include <asm/cpuid/api.h>
 #include <asm/perf_event.h>
@@ -1978,6 +1979,54 @@ void intel_pt_reset_cpu_state(void)
 	}
 }
 
+static struct perf_event *pt_suspended_event;
+
+/*
+ * For S3, hibernation and kexec jump, the CPU that stays online may lose its
+ * Intel PT MSRs. Stop its event while they are still valid, and start it again
+ * on resume, after perf_restore_processor_state() has invalidated the cached
+ * MSR values, so that the MSRs are reprogrammed.
+ */
+static int pt_syscore_suspend(void *data)
+{
+	struct pt *pt = this_cpu_ptr(&pt_ctx);
+	struct perf_event *event = READ_ONCE(pt->handle.event);
+
+	if (!event)
+		return 0;
+
+	/*
+	 * Restart only a running event. A throttled snapshot-mode event is
+	 * stopped but still has its AUX transaction open, so end that too, and
+	 * leave the restart to the unthrottle, which then does a full start.
+	 */
+	if (!(READ_ONCE(event->hw.state) & PERF_HES_STOPPED))
+		pt_suspended_event = event;
+
+	pt_event_stop(event, PERF_EF_UPDATE);
+
+	return 0;
+}
+
+static void pt_syscore_resume(void *data)
+{
+	struct perf_event *event = pt_suspended_event;
+
+	pt_suspended_event = NULL;
+
+	if (event)
+		pt_event_start(event, 0);
+}
+
+static const struct syscore_ops pt_syscore_ops = {
+	.suspend	= pm_sleep_ptr(pt_syscore_suspend),
+	.resume		= pm_sleep_ptr(pt_syscore_resume),
+};
+
+static struct syscore pt_syscore = {
+	.ops = &pt_syscore_ops,
+};
+
 int is_intel_pt_event(struct perf_event *event)
 {
 	return event->pmu == &pt_pmu.pmu;
@@ -2041,7 +2090,11 @@ static __init int pt_init(void)
 		intel_pt_validate_hw_cap(PT_CAP_num_address_ranges);
 
 	ret = perf_pmu_register(&pt_pmu.pmu, "intel_pt", -1);
+	if (ret)
+		return ret;
 
-	return ret;
+	register_syscore(&pt_syscore);
+
+	return 0;
 }
 arch_initcall(pt_init);
-- 
2.53.0

