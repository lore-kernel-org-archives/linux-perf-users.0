Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228775;
	b=M2ZGYJnknV5TFot47vM4zzf2umeU8P69zmpKrkN2zYmkzjlxP1Qa5+yi8OmxP2BaUDXV
	 XM+QbzZvVJnait0jR/GK4eTWb8Xmbh9hwzvpzEKtZ9YRq8b7q8xNjwRQ0jfFMWc6KZ4V3
	 sownrdWXZ2QEabnKoUoEydmdJCSgfgOZUYxOscLELicmXwT/U8GS0zqoX4yDMYcBIn+1c
	 jCOrslxu6z4VrcPAzqysoEDU1t+czaedx1C7EXogV/QvSl7CtIfYE5cSuvBXBWiBY7CAy
	 f0JoVTySnTgmDECoW2pKMVRsi5nFFMG8TSYqfdtOXJRCMX0QsmwLIZwfy7neD4Rddag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
	b=MSQ4VyzWFiLRlnbk8vywJjrQdJIMqvpZ95cwsFooyrk8RirHgW/oJJH0Z5pQbEkAekAW
	 Ds3jGoRQT/9oRx6QMbRzaoVeyvGvqoHIZEY2gae4XhOWmS4axW3dcur5E+v07OgFomjst
	 MupZDS6RDKvvyL16ubpGlqs4Zcw0U4k+oIUPgZIAvggDfoqE9Rxzpsiu8FsPct360siIm
	 4gFfm2CL6wdgujJZucQdz2sVtN49VKEOEITHlG/L5snkIhv+0RqQpM16piSytVWLil9lU
	 tZFe/4xD2aNBc1MpNZzJkkL2eaZrJK0+Vwe5LRC8rvwqVTexC4bajkngEB9t7ocS/Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sdu9rfI0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F59A606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 16:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F59A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sdu9rfI0
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so269771cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 08:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228774; cv=none;
        d=google.com; s=arc-20260327;
        b=WO/SGMGRuYqidpLYdDTNmASVGeEfxMpYEKlzLh7Z6OuUleN4L9rfhhu9QiH3dVeJ9L
         TQrHhzL4ROY/ViYHZtG4ildwcRrevi1KdvZX501WkO9Z+2ssqQDr/n+5KnMC032AJFAg
         3JMhPLKCrHD9ZNjm+KQaM49W5G1ymkhlGlFc5MT9xzfm81jzHF6WLiGeqrMe20IZwg+O
         /TOK5WufKi/ZVKN4Sl97WZqbSUQg+qYu8AXrRDCtJMxVgr32ZyL/smqP6/qFe/k2yR3V
         ubcd+ShkuHErlc5O5B0JBl+656HE7L+l80JqsUeWveyYSVlkVfevmj/p4rkbVWl3Kpgl
         DPYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        fh=Q1f8iGORdcVynJFTtCuiN8hgzPgPyyre6n+5itcH5PM=;
        b=U4mXLAhIhp4H+Ls4kJpc97eiAu2eYJOgxwntwcstQI+TTeF78TB5ELiJvvkTD4WJCE
         eywQTgdC8KVnhGr+lvunNMLktWBO6RPqBSpyiQZIRna8Vkd2XEtggAUMVyLinLZsn8MF
         yKSLDbQwJd1v3pwN5jEm2dak62EnYTaQ/eExk54iON/ZgY6snnZYQ3+Q9mC3mqUu5ap4
         oIhLMTfh7Z47lHboew4zNhYMWyIlfbKy23ujig0/h9vtPswha0HfHsNOy3tCPVIMlLtl
         xMrByr21nB4sxm/6mJ/2OhGWtI5qnuXojiYpWijpZgPu1axzI26cW/lraPl6FmlEXDDJ
         R9/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228774; x=1796833574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        b=Sdu9rfI0qYaeqxT7J28dIyBNFOmyhka0+mZ39wvmee2xdwNK8W7xkp4bfOYWJBQht3
         HDt0E0jKqMbC2MTzFXTyPGQQoprceuIMeETSfUU/SrNEYZhj5gjAABs5srAvKmYSPDN4
         QT0szOfiF1No0xkip1KzK4IrCP//SxNnWatUSLQIrX0NUrw7kxzRlgcx8DCnvIyWxjm0
         Iw/RJIngEedok17OuS0HwCbqrDx/3S/1IybUFFTS6DUQw+TZ78semvBZkNCsKknt5/GE
         fRDlXrW7ndWomkPgq8R5HKf6ByMg1pxUjSaULQkbV2UR9geHsVSH/GA+Z1hbHgt3vC9x
         Ry4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228774; x=1796833574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        b=cuWIwYU90BHNvc72EO0B+HLFmn66qAyyBhPteuZ2ejVsHbn3S1oBJaXB8jaUckdi0Z
         q9RczIp4UU7gdl8MRLxnZxcL+33EALQVixTbNAAkucdGMNve+ftj0Gt0noQ5KwK4B9da
         L94WcDOdvOGRa+aNdXglJbps9ePtfADjHoQuzoHCqMg+KiZlaLpSuLy2h2fNQA+FBa9A
         sVTFc0UgzUDpPXDuLyn86CUksITnqzaxDuOTNKb3C7HK5hCcDmt3dWGtKl7A5v3iXAlU
         C6l24zhwTQayqz/LNNIDK78e0WEApvEvKyly2fMJGyGJKy2Hrt7Il59P7CuJh2eFpHaO
         Avgw==
X-Forwarded-Encrypted: i=1; AL+hErGw7FN06+IG0HtkUOPGAVFmYUDGhoIasPswhYKDrVrnCbl3m9U3rRE5Rsl8jO2+YpWQBLOmeIll+300C3cKuRkj@vger.kernel.org
X-Gm-Message-State: APuU4Z9bGobLil/u7aufiRlthP0R8RZN1RS9quudh/l96VRFaL+f424J
	qBP7HXCRprGcD9AV/8oNeRPLBXaMvaM2NIo3nWxeKB4ulvk88bPXMHek3/wA10NOvaP5G8VKHgG
	dsoRKGClfXEvtkLMr0cGIDp44IVRyvYOcx0CznExb
X-Gm-Gg: AZFdTZcYDmA0q0CmDIxQjSnrFGyJZ1f89RyJjPJ+UP+QYfpO/ifQSmzVhGCJbwmqoHj
	pmga6wDyPTTSowqPTdPWrSnVUt1Sb32woe4YY6xssTVsiblK76E7so+Si4YV9uGtGm3GQas8oE3
	HNzQ4aN1lirIUpjx60bB/OXYPsd5DP5D4Klljv9IC00tfHGVfACSz+J101aYrYOAN/SyhpkFLkv
	GB6MYKQyG0H76tuCO4Ka9SvJbKaYN/YbI3TIAaewvz5TWnbxPN7sN85KlxBqqbhe3dMs6ucuH6p
	+PHiZyOQ+EXVJRJxToYKD+4a9zFEWSAGxcyub9G7lNR7mJiYJUirnpl9qs5Un9Nr3I9Faurke+V
	6SPQD4GQiQtokICv6dmzW51k7adalw3vhOuWjt6FCTZg1rpI29l3zvBcS7bK6yF2rsyM=
X-Received: by 2002:a05:622a:2590:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55e1aed86abmr17083051cf.8.1796228773692; Wed, 02 Dec 2026
 08:26:13 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013194005.96615-1-zide.chen@intel.com>
In-Reply-To: <20261013194005.96615-1-zide.chen@intel.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 08:26:01 -0800
X-Gm-Features: Aa3M54pRUJOKKad4w267HcdmYigZyJeS8uNeHh0f6hLgmIZXlIUonu_OhkStaOw
Message-ID: <CAP-5=fX3vSBuB9K=hDcHUKQkVuJhzD=COY1sW_BaRAiQifASbQ@mail.gmail.com>
Subject: Re: [PATCH] perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
To: Zide Chen <zide.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Andi Kleen <ak@linux.intel.com>, 
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, stable@vger.kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Oct 13, 2026 at 12:50=E2=80=AFPM Zide Chen <zide.chen@intel.com> wr=
ote:
>
> Add support for the CMS (Common Mesh Stop) uncore PMON unit, shared by
> GNR, SRF, GRR, and CWF. One CMS box exists per CHA box, at a fixed MSR
> address: 0x3400 + 0x10 * unit_no + <reg offset>.
>
> CMS is not enumerated in the discovery table, so it is added as an
> extra MSR uncore type instead of going through the normal gnr_uncores[]
> array. Since the CMS unit numbering matches the CHA unit numbering,
> build the CMS box rb-tree by mirroring the discovered CHA (die, id)
> pairs, ensuring CMS boxes only appear where a corresponding CHA exists.
>
> Make generic_uncore_msr_ops global so the CMS type can reuse it.
> Opportunistically add the intel_ prefix to match the naming convention.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Zide Chen <zide.chen@intel.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>  arch/x86/events/intel/uncore_discovery.c |  4 +-
>  arch/x86/events/intel/uncore_discovery.h |  1 +
>  arch/x86/events/intel/uncore_snbep.c     | 81 +++++++++++++++++++++++-
>  3 files changed, 82 insertions(+), 4 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/i=
ntel/uncore_discovery.c
> index 0a22edf4d509..170f299385a0 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -532,7 +532,7 @@ static void intel_generic_uncore_msr_disable_event(st=
ruct intel_uncore_box *box,
>         wrmsrq(hwc->config_base, 0);
>  }
>
> -static struct intel_uncore_ops generic_uncore_msr_ops =3D {
> +struct intel_uncore_ops intel_generic_uncore_msr_ops =3D {
>         .init_box               =3D intel_generic_uncore_msr_init_box,
>         .disable_box            =3D intel_generic_uncore_msr_disable_box,
>         .enable_box             =3D intel_generic_uncore_msr_enable_box,
> @@ -743,7 +743,7 @@ static bool uncore_update_uncore_type(enum uncore_acc=
ess_type type_id,
>
>         switch (type_id) {
>         case UNCORE_ACCESS_MSR:
> -               uncore->ops =3D &generic_uncore_msr_ops;
> +               uncore->ops =3D &intel_generic_uncore_msr_ops;
>                 break;
>         case UNCORE_ACCESS_PCI:
>                 uncore->ops =3D &generic_uncore_pci_ops;
> diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/i=
ntel/uncore_discovery.h
> index 142e1b56cfc2..cececf6ecdc5 100644
> --- a/arch/x86/events/intel/uncore_discovery.h
> +++ b/arch/x86/events/intel/uncore_discovery.h
> @@ -151,6 +151,7 @@ void intel_uncore_generic_uncore_mmio_init(void);
>  int intel_generic_uncore_msr_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_disable_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_enable_box(struct intel_uncore_box *box);
> +extern struct intel_uncore_ops intel_generic_uncore_msr_ops;
>
>  int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_mmio_disable_box(struct intel_uncore_box *box)=
;
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel=
/uncore_snbep.c
> index a97cd029db36..3abbc1bbf577 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6492,6 +6492,32 @@ int gnr_uncore_units_ignore[] =3D {
>         UNCORE_IGNORE_END
>  };
>
> +/*
> + * One CMS box exists per CHA box, at a fixed MSR address:
> + * 0x3400 + 0x10 * unit_no + <reg offset>.
> + */
> +#define GNR_CMS_MSR_PMON_BOX_CTL       0x3400
> +#define GNR_CMS_MSR_PMON_CTL0          0x02
> +#define GNR_CMS_MSR_PMON_CTR0          0x08
> +#define GNR_CMS_MSR_OFFSET             0x10
> +/* Type ID for CMS */
> +#define UNCORE_GNR_CMS                 50
> +
> +static struct intel_uncore_type gnr_uncore_cms =3D {
> +       /* Keep the PMU name aligned with the published CHACMS event list=
. */
> +       .name                   =3D "chacms",
> +       .type_id                =3D UNCORE_GNR_CMS,
> +       .event_mask             =3D SNBEP_PMON_RAW_EVENT_MASK,
> +       .num_counters           =3D 4,
> +       .perf_ctr_bits          =3D 48,
> +       .event_ctl              =3D GNR_CMS_MSR_PMON_CTL0,
> +       .perf_ctr               =3D GNR_CMS_MSR_PMON_CTR0,
> +       .ops                    =3D &intel_generic_uncore_msr_ops,
> +       .format_group           =3D &snbep_uncore_format_group,
> +       .attr_update            =3D uncore_alias_groups,
> +       .cleanup_extra_boxes    =3D spr_extra_boxes_cleanup,
> +};
> +
>  static struct intel_uncore_type gnr_uncore_ubox =3D {
>         .name                   =3D "ubox",
>         .attr_update            =3D uncore_alias_groups,
> @@ -6595,15 +6621,66 @@ static struct freerunning_counters gnr_iio_freeru=
nning[] =3D {
>         [SPR_IIO_MSR_BW_OUT]    =3D { 0x2e0e, 0x10, 0x80, 8, 48 },
>  };
>
> +/*
> + * Neither the free-running IIO counters nor CMS are covered by the
> + * discovery table, so both are added as "extra" MSR uncore types, in
> + * addition to the ones enumerated in gnr_uncores[].
> + */
> +#define UNCORE_GNR_MSR_EXTRA_UNCORES   2
> +
> +static struct intel_uncore_type *gnr_msr_uncores[UNCORE_GNR_MSR_EXTRA_UN=
CORES] =3D {
> +       &spr_uncore_iio_free_running,
> +       &gnr_uncore_cms,
> +};
> +
> +/* Build the CMS boxes rb-tree by mirroring CHA's discovered boxes. */
> +static void gnr_uncore_cms_init_boxes(struct intel_uncore_type **uncores=
)
> +{
> +       struct intel_uncore_discovery_unit *cha_unit, *cms_unit;
> +       struct intel_uncore_type *cha;
> +       struct rb_root *root;
> +       struct rb_node *node;
> +       u16 num_units =3D 0;
> +
> +       cha =3D uncore_find_type_by_id(uncores, UNCORE_SPR_CHA);
> +       if (!cha || !cha->boxes)
> +               return;
> +
> +       root =3D kzalloc_obj(*root);
> +       if (!root)
> +               return;
> +       *root =3D RB_ROOT;
> +
> +       for (node =3D rb_first(cha->boxes); node; node =3D rb_next(node))=
 {
> +               cha_unit =3D rb_entry(node, struct intel_uncore_discovery=
_unit, node);
> +
> +               cms_unit =3D kzalloc_obj(*cms_unit);
> +               if (!cms_unit)
> +                       break;
> +
> +               cms_unit->id   =3D cha_unit->id;
> +               cms_unit->die  =3D cha_unit->die;
> +               cms_unit->addr =3D GNR_CMS_MSR_PMON_BOX_CTL +
> +                                cha_unit->id * GNR_CMS_MSR_OFFSET;
> +
> +               uncore_find_add_unit(cms_unit, root, &num_units);
> +       }
> +
> +       gnr_uncore_cms.boxes =3D root;
> +       gnr_uncore_cms.num_boxes =3D num_units;
> +}
> +
>  void gnr_uncore_cpu_init(void)
>  {
>         uncore_msr_uncores =3D uncore_get_uncores(UNCORE_ACCESS_MSR,
> -                                               UNCORE_SPR_MSR_EXTRA_UNCO=
RES,
> -                                               spr_msr_uncores,
> +                                               UNCORE_GNR_MSR_EXTRA_UNCO=
RES,
> +                                               gnr_msr_uncores,
>                                                 UNCORE_GNR_NUM_UNCORE_TYP=
ES,
>                                                 gnr_uncores);
>         spr_uncore_iio_free_running.num_boxes =3D uncore_type_max_boxes(u=
ncore_msr_uncores, UNCORE_SPR_IIO);
>         spr_uncore_iio_free_running.freerunning =3D gnr_iio_freerunning;
> +
> +       gnr_uncore_cms_init_boxes(uncore_msr_uncores);
>  }
>
>  int gnr_uncore_pci_init(void)
> --
> 2.55.0
>
