Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772061;
	b=wSIONYdL5t/LKQS8/Q2PisAAGJ8xFNJpakPH1eE57NQRSfICDo2GOum3/pnQhOGjSYbt
	 S2F+ul/j1BQ0lOMD7kc7wpEhjfVUTyRSKCD81qEnLdNtUCEvmp2DTd+A7FqOgp2SSqWui
	 SeKJ31q+2DGGLHRz7cexozCvOnNMt1vMH9K6I7BhRLP2RLxIObueERhoQ4UDo5BaGkXqD
	 vPq+ILFHKMISq7I7hiNZJ3fSptDw0OSZ6HoA3LsT56G9VO+tjBIMWbJL4KI8Qy0+ohGJI
	 Wi3vWSTqKoUwN4Rq9JI/urYFoG7h1d4rZkewhC7HKoTInXiiFvt9EraVzp6sNAMaFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wHbO79gRSr0hqCij5uLN/LvKYjAA8m524qH2eTyB02A=;
	b=xw2q66PFeXaayZWeowd5fUeiQObihIU2HJsHpBbZFVhOmrJ3Btqv8ovkzweRE5xqZvZ0
	 AupX8Tvn6oyQW0eTvXcxmU/0T/qwumKe/DwPLyh1q49SSzHTa6wIeTCQ371d8UglpvVsR
	 XWt9Idj/eiSrGg5mAYlI8ObwEyoY6C8FQJdDBDQRQTBhX7HbMHaswUDoxAlCmymb1TC/Y
	 +KPLk+KFI2O4e0WmPVvzxtZnVIv8mgyXKigbsYdlOcr9cZs+3FkavDv97wqDLACG9AunF
	 9AkpGwn0Fk07OrsJRCpEavaEYjBzZ10X0X5dvP+BRPtTyjTulkFPe64b5SHSFBMp9Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHzYQp2Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016EE606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 23:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHzYQp2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881F61F00936;
	Tue,  8 Dec 2026 23:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772060;
	bh=wHbO79gRSr0hqCij5uLN/LvKYjAA8m524qH2eTyB02A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jHzYQp2QaI+q7ce6P3+T/2C8IEY56GA/odKgNxtsNHTaVD5m9EptjBK5edEpQ4WcB
	 xqhfuvUPXeadjL6203YNy4aefrK4x7rvN3O40rbIyfCEEa7EHyWS34vO28HYEeFV4C
	 maYpDN0hd5Ij8/uhp/0RHW6dvPkSoxOrwNcRRWa90OkqSqeYca3yVX98FyJ+Q4gher
	 0n0T39H1yhZsNCVdNrTOnTwhphdppp853T4tIbW+xnI1CfSqQRHtTlM1mfjz3a/SEJ
	 e34awOuRmYKvTmK9hKIDyAIz+o+79sBCZsiK3YxvQGSjS+CARP3p+NV9EnAOIopq75
	 rvBLkV0KMWlvQ==
Message-ID: <sashiko-outbox-257654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] perf/arm-cmn: Convert to PERF_PMU_SCOPE_DEVICE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208230615.2475762-4-harisokn@amazon.com>
References: <20261208230615.2475762-1-harisokn@amazon.com>
 <20261208230615.2475762-4-harisokn@amazon.com>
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
Date: Tue, 08 Dec 2026 23:21:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/arm-cmn: arm_cmn_probe() ignores irq_set_affinity()
  failures
--

commit dcaa31e4aadb37901d7d53423094765ddb594bd8
Author: Haris Okanovic <harisokn@amazon.com>

perf/arm-cmn: Convert to PERF_PMU_SCOPE_DEVICE

This commit converts the Arm CMN PMU driver to PERF_PMU_SCOPE_DEVICE,
removing its private CPU tracking, hotplug hooks, and cpumask attribute in
favor of perf core's device-scope callbacks.

> diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
> index 68a096c1fe6b0..5f27fe03c25a8 100644
> --- a/drivers/perf/arm-cmn.c
> +++ b/drivers/perf/arm-cmn.c

[ ... ]

> -static int arm_cmn_pmu_offline_cpu(unsigned int cpu, struct hlist_node *=
cpuhp_node)
> +static void arm_cmn_migrate_cpu(struct pmu *pmu, unsigned int cpu)
>  {
> -	struct arm_cmn *cmn;
> -	unsigned int target;
> -	int node;
> -
> -	cmn =3D hlist_entry_safe(cpuhp_node, struct arm_cmn, cpuhp_node);
> -	if (cpu !=3D cmn->cpu)
> -		return 0;
> -
> -	node =3D dev_to_node(cmn->dev);
> -
> -	target =3D cpumask_any_and_but(cpumask_of_node(node), cpu_online_mask, =
cpu);
> -	if (target >=3D nr_cpu_ids)
> -		target =3D cpumask_any_but(cpu_online_mask, cpu);
> -
> -	if (target < nr_cpu_ids)
> -		arm_cmn_migrate(cmn, target);
> +	struct arm_cmn *cmn =3D to_cmn(pmu);
> +	unsigned int i;
> =20
> -	return 0;
> +	for (i =3D 0; i < cmn->num_dtcs; i++) {
> +		WARN_ON_ONCE(irq_set_affinity(cmn->dtc[i].irq, cpumask_of(cpu)));
> +		synchronize_irq(cmn->dtc[i].irq);
> +	}
>  }

[ ... ]

> @@ -2341,10 +2300,6 @@ static int arm_cmn_init_irqs(struct arm_cmn *cmn)
>  				       dev_name(cmn->dev), &cmn->dtc[i]);
>  		if (err)
>  			return err;
> -
> -		err =3D irq_set_affinity(irq, cpumask_of(cmn->cpu));
> -		if (err)
> -			return err;
>  	next:
>  		; /* isn't C great? */
>  	}

[Severity: Medium]
Can arm_cmn_probe() now register a live PMU even when irq_set_affinity()
fails for a DTC interrupt?

Previously arm_cmn_init_irqs() returned the irq_set_affinity() error to
abort probe.  Now perf_pmu_register() -> perf_pmu_set_cpu() calls the void
arm_cmn_migrate_cpu() callback, which only warns via WARN_ON_ONCE().

If firmware describes a non-routable interrupt (for example, a GICv3
redistributor-local interrupt where gic_set_affinity() returns -EINVAL),
probe succeeds with an un-pinned DTC IRQ.

Because arm_cmn_handle_irq(), arm_cmn_event_read(), and
arm_cmn_event_clear() rely on same-CPU IRQ disablement on pmu->cpu without
locks, a DTC IRQ running on another CPU can race with event teardown and
cause a use-after-free on dtc->counters[i].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208230615.2475=
762-1-harisokn@amazon.com?part=3D3
