Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.37.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900563;
	b=bvJHbRQb+b0tQmU4XyzYgymvAnTOsz651cbAoXtsveaxp+KlIHuYjI4nUGv38OxNtwdm
	 NxrH2ELM5SK5Jnunc5p/3QAIFSdmgtfW/geGb8KzQ1WcgAkEYuR2eed2FMbfWKgd05oRO
	 GiCUYwhDA2WEB41qBkouqSd7fCOdUuTdLrCnxQ0z6Dex6whEFncbnnVo0EO4ieZiHC5ag
	 0XLSVMrkPMCD0aJ9fsySH2ElC+lBxktwi6DRUZsy4bgw1vJ9Pf1bZ11c/GW3I4/gYZ/pE
	 QkwgLYO4EuGHyj/iXZxMoZsqQGWSUvg9uUJBn/4cCPsPV0Ym0HCoPRPbMQ6ZvhwhRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=115jJ14lqOBcHKq0pmOpK+0ljfUqKf5kV7tChE8K93U=;
	b=qDFX3xPgvGEi4DujQKioo3zvB2w4bQsjvgMIbVU/IJckN7bCUBd8RIeZvn2CxNQMb2oT
	 dWMz/leOYq8o7i81YnD2HDilbjETUCvT9xesqeRctcmyg/ahntqF5Nk4KYHYvQI3zZ75p
	 V2MSE1TwttHMs18xGpqpR1coMNwnlMm8olgFp0jcA7AOO7+gOdul5iBLRgi4fvv1LbpQs
	 wT9ZjiN/gU6jvQzY4+BDYJ6JFn6WqAB+b8zMgp0HyZ1tabap7m03zhvLkDSQVI/tw5LDH
	 8v3vksMFKeuolyGLq7oxj6EvO7HoSXiXEZLi4NlD2dKVKSmlXJfrvgS3UdCD90iZwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b="j/KpP44c";
	arc=none smtp.remote-ip=139.138.37.100
Received: from esa12.hc1455-7.c3s2.iphmx.com (esa12.hc1455-7.c3s2.iphmx.com [139.138.37.100])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4982F606A333;
	Tue, 22 Dec 2026 00:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4982F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=j/KpP44c
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797900562; x=1829436562;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UCNq2/8ILU4T6sD6GS4eWYwK209PnfF4m3Im7mOHtvg=;
  b=j/KpP44cKnQdLxhaTQR9U6TkWzhK6kAZMZ8BhroFVzrMuvRGWPyotZPe
   SzsrQzUbX3oYFAiPbXkJdxh93YR1lurcvrr+fiTDdqtn2+1on2r3Pojx8
   s8lxphRI1pb2X0++CFnBOZem+LEX8PzuW7zvQi40FydmAFlJM2s0o0ULY
   pMD2n5ndRmDswA/Wvr9NHiocP/vo0DTR/0svz6sgzeTpdTcI6hhanDPBH
   DRODRb2qctCN69LooktflMp2zbRtPGQEpCqWi1KBEq/K3+zG6K25GNHcY
   HRtPSksyueOSUcvi0gsXi+eG0mCCoN/VaBpRfXt8x8Ti3egeT5xUSRjxR
   A==;
X-CSE-ConnectionGUID: Nzu2mau1QuaQvyn7K3mGKA==
X-CSE-MsgGUID: SFpUNlu3Td2cW8cxzbGm0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="243954288"
X-IronPort-AV: E=Sophos;i="6.29,118,1794841200"; 
   d="scan'208";a="243954288"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa12.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:49:15 +0900
Received: from az2nlsmgm1.o.css.fujitsu.com (unknown [10.150.26.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 3A7661C000DD;
	Tue, 22 Dec 2026 00:49:15 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id E077BC0128E;
	Tue, 22 Dec 2026 00:49:14 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.124.162])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id DC3F71800118;
	Tue, 22 Dec 2026 00:49:05 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:49:02 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Zenghui Yu <zenghui.yu@linux.dev>
Cc: Tomohiro Misono <misono.tomohiro@fujitsu.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	kvmarm@lists.linux.dev
Subject: Re: [PATCH v4 4/5] irqchip/gicv3: Add workaround for FUJITSU-MONAKA
 Erratum E#030003
Message-ID: <aynInJFN82O85Fx-@FCCLS0092175.localdomain>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-4-3395c415bbe4@fujitsu.com>
 <7c62cdcf-3c25-4b5d-8d79-c55ff76e6567@linux.dev>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7c62cdcf-3c25-4b5d-8d79-c55ff76e6567@linux.dev>

Hi Zenghui,

On 12/21 22:34, Zenghui Yu wrote:
> On 11/27/26 1:36 PM, Tomohiro Misono wrote:
> > From: Kohei Enju <enju.kohei@fujitsu.com>
> > 
> > On affected FUJITSU-MONAKA CPUs, the erratum may occur when an SGI is
> > generated by writing to ICC_SGI0R_EL1, ICC_SGI1R_EL1, or ICC_ASGI1R_EL1,
> > if the operation races with CPU interface processing triggered by the
> > arrival of a higher-priority interrupt, an update to a pending
> > interrupt, or a transition of the PE to the Sleep state. When the
> > erratum occurs, the SGI is lost and the system register write does not
> > complete, causing the issuing core to hang.
> > 
> > Guest accesses to these registers are not affected by this erratum, as
> > they are trapped to EL2 and handled without issuing the affected system
> > register write.
> > 
> > Work around the erratum by writing 1 to the bit corresponding to the
> > target SGI INTID in GICR_ISPENDR0 of each target PE's GIC Redistributor,
> > instead of writing to the affected system registers.
> > 
> > Accessing a target PE's GICR_ISPENDR0 requires its Redistributor base to
> > have been discovered. Affected platforms conform to SBBR, which requires
> > PSCI for secondary CPU boot. They therefore do not use the ACPI Parking
> > protocol, which sends an IPI before the secondary CPU has initialized
> > its Redistributor. With PSCI, a secondary CPU discovers its
> > Redistributor before becoming an IPI target.
> > 
> > Signed-off-by: Kohei Enju <enju.kohei@fujitsu.com>
> > Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> > ---
> > Changes in v4:
> > - Fix unused variable 'gic_fujitsu_030003_erratum' warning.
> > 
> > Changes in v3:
> > - Remove the unnecessary DSB after writes to GICR_ISPENDR0.
> > - Fix build issue when CONFIG_ARM=y.
> > - Add an SoB of Tomohiro.
> > 
> > Changes in v2:
> > - Clarify the erratum description and document that virtual accesses are
> >   unaffected.
> > - Remove the gic_send_sgi_via_rdist() helper.
> > - Remove the write-count rationale.
> > - Use the CPU MIDR instead of the SoC ID for filtering.
> > ---
> >  Documentation/arch/arm64/silicon-errata.rst |  2 ++
> >  drivers/irqchip/irq-gic-v3.c                | 35 +++++++++++++++++++++++++++++
> >  2 files changed, 37 insertions(+)
> > 
> > diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
> > index 01db1b906ba4..e6bbc54208b1 100644
> > --- a/Documentation/arch/arm64/silicon-errata.rst
> > +++ b/Documentation/arch/arm64/silicon-errata.rst
> > @@ -403,6 +403,8 @@ stable kernels.
> >  +----------------+-----------------+-----------------+-----------------------------+
> >  | Fujitsu        | MONAKA          | E#030002        | FUJITSU_ERRATUM_030002      |
> >  +----------------+-----------------+-----------------+-----------------------------+
> > +| Fujitsu        | MONAKA GICv3/v4 | E#030003        | N/A                         |
> > ++----------------+-----------------+-----------------+-----------------------------+
> >  +----------------+-----------------+-----------------+-----------------------------+
> >  | ASR            | ASR8601         | #8601001        | N/A                         |
> >  +----------------+-----------------+-----------------+-----------------------------+
> > diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
> > index 94873646d46f..c28447966158 100644
> > --- a/drivers/irqchip/irq-gic-v3.c
> > +++ b/drivers/irqchip/irq-gic-v3.c
> > @@ -80,6 +80,8 @@ static DEFINE_STATIC_KEY_FALSE(gic_nvidia_t241_erratum);
> >  
> >  static DEFINE_STATIC_KEY_FALSE(gic_arm64_2941627_erratum);
> >  
> > +static __maybe_unused DEFINE_STATIC_KEY_FALSE(gic_fujitsu_030003_erratum);
> > +
> >  static struct gic_chip_data gic_data __read_mostly;
> >  static DEFINE_STATIC_KEY_TRUE(supports_deactivate_key);
> >  
> > @@ -240,6 +242,9 @@ static DEFINE_PER_CPU(bool, has_rss);
> >  #define gic_data_rdist()		(this_cpu_ptr(gic_data.rdists.rdist))
> >  #define gic_data_rdist_rd_base()	(gic_data_rdist()->rd_base)
> >  #define gic_data_rdist_sgi_base()	(gic_data_rdist_rd_base() + SZ_64K)
> > +#define gic_data_rdist_cpu(cpu)		(per_cpu_ptr(gic_data.rdists.rdist, cpu))
> > +#define gic_data_rdist_rd_base_cpu(cpu)	(gic_data_rdist_cpu(cpu)->rd_base)
> > +#define gic_data_rdist_sgi_base_cpu(cpu)	(gic_data_rdist_rd_base_cpu(cpu) + SZ_64K)
> 
> Nitpick: these macros can be better aligned if you write them as:

I see. I'll update in the next revision.

> 
> #define gic_data_rdist()		(this_cpu_ptr(gic_data.rdists.rdist))
> #define gic_data_rdist_rd_base()	(gic_data_rdist()->rd_base)
> #define gic_data_rdist_sgi_base()	(gic_data_rdist_rd_base() + SZ_64K)
> 
> #define gic_data_rdist_cpu(c)		(per_cpu_ptr(gic_data.rdists.rdist, c))
> #define gic_data_rdist_rd_base_cpu(c)	(gic_data_rdist_cpu(c)->rd_base)
> #define gic_data_rdist_sgi_base_cpu(c)	(gic_data_rdist_rd_base_cpu(c) + SZ_64K)
> 
> >  
> >  /* Our default, arbitrary priority value. Linux only uses one anyway. */
> >  #define DEFAULT_PMR_VALUE	0xf0
> > @@ -1388,6 +1393,16 @@ static void gic_ipi_send_mask(struct irq_data *d, const struct cpumask *mask)
> >  	 */
> >  	dsb(ishst);
> >  
> > +	if (static_branch_unlikely(&gic_fujitsu_030003_erratum)) {
> > +		for_each_cpu(cpu, mask) {
> > +			void __iomem *base = gic_data_rdist_sgi_base_cpu(cpu);
> > +
> > +			writel_relaxed(BIT(d->hwirq), base + GICR_ISPENDR0);
> > +		}
> > +
> > +		return;
> > +	}
> > +
> >  	for_each_cpu(cpu, mask) {
> >  		u64 cluster_id = MPIDR_TO_SGI_CLUSTER_ID(gic_cpu_to_affinity(cpu));
> >  		u16 tlist;
> > @@ -1874,6 +1889,18 @@ static bool gic_enable_quirk_rk3399(void *data)
> >  	return false;
> >  }
> >  
> > +#ifdef CONFIG_ARM64
> > +static bool gic_enable_quirk_fujitsu_030003(void *data)
> > +{
> > +	if (read_cpuid_implementor() != ARM_CPU_IMP_FUJITSU ||
> > +	    read_cpuid_part_number() != FUJITSU_CPU_PART_MONAKA)
> > +		return false;
> > +
> > +	static_branch_enable(&gic_fujitsu_030003_erratum);
> > +	return true;
> > +}
> > +#endif
> > +
> >  static bool rd_set_non_coherent(void *data)
> >  {
> >  	struct gic_chip_data *d = data;
> > @@ -1954,6 +1981,14 @@ static const struct gic_quirk gic_quirks[] = {
> >  		.mask	= 0xff000fff,
> >  		.init	= gic_enable_quirk_rk3399,
> >  	},
> > +#ifdef CONFIG_ARM64
> > +	{
> > +		.desc	= "GICv3: FUJITSU-MONAKA Erratum E#030003",
> > +		.iidr	= 0x0403043b,
> > +		.mask	= 0xffffffff,
> > +		.init	= gic_enable_quirk_fujitsu_030003,
> > +	},
> > +#endif
> >  	{
> >  	}
> >  };
> 
> Otherwise this looks good,
> 
> Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks for reviewing.

Thanks,
Kohei
