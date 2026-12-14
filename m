Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240149;
	b=ypQZotCZEO1fmjYygC0tu8gbyFOT4lK+J0ZOo0sWuUTfWfG1l0K6CwH6sKzhWcOfghli
	 7KopcoZ1ravtJCVHWwR9eE40KO6ly+B5p7rsNgJhUIXvndgztZPVQCeHanB+M9SkbqyVO
	 lKxiPWKEm1x5KOguYAp21Q+B+HaGrpVpEmFoV7ANeyp+6ZGy3Jcz7VvIrk+oaySNhrudb
	 iUMXlfWsVvd3eXCo8QtltVCH39ky08AXmbDukne3xUJbQj+nfJaxicRaka91RIct+Ipmb
	 oad0BXcCBDOYgWrwjrUANSnqGpjtodUprDXu+WBigVTUI58W+t16Q6puePpnp2TCJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240149;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dn7Tbmky9zEGS8EcYZsy/zpcNwQfjpJ37A81dgB7qDA=;
	b=pGLgBBfrT6qdeiayq2HnlihTRmSvEUOunmoZSoKNsdSa8eZugGScQwmbPCwNyhNxfYwd
	 uInTlCCvc0NnNPP5b86F4ES/1pmUUw9qX5J96PTgIBTr/70sdPIO9GKa3AKskVKWRG860
	 WWSqnUZUwVGtdx3SLkRqZZXW62cxLPX9DFTRjkN+snFBDV7vKQiNFybnxo1/BcqLNUUGa
	 mKUKD2fXO8qFtQ7B5ozXT8YVLiwT4uGN1Q6gz1y8j4EqELLZFYy7/y3KNFyXbSSko83Bc
	 tWUbbd2emMUDQyLBQmeEt8mxOGSLSFBmIq7Cuzbp7axPwHe1pjfXn4ZUkbjs0q5Vw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E4Kf3qj3;
	arc=none smtp.remote-ip=95.215.58.188
Received: from mta1.migadu.com (out-188.mta1.migadu.com [95.215.58.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2701D606A32D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2701D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E4Kf3qj3
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4NY0V6OsP4vCA7M8kFCE5Nl+WQK8WSdk6u9cgnLM61M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240145; v=1; x=1797844945;
 b=E4Kf3qj3GwM6KLfw49TGs9XurfqCUvaifINTukFQKMUE4bdcYCQuhHxXJpt1YnZ894PNUafc
 p76BqLLd78WCrtGgec81XxXJ1Up937HCOK0ThXbLm0USvOTzzZWEe/2F7ZYFT+N2aEIKv3rLkEI
 WJDwQs4TCScPIgekPt/lirxw=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 233956b2bb9b2868;
	Mon, 14 Dec 2026 09:22:25 +0000
X-Mizu-Trace-ID: 233956b2bb9b2868
X-Migadu-Flow: FLOW_OUT
Message-ID: <3ce06ca2-53b7-41ca-b1c8-b67cb54397b1@linux.dev>
Date: Mon, 14 Dec 2026 01:22:18 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Atish Patra <atish.patra@linux.dev>
Subject: Re: [PATCH v10 04/10] RISC-V: perf: Implement supervisor counter
 delegation support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-4-f1cf3eba83ab@meta.com>
 <sashiko-outbox-263201@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-263201@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/11/26 3:02 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 14 potential
> issues to consider:
> - [High] perf/riscv: sysfs format/event regresses to 0-47 on SBI v3.0
>    without cdeleg
> - [High] perf/riscv: delegated hpmevent CSRs not restored after
>    CPU_PM_EXIT
> - [High] riscv: perf: get_deleg_priv_filter_bits() allows
>    perf_event_paranoid bypass
> - [Medium] perf/riscv: rvpmu_cdeleg_event_map() silently strips bits
>    56-62 of raw config
> - [Medium] perf/riscv: rvpmu_start_overflow_mask() drops ctr_start_mask
>    zero check
> - [Medium] perf/riscv: rvpmu_starting_cpu() omits
>    SBI_PMU_STOP_FLAG_RESET
> - [Medium] perf/riscv: rvpmu_deleg_find_ctrs() un-inhibits before width
>    probe
> - [Medium] perf/riscv: rvpmu_deleg_find_ctrs() probes per-hart CSR while
>    preemptible
> - [Medium] riscv: perf: wrong SIREG5 gate and WPRI writes in
>    write_deleg_hpmevent()
> - [Medium] perf/riscv: rvpmu_deleg_ctr_enable_irq() skips OF clear when
>    SIP_LCOFIP set
> - [Medium] perf/riscv: rvpmu_device_probe() runs SBI event probe on
>    delegated counters
> - [Medium] perf: riscv: rvpmu_event_map() accepts firmware events
>    without SBI PMU
> - [Medium] perf/riscv: bad RV32 CSR_SIREG5 gating in
>    write_deleg_hpmevent()
> - [Low] perf/riscv: duplicate riscv_pmu_sbi_available() macro definition
> --
>
> commit 0d6fb99a983bdcd1564f4f57cc86dec8dea5d41c
> Author: Atish Patra<atish.patra@linux.dev>
>
> RISC-V: perf: Implement supervisor counter delegation support
>
> This commit implements supervisor counter delegation (Ssccfg/Sscsrind/Smcntrpmf)
> support in the RISC-V PMU driver so hardware counters can be discovered,
> configured, and controlled directly from S-mode while keeping SBI PMU for
> firmware counters.
>
>> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
>> index cbc1eedcd5324..4e34eac26c673 100644
>> --- a/drivers/perf/riscv_pmu_sbi.c
>> +++ b/drivers/perf/riscv_pmu_sbi.c
> [ ... ]
>
>> @@ -59,7 +67,20 @@ asm volatile(ALTERNATIVE(						\
>>   #define PERF_EVENT_FLAG_USER_ACCESS	BIT(SYSCTL_USER_ACCESS)
>>   #define PERF_EVENT_FLAG_LEGACY		BIT(SYSCTL_LEGACY)
>>   
>> -PMU_FORMAT_ATTR(event, "config:0-55");
>> +#define RVPMU_SBI_PMU_FORMAT_ATTR	"config:0-47"
>> +#define RVPMU_CDELEG_PMU_FORMAT_ATTR	"config:0-55"
> [Severity: High]
> Does this regress /sys/bus/event_source/devices/cpu/format/event on SBI v3.0
> platforms without supervisor counter delegation?
>
> Since 656ef2ea30a9 ("drivers/perf: riscv: Add raw event v2 support"),
> riscv_pmu_get_event_info() accepts 56-bit raw v2 events when sbi_v3_available
> is true, and sysfs exposed config:0-55.  Because rvpmu_device_probe() now
> selects riscv_cdeleg_pmu_attr_groups only when
> riscv_pmu_cdeleg_available_boot() is true, SBI v3.0 systems without counter
> delegation fall back to config:0-47, breaking perf tool encoding of bits
> 48..55.
Ahh yes. Good catch. will fix it. I will send a fixup patch.
>> @@ -67,7 +88,11 @@ static bool sbi_v3_available;
>>   static DEFINE_STATIC_KEY_FALSE(sbi_pmu_snapshot_available);
>>   #define sbi_pmu_snapshot_available() \
>>   	static_branch_unlikely(&sbi_pmu_snapshot_available)
>> +
>>   static DEFINE_STATIC_KEY_FALSE(riscv_pmu_sbi_available);
>> +#define riscv_pmu_sbi_available() \
>> +		static_branch_likely(&riscv_pmu_sbi_available)
>> +
>>   static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
> [Severity: Low]
> riscv_pmu_sbi_available() is already defined with the same expansion a few
> lines below; this new definition is a duplicate.

Will fix it. I will send a fixup patch.

> [ ... ]
>
>> @@ -619,17 +668,44 @@ static uint8_t rvpmu_csr_index(struct perf_event *event)
>>   	return pmu_ctr_list[event->hw.idx].csr - CSR_CYCLE;
>>   }
>>   
>> +static uint64_t get_deleg_priv_filter_bits(struct perf_event *event)
>> +{
>> +	u64 priv_filter_bits = 0;
>> +	bool guest_events = false;
>> +
>> +	if (event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVENTS)
>> +		guest_events = true;
>> +	if (event->attr.exclude_kernel)
>> +		priv_filter_bits |= guest_events ? HPMEVENT_VSINH : HPMEVENT_SINH;
>> +	if (event->attr.exclude_user)
>> +		priv_filter_bits |= guest_events ? HPMEVENT_VUINH : HPMEVENT_UINH;
>> +	if (guest_events && event->attr.exclude_hv)
>> +		priv_filter_bits |= HPMEVENT_SINH;
>> +	if (event->attr.exclude_host)
>> +		priv_filter_bits |= HPMEVENT_UINH | HPMEVENT_SINH;
>> +	if (event->attr.exclude_guest)
>> +		priv_filter_bits |= HPMEVENT_VSINH | HPMEVENT_VUINH;
>> +
>> +	return priv_filter_bits;
>> +}
> [Severity: High]
> As reported by Yicong Yang on v8 [1], can an unprivileged user bypass
> perf_allow_kernel() by setting RISCV_PMU_CONFIG1_GUEST_EVENTS in attr.config1?
This was discussed with Yicong on v8 [1].
> perf_event_open() only calls perf_allow_kernel() when !attr.exclude_kernel,
> and nothing rejects RISCV_PMU_CONFIG1_GUEST_EVENTS for userspace-created
> events.  If an unprivileged user opens a delegated event with
> exclude_kernel=1, exclude_hv=0, exclude_host=0, and config1=1,
> get_deleg_priv_filter_bits() sets HPMEVENT_VSINH instead of HPMEVENT_SINH,
> leaving host S-mode counting and sampling enabled.

We can avoid the issue by checking exclude_host additional though.

> [ ... ]
>
>> @@ -768,6 +844,92 @@ static int rvpmu_sbi_event_map(struct perf_event *event, u64 *econfig)
> [ ... ]
>
>> +	case PERF_TYPE_RAW:
>> +		/*
>> +		 * counterid_mask is config2:0-31; higher bits would silently
>> +		 * truncate to 0 and read as "no constraint".
>> +		 */
>> +		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
>> +			return -EINVAL;
>> +		*econfig = config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
>> +		break;
> [Severity: Medium]
> Should rvpmu_cdeleg_event_map() reject non-zero bits 56..62 in attr.config
> instead of silently masking them off?
>
> pmu_sbi_is_fw_event() only matches when bit 63 is set, so a raw event with
> bit 62 set (firmware=1) or reserved bits 56..61 set is routed here and
> silently accepted as a hardware event, whereas riscv_pmu_get_event_info()
> rejects those bits.

Unlikely but we can mask it to be safe.


> [ ... ]
>
>> @@ -1080,51 +1232,71 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
> [ ... ]
>
>> +static void rvpmu_deleg_ctr_enable_irq(struct perf_event *event)
>> +{
>> +	unsigned long hpmevent_curr;
>> +	unsigned long of_mask;
>> +	struct hw_perf_event *hwc = &event->hw;
>> +	int counter_idx = hwc->idx;
>> +	unsigned long sip_val = csr_read(CSR_SIP);
>> +
>> +	if (!is_sampling_event(event) || (sip_val & SIP_LCOFIP))
>> +		return;
> [Severity: Medium]
> Can checking the hart-wide SIP_LCOFIP bit here leave a sampling counter stuck
> with its per-counter HPMEVENT_OF bit set?
>
> write_deleg_hpmevent() initializes HPMEVENT_OF to 1, relying on
> rvpmu_deleg_ctr_enable_irq() to clear it.  In rvpmu_start_overflow_mask(),
> non-overflowed counters are uninhibited before the ctr_ovf_mask loop calls
> rvpmu_deleg_ctr_start().  If any already-running counter overflows mid-loop
> and re-asserts SIP_LCOFIP, later counters skip clearing HPMEVENT_OF, keeping
> their own overflow IRQ suppressed and causing rvpmu_ovf_handler() to falsely
> match them in CSR_SCOUNTOVF (which can even clear hw_evt->state and restart
> a sibling stopped by perf_event_throttle_group()).

NA.


>> +static void rvpmu_deleg_ctr_start(struct perf_event *event, u64 ival)
>> +{
>> +	unsigned long scountinhibit_val = 0;
>> +	struct hw_perf_event *hwc = &event->hw;
>> +
>> +#if defined(CONFIG_32BIT)
>> +	csr_indirect_write(CSR_SIREG, SISELECT_SSCCFG_BASE, hwc->idx, ival & 0xFFFFFFFF);
>> +	csr_indirect_write(CSR_SIREG4, SISELECT_SSCCFG_BASE, hwc->idx, ival >> BITS_PER_LONG);
>> +#else
>> +	csr_indirect_write(CSR_SIREG, SISELECT_SSCCFG_BASE, hwc->idx, ival);
>> +#endif
>> +
>> +	rvpmu_deleg_ctr_enable_irq(event);
>> +
>> +	scountinhibit_val = csr_read(CSR_SCOUNTINHIBIT);
>> +	scountinhibit_val &= ~BIT(hwc->idx);
>> +
>> +	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_val);
>> +}
> [Severity: High]
> Are delegated hpmeventX event selectors and privilege filter bits lost after
> a non-retentive CPU idle state or suspend-to-RAM?
>
> On CPU_PM_EXIT, riscv_pm_pmu_notify() only calls riscv_pmu_start(event,
> PERF_EF_RELOAD) -> rvpmu_deleg_ctr_start(), and suspend_restore_csrs() does
> not save or restore PMU CSRs.  Because write_deleg_hpmevent() is only called
> from rvpmu_deleg_ctr_get_idx(), delegated counters resume with hpmeventX
> reset to 0 and silently stop counting, and unused delegated counters are not
> re-inhibited in CSR_SCOUNTINHIBIT.

hmm. good catch.

>
> [ ... ]
>
>> @@ -1163,15 +1335,54 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
> [ ... ]
>
>> +	/* Start all the counters that did not overflow */
>> +	if (riscv_pmu_cdeleg_available()) {
>> +		ctr_start_mask = cpu_hw_evt->used_hw_ctrs[0] & ~ctr_ovf_mask;
>> +		rvpmu_deleg_ctr_start_mask(ctr_start_mask);
>> +	} else {
>> +		for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
>> +			ctr_start_mask = cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
>> +			/* Start all the counters that did not overflow in a single shot */
>> +			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
>> +				  ctr_start_mask, 0, 0, 0, 0);
>> +		}
>> +	}
> [Severity: Medium]
> Was the "if (ctr_start_mask)" guard dropped here unintentionally?
Yes. It was lost during rebase of previous version by me. I will send a 
fixup patch.
> Without it, every overflow interrupt where all active counters overflow (such
> as single-counter sampling) issues a wasted SBI_EXT_PMU_COUNTER_START ecall
> with a zero mask on the SBI path, and an unnecessary CSR_SCOUNTINHIBIT
> read-modify-write in delegation mode.
>
> [ ... ]
>
>> @@ -1277,22 +1496,198 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
> [ ... ]
>
>> +static int rvpmu_deleg_find_ctrs(void)
>> +{
>> +	int i, num_hw_ctr = 0;
>> +	union sbi_pmu_ctr_info cinfo;
>> +	unsigned long scountinhibit_old = 0;
>> +
>> +	/* Do a WARL write/read to detect which hpmcounters have been delegated */
>> +	scountinhibit_old = csr_read(CSR_SCOUNTINHIBIT);
>> +	csr_write(CSR_SCOUNTINHIBIT, -1);
>> +	cmask[0] = csr_read(CSR_SCOUNTINHIBIT);
>> +
>> +	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_old);
> [Severity: Medium]
> Can this WARL probe on per-hart CSR_SCOUNTINHIBIT race with preemption and
> CPU migration?
>
> rvpmu_deleg_find_ctrs() runs in preemptible process context from
> rvpmu_device_probe().  If the probing thread migrates between
> csr_write(CSR_SCOUNTINHIBIT, -1) and reading cmask[0], it reads the
> destination hart's unmodified CSR_SCOUNTINHIBIT (missing all delegated
> counters) while leaving the source hart's counters inhibited.  Wrapping the
> probe with local_irq_save()/local_irq_restore(), as csr_indirect_warl() does,
> would prevent this.

Yeah. This is valid. Will fix it.

>> +	for_each_set_bit(i, cmask, RISCV_MAX_HW_COUNTERS) {
>> +		if (unlikely(i == 1))
>> +			continue; /* This should never happen as TM is read only */
>> +		cinfo.value = 0;
>> +		cinfo.type = SBI_PMU_CTR_TYPE_HW;
>> +		/*
>> +		 * If counter delegation is enabled, the csr stored to the cinfo will
>> +		 * be a virtual counter that the delegation attempts to read.
>> +		 */
>> +		cinfo.csr = CSR_CYCLE + i;
>> +		if (i == 0 || i == 2)
>> +			cinfo.width = 63;
>> +		else
>> +			cinfo.width = get_deleg_hw_ctr_width(i);
>> +
>> +		num_hw_ctr++;
>> +		pmu_ctr_list[i].value = cinfo.value;
>> +	}
> [Severity: Medium]
> Can restoring CSR_SCOUNTINHIBIT before this loop corrupt the width detected
> by get_deleg_hw_ctr_width()?
>
> get_deleg_hw_ctr_width() writes -1 to the counter CSR and reads it back; if
> firmware or a prior kernel across kexec left a delegated counter running, it
I don't think that is possible.
> can increment and wrap to 0 before readback, yielding a bogus width (or 0).
> Also, when get_deleg_hw_ctr_width() returns 0, the counter is still kept in
> cmask[0] and registered in pmu_ctr_list[i] with width 0 instead of being
> cleared from cmask[0].
>
> [ ... ]
>
>> +static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t filter_bits)
>> +{
>> +	u64 hpmevent_value = 0;
>> +
>> +	/* OF bit should be enable during the start if sampling is requested */
>> +	hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
> [Severity: Medium]
> For fixed counters 0 and 2 (mcyclecfg/minstretcfg under Smcntrpmf), should
> write_deleg_hpmevent() avoid writing event_value and HPMEVENT_OF into WPRI
> bits?
>
> Unlike mhpmevent3..31, mcyclecfg and minstretcfg only define privilege filter
> bits 62:58, with bit 63 and bits 57:0 WPRI.  Once commit "RISC-V: perf: Use
> config2/vendor table for event to counter mapping" implements
> get_deleg_fixed_hw_idx(), both rvpmu_deleg_ctr_get_idx() and
> clear_deleg_hpmevent() will route fixed counters 0 and 2 here.

on spec compliant hardware it should be a non-issue. But the driver can 
be fixed

to avoid the write. I will send a separate fix for all fixed counter 
related fixes.

>> +#if defined(CONFIG_32BIT)
>> +	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx,
>> +			   hpmevent_value & 0xFFFFFFFF);
>> +	if (riscv_isa_extension_available(NULL, SSCOFPMF))
>> +		csr_indirect_write(CSR_SIREG5, SISELECT_SSCCFG_BASE, counter_idx,
>> +				   hpmevent_value >> BITS_PER_LONG);
>> +#else
>> +	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx, hpmevent_value);
>> +#endif
>> +}
> [Severity: Medium]
> On CONFIG_32BIT without Sscofpmf, does gating CSR_SIREG5 solely on SSCOFPMF
> break both fixed counters and 56-bit raw events?
>
> For fixed counters 0 and 2, mcyclecfgh/minstretcfgh (CSR_SIREG5) are governed
> by SMCNTRPMF rather than SSCOFPMF, so skipping CSR_SIREG5 leaves pre-existing
> inhibit bits uninitialized and un-cleared by clear_deleg_hpmevent().  For
> programmable counters on RV32 without Sscofpmf, rvpmu_cdeleg_event_map()
> still accepts 56-bit raw events (and sysfs advertises config:0-55), so bits
> 32..55 are silently discarded instead of returning -EINVAL.

Highly unlikely scenario but we can plug that gap.

> [ ... ]
>
>> @@ -1347,26 +1742,25 @@ static int rvpmu_find_ctrs(void)
>>   
>>   static int rvpmu_event_map(struct perf_event *event, u64 *econfig)
>>   {
>> -	return rvpmu_sbi_event_map(event, econfig);
>> -	/* TODO: Counter delegation implementation */
>> +	if (rvpmu_is_deleg_event(event))
>> +		return rvpmu_cdeleg_event_map(event, econfig);
>> +	else
>> +		return rvpmu_sbi_event_map(event, econfig);
>>   }
> [Severity: Medium]
> On a counter-delegation system without SBI PMU, does rvpmu_event_map() still
> accept firmware events during perf_event_open()?
>
> For raw events with bit 63 set, rvpmu_is_deleg_event() returns false and
> execution falls through to rvpmu_sbi_event_map() without checking
> riscv_pmu_sbi_available(), so perf_event_open() succeeds and then fails on
we can add the check to make sashiko happy :)
> every pmu->add() attempt, disrupting event scheduling and multiplexing.
> riscv_cdeleg_pmu_formats_attr also unconditionally exposes format/firmware in
> sysfs when SBI PMU is absent.  Follow-up commit "RISC-V: perf: Skip PMU SBI
> extension when not implemented" adds riscv_pmu_sbi_available() checks
> elsewhere, but not in rvpmu_event_map() or the format group.
>
> [ ... ]
>
>> @@ -1378,7 +1772,20 @@ static int rvpmu_starting_cpu(unsigned int cpu, struct hlist_node *node)
>>   		csr_write(CSR_SCOUNTEREN, 0x2);
>>   
>>   	/* Stop all the counters so that they can be enabled from perf */
>> -	rvpmu_sbi_stop_all(pmu);
>> +	if (riscv_pmu_cdeleg_available()) {
>> +		rvpmu_deleg_ctr_stop_mask(cmask[0]);
>> +		if (riscv_pmu_sbi_available()) {
>> +			/* Stop the firmware counters as well */
>> +			for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
>> +				if (!firmware_cmask[i])
>> +					continue;
>> +				sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
>> +					  i * BITS_PER_LONG, firmware_cmask[i], 0);
>> +			}
>> +		}
>> +	} else {
>> +		rvpmu_sbi_stop_all(pmu);
>> +	}
> [Severity: Medium]
> Should this SBI_EXT_PMU_COUNTER_STOP call pass SBI_PMU_STOP_FLAG_RESET like
> rvpmu_sbi_stop_all() does?
>
> Passing 0 leaves any stale firmware counter-to-event mappings intact in
> M-mode across kexec or CPU hotplug, causing subsequent firmware event
> allocations to fail.
CPU hotplug results in pmu_exit path which will reset the mapping.
Even for kexec secondary harts are stopped with hart_stop so they will 
get reset too.

The only concern may be the boot hart which jumps to next kernel 
directly without reseting. I will check
the flow again for boot hart and fix it if it is valide

> [ ... ]
>
>> @@ -1686,8 +2093,11 @@ static int rvpmu_device_probe(struct platform_device *pdev)
>>   	}
>>   	irq_requested = (ret == 0);
>>   
>> -	pmu->pmu.attr_groups = riscv_pmu_attr_groups;
>>   	pmu->pmu.parent = &pdev->dev;
>> +	if (riscv_pmu_cdeleg_available_boot())
>> +		pmu->pmu.attr_groups = riscv_cdeleg_pmu_attr_groups;
>> +	else
>> +		pmu->pmu.attr_groups = riscv_sbi_pmu_attr_groups;
> [Severity: Medium]
> In hybrid mode (counter delegation with SBI PMU below v3.0), can the
> check_std_events_work scheduled at the end of rvpmu_device_probe() clobber
> active delegated hardware counters?
There is no use case of hybrid mode for hardware mode. If a platform 
supports counter delegation,
there is no reason to support SBI PMU for hardwrae counters.

The SBI PMU only valid for firmware counters for a platform when counter 
delegation is present.

> rvpmu_event_map() routes delegated hardware events to
> rvpmu_cdeleg_event_map(), bypassing flush_work(&check_std_events_work), so
> delegated counters can be started while the work item is still probing via
> SBI using cmask[0] (which now holds delegated CSR bit positions):
>
> CPU0 (userspace / perf)             kworker (check_std_events_work)
> perf_event_open()
>    rvpmu_cdeleg_event_map()
>    riscv_pmu_add()
>      rvpmu_deleg_ctr_start()
>                                      rvpmu_sbi_check_event()
>                                        pmu_sbi_ctr_cfg_match(..., cmask[0], ...)
>                                        sbi_ecall(SBI_EXT_PMU_COUNTER_STOP,
>                                                  ..., SBI_PMU_STOP_FLAG_RESET)
>                                          <-- overwrites/stops delegated counter
>
> Follow-up commit "RISC-V: perf: Skip PMU SBI extension when not implemented"
> guards rvpmu_check_std_events() on riscv_pmu_sbi_available(), but still runs
> it when riscv_pmu_cdeleg_available() is also true.
>
> [1]https://lore.kernel.org/r/46cc0a87-a6cf-44d0-87d0-187ae8f6791e@picoheart.com
>
