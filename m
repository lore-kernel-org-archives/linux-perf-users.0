Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203925;
	b=KNE4VJzu8mLUz0NWE95YdTE17Qw1mLkaFwm6NblpVLGVYBs/oLxL6GTJ1mMRwpAGec48
	 99rXMDaIv6oWw+om7PjUfTPiyGwhMcd3CMqOl90vTRhx/v77RcOq3XihGoBM0WoVWX7qC
	 C1Ay/y+r17g/J8XayAmARZtWLguSyxoOzESCG3CdfufSHhbHEkJ8nLXNgo97kTaMnyg70
	 Dl9QskAlORufHg0shUSf3ueBVgUOxvkVSousBvtO9GGvdIQhn0E+KHA7C/l7FsE3etwNI
	 8ivA+l0xKgkHfBfhGS0yHuEK2VhxhefghBpr+H6OFE+m5hQJu5ou0e5R9L5X/iTXx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203925;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BPs0fatOg0urBauIZ6/gqWIcSKZgVDQmEkkOmFheUdk=;
	b=zVlClNJ1SopmW0bef9uoCTF1sDH5P3xNlWgraVHGZNq3Vf8cmlc1+6VnsJtOoJx9tnYL
	 Lfa6ur+ROht7/kRdtggqNELX1yZT94d/R1jnYDvuTd11rqBRqm5gxjD54TF8COsQA1Zn+
	 Ye7FKE7l+hp3mYYlWbjAQ3ttYPfVh8DtiEpBYt0X4EpuK8MgTc/sx6+0w3LlNmqsOjYX0
	 qxyCbmhJzz8krsVkYMo9smUTqoN/+xPHnKQ25C7RNe4WhYeWK3CXHlxDcgdpeA3uXzqrA
	 EPtRypFRZvHXLU1BQuQIzDlCgG6hwl4DNsTfSBrceoC+86pdYJOoDJD39xOTQ14fSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHgFDLN7;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6617A606A322;
	Wed,  2 Dec 2026 09:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6617A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHgFDLN7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796203925; x=1827739925;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=BPs0fatOg0urBauIZ6/gqWIcSKZgVDQmEkkOmFheUdk=;
  b=BHgFDLN7rTeVeCNAtwmpxvSJ8W6ohDZUgtAj4sT1RU1hdDt9PKTZdbY6
   507t9EJkJttLIa5sxqmT36wxJtmlm3IJtYqyOBe1lIpYGogd6NYjQoPJ3
   NNoyCP6DA+xu4FeeKmF5/ylr7rHzvfdR/itKxoM6cq7Tl1/rJalgOh8kV
   hrORCO59SfQCILx/wIV5C6y35AUY3fZqiLR4h2RB3VA/TjSOBmnFbAZse
   sNwM2CGFNSOLa8FARfaEfr3Z838Tq+9cUR06XWVuEc3X3Tm7shQfPymEv
   JTqGf7oVthxuiOTY9MsApUCnCGvRsjtZ0l2KbU+4htf0WU84Q2Er2yCS3
   g==;
X-CSE-ConnectionGUID: OvOp3KnMS4+pkYKEpQJY1A==
X-CSE-MsgGUID: I0sV/nSQSfKog+kMCZ2v1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4999721"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4999721"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:31:45 -0800
X-CSE-ConnectionGUID: WqF9SsJrQHSOYyoxEq2uEw==
X-CSE-MsgGUID: eESESp6QTDWzXE8D6hTcUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13576950"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:31:39 -0800
Message-ID: <996526e8-97e3-4161-8e83-f10af12b9530@linux.intel.com>
Date: Wed, 2 Dec 2026 17:31:36 +0800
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
Subject: Re: [RFC PATCH 22/26] KVM: x86/pmu: Put the mediated PMU context
 lazily on slowpath VM-Exits
To: Yosry Ahmed <yosry@kernel.org>, Sean Christopherson <seanjc@google.com>,
 Peter Zijlstra <peterz@infradead.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Kan Liang <kan.liang@linux.intel.com>,
 Mingwei Zhang <mizhang@google.com>, Jim Mattson <jmattson@google.com>,
 Zide Chen <zide.chen@intel.com>, linux-perf-users@vger.kernel.org,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124002303.1785363-1-yosry@kernel.org>
 <20261124002303.1785363-23-yosry@kernel.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261124002303.1785363-23-yosry@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 11/24/2026 8:22 AM, Yosry Ahmed wrote:
> Instead of putting the guest's mediated PMU context on every slowpath
> VM-Exit, only put it on slowpath VM-Exits if perf has events conflicting
> with the mediated PMU, i.e. events on mediated-capable PMUs or on PMUs
> that deliver interrupts like guest PMIs.  Otherwise, leave the guest
> context loaded while handling slowpath VM-Exits, and put it when the
> vCPU is put (including when the vCPU task is scheduled out), or when
> perf reclaims the mediated PMU before accessing it for the host.
>
> Saving and restoring the guest's PMU state on every slowpath VM-Exit is
> expensive.  Below is the throughput (median of 10 x 5s runs) of a CPUID
> loop in a guest and of netperf TCP_RR between two guests, on AMD Turin
> and Intel Granite Rapids, with a mediated PMU before (eager) and after
> (lazy) this change, and without a vPMU.  The rows are without perf
> events (idle), and with perf events in the guest, in the host, or both:
>
>                           Turin                   Granite Rapids
>                  eager     lazy   no vPMU     eager     lazy   no vPMU
>   CPUID/s:
>     idle        547.8K  1688.6K  1816.5K     687.9K  1386.2K  1352.5K
>     guest perf  483.2K  1484.8K        -     631.6K  1266.7K        -
>     host perf   342.1K   352.5K        -     418.4K   411.4K        -
>     both        339.9K   338.4K        -     403.4K   396.2K        -
>   TCP_RR/s:
>     idle         43.4K    49.9K    50.4K      12.1K    13.7K    13.8K
>     guest perf   42.5K    50.0K        -      12.0K    13.7K        -
>     host perf    39.5K    40.1K        -      11.8K    12.0K        -
>     both         39.7K    40.0K        -      11.8K    12.0K        -

The improvement looks promising. The perfmon v6 introduces more PMU MSRs,
the lazy PMU context switch would contribute more improvement if v6 is
supported.

BTW, is there some performance data for some typical user workloads besides
these micro benchmarks? Thanks.


>
> Without perf events, CPUID throughput improves by 208% on Turin and 102%
> on Granite Rapids, reaching 93% and 100% of the throughput without a
> vPMU, and TCP_RR throughput improves by 15% and 13%, reaching 99% of the
> throughput without a vPMU.  With host perf events, KVM still puts the
> guest context on every slowpath VM-Exit, and throughput is within 3% of
> before.
>
> KVM already accesses guest PMU state in hardware while the guest context
> is loaded, including the LVTPC.  Conflicting events can only be added
> after perf reclaims the mediated PMU, and conflicts are checked with
> IRQs disabled after the VM-Exit, so host events never run with the guest
> context loaded.  As loading and putting the guest context is idempotent,
> it doesn't matter which path puts it first.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---
>  arch/x86/kvm/pmu.c       | 10 ++++++++++
>  arch/x86/kvm/pmu.h       |  1 +
>  arch/x86/kvm/x86.c       | 10 ++++++++--
>  include/linux/kvm_host.h |  5 +++--
>  virt/kvm/kvm_main.c      |  4 +++-
>  5 files changed, 25 insertions(+), 5 deletions(-)
>
> diff --git a/arch/x86/kvm/pmu.c b/arch/x86/kvm/pmu.c
> index d56cd0fa817d7..4879578c7d579 100644
> --- a/arch/x86/kvm/pmu.c
> +++ b/arch/x86/kvm/pmu.c
> @@ -223,6 +223,16 @@ void kvm_handle_guest_mediated_pmi(void)
>  	kvm_make_request(KVM_REQ_PMI, vcpu);
>  }
>  
> +void kvm_handle_mediated_pmu_reclaim(void)
> +{
> +	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
> +
> +	if (WARN_ON_ONCE(!vcpu || !kvm_vcpu_has_mediated_pmu(vcpu)))
> +		return;
> +
> +	kvm_mediated_pmu_put(vcpu);
> +}
> +
>  static inline void __kvm_perf_overflow(struct kvm_pmc *pmc, bool in_pmi)
>  {
>  	struct kvm_pmu *pmu = pmc_to_pmu(pmc);
> diff --git a/arch/x86/kvm/pmu.h b/arch/x86/kvm/pmu.h
> index 317848ac3df7b..89807e7a3c771 100644
> --- a/arch/x86/kvm/pmu.h
> +++ b/arch/x86/kvm/pmu.h
> @@ -73,6 +73,7 @@ extern bool enable_mediated_pmu;
>  void kvm_pmu_ops_update(const struct kvm_pmu_ops *pmu_ops);
>  
>  void kvm_handle_guest_mediated_pmi(void);
> +void kvm_handle_mediated_pmu_reclaim(void);
>  
>  static inline bool kvm_pmu_has_perf_global_ctrl(struct kvm_pmu *pmu)
>  {
> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 8370ccceadb82..7fb954ed8e84b 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -2708,6 +2708,11 @@ void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
>  		srcu_read_unlock(&vcpu->kvm->srcu, idx);
>  	}
>  
> +	if (kvm_vcpu_has_mediated_pmu(vcpu)) {
> +		scoped_guard(irqsave)
> +			kvm_mediated_pmu_put(vcpu);
> +	}
> +
>  	kvm_x86_call(vcpu_put)(vcpu);
>  	vcpu->arch.last_host_tsc = rdtsc();
>  }
> @@ -7176,7 +7181,8 @@ int kvm_x86_vendor_init(struct kvm_x86_init_ops *ops)
>  #endif
>  
>  	__kvm_register_perf_callbacks(ops->handle_intel_pt_intr,
> -				      enable_mediated_pmu ? kvm_handle_guest_mediated_pmi : NULL);
> +				      enable_mediated_pmu ? kvm_handle_guest_mediated_pmi : NULL,
> +				      enable_mediated_pmu ? kvm_handle_mediated_pmu_reclaim : NULL);
>  
>  	if (IS_ENABLED(CONFIG_KVM_SW_PROTECTED_VM) && tdp_mmu_enabled)
>  		kvm_caps.supported_vm_types |= BIT(KVM_X86_SW_PROTECTED_VM);
> @@ -8433,7 +8439,7 @@ static int vcpu_enter_guest(struct kvm_vcpu *vcpu)
>  
>  	kvm_load_host_pkru(vcpu);
>  
> -	if (kvm_vcpu_has_mediated_pmu(vcpu))
> +	if (kvm_vcpu_has_mediated_pmu(vcpu) && perf_has_mediated_pmu_conflicts())
>  		kvm_mediated_pmu_put(vcpu);
>  
>  	/*
> diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
> index 6debea9c255ee..3656fa2212c8e 100644
> --- a/include/linux/kvm_host.h
> +++ b/include/linux/kvm_host.h
> @@ -1825,11 +1825,12 @@ static inline bool kvm_arch_intc_initialized(struct kvm *kvm)
>  unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu);
>  
>  void __kvm_register_perf_callbacks(unsigned int (*pt_intr_handler)(void),
> -				   void (*mediated_pmi_handler)(void));
> +				   void (*mediated_pmi_handler)(void),
> +				   void (*mediated_pmu_reclaim_handler)(void));
>  
>  static inline void kvm_register_perf_callbacks(void)
>  {
> -	__kvm_register_perf_callbacks(NULL, NULL);
> +	__kvm_register_perf_callbacks(NULL, NULL, NULL);
>  }
>  
>  void kvm_unregister_perf_callbacks(void);
> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 2b9a46bfd3696..1bd3aa2227d28 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -6603,10 +6603,12 @@ static struct perf_guest_info_callbacks kvm_guest_cbs = {
>  };
>  
>  void __kvm_register_perf_callbacks(unsigned int (*pt_intr_handler)(void),
> -				   void (*mediated_pmi_handler)(void))
> +				   void (*mediated_pmi_handler)(void),
> +				   void (*mediated_pmu_reclaim_handler)(void))
>  {
>  	kvm_guest_cbs.handle_intel_pt_intr = pt_intr_handler;
>  	kvm_guest_cbs.handle_mediated_pmi = mediated_pmi_handler;
> +	kvm_guest_cbs.reclaim_mediated_pmu = mediated_pmu_reclaim_handler;
>  
>  	perf_register_guest_info_callbacks(&kvm_guest_cbs);
>  }
