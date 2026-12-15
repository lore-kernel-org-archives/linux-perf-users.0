Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351104;
	b=ElLBgymRJrPJqNTFGahYlMoXkdBdYRi0ygfnlchhHV+SQkUXmRYe9GYRnKA42Ev4uKZ+
	 n4Zr2QzSkLRX11/rSGL3l+KzGRyXrl8zzLvaWbgu27PyEgYuXeK5orNZUlgXuDCFDEq31
	 MHf91vmzB3z/5bKSmk8NGhieLJ2wdCupQNWVO52ZFLkVu3jGTLbCaa66ObU45OSzpj3Uz
	 MzaIxTpN1CinUfzGZSwIMS31TbzH7B8xgK4UIKODTUktDzVxy+R+dawvcYmukSZ/hyrIM
	 ibQFf582wO7fmLJRfMBAcNImR4kBqsrSZaRa4O2scfb7P0J02wtqvMIZfbDB0gn4QWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
	b=5kHZ60LbfrodGEscjXSvM9GvJlxSXlPLEuCEPLSvjaGlsxx5wAqhA1XuB6KU2hsGq0PD
	 amNKPB5omtCZ3W6S1EmOQai5EWVbGQ0vLm6lYCFyIZZLptalQbIBnN74FVge0/tW+2EDz
	 adsEg/Hzc9NlIAbyUvk23NWfafRwCt89gVWCIK7b7064lJyfsKMw83I7hoyzVHeP1h/rQ
	 jE+ifycKHmjU+zuDsODRBi7c69Q9StWWA7DNhAZrWiqXMYW1ircaiOMthAPeIEqH5JFk8
	 HuZnAduibpzUBvZcFw9f2+KuwR6tl3EFcTDf+zlKnlr2cFZ/f+Vn/lw3g27HEBDmKKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=JHilfNzy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DB8606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=JHilfNzy
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so6940015e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351102; cv=none;
        d=google.com; s=arc-20260327;
        b=dF53r5hY9B+F/JTxVAJcGg9n4pYd6Bh9BgMDGeM9dOSn9dJ60VwvE/r1qLDCyO8qnM
         uwjwvZG5QUYLYTacDQDkW3fsDovCyrYEUWMigY0nHBT4bZfMTO07+XCu+l69biMos5Hv
         l+qHLk/Q+8ZBAymPV85ibCbzTLpPmMKAj6pdrVek0V4YaXSO0tms1b3URKOJOvfMGkK8
         JIRSPdJFEvI3zGWxPJ2MJXMjr5IgTw7BLcn3ZNpNBtuuFwXvrMiho7cKnyx5iCIfbKkr
         MwVcDcPoBHgQQ6pXQlaBu+hwR8+XA64RnbgSQs6d/ilJqhwtBFFO0OsiSNg9cA1oYNEE
         xprg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        fh=rTkuHwm8rk6I735XSdJBWua52W+FQGxhIlQi/rbgoK4=;
        b=Vxd7vy//iSF/o6Ut51VVGPtTjcvbOWLeXVdMsd52tblxu0N3geK0yfPzZzThSbKYZm
         NulJ+Zqjafk5rFZ7bH/UsWwBiQlv/DC3don7RN3SWRzFOXyxZR6hA/5AXTHZ7DPVmWgv
         TcEATB/H9FbzJ/jeWUZMS/HFKo4L93LUnbIQibU5kaXAS/rQBY5FXf/XjNeDpRQqlfN6
         CJe3MKmTLPV0kv7zJVuV7YVDLrLB45b+LGspjHtWKd92WfTQI6oGLjW+KxxDUBzZfdwS
         FiWFeA9VEWa5LkumOtDyvdcyUE4UfBHg51f3E2kBKFCrvigwUgmADwro2i1x5R+y75zi
         V9Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797351102; x=1797955902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        b=JHilfNzyeDI3KFhquG9m7MsFZo36XM1orGMlqE/X//zpAqFFclHRbfh8RuodP25K0F
         1dvD756jgBb+MDsZ3VqK503e+447a/u/dTDAZZ8UdS6zSlXimVX7jwjt8P7ThhINB0WC
         AGVDGnvk46Yc30Eh7iGGUc+aD53P58EXRdlVUXq/zv4VI/5XBA3Xl+UVxGtU+TO7bUFg
         j6FOrfa09RrNFXLDOnryo056okvtuB8LZckEfuvRqI99TfvCz7WzfQeptHkNhKHiQjH3
         2jts3cLP6J8YMYrkAVX2OBU/DIOFhkA58r1+STLI3PFhpzHMCfTKGY9MvifDqrto4+F5
         V5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351102; x=1797955902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rzyMaAaQQf/i+kaNScRjhWaseL7/7jrCmHM9juNRQnA=;
        b=uS8OsEto4Z3SKBMsaPfT1k5t6iiJV/68udnySxm3qihQ+PMLiQxpv0xR+tcYi+zzNe
         iQ8gzKov6TAqr7xcX12TkadOa+3+wboZqfKzG6Y06PU32lpgIj+tRawhw20nwqsrpg/C
         yEvQUPmLzP1XiIWKY7Tl7sgiT4zQEcUyJShycCDpieeJgsSghlS5jRPJ5ENoVk1G5p/f
         tzDgVJh8oXOCW2x7xBYHQEVfanDhaTpXB1D7O7VpSK5yr/NW4wJFO8c5D4TKr3oDJIe+
         BXspcmP8ZtOjtnA7cYo8C6s4FcuOa/Oa9dSn9jV5prbq/6+ftOEcRkbdhJaxnE+bugxf
         wAvA==
X-Forwarded-Encrypted: i=1; AL+hErF2wJg7fmtxcJfrAcEAT2Wi7YO3NCSO6k0+bZBmP1w7+qTCkPgPZjco5BuE0pdc8B2Xjl83BsJghtv3FnBbWORE@vger.kernel.org
X-Gm-Message-State: AB4q+uEkqBACOSmiWtr8RR2D9qz2h93ucrrzVqopxopfSWxkHI2OlTC1
	3kZnkfAg5KZLQSgGABrPk8kQPUxS71wuMxKKjEMMDMCpTY3ieDRBUqAklVRUckxrOJRuvUhEvui
	Q/ukYsPtgeHsCXbSnaIhoaxr5dy/mBVBAx8xSa7ESwg==
X-Gm-Gg: AZFdTZc7lr31z09jtEIfOfS7P5T1Uso12DzqtgCKsC+B/mGC9M27dnOQ1unz4uF9poh
	RFXc5sJje3132rA1Gvk+CR96uzK4DNCRseQglDnSgXSd5zF3Xnt+dVcAtQEtDH8IndZ+IKOqF6k
	9AdQc6cNlovdb60y7FECw8QfmMwnYEAH53mHTadisCvCZT5C84enM1AkpV4Zgd0/YXcnmExKKNv
	3isqgEd8OtVrdGnJkmVsOLPC2zV0rUHajjvFHaKeiGg7/HzlmXfM3YoX5/oEXm7cMpTYYJaL1r0
	dNmHXmDfIxjAlZ76COqzC21ezJ2NJPLAahF8pU23uJgcU9cV/d5abSfc51gglFQ29ap7wSCXNZn
	Pr+LT23vlv1CjeFZLNH8uk+kisadeXXC23UuONkbKD4b9IrJpEAQW0/gDgoIq90bmIJdD3Y1ito
	Aa3e7KYqFd1E0yMEgoC/l1uTDjasnF0JgY31LcSoNhL9tzf8h5aZvQIeFu+p1dgs2mwRCzkAbJm
	KEYFw==
X-Received: by 2002:a05:600c:8b35:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd8c4fce50mr49172425e9.30.1797351101530; Tue, 15 Dec 2026
 08:11:41 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125083942.3695072-1-vikram.singh3@oss.qualcomm.com> <20261125083942.3695072-7-vikram.singh3@oss.qualcomm.com>
In-Reply-To: <20261125083942.3695072-7-vikram.singh3@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 21:41:29 +0530
X-Gm-Features: Aa3M54o5wles_GR7qoqerWxYQkUomor6Xm6O88PdSYyEiZvG1ux9hO9h429T7OU
Message-ID: <CAAhSdy1D4c0Rdt_cp1qjnNZajqT7vib4TF3hCVkj8w5Nu6vVog@mail.gmail.com>
Subject: Re: [PATCH v6 6/7] riscv: pmu: Integrate CTR Ext support in
 riscv_pmu_dev driver
To: Vikram Singh <vikram.singh3@oss.qualcomm.com>
Cc: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, 
	paul.walmsley@sifive.com, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, atishp@rivosinc.com, anup.patel@oss.qualcomm.com, 
	will@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	beeman@rivosinc.com, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	devicetree@vger.kernel.org, Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 2:11=E2=80=AFPM Vikram Singh
<vikram.singh3@oss.qualcomm.com> wrote:
>
> This integrates recently added CTR ext support in riscv_pmu_dev driver
> to enable branch stack sampling using PMU events.
>
> This mainly adds CTR enable/disable callbacks in rvpmu_ctr_stop()
> and rvpmu_ctr_start() function to start/stop branch recording along
> with the event.
>
> PMU overflow handler rvpmu_ovf_handler() is also updated to sample
> CTR entries in case of the overflow for the particular event programmed
> to records branches. The recorded entries are fed to core perf for
> further processing.
>
> Co-developed-by: Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
> Signed-off-by: Rajnesh Kanwal <rajnesh.kanwal49@gmail.com>
> Signed-off-by: Vikram Singh <vikram.singh3@oss.qualcomm.com>
> ---
>  drivers/perf/riscv_pmu.c     |  2 +-
>  drivers/perf/riscv_pmu_sbi.c | 72 ++++++++++++++++++++++++++++++++++--
>  2 files changed, 70 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/perf/riscv_pmu.c b/drivers/perf/riscv_pmu.c
> index d4826eb73b16..fa9ae4e659d2 100644
> --- a/drivers/perf/riscv_pmu.c
> +++ b/drivers/perf/riscv_pmu.c
> @@ -327,7 +327,7 @@ static int riscv_pmu_event_init(struct perf_event *ev=
ent)
>         uint64_t cmask;
>
>         /* driver does not support branch stack sampling */
> -       if (has_branch_stack(event))
> +       if (has_branch_stack(event) && !riscv_pmu_ctr_supported(rvpmu))
>                 return -EOPNOTSUPP;
>
>         hwc->flags =3D 0;
> diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
> index b14b3acf7567..637b9d97e20a 100644
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -678,6 +678,9 @@ static int pmu_sbi_event_map(struct perf_event *event=
, u64 *econfig)
>          */
>         flush_work(&check_std_events_work);
>
> +       if (needs_branch_stack(event) && !riscv_pmu_ctr_valid(event))
> +               return -EOPNOTSUPP;
> +
>         return riscv_pmu_get_event_info(type, config, econfig);
>  }
>
> @@ -827,10 +830,14 @@ static void pmu_sbi_reset_scounteren(void *arg)
>
>  static void pmu_sbi_ctr_add(struct perf_event *event, int flags)
>  {
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_add(event);
>  }
>
>  static void pmu_sbi_ctr_del(struct perf_event *event, int flags)
>  {
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_del(event);
>  }
>
>  static void pmu_sbi_ctr_start(struct perf_event *event, u64 ival)
> @@ -847,6 +854,10 @@ static void pmu_sbi_ctr_start(struct perf_event *eve=
nt, u64 ival)
>         ret =3D sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->id=
x,
>                         1, flag, ival);
>  #endif
> +
> +       if (needs_branch_stack(event))
> +               riscv_pmu_ctr_enable(event);
> +
>         if (ret.error && (ret.error !=3D SBI_ERR_ALREADY_STARTED))
>                 pr_err("Starting counter idx %d failed with error %d\n",
>                         hwc->idx, sbi_err_map_linux_errno(ret.error));
> @@ -864,6 +875,9 @@ static void pmu_sbi_ctr_stop(struct perf_event *event=
, unsigned long flag)
>         struct cpu_hw_events *cpu_hw_evt =3D this_cpu_ptr(pmu->hw_events)=
;
>         struct riscv_pmu_snapshot_data *sdata =3D cpu_hw_evt->snapshot_ad=
dr;
>
> +       if (needs_branch_stack(event) && flag !=3D RISCV_PMU_STOP_FLAG_RE=
SET)
> +               riscv_pmu_ctr_disable(event);
> +
>         if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
>             (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
>                 pmu_sbi_reset_scounteren((void *)event);
> @@ -896,7 +910,7 @@ static void pmu_sbi_ctr_stop(struct perf_event *event=
, unsigned long flag)
>  static void pmu_sbi_sched_task(struct perf_event_pmu_context *pmu_ctx, s=
truct task_struct *task,
>                                bool sched_in)
>  {
> -       /* Call CTR specific Sched hook. */
> +       riscv_pmu_ctr_sched_task(pmu_ctx, task, sched_in);
>  }
>
>  static int pmu_sbi_find_num_ctrs(void)
> @@ -1179,6 +1193,12 @@ static irqreturn_t pmu_sbi_ovf_handler(int irq, vo=
id *dev)
>                 hw_evt->state |=3D PERF_HES_UPTODATE;
>                 perf_sample_data_init(&data, 0, hw_evt->last_period);
>                 if (riscv_pmu_event_set_period(event)) {
> +                       if (needs_branch_stack(event)) {
> +                               riscv_pmu_ctr_consume(cpu_hw_evt, event);
> +                               perf_sample_save_brstack(&data, event,
> +                                                        &cpu_hw_evt->bra=
nches->branch_stack, NULL);
> +                       }
> +
>                         /*
>                          * Unlike other ISAs, RISC-V don't have to disabl=
e interrupts
>                          * to avoid throttling here. As per the specifica=
tion, the
> @@ -1222,6 +1242,8 @@ static int pmu_sbi_starting_cpu(unsigned int cpu, s=
truct hlist_node *node)
>                 enable_percpu_irq(riscv_pmu_irq, IRQ_TYPE_NONE);
>         }
>
> +       riscv_pmu_ctr_starting_cpu();
> +
>         if (sbi_pmu_snapshot_available())
>                 return pmu_sbi_snapshot_setup(pmu, cpu);
>
> @@ -1237,6 +1259,8 @@ static int pmu_sbi_dying_cpu(unsigned int cpu, stru=
ct hlist_node *node)
>         /* Disable all counters access for user mode now */
>         csr_write(CSR_SCOUNTEREN, 0x0);
>
> +       riscv_pmu_ctr_dying_cpu();
> +
>         if (sbi_pmu_snapshot_available())
>                 return pmu_sbi_snapshot_disable();
>
> @@ -1367,7 +1391,30 @@ static void riscv_pmu_destroy(struct riscv_pmu *pm=
u)
>                 cpuhp_state_remove_instance(CPUHP_AP_PERF_RISCV_STARTING,=
 &pmu->node);
>  }
>
> -static void pmu_sbi_event_init(struct perf_event *event)
> +static int branch_records_alloc(struct riscv_pmu *pmu)
> +{
> +       struct branch_records __percpu *tmp_alloc_ptr;
> +       struct branch_records *records;
> +       struct cpu_hw_events *events;
> +       int cpu;
> +
> +       if (!riscv_pmu_ctr_supported(pmu))
> +               return 0;
> +
> +       tmp_alloc_ptr =3D alloc_percpu_gfp(struct branch_records, GFP_KER=
NEL);
> +       if (!tmp_alloc_ptr)
> +               return -ENOMEM;
> +
> +       for_each_possible_cpu(cpu) {
> +               events =3D per_cpu_ptr(pmu->hw_events, cpu);
> +               records =3D per_cpu_ptr(tmp_alloc_ptr, cpu);
> +               events->branches =3D records;
> +       }
> +
> +       return 0;
> +}
> +
> +static int pmu_sbi_event_init(struct perf_event *event)
>  {
>         /*
>          * The permissions are set at event_init so that we do not depend
> @@ -1379,6 +1426,11 @@ static void pmu_sbi_event_init(struct perf_event *=
event)
>                 event->hw.flags |=3D PERF_EVENT_FLAG_USER_ACCESS;
>         else
>                 event->hw.flags |=3D PERF_EVENT_FLAG_LEGACY;
> +
> +       if (branch_sample_call_stack(event))
> +               event->attach_state |=3D PERF_ATTACH_TASK_DATA;
> +
> +       return 0;
>  }
>
>  static void pmu_sbi_event_mapped(struct perf_event *event, struct mm_str=
uct *mm)
> @@ -1516,9 +1568,16 @@ static int pmu_sbi_device_probe(struct platform_de=
vice *pdev)
>                 pmu->pmu.capabilities |=3D PERF_PMU_CAP_NO_EXCLUDE;
>         }
>         irq_requested =3D (ret =3D=3D 0);
> -
>         pmu->pmu.attr_groups =3D riscv_pmu_attr_groups;
>         pmu->pmu.parent =3D &pdev->dev;
> +       ret =3D riscv_pmu_ctr_init(pmu);
> +       if (ret)
> +               goto out_free;
> +
> +       ret =3D branch_records_alloc(pmu);
> +       if (ret)
> +               goto out_ctr_finish;
> +
>         bitmap_copy(pmu->cmask, cmask, RISCV_MAX_COUNTERS);
>         pmu->ctr_add =3D pmu_sbi_ctr_add;
>         pmu->ctr_del =3D pmu_sbi_ctr_del;
> @@ -1535,6 +1594,10 @@ static int pmu_sbi_device_probe(struct platform_de=
vice *pdev)
>         pmu->csr_index =3D pmu_sbi_csr_index;
>         pmu->sched_task =3D pmu_sbi_sched_task;
>
> +       ret =3D cpuhp_state_add_instance(CPUHP_AP_PERF_RISCV_STARTING, &p=
mu->node);
> +       if (ret)
> +               goto out_ctr_finish;
> +

There is already a cpuhp_state_add_instance() below in the
upstream drivers/perf/riscv_pmu_sbi.c so this results in CPU
power-off hangs.

>         ret =3D riscv_pm_pmu_register(pmu);
>         if (ret)
>                 goto out_destroy;
> @@ -1592,6 +1655,9 @@ static int pmu_sbi_device_probe(struct platform_dev=
ice *pdev)
>                 riscv_pmu_irq =3D 0;
>         }
>
> +out_ctr_finish:
> +       riscv_pmu_ctr_finish(pmu);
> +
>  out_free:
>         free_percpu(pmu->hw_events);
>         kfree(pmu_ctr_list);
> --
> 2.43.0
>
>

Regards,
Anup
