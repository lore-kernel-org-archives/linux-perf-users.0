Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498526;
	b=XlL3SL6t7MbRXjWmqC/CcTid+U4CVx+oIZCmQv3YxRG47HFRiYT6WVnPmGwgpK0ee/lZ
	 nUYpfpEjjMtFWi08ASrW65dXgaBN7M1oRDYAYq0lo4CgtvpHLZnhDxmDTfLKDEH10CMh7
	 EZOEl0140OFF+PUPlYNOsHO8yHyFk7Is5bk+UNfex/4js2DkPOdKUO4dZ393+T6ty1Jty
	 QhsQnj27pKGpnsgsUifZVIJG2R8LJpWGNk6PWE6hGOyhuv7rGT+AdpaK5DW+4vYtl/O8S
	 YDcUJKsU+MXPHRzfhfvCqnTUMC3KWdggd4X2PTACsiROGZSN6zCmbcEyHBvoJt4E0KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498526;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=07NOUB4IDqIiX/qzzsUJD7u1x36MMTNPHW6uZHdRIUw=;
	b=hP67jBsjADxiQbKKLkjb6TmAeywXY4XwdX0z3ADutp7E/AsfVyBYiToCS6Q6ODaY4Pjb
	 ty6TRpe2Zj0mzRT04XuSP77D6UVOnzlMtH39MI3Y8y+3u36xooWMQn5h3WE/fpriCukWZ
	 wC5fwf2TQ5C56cO+b8i97/64pUl9jfAPBVK5/REkAnBRDBBPdcSyCk9AXlDPJ9DxsfQg4
	 TRZ94BppUU/r/HWrZeEUXM7jzFAzqNWGfpAF82uN87+5Q0myOZblpq3s5+2JABRU7fcvi
	 V0MifunMMNNLpoLJDrF4fu/BrmFwx3z6Mwm9FShfsNm1SK+vry7RWzZdBaRzF2Pwobw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3379A606A683
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3379A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso15914175ad.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 14:55:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498524; x=1799103324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07NOUB4IDqIiX/qzzsUJD7u1x36MMTNPHW6uZHdRIUw=;
        b=23v6JTGsXmjtulElkJu3PvurD5hJn4wRgj9JMFLgIgnVL/HTLF4HQJ8BCc3g8DgTNv
         DjrPdhsHq+ufxuOoxkPRWxmqs6265H+Cxg8S6BabWTE84veUX5dC9rI44krM8xM4UvMZ
         DAmrM/SJrlSBRsuMejLX1maCcvFDsNeKHD96GFFDItmZoOZ86KccnjPGmmegbTJNkAdA
         qUevHiDxn9886SyULakpp0210I5qNUH7rMpTzOZNu9SmEpxiPGeD4ECk/rPzzF1pLgQw
         FkkOZj8qq00KDpFM2h06/Yj67DxwHbucnC6WiJQl/+3xTA0JE9A4m+E2e3X7JpAuxUkU
         4VQQ==
X-Forwarded-Encrypted: i=1; AL+hErEMr4bQKkrONP8EBUYzxkmDgccxMi98hHzBouDhw2aZDo0rDE8epilPdyvAJRoxrX9CpwxiHV5ZpiwU1iIflReI@vger.kernel.org
X-Gm-Message-State: AB4q+uEf00bWAVpZXAf4E+/Jc0kpNUWZDH8lVZ4vCPP1vlLhM0lcTcyX
	CoNjAt4/nbXEStQCmdXNUY71v6QXYcy/Opvteqw5dmVaZr/C041u9gUq
X-Gm-Gg: AZFdTZf0sIs6IgWwaD5iJbN/MNR9vI78PZu7rs4IL8doeV68G5gRs2/urKgwnT3AwfS
	+fWixWllmIoOlwsrRKVG1idwIiDUCVy8SiunwVF/UyfWdE6TB2fPZIzs5VVKuqJ70Y5+Lf/+x9Q
	mO9w8pbT5NSYguf55buDxdaNh/88FRgvfUk2KFQth60iNDYqx6bklb/ZbPWsAv21KblczyhEmqe
	mN+fpDUjmC3VX9axx0XhXpDzlk2C9PoPcvwNtJlUIu8iYtfexjceNEAcylpp0+9tK4hjJdsbW/M
	Gh/qfsgIBZk3MIY+/PGJsON0vLAN8/rNHwEDKW1tsw8yTqXpQelv4Fh/fpEckzye9qaE6VZ2EuE
	iYxVEFYQYxrcAOeIDgAaXwtJCNFrN85Yzvl5BRk86wHkp9LFHvPiW5sB1ksWla4pSAY5pFQgH1Y
	LGoSLoIxKG/tG4ca7zjDw8VIkPGLjOp7zc7Po3hqXL0adDKKDzS+E5+Kmvcs40lunkwzn/geFwJ
	iharQV5K+N8UdSjHKbM4XT5TuvyWI3GaxM+RJbHEdHIpOokm24S5PX4FLMY0+Pfnv9gmSBw/vh6
	uZHCTTOLXPHpe+YkVCFughslVH+NOqRqYBYp1vTdRY5BmdWhSRwgCWjGrOjoBVemltCKRcxYV80
	B
X-Received: by 2002:a17:903:41c3:b0:2f5:9ff9:5c53 with SMTP id d9443c01a7336-2f7722fed95mr167266365ad.31.1798498523961;
        Mon, 28 Dec 2026 14:55:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:55:23 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v3 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Tue, 29 Dec 2026 06:55:05 +0800
Message-Id: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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

On arm64 servers running Linux mainline (v7.4-20045-ga79543c10b20, commit
a79543c10b20) with the Buddy hardlockup detector, SDEI cross-CPU NMI
service (drivers/firmware/arm/sdei_nmi.c), and SBSA GWDT resume WOR
restoration (commit 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on
resume")), several structural blind spots and lifecycle gaps remain:

  - Touch livelocks: IRQ-disabled loops calling touch_nmi_watchdog()
    can blind the hardlockup detector indefinitely.
  - Virtualized guests: arm64 lacks kvm_check_and_clear_guest_paused()
    and can emit false-positive lockups after host steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context, and isolated nohz_full cores lack a zero-jitter
    external heartbeat watchdog.

This v3 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 11
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Changes in v3 (addressing Sashiko v2 review feedback and multi-domain audit):
  - Patch 1: Track per-CPU watchdog_hardlockup_touch_exhausted and charge
    intermittent hrtimer_interrupts_missed against the touch budget (with
    signed-to-unsigned clamping on raw_missed > 0) so runtime budget
    increases take effect cleanly without overflow/underflow; pair
    smp_load_acquire() / smp_store_release() on
    watchdog_hardlockup_buddy_grace across buddy CPU hotplug handoff and
    wrap cross-CPU accesses to hrtimer_interrupts_saved,
    hrtimer_interrupts_missed, and watchdog_hardlockup_warned in
    READ_ONCE()/WRITE_ONCE().
  - Patch 2: Provide standalone arch/arm64/include/uapi/asm/kvm_para.h
    without defining _ASM_GENERIC_KVM_PARA_H; gate
    kvm_check_and_clear_guest_paused() strictly on pv_time_active and
    stolen_time_region->kaddr so Xen arm64 guests (!pv_time_active) do
    not misclassify vCPU offline duration as a host pause burst; bracket
    per-CPU stolen-time baseline initialization/reset around reg->kaddr
    publication/unpublication under local_irq_save(); accumulate
    consecutive >75% steal intervals up to thresh_ns while rejecting
    sustained moderate overcommit; call rcu_cpu_stall_reset() alongside
    local per-CPU watchdog touches to satisfy check_cpu_stall()'s
    pre-call jiffies_stall cmpxchg contract and cross-caller steal-delta
    consumption while omitting unrelated global clocksource and
    hung-task resets.
  - Patch 3: Embed per-device wdd->panic_nb on panic_notifier_list
    (registered at the end of ___watchdog_register_device() and
    unregistered in __watchdog_unregister_device()) for safe
    CONFIG_WATCHDOG_CORE=m / driver module unload; clear WDOG_ACTIVE on
    successful atomic panic stop without invoking tracepoints in atomic
    panic context or altering watchdog_start(), and drop redundant
    pr_fmt prefix.
  - Patch 4: Measure elapsed stall seconds from ktime_get() rather than
    summing timeout intervals; clamp timeout_sec to MAX_JIFFY_OFFSET / HZ
    in unsigned long; record st->active_state in cpuhp_invoke_callback()
    so wedged bringup/teardown callbacks report the active step; dump
    idle_thread_get(cpu) (with a separate 3-attempt cap) when
    !cpu_online(cpu) during offline teardown stalls.
  - Patch 5: Maintain armpmu->irq_is_nmi via armpmu_update_irq_nmi()
    across armpmu_register(), arm_pmu_acpi_associate_pmu_cpu(), and
    armpmu_free_irq() so ACPI systems (where struct arm_pmu is allocated
    after IRQ parsing) neither dereference NULL *armpmu nor leave
    irq_is_nmi unset; require at least 2 GP counters when redirecting
    64-bit cycle events to chained counters on pre-FEAT_PMUv3p5 PMUs and
    reject 64-bit direct user-read (rdpmc) cycle events that cannot be
    chained; keep PMCCNTR_EL0 reserved across
    lockup_detector_reconfigure() and CPUHP_AP_PERF_ONLINE..
    CPUHP_AP_WATCHDOG_ONLINE windows, cover nmi_watchdog=r11 and
    fallback_wd_hw_attr, and resolve raw_smp_processor_id() for
    task-bound (cpu == -1) events scheduled onto isolated CPUs outside
    watchdog_cpumask.
  - Patch 6: Drop the illegal-WFI heuristic classifier and keep concise
    remote (idle_cpu=%d, tick_stopped=%d) context; eliminate preemptible
    housekeeping_any_cpu() calls and replace WQ_UNBOUND delayed_work
    with an on-demand 1 Hz DEFINE_TIMER(watchdog_nohz_mon_timer) pinned
    via add_timer_on() onto an online non-monitored housekeeping CPU
    (migrating off newly registered or offlining CPUs) paired with
    DECLARE_WORK(watchdog_nohz_mon_work) on per-CPU system_long_wq;
    serialize all (sysctl_watchdog_nohz_thresh, watchdog_nohz_hb_mask,
    watchdog_nohz_mon_armed) transitions under raw_spinlock_t
    watchdog_nohz_mask_lock; use unsigned long heartbeat counters and
    export watchdog_nohz_heartbeat_is_registered() and
    watchdog_nohz_heartbeat_thresh().
  - Patch 7: Remove debugfs watchdog_bench microbenchmark code from KUnit
    (keeping 11 focused KUnit unit/white-box tests using
    VISIBLE_IF_KUNIT / EXPORT_SYMBOL_IF_KUNIT with depends on
    WATCHDOG_CORE || !WATCHDOG_CORE); mask both PSTATE.I and PSTATE.F
    (msr daifset, #3) in HARDLOCKUP_DAIF and HARDLOCKUP_WFI on arm64
    (reporting XFAIL on non-arm64); serialize CPUHP_AP_STALL via
    lkdtm_cpuhp_stall_lock and guard NOHZ_HB_STALL against pre-existing
    registrations.

Changes in v2 (addressing Sashiko v1 review feedback):
  - Patch 1: Default watchdog_touch_budget to 0 (opt-in) to preserve
    the legacy touch_nmi_watchdog() contract; scale the budget by
    watchdog_hardlockup_miss_thresh so buddy and perf modes align;
    avoid 3x hardlockup_count inflation after exhaustion; clear
    watchdog_hardlockup_warned on touch recovery/grace handoff; remove
    remote touch_consec write race; pass sampled hrint to update_reset;
    use SYSCTL_ONE_HUNDRED.
  - Patch 2: Provide arch/arm64/include/uapi/asm/kvm_para.h instead of
    generic-y wrapper; guard with CONFIG_PARAVIRT; call
    paravirt_steal_clock(); initialize/reset per-CPU steal baseline at
    CPU online/down_prepare under local_irq_save(); require high steal
    burst ratio (overflow-safe) so moderate overcommit does not mask
    real stalls.
  - Patch 3: Separate WDOG_ATOMIC_PANIC_STOP from WDOG_STOP_ON_PANIC so
    watchdog.stop_on_panic=1 never invokes sleeping/locking ops->stop()
    callbacks; register panic_nb at priority INT_MAX; log effective
    WDOG_STOP_ON_PANIC status in sbsa_gwdt_probe().
  - Patch 4: Re-read cpuhp_ap_timeout inside the loop with overflow-safe
    clamping; guard trigger_single_cpu_backtrace() on cpu_online(cpu)
    and cap retries to 3; also dump st->thread via sched_show_task();
    annotate st->state read with data_race().
  - Patch 5: Make reserve_cycle_for_watchdog read-only (0444); gate on
    NMI delivery capability and presence of GP counters; use
    !is_default_overflow_handler() and permit PERF_TYPE_RAW cycles
    (nmi_watchdog=r11).
  - Patch 6: Decouple nohz_full heartbeat monitoring from
    watchdog_timer_fn() and CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
    into an on-demand 1 Hz monitor under CONFIG_LOCKUP_DETECTOR running
    in process context; track registered CPUs in a hotplug-gated cpumask
    with unified lock ordering; use per-CPU WRITE_ONCE() instead of
    atomic64_inc(); guard KUnit-only helpers with
    #if IS_ENABLED(CONFIG_KUNIT); add proc_watchdog_nohz_thresh().
  - Patch 7: Update KUnit tests for overcommit, atomic-stop, and raw
    watchdog cycle event checks.

Architecture compatibility:
  - Baseline: complies with the arm64 single-image model and runs on
    ARMv8.0-A and later without compile-time architecture version gates.
  - FEAT_PMUv3p5 (ARMv8.5+): arm_pmuv3 probes 64-bit counter support at
    runtime via armv8pmu_has_long_event(). On pre-ARMv8.5 PMUs, standard
    CPU_CYCLES events fall back to GP counters (requiring >= 2 GP
    counters for 64-bit chained counters) while 64-bit direct user-read
    (rdpmc) cycle events return -EOPNOTSUPP/-EAGAIN rather than
    truncating; arm_pmuv3.reserve_cycle_for_watchdog=0 restores the
    legacy PMCCNTR_EL0 allocation policy if needed.
  - PV_TIME_ST / firmware / GIC: kvm_check_and_clear_guest_paused()
    short-circuits via static_branch_unlikely(&paravirt_steal_enabled)
    and pv_time_active on bare metal or hypervisors without SMCCC
    PV_TIME_ST (such as Xen). GICv3 Pseudo-NMI, EL3 SDEI v1.0, and SBSA
    GWDT are probed/enabled on demand and do not block platforms lacking
    them.

Testing:
  - Build: 5-matrix arm64 cross-compile with KCFLAGS="-Werror" passed
    cleanly across (1) Buddy + KUnit + ACPI + PREEMPT + DEBUG_PREEMPT
    full Image/vmlinux, (2) Perf NMI + KUnit + ACPI + PREEMPT +
    DEBUG_PREEMPT full Image, (3) SOFTLOCKUP_DETECTOR=n + KUNIT=n +
    SYSCTL=n, (4) LOCKUP_DETECTOR=n + PARAVIRT=y + ARM_PMUV3=y + ACPI=y,
    and (5) full arm64 defconfig.
  - KUnit: watchdog-hardlockup-debug suite passed 11/11 on QEMU arm64
    under CONFIG_DEBUG_PREEMPT=y (pass:11 fail:0 skip:0 total:11).
  - Fault injection: 12 live QEMU arm64 EL3/SDEI/SBSA-GWDT scenarios
    (13/13 total runs with KUnit, zero DEBUG_PREEMPT or atomic warnings)
    verified WFI idle/tick diagnostics, no-pseudo-NMI buddy+SDEI,
    nmi_watchdog=0 sysrq/GWDT, nohz_full=2-3 heartbeat stall detection
    & clean unregistration, PMU pinned-buddy & perf PMCCNTR_EL0
    reservation, early-boot GWDT handoff, cpuhp AP stall task dump +
    NMI backtrace, s2idle suspend/resume GWDT, panic stop_on_panic +
    ramoops persistence, touch-budget exhaustion & budget=0 negative
    control, DAIF PSTATE.I/F SDEI penetration, and all-CPU freeze
    WS0/EL3 FIQ/BERT recovery.
  - Static checks: scripts/checkpatch.pl --strict (ignoring
    FILE_PATH_CHANGES) passed on all 7 commits with 0 errors,
    0 warnings, 0 checks; scripts/kernel-doc -none reported 0 warnings.

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  48 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  33 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 +
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |  11 +
 arch/arm64/kernel/paravirt.c                  | 168 ++++-
 drivers/misc/lkdtm/bugs.c                     | 139 ++++
 drivers/perf/arm_pmu.c                        |  39 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      |  69 +-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  76 +++
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  52 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 129 +++-
 kernel/watchdog.c                             | 634 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 452 +++++++++++++
 kernel/watchdog_perf.c                        |  62 ++
 lib/Kconfig.debug                             |  15 +
 25 files changed, 1982 insertions(+), 57 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0

