Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817727;
	b=3IkR/2+dxHYyq1W9QIrrrLeECm9iLNWG7niGAi0UZJFC0y8H8Sc4Yz6a27k1pJFh8KJh
	 90SE5FOyHaEUDmQj51/O6okEy0PwRvAymS1sCppDTK4bvVl5A3oqDxnWiB+Rqi0neyOlY
	 xKgxVnTEJMiP0PkG59I0FXk55/lWGYsQ836EFOqw3ggfEyESzKxTYwOLj0ayK8QfuibXy
	 G+/uMa865xuFPh4G2C7uaHt3+hMwYUIV2/ymQvS9UCPn0Z2fLa7mlVu8gEjS/vIwnH/Sb
	 oVUE7n42Qr3umfjlfeC1v4pcEm/9QiSeA70Fk7wK7d8DbJmRx18EFG2MgUZYB17FGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aQhLfC/0Ff+yK+2JJ8doQuCOFGBZDo91iDyftBeA330=;
	b=w/A2FTw2DcqC/L/GtqlrAJtQh3YTLUTFrGnkPjM/qkUceDBBeqL3BeU+ivAW/CDI/RQ4
	 ++gnFwFhpwVeH+vqFUUuIfX2CE1OE3FTxmmyXI7+nF3Fw74dGUJlVjqcUg7fG5IUZYVkS
	 wV5FSkLA1YU/mRTib4q0iYSnfNhXtuof3ZfThnDhtlOuxMFwawVP+Qh/LlKsAoi0Ryjc0
	 8I3c0PFJwlm2Ay0al5x0Toq5gAMhfCYOmj/EvOtBGEnb5ul7qiucXDk1W0tdR1f0jp53t
	 w8d8fgB9t3+8h4CcZFFHplzvPgw2mwePIVp//r/RPvscKBlWgrbbqykdOWEBAhVU13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQrsbNbW;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D072606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 12:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D072606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQrsbNbW
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so399319b3a.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 04:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817726; x=1797422526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQhLfC/0Ff+yK+2JJ8doQuCOFGBZDo91iDyftBeA330=;
        b=dQrsbNbWPrTyFL2Zetz7Ofo37To/XncoYN4px9Jr0qqFWtbDypqra+Qo3QflLObFuV
         4QgqPCqBLUMOB+nJGs6SretMEUV0Yruul3xm3Nx+b1bvq/TTr0gV4bMeGMBKhNWPT5xD
         P81/ZoWarGiFGCEr0HkuNymSywtjm35AEasZjjDXD3TYfeg4h8o0VmhROMzE6CXKq1u9
         q+dvg1snMNxGpnhryu/XIVAdYIb5WGOJHF2sxBdpxaR9DR9P3TZ/5tQ117glcw0qhU7Z
         Bn9du7h0e4d70c1UCPHPBHoXsHQF1CYc4IWwJ3KIEUSWX93FTIF3XRtewOOuvPIBtH1e
         I5KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817726; x=1797422526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQhLfC/0Ff+yK+2JJ8doQuCOFGBZDo91iDyftBeA330=;
        b=VVfnfQuSvgs7mlX4sLYJp+1EbuQ+yxwvO4UzZ6287yEPpURVYIZHU4GZJctV63RlqX
         0muljzZoHKEaeLe4xkyCWKKeMJ0FVfX1MWaNig2xSHP1gFY8tL+5UMRHLkX8J7Hqsl1w
         +UZ1SWQ4MnFOhNI1kK03akWNxF8WAS61tq9eYIYnv7O5i+mndRLhqdoMKVLp9STUgrjJ
         EQcy+aqpXS1LFoJPckw0FK8+uVkp2BTvfYTk4NPDfGgW7cVXf8o/EzdRVqLWozOQ/3h9
         GWgyRUZ2Oaq1P0u1qqFpp6ad5t+3Qbab7ryJfB+e54ktuwhnZOSUIF5PTx7fHou1CVIy
         MKRg==
X-Forwarded-Encrypted: i=1; AL+hErFaoxYEEVaMvBF9agEumwam9WZT9JyEtEALS6Cxl23Bn3PYBugFZM/Nx09wXVMdkZsB1r4jheMmh3n1iOZ65NEE@vger.kernel.org
X-Gm-Message-State: AB4q+uFIT5eoWBdr2FnDfd2tOrbh5HMBjkts/aIfI76d5EQmwXiW/fch
	9BVNk6TbbUMN13D0YWXE4E3ap/siCEqA5HYSYIx2s4orT/lKiXxsa8O4
X-Gm-Gg: AZFdTZfy45fKT9oauvTonC/6oWConLIsBca4UEVE+fMqyoR0afz7F5zvHE2xSgMOxhD
	sXHqVaqwYhzJbeyYmvT2jx5rptRU8CSECT6mjpV1ISYAesd+NgzMwG78+9ivDQxomuqAcEAcKcF
	Z0br3bZiL7kZe9yNc0UQomS0QAwSZyQOiQ5j7IPfHZUZiS1lP3kfOv0cHN0cEG1c/f/LOYoNKKJ
	68q8kcvIZnSGEmGO7da9/W73bLdb14hjF6+qMGKejN6HWU4Dk8vSdqdw337vN+deamRi0M0BBB/
	AvqIHkNHqTtRH07UjP2ySf9Jx1cTy7LyxO4pL/F8Goc1CVS2Yq8Ttdm/eK+7wo1KGILvjq2dOAz
	zRVfIHb9caDZLGgpJc/t5qe5AOKsv/kpeLpXMx9GQvWKKRbkMiyMOIVn1zkdfD8D9Kn2iIwEUpe
	cIOkOv4hRbQqgJByhq+AnmDWaiHFYSSmr2ipeXVwFAfP0RA6efOxrxcBdmiY/77D59rpzcxuPMb
	Z0coQ9PD5Bo5GwnF5+gqr+AON+VfuXACE0ufQr3gZFWqXOouNECuGmRk94tlPMysDhRdNvM/YY9
	R0mW18XXIFliHed5Cp808GcQojm5hOrTTjQ=
X-Received: by 2002:a05:6a00:2ea1:b0:8e2:a5ee:b3ac with SMTP id d2e1a72fcca58-8e4fb2cc4c5mr3040123b3a.17.1796817725531;
        Wed, 09 Dec 2026 04:02:05 -0800 (PST)
Received: from [192.168.0.129] ([45.64.236.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d3ad2sm1579403b3a.15.2026.12.09.04.01.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:02:05 -0800 (PST)
Message-ID: <7cd0bcbe-3920-4dfb-a66a-25d7c890d1be@gmail.com>
Date: Wed, 9 Dec 2026 17:31:22 +0530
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
Subject: Re: [PATCH v3] x86/events/amd/iommu: Use a per-IOMMU cpumask
To: Vasant Hegde <vasant.hegde@amd.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com,
 acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org
Cc: x86@kernel.org, dave.hansen@linux.intel.com, tglx@kernel.org,
 bp@alien8.de, hpa@zytor.com, iommu@lists.linux.dev, joro@8bytes.org,
 suravee.suthikulpanit@amd.com, sandipan.das@amd.com, ctshao@google.com
References: <20261116115350.13740-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Sandipan Das <sandipan.osd@gmail.com>
In-Reply-To: <20261116115350.13740-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/11/26 17:23, Vasant Hegde wrote:
> IOMMU performance counters are accessed via MMIO. The AMD IOMMU PMUs
> share one global cpumask, fixed to CPU0, so every IOMMU's events are
> read through the same CPU. That prevents collecting per-NUMA-node
> numbers (for example perf stat --per-socket). The mask is also never
> updated, so counting stops if that CPU goes offline.
> 
> Give each IOMMU PMU its own cpumask. The CPU is chosen from the online
> CPUs of the NUMA node of the IOMMU's PCI device, via
> amd_iommu_idx_to_dev(). If the node is unknown or has no online CPU,
> any online CPU is used. If no online CPU exists at all, that PMU is
> not registered.
> 
> A CPU hotplug callback moves the reader when that CPU goes offline,
> preferring another online CPU on the same node. If the reader had to
> leave the node, it moves back when a CPU on that node comes online.
> Events are pinned to the current reader so they share one context and
> migrate together.
> 
> Assisted-by: Cursor
> Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
> ---
> Changes from v2:
>    - Addressed Sashiko review comment and added lock in sysfs read path
> 
> V2: https://lore.kernel.org/linux-iommu/20261113150502.685887-1-vasant.hegde@amd.com/
> 
> Changes since v1:
>   - Rebased on top of v7.4-rc2
>   - Added hotplug support
> 
> V1: https://lore.kernel.org/linux-iommu/20260517114026.6817-1-vasant.hegde@amd.com/
> 
> -Vasant
> 
>   arch/x86/events/amd/iommu.c | 147 ++++++++++++++++++++++++++++++++++--
>   drivers/iommu/amd/init.c    |   7 ++
>   include/linux/amd-iommu.h   |   1 +
>   include/linux/cpuhotplug.h  |   1 +
>   4 files changed, 151 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/x86/events/amd/iommu.c b/arch/x86/events/amd/iommu.c
> index f332c7089bd5..b4ed454a0636 100644
> --- a/arch/x86/events/amd/iommu.c
> +++ b/arch/x86/events/amd/iommu.c
> @@ -10,6 +10,7 @@
>   
>   #define pr_fmt(fmt)	"perf/amd_iommu: " fmt
>   
> +#include <linux/device.h>
>   #include <linux/perf_event.h>
>   #include <linux/init.h>
>   #include <linux/cpumask.h>
> @@ -43,6 +44,8 @@ struct perf_amd_iommu {
>   	u8 max_counters;
>   	u64 cntr_assign_mask;
>   	raw_spinlock_t lock;
> +	int node;
> +	cpumask_t cpumask;
>   };
>   
>   static LIST_HEAD(perf_amd_iommu_list);
> @@ -131,13 +134,32 @@ static struct amd_iommu_event_desc amd_iommu_v2_event_descs[] = {
>   /*---------------------------------------------
>    * sysfs cpumask attributes
>    *---------------------------------------------*/
> -static cpumask_t iommu_cpumask;
> -
>   static ssize_t _iommu_cpumask_show(struct device *dev,
>   				   struct device_attribute *attr,
>   				   char *buf)
>   {
> -	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(&iommu_cpumask));
> +	struct pmu *pmu = dev_get_drvdata(dev);
> +	struct perf_amd_iommu *perf_iommu =
> +			container_of(pmu, struct perf_amd_iommu, pmu);
> +	unsigned long flags;
> +	cpumask_var_t mask;
> +	ssize_t ret;
> +
> +	if (!alloc_cpumask_var(&mask, GFP_KERNEL))
> +		return -ENOMEM;
> +
> +	/*
> +	 * Hotplug clears the outgoing reader and then sets the new one.
> +	 * Copy under the lock so a reader cannot observe an empty mask.
> +	 */
> +	raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +	cpumask_copy(mask, &perf_iommu->cpumask);
> +	raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +
> +	ret = sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(mask));
> +	free_cpumask_var(mask);
> +
> +	return ret;
>   }
>   static DEVICE_ATTR(cpumask, S_IRUGO, _iommu_cpumask_show, NULL);
>   
> @@ -207,7 +229,11 @@ static int clear_avail_iommu_bnk_cntr(struct perf_amd_iommu *perf_iommu,
>   
>   static int perf_iommu_event_init(struct perf_event *event)
>   {
> +	struct perf_amd_iommu *perf_iommu =
> +			container_of(event->pmu, struct perf_amd_iommu, pmu);
>   	struct hw_perf_event *hwc = &event->hw;
> +	unsigned long flags;
> +	unsigned int cpu;
>   
>   	/* test the event attr type check for PMU enumeration */
>   	if (event->attr.type != event->pmu->type)
> @@ -224,6 +250,18 @@ static int perf_iommu_event_init(struct perf_event *event)
>   	if (event->cpu < 0)
>   		return -EINVAL;
>   
> +	/*
> +	 * Counters are read via MMIO from one CPU. Pin every event there so
> +	 * they share a context and move together when that CPU goes offline.
> +	 */
> +	raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +	cpu = cpumask_first(&perf_iommu->cpumask);
> +	raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +	if (cpu >= nr_cpu_ids)
> +		return -ENODEV;
> +
> +	event->cpu = cpu;
> +
>   	/* update the hw_perf_event struct with the iommu config data */
>   	hwc->conf  = event->attr.config;
>   	hwc->conf1 = event->attr.config1;
> @@ -417,9 +455,93 @@ static const struct pmu iommu_pmu __initconst = {
>   	.capabilities	= PERF_PMU_CAP_NO_EXCLUDE,
>   };
>   
> +/*
> + * Pick a CPU to read this IOMMU's counters. Prefer an online CPU on
> + * @node. @except is skipped so a CPU going offline is not chosen again;
> + * pass -1 when any online CPU is acceptable.
> + */
> +static unsigned int iommu_pmu_pick_cpu(int node, int except)
> +{
> +	unsigned int cpu = nr_cpu_ids;
> +
> +	if (node != NUMA_NO_NODE)
> +		cpu = cpumask_any_and_but(cpumask_of_node(node),
> +					  cpu_online_mask, except);
> +	if (cpu >= nr_cpu_ids)
> +		cpu = cpumask_any_but(cpu_online_mask, except);
> +
> +	return cpu;
> +}
> +
> +static int iommu_pmu_cpu_offline(unsigned int cpu)
> +{
> +	struct perf_amd_iommu *perf_iommu;
> +	unsigned long flags;
> +	unsigned int target;
> +
> +	list_for_each_entry(perf_iommu, &perf_amd_iommu_list, list) {
> +		raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +		if (!cpumask_test_and_clear_cpu(cpu, &perf_iommu->cpumask)) {
> +			raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +			continue;
> +		}
> +
> +		target = iommu_pmu_pick_cpu(perf_iommu->node, cpu);
> +		if (target < nr_cpu_ids)
> +			cpumask_set_cpu(target, &perf_iommu->cpumask);
> +		raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +
> +		if (target < nr_cpu_ids)
> +			perf_pmu_migrate_context(&perf_iommu->pmu, cpu, target);
> +	}
> +
> +	return 0;
> +}
> +
> +static int iommu_pmu_cpu_online(unsigned int cpu)
> +{
> +	struct perf_amd_iommu *perf_iommu;
> +	unsigned long flags;
> +	unsigned int target;
> +
> +	list_for_each_entry(perf_iommu, &perf_amd_iommu_list, list) {
> +		if (perf_iommu->node != NUMA_NO_NODE &&
> +		    cpu_to_node(cpu) != perf_iommu->node)
> +			continue;
> +
> +		raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +		if (cpumask_empty(&perf_iommu->cpumask)) {
> +			cpumask_set_cpu(cpu, &perf_iommu->cpumask);
> +			raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +			continue;
> +		}
> +
> +		/*
> +		 * A reader that fell off this node, because every local CPU
> +		 * was offline, moves back when a local CPU returns.
> +		 */
> +		target = cpumask_first(&perf_iommu->cpumask);
> +		if (perf_iommu->node == NUMA_NO_NODE ||
> +		    cpu_to_node(target) == perf_iommu->node) {
> +			raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +			continue;
> +		}
> +
> +		cpumask_clear(&perf_iommu->cpumask);
> +		cpumask_set_cpu(cpu, &perf_iommu->cpumask);
> +		raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +
> +		perf_pmu_migrate_context(&perf_iommu->pmu, target, cpu);
> +	}
> +
> +	return 0;
> +}
> +
>   static __init int init_one_iommu(unsigned int idx)
>   {
>   	struct perf_amd_iommu *perf_iommu;
> +	struct device *dev;
> +	unsigned int cpu;
>   	int ret;
>   
>   	perf_iommu = kzalloc_obj(struct perf_amd_iommu);
> @@ -440,6 +562,17 @@ static __init int init_one_iommu(unsigned int idx)
>   		return -EINVAL;
>   	}
>   
> +	dev = amd_iommu_idx_to_dev(idx);
> +	perf_iommu->node = dev ? dev_to_node(dev) : NUMA_NO_NODE;
> +	cpu = iommu_pmu_pick_cpu(perf_iommu->node, -1);
> +	if (cpu >= nr_cpu_ids) {
> +		pr_warn("Failed to find online CPU for IOMMU %d.\n", idx);
> +		kfree(perf_iommu);
> +		return -ENODEV;
> +	}
> +
> +	cpumask_set_cpu(cpu, &perf_iommu->cpumask);
> +
>   	snprintf(perf_iommu->name, IOMMU_NAME_SIZE, "amd_iommu_%u", idx);
>   
>   	ret = perf_pmu_register(&perf_iommu->pmu, perf_iommu->name, -1);
> @@ -483,8 +616,12 @@ static __init int amd_iommu_pc_init(void)
>   		return -ENODEV;
>   	}
>   
> -	/* Init cpumask attributes to only core 0 */
> -	cpumask_set_cpu(0, &iommu_cpumask);
> +	ret = cpuhp_setup_state(CPUHP_AP_PERF_X86_AMD_IOMMU_ONLINE,
> +				"perf/x86/amd/iommu:online",
> +				iommu_pmu_cpu_online, iommu_pmu_cpu_offline);
> +	if (ret)
> +		pr_warn("Failed to install CPU hotplug callback (%d)\n", ret);
> +
>   	return 0;
>   }
>   
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index 3dd4ff145e55..f13aa858fd50 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -4077,6 +4077,13 @@ struct amd_iommu *get_amd_iommu(unsigned int idx)
>   	return NULL;
>   }
>   
> +struct device *amd_iommu_idx_to_dev(unsigned int idx)
> +{
> +	struct amd_iommu *iommu = get_amd_iommu(idx);
> +
> +	return iommu ? &iommu->dev->dev : NULL;
> +}
> +
>   /****************************************************************************
>    *
>    * IOMMU EFR Performance Counter support functionality. This code allows
> diff --git a/include/linux/amd-iommu.h b/include/linux/amd-iommu.h
> index 5c9dcf720f84..e3bddbe1c21b 100644
> --- a/include/linux/amd-iommu.h
> +++ b/include/linux/amd-iommu.h
> @@ -67,6 +67,7 @@ int amd_iommu_pc_set_reg(struct amd_iommu *iommu, u8 bank, u8 cntr, u8 fxn,
>   int amd_iommu_pc_get_reg(struct amd_iommu *iommu, u8 bank, u8 cntr, u8 fxn,
>   		u64 *value);
>   struct amd_iommu *get_amd_iommu(unsigned int idx);
> +struct device *amd_iommu_idx_to_dev(unsigned int idx);
>   
>   #ifdef CONFIG_KVM_AMD_SEV
>   int amd_iommu_snp_disable(void);
> diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
> index 1b6dba159bb2..468e61c98e80 100644
> --- a/include/linux/cpuhotplug.h
> +++ b/include/linux/cpuhotplug.h
> @@ -205,6 +205,7 @@ enum cpuhp_state {
>   	CPUHP_AP_PERF_X86_UNCORE_ONLINE,
>   	CPUHP_AP_PERF_X86_AMD_UNCORE_ONLINE,
>   	CPUHP_AP_PERF_X86_AMD_POWER_ONLINE,
> +	CPUHP_AP_PERF_X86_AMD_IOMMU_ONLINE,
>   	CPUHP_AP_PERF_S390_CF_ONLINE,
>   	CPUHP_AP_PERF_S390_SF_ONLINE,
>   	CPUHP_AP_PERF_ARM_CCI_ONLINE,

Reviewed-by: Sandipan Das <sandipan.osd@gmail.com>

