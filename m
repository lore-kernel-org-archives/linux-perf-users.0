Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986945;
	b=Y5lhbywy2je7rjGsHnCwNPLw/LIkzwX1zzJXH/o0yJBASYsC2TnB9kZf9cmY/RXK5gno
	 i0Lv5OIJeCueAsbwhW+zrrRu+7TlhXxFhtYtVVR/UaeaTws+0b6tXXQ2vNtUdzaHRBbKm
	 PeB5An6wnfuhPUPaenZxvX9P+2lNzVWRo2v9odnaLnDk2k4sxNIA3GWCehovjcSZT6T3K
	 0I6i4n+zmV2ZijlwMsU1tpezwAcGO2u2IW/DRLpWpgf1o4SOA4xGLPkLJSNARadbLUYpz
	 6y6qI6k4CQZ34/c8UvdJnI71ViJccdJDtlQHG7FdiwEiphOhAXptYTb0WdPYWfmkTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yJPnbfCANTmuYVB71oHwVnE71jqk+vMul1+Z2D7PPHk=;
	b=o2DXHQaW/9bm4I7Q9fCxhnNco7TmEF2gXwApeTzHRrvj7odkBfTV8lITElj5MOIPbVlN
	 lIHavRq+2/domKvsjA5+GzdYF6tVSUztuNN+HVnn25cyP0ogG6C/SCKzWlWukW6C//yBT
	 eXdF9kQatYd632XsinJmGe//DhxWCiEikmvnvMaMNkGupy9wwVVIIQmyd6vH3RBDAEMoI
	 3YQm3fc07kwSr90zTnTSvf5NLJSVS0u3aKZYoZ0Ap8AGjwRk4eW8nvIDLXF7DBxv6+2dj
	 isC7EMWpaMC6sf/VKgKj7TvBFj2wbgTJ+zdo5mNxyqQ2d23/hcWK4AaHY1ZQ0Vfah4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ3TWhyi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A4B606A32E;
	Fri, 11 Dec 2026 11:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ3TWhyi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAAA81F0093B;
	Fri, 11 Dec 2026 11:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986945;
	bh=yJPnbfCANTmuYVB71oHwVnE71jqk+vMul1+Z2D7PPHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZ3TWhyiJUAlNJU3QQJRLAqK10zCAZmAeFRTxwi8MF03K0HDold1+D7RO2NRo/TK3
	 U89onU6mnne/Ny45G/FZRrRhk7cev80COTHcI62RDQN6m39uVYaKXaQFJAyt5UdRBz
	 McITmUFymXOl5lfKKkP4HMyD5arfbI5AN76bRyCMzBPsW0ZhvW1jhFi3xq0xl2UwKI
	 eAB7/9PDhhHgCv7n1p6WPAwzdalJDRGBQaXXvVK1kLyHQeINnEcdwsZLo003jxdxLq
	 NjOiianx3bxFw6RLiMHWJzRVTeDqfQNAOOpTTrEdYQOS0mNEA/+xv/FfdDSbQqPVbh
	 cHJcdNxJMo9cQ==
Message-ID: <sashiko-outbox-263201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 04/10] RISC-V: perf: Implement supervisor counter
 delegation support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-counter_delegation-v10-4-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-4-f1cf3eba83ab@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:02:24 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] perf/riscv: sysfs format/event regresses to 0-47 on SBI v3.0
  without cdeleg
- [High] perf/riscv: delegated hpmevent CSRs not restored after
  CPU_PM_EXIT
- [High] riscv: perf: get_deleg_priv_filter_bits() allows
  perf_event_paranoid bypass
- [Medium] perf/riscv: rvpmu_cdeleg_event_map() silently strips bits
  56-62 of raw config
- [Medium] perf/riscv: rvpmu_start_overflow_mask() drops ctr_start_mask
  zero check
- [Medium] perf/riscv: rvpmu_starting_cpu() omits
  SBI_PMU_STOP_FLAG_RESET
- [Medium] perf/riscv: rvpmu_deleg_find_ctrs() un-inhibits before width
  probe
- [Medium] perf/riscv: rvpmu_deleg_find_ctrs() probes per-hart CSR while
  preemptible
- [Medium] riscv: perf: wrong SIREG5 gate and WPRI writes in
  write_deleg_hpmevent()
- [Medium] perf/riscv: rvpmu_deleg_ctr_enable_irq() skips OF clear when
  SIP_LCOFIP set
- [Medium] perf/riscv: rvpmu_device_probe() runs SBI event probe on
  delegated counters
- [Medium] perf: riscv: rvpmu_event_map() accepts firmware events
  without SBI PMU
- [Medium] perf/riscv: bad RV32 CSR_SIREG5 gating in
  write_deleg_hpmevent()
- [Low] perf/riscv: duplicate riscv_pmu_sbi_available() macro definition
--

commit 0d6fb99a983bdcd1564f4f57cc86dec8dea5d41c
Author: Atish Patra <atish.patra@linux.dev>

RISC-V: perf: Implement supervisor counter delegation support

This commit implements supervisor counter delegation (Ssccfg/Sscsrind/Smcnt=
rpmf)
support in the RISC-V PMU driver so hardware counters can be discovered,
configured, and controlled directly from S-mode while keeping SBI PMU for
firmware counters.

> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index cbc1eedcd5324..4e34eac26c673 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c

[ ... ]

> @@ -59,7 +67,20 @@ asm volatile(ALTERNATIVE(						\
>  #define PERF_EVENT_FLAG_USER_ACCESS	BIT(SYSCTL_USER_ACCESS)
>  #define PERF_EVENT_FLAG_LEGACY		BIT(SYSCTL_LEGACY)
> =20
> -PMU_FORMAT_ATTR(event, "config:0-55");
> +#define RVPMU_SBI_PMU_FORMAT_ATTR	"config:0-47"
> +#define RVPMU_CDELEG_PMU_FORMAT_ATTR	"config:0-55"

[Severity: High]
Does this regress /sys/bus/event_source/devices/cpu/format/event on SBI v3.0
platforms without supervisor counter delegation?

Since 656ef2ea30a9 ("drivers/perf: riscv: Add raw event v2 support"),
riscv_pmu_get_event_info() accepts 56-bit raw v2 events when sbi_v3_availab=
le
is true, and sysfs exposed config:0-55.  Because rvpmu_device_probe() now
selects riscv_cdeleg_pmu_attr_groups only when
riscv_pmu_cdeleg_available_boot() is true, SBI v3.0 systems without counter
delegation fall back to config:0-47, breaking perf tool encoding of bits
48..55.

> @@ -67,7 +88,11 @@ static bool sbi_v3_available;
>  static DEFINE_STATIC_KEY_FALSE(sbi_pmu_snapshot_available);
>  #define sbi_pmu_snapshot_available() \
>  	static_branch_unlikely(&sbi_pmu_snapshot_available)
> +
>  static DEFINE_STATIC_KEY_FALSE(riscv_pmu_sbi_available);
> +#define riscv_pmu_sbi_available() \
> +		static_branch_likely(&riscv_pmu_sbi_available)
> +
>  static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);

[Severity: Low]
riscv_pmu_sbi_available() is already defined with the same expansion a few
lines below; this new definition is a duplicate.

[ ... ]

> @@ -619,17 +668,44 @@ static uint8_t rvpmu_csr_index(struct perf_event *e=
vent)
>  	return pmu_ctr_list[event->hw.idx].csr - CSR_CYCLE;
>  }
> =20
> +static uint64_t get_deleg_priv_filter_bits(struct perf_event *event)
> +{
> +	u64 priv_filter_bits =3D 0;
> +	bool guest_events =3D false;
> +
> +	if (event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVENTS)
> +		guest_events =3D true;
> +	if (event->attr.exclude_kernel)
> +		priv_filter_bits |=3D guest_events ? HPMEVENT_VSINH : HPMEVENT_SINH;
> +	if (event->attr.exclude_user)
> +		priv_filter_bits |=3D guest_events ? HPMEVENT_VUINH : HPMEVENT_UINH;
> +	if (guest_events && event->attr.exclude_hv)
> +		priv_filter_bits |=3D HPMEVENT_SINH;
> +	if (event->attr.exclude_host)
> +		priv_filter_bits |=3D HPMEVENT_UINH | HPMEVENT_SINH;
> +	if (event->attr.exclude_guest)
> +		priv_filter_bits |=3D HPMEVENT_VSINH | HPMEVENT_VUINH;
> +
> +	return priv_filter_bits;
> +}

[Severity: High]
As reported by Yicong Yang on v8 [1], can an unprivileged user bypass
perf_allow_kernel() by setting RISCV_PMU_CONFIG1_GUEST_EVENTS in attr.confi=
g1?

perf_event_open() only calls perf_allow_kernel() when !attr.exclude_kernel,
and nothing rejects RISCV_PMU_CONFIG1_GUEST_EVENTS for userspace-created
events.  If an unprivileged user opens a delegated event with
exclude_kernel=3D1, exclude_hv=3D0, exclude_host=3D0, and config1=3D1,
get_deleg_priv_filter_bits() sets HPMEVENT_VSINH instead of HPMEVENT_SINH,
leaving host S-mode counting and sampling enabled.

[ ... ]

> @@ -768,6 +844,92 @@ static int rvpmu_sbi_event_map(struct perf_event *ev=
ent, u64 *econfig)

[ ... ]

> +	case PERF_TYPE_RAW:
> +		/*
> +		 * counterid_mask is config2:0-31; higher bits would silently
> +		 * truncate to 0 and read as "no constraint".
> +		 */
> +		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
> +			return -EINVAL;
> +		*econfig =3D config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
> +		break;

[Severity: Medium]
Should rvpmu_cdeleg_event_map() reject non-zero bits 56..62 in attr.config
instead of silently masking them off?

pmu_sbi_is_fw_event() only matches when bit 63 is set, so a raw event with
bit 62 set (firmware=3D1) or reserved bits 56..61 set is routed here and
silently accepted as a hardware event, whereas riscv_pmu_get_event_info()
rejects those bits.

[ ... ]

> @@ -1080,51 +1232,71 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct =
riscv_pmu *pmu)

[ ... ]

> +static void rvpmu_deleg_ctr_enable_irq(struct perf_event *event)
> +{
> +	unsigned long hpmevent_curr;
> +	unsigned long of_mask;
> +	struct hw_perf_event *hwc =3D &event->hw;
> +	int counter_idx =3D hwc->idx;
> +	unsigned long sip_val =3D csr_read(CSR_SIP);
> +
> +	if (!is_sampling_event(event) || (sip_val & SIP_LCOFIP))
> +		return;

[Severity: Medium]
Can checking the hart-wide SIP_LCOFIP bit here leave a sampling counter stu=
ck
with its per-counter HPMEVENT_OF bit set?

write_deleg_hpmevent() initializes HPMEVENT_OF to 1, relying on
rvpmu_deleg_ctr_enable_irq() to clear it.  In rvpmu_start_overflow_mask(),
non-overflowed counters are uninhibited before the ctr_ovf_mask loop calls
rvpmu_deleg_ctr_start().  If any already-running counter overflows mid-loop
and re-asserts SIP_LCOFIP, later counters skip clearing HPMEVENT_OF, keeping
their own overflow IRQ suppressed and causing rvpmu_ovf_handler() to falsely
match them in CSR_SCOUNTOVF (which can even clear hw_evt->state and restart
a sibling stopped by perf_event_throttle_group()).

> +static void rvpmu_deleg_ctr_start(struct perf_event *event, u64 ival)
> +{
> +	unsigned long scountinhibit_val =3D 0;
> +	struct hw_perf_event *hwc =3D &event->hw;
> +
> +#if defined(CONFIG_32BIT)
> +	csr_indirect_write(CSR_SIREG, SISELECT_SSCCFG_BASE, hwc->idx, ival & 0x=
FFFFFFFF);
> +	csr_indirect_write(CSR_SIREG4, SISELECT_SSCCFG_BASE, hwc->idx, ival >> =
BITS_PER_LONG);
> +#else
> +	csr_indirect_write(CSR_SIREG, SISELECT_SSCCFG_BASE, hwc->idx, ival);
> +#endif
> +
> +	rvpmu_deleg_ctr_enable_irq(event);
> +
> +	scountinhibit_val =3D csr_read(CSR_SCOUNTINHIBIT);
> +	scountinhibit_val &=3D ~BIT(hwc->idx);
> +
> +	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_val);
> +}

[Severity: High]
Are delegated hpmeventX event selectors and privilege filter bits lost after
a non-retentive CPU idle state or suspend-to-RAM?

On CPU_PM_EXIT, riscv_pm_pmu_notify() only calls riscv_pmu_start(event,
PERF_EF_RELOAD) -> rvpmu_deleg_ctr_start(), and suspend_restore_csrs() does
not save or restore PMU CSRs.  Because write_deleg_hpmevent() is only called
from rvpmu_deleg_ctr_get_idx(), delegated counters resume with hpmeventX
reset to 0 and silently stop counting, and unused delegated counters are not
re-inhibited in CSR_SCOUNTINHIBIT.

[ ... ]

> @@ -1163,15 +1335,54 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snaps=
hot(struct cpu_hw_events *cpu_h

[ ... ]

> +	/* Start all the counters that did not overflow */
> +	if (riscv_pmu_cdeleg_available()) {
> +		ctr_start_mask =3D cpu_hw_evt->used_hw_ctrs[0] & ~ctr_ovf_mask;
> +		rvpmu_deleg_ctr_start_mask(ctr_start_mask);
> +	} else {
> +		for (i =3D 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
> +			ctr_start_mask =3D cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
> +			/* Start all the counters that did not overflow in a single shot */
> +			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
> +				  ctr_start_mask, 0, 0, 0, 0);
> +		}
> +	}

[Severity: Medium]
Was the "if (ctr_start_mask)" guard dropped here unintentionally?

Without it, every overflow interrupt where all active counters overflow (su=
ch
as single-counter sampling) issues a wasted SBI_EXT_PMU_COUNTER_START ecall
with a zero mask on the SBI path, and an unnecessary CSR_SCOUNTINHIBIT
read-modify-write in delegation mode.

[ ... ]

> @@ -1277,22 +1496,198 @@ static irqreturn_t rvpmu_ovf_handler(int irq, vo=
id *dev)

[ ... ]

> +static int rvpmu_deleg_find_ctrs(void)
> +{
> +	int i, num_hw_ctr =3D 0;
> +	union sbi_pmu_ctr_info cinfo;
> +	unsigned long scountinhibit_old =3D 0;
> +
> +	/* Do a WARL write/read to detect which hpmcounters have been delegated=
 */
> +	scountinhibit_old =3D csr_read(CSR_SCOUNTINHIBIT);
> +	csr_write(CSR_SCOUNTINHIBIT, -1);
> +	cmask[0] =3D csr_read(CSR_SCOUNTINHIBIT);
> +
> +	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_old);

[Severity: Medium]
Can this WARL probe on per-hart CSR_SCOUNTINHIBIT race with preemption and
CPU migration?

rvpmu_deleg_find_ctrs() runs in preemptible process context from
rvpmu_device_probe().  If the probing thread migrates between
csr_write(CSR_SCOUNTINHIBIT, -1) and reading cmask[0], it reads the
destination hart's unmodified CSR_SCOUNTINHIBIT (missing all delegated
counters) while leaving the source hart's counters inhibited.  Wrapping the
probe with local_irq_save()/local_irq_restore(), as csr_indirect_warl() doe=
s,
would prevent this.

> +	for_each_set_bit(i, cmask, RISCV_MAX_HW_COUNTERS) {
> +		if (unlikely(i =3D=3D 1))
> +			continue; /* This should never happen as TM is read only */
> +		cinfo.value =3D 0;
> +		cinfo.type =3D SBI_PMU_CTR_TYPE_HW;
> +		/*
> +		 * If counter delegation is enabled, the csr stored to the cinfo will
> +		 * be a virtual counter that the delegation attempts to read.
> +		 */
> +		cinfo.csr =3D CSR_CYCLE + i;
> +		if (i =3D=3D 0 || i =3D=3D 2)
> +			cinfo.width =3D 63;
> +		else
> +			cinfo.width =3D get_deleg_hw_ctr_width(i);
> +
> +		num_hw_ctr++;
> +		pmu_ctr_list[i].value =3D cinfo.value;
> +	}

[Severity: Medium]
Can restoring CSR_SCOUNTINHIBIT before this loop corrupt the width detected
by get_deleg_hw_ctr_width()?

get_deleg_hw_ctr_width() writes -1 to the counter CSR and reads it back; if
firmware or a prior kernel across kexec left a delegated counter running, it
can increment and wrap to 0 before readback, yielding a bogus width (or 0).
Also, when get_deleg_hw_ctr_width() returns 0, the counter is still kept in
cmask[0] and registered in pmu_ctr_list[i] with width 0 instead of being
cleared from cmask[0].

[ ... ]

> +static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, =
uint64_t filter_bits)
> +{
> +	u64 hpmevent_value =3D 0;
> +
> +	/* OF bit should be enable during the start if sampling is requested */
> +	hpmevent_value =3D (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEV=
ENT_OF;

[Severity: Medium]
For fixed counters 0 and 2 (mcyclecfg/minstretcfg under Smcntrpmf), should
write_deleg_hpmevent() avoid writing event_value and HPMEVENT_OF into WPRI
bits?

Unlike mhpmevent3..31, mcyclecfg and minstretcfg only define privilege filt=
er
bits 62:58, with bit 63 and bits 57:0 WPRI.  Once commit "RISC-V: perf: Use
config2/vendor table for event to counter mapping" implements
get_deleg_fixed_hw_idx(), both rvpmu_deleg_ctr_get_idx() and
clear_deleg_hpmevent() will route fixed counters 0 and 2 here.

> +#if defined(CONFIG_32BIT)
> +	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx,
> +			   hpmevent_value & 0xFFFFFFFF);
> +	if (riscv_isa_extension_available(NULL, SSCOFPMF))
> +		csr_indirect_write(CSR_SIREG5, SISELECT_SSCCFG_BASE, counter_idx,
> +				   hpmevent_value >> BITS_PER_LONG);
> +#else
> +	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx, hpmev=
ent_value);
> +#endif
> +}

[Severity: Medium]
On CONFIG_32BIT without Sscofpmf, does gating CSR_SIREG5 solely on SSCOFPMF
break both fixed counters and 56-bit raw events?

For fixed counters 0 and 2, mcyclecfgh/minstretcfgh (CSR_SIREG5) are govern=
ed
by SMCNTRPMF rather than SSCOFPMF, so skipping CSR_SIREG5 leaves pre-existi=
ng
inhibit bits uninitialized and un-cleared by clear_deleg_hpmevent().  For
programmable counters on RV32 without Sscofpmf, rvpmu_cdeleg_event_map()
still accepts 56-bit raw events (and sysfs advertises config:0-55), so bits
32..55 are silently discarded instead of returning -EINVAL.

[ ... ]

> @@ -1347,26 +1742,25 @@ static int rvpmu_find_ctrs(void)
> =20
>  static int rvpmu_event_map(struct perf_event *event, u64 *econfig)
>  {
> -	return rvpmu_sbi_event_map(event, econfig);
> -	/* TODO: Counter delegation implementation */
> +	if (rvpmu_is_deleg_event(event))
> +		return rvpmu_cdeleg_event_map(event, econfig);
> +	else
> +		return rvpmu_sbi_event_map(event, econfig);
>  }

[Severity: Medium]
On a counter-delegation system without SBI PMU, does rvpmu_event_map() still
accept firmware events during perf_event_open()?

For raw events with bit 63 set, rvpmu_is_deleg_event() returns false and
execution falls through to rvpmu_sbi_event_map() without checking
riscv_pmu_sbi_available(), so perf_event_open() succeeds and then fails on
every pmu->add() attempt, disrupting event scheduling and multiplexing.
riscv_cdeleg_pmu_formats_attr also unconditionally exposes format/firmware =
in
sysfs when SBI PMU is absent.  Follow-up commit "RISC-V: perf: Skip PMU SBI
extension when not implemented" adds riscv_pmu_sbi_available() checks
elsewhere, but not in rvpmu_event_map() or the format group.

[ ... ]

> @@ -1378,7 +1772,20 @@ static int rvpmu_starting_cpu(unsigned int cpu, st=
ruct hlist_node *node)
>  		csr_write(CSR_SCOUNTEREN, 0x2);
> =20
>  	/* Stop all the counters so that they can be enabled from perf */
> -	rvpmu_sbi_stop_all(pmu);
> +	if (riscv_pmu_cdeleg_available()) {
> +		rvpmu_deleg_ctr_stop_mask(cmask[0]);
> +		if (riscv_pmu_sbi_available()) {
> +			/* Stop the firmware counters as well */
> +			for (i =3D 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
> +				if (!firmware_cmask[i])
> +					continue;
> +				sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
> +					  i * BITS_PER_LONG, firmware_cmask[i], 0);
> +			}
> +		}
> +	} else {
> +		rvpmu_sbi_stop_all(pmu);
> +	}

[Severity: Medium]
Should this SBI_EXT_PMU_COUNTER_STOP call pass SBI_PMU_STOP_FLAG_RESET like
rvpmu_sbi_stop_all() does?

Passing 0 leaves any stale firmware counter-to-event mappings intact in
M-mode across kexec or CPU hotplug, causing subsequent firmware event
allocations to fail.

[ ... ]

> @@ -1686,8 +2093,11 @@ static int rvpmu_device_probe(struct platform_devi=
ce *pdev)
>  	}
>  	irq_requested =3D (ret =3D=3D 0);
> =20
> -	pmu->pmu.attr_groups =3D riscv_pmu_attr_groups;
>  	pmu->pmu.parent =3D &pdev->dev;
> +	if (riscv_pmu_cdeleg_available_boot())
> +		pmu->pmu.attr_groups =3D riscv_cdeleg_pmu_attr_groups;
> +	else
> +		pmu->pmu.attr_groups =3D riscv_sbi_pmu_attr_groups;

[Severity: Medium]
In hybrid mode (counter delegation with SBI PMU below v3.0), can the
check_std_events_work scheduled at the end of rvpmu_device_probe() clobber
active delegated hardware counters?

rvpmu_event_map() routes delegated hardware events to
rvpmu_cdeleg_event_map(), bypassing flush_work(&check_std_events_work), so
delegated counters can be started while the work item is still probing via
SBI using cmask[0] (which now holds delegated CSR bit positions):

CPU0 (userspace / perf)             kworker (check_std_events_work)
perf_event_open()
  rvpmu_cdeleg_event_map()
  riscv_pmu_add()
    rvpmu_deleg_ctr_start()
                                    rvpmu_sbi_check_event()
                                      pmu_sbi_ctr_cfg_match(..., cmask[0], =
...)
                                      sbi_ecall(SBI_EXT_PMU_COUNTER_STOP,
                                                ..., SBI_PMU_STOP_FLAG_RESE=
T)
                                        <-- overwrites/stops delegated coun=
ter

Follow-up commit "RISC-V: perf: Skip PMU SBI extension when not implemented"
guards rvpmu_check_std_events() on riscv_pmu_sbi_available(), but still runs
it when riscv_pmu_cdeleg_available() is also true.

[1] https://lore.kernel.org/r/46cc0a87-a6cf-44d0-87d0-187ae8f6791e@picohear=
t.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com?part=3D4
