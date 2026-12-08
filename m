Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749557;
	b=tO3/d3jZN1ACKvEKlrC7zo3Nbxe0F9CTQf7rPaGbOMyrryUK4Qgu9D+QEGLelPyuBE6z
	 zCwZBVnvC1HEegM8hGJl/86PumlvJdZ4LFxw8NkBuZkJqO5KjCYUW9V185+75h2RHlACw
	 C758j1JPquW9mSHhqoLAVYK5E6QK/bwLD15cOw2OiNiDwzLfSzFHUmRGP3CaqreEiTJki
	 N8Vx/n5PuTXdEMAOWr8Gm853rG1Y3orLo2GExyoukHWmG4+GSq63Ezapxv2tp4eo3bxDF
	 PVrBVUt1u5gGwj3Iz+kWBo1Lsy/lnknlROfwlX9cK0B42KjeX6bcxhBVtBYQM8T0wEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
	b=qq0Ok4R7mdfk+Wtfr6y3iTB1XfR/ItpY2QavfMJO33cll8rCVMW20nnXjIrOAMLVxJeq
	 hd5yXMFRO7q1g9f8NapIHZQKT/ngygLnRPZGF7zvzI3sAn0DUz6rqkoSacEO3bokcHm9b
	 O257Vvxf2l626z3UlMP73tusuuZ+pm26lK79sTydge2OKilGwVA7hziUJYbaN9vWpVWfm
	 ohCb5AAYxzdNSQgoM1MP3qLMoQGemkt5g3z3e4XSp1M8iiCi8xbAPqq8Eik97xKDgT5RT
	 lrd/G4O8FAnV5kabsWv72BKTjSQQcsO0NJxxcC6Ax5H4rU8HB7L8DmrlSgpWQv9pziQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1bUP3k3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D87606A32F
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 17:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D87606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1bUP3k3
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so5102126a12.3
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 09:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796749555; cv=none;
        d=google.com; s=arc-20260327;
        b=DY0akCvJd8pWJqB4yl6FQhqg/Rc/HAME3UL/csw9/140t+7KXUCDR0OugV8J0blGHp
         KECKG/qaWhyCOlR5bvu5OKjl541qrwOC7L4acLYRGfFrt8pWXxSCl6NA3CAg7CTdsq2C
         PF7ERk3AbKL+nadWU8oe4/9oYDA1ln/UslA2f/dRP10VF5+RxCLFF58TrofJoeOTg45r
         k4DjWdu8m3FI5UBmXJ/crR5PZAoQ7Y+Q+XHlmiRdWK65VjTPoKLzrRsCUAb4yqXUPh/9
         fO9YChlyUm891Y/7cr7Vjcfiot4RFkVzgiNA554XgAo9dE/JTcCV3xLzCd36vYKm+9oj
         CqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        fh=CTXHqnPM5eWGNfwGIvzSe5Yc6eByF8jp73V0bBuW08k=;
        b=sPcVtYD9MAsVABHrYFUwHhBqm6j+iZCF9Gle485sRuNuQ/5pHOKuMWpA7TcOfMkfGz
         N9PM526d3j3gAOGb/r70gC2ERwQzZGyXpBf814yDpelVs+zbSEwYZOzNDdkFyu1BuGw3
         GY3BxTRDtH5hzFhGkuqKxu3iW0mEVaMRmVMZqOWJiidHC7uIS79yDmLVcyqbxMIEiRnr
         uo09sHTnwgrkLVPTpuVbnFkdierQVAKl8pIqETckYopakM0XS20tvx4koFEUxEHdWrpV
         RjoTpMAQCV0Cufdfcp6wRODu2D/5H9RYQl2SXUVHOo4bOY3MBdE48ghhY2o9w2ECNbk9
         pKhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749555; x=1797354355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        b=A1bUP3k3cYJCc2x5m0lYJoZN97Hy0iJXUyM0MFwsXHl2CuFwzFJiPKFk1aNVaMUh7r
         61b9Ppiuockny9wobH5ED7zk6ojQPuNRFh1IAF7z3FEdpfqBgD4iXwjDpFiHUA0g9VZK
         zQXfJ2GykSqFdtm4Y4GiKmop+mymXWsolXkpVTo61lDP9dCVfMKV7mKRgRImHiyJenwY
         pDd98hhoNNdoToee4nkzq7pFxHimaKsVPj5rwKE+3ROEuWIx4hUkMWQ4AD5unxhK/oS2
         Flx2ZJVEsnuwOmW0mh/IV89WwOrh5f7NQwno2+rjtQa6vImCI83dK2Rgx1Z74cYkVJux
         QI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749555; x=1797354355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        b=fy4u/TkMPRuRnJGMJmoS2BV6FWIFEgj+sBplYh9ae0UHehPPj4XrhfKuGbV9wQcY/T
         vkiFpz0TmFsQSW0UC9PCudNKb94okZDc12UJYWRtbnUnpd5/7WZcnmYinSWxDdQurRGV
         /8rNHtmkm9UX059TAODgYnPIeElm+TBPvq2JUMgnQGnCEd31RJm889tJLD/CaUPAJIpn
         3wZHyEzzFzyustahQ6RldiCRVJV4vHVaJC1Hy/ILZ7PkshoaYMyVh0H3qLgMuZZxSXKH
         ZKfvU65Gy9Pv0LoV7OjXvJvDw8nwCsZpUXXWSUd+JF05mK7fWUlyyFZOTRDr2VfmpqTX
         prPQ==
X-Forwarded-Encrypted: i=1; AL+hErHh5AaRS6Ns7Whg2LBnpxnPnfsqARCcHyC7TFuJ7GGCjIkX171PfCg4GAVJHGI5exmyYcx6sJchgkq46KgeYXaM@vger.kernel.org
X-Gm-Message-State: AB4q+uFj8lt3PkUaQdxLTHVwGE2piPfxHpkr8EkreyhqDgql/gBm2D6P
	ZC6erI2Ymn6/sQobX8K+Sht3gPDNa/H4mKwCLw6LBSLPhXySVON3GBg2LODiWGXNEuyp9KwqRv1
	ooE/+ys+2iT8FfZ/bAtPPeZloU/zje3M=
X-Gm-Gg: AZFdTZeJVhLRKk0F7X2Lv/YXWtswBamCpCrxA6oBX/OLpJ7YA10wjcs/dqgi+JlWdvB
	91DoVxKEjBNiRDBWTkVfKDDyCypjIAWRmJKvCIlHDn5JgYpmQ/ZuuOVhR8k2JPMcV33U2BXS/7F
	SIXID30OBsQ8YXpzlDJ2RzuuZM86PK0WXaMuKkve8mkugbJmBOn7EXai9wVsCchRWFh1EBAXfmg
	rGJGYWt/QVw4VDolJarZxMmQiIFFZpB0sYBuRmfDAmqPbivOvkjNyerhJL4vG3HuzadbTeNX9jv
	UH7oTto91q78uSH07ARmCsFFTzgW2jC+ekXTTgJ2bMxAh8NdOkNKDNAM2Lhp1FgN2CL6TanJiHO
	BXWMVsfxd5Iqjx1EqorCJQiu71G36OyN/Z9sXk9BMSQuhS/qcfe+5gkvoh7t6KfhgD+oosw==
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id
 4fb4d7f45d1cf-6bcc1837ac9mr9614289a12.23.1796749555242; Tue, 08 Dec 2026
 09:05:55 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208081151.347658-2-bestswngs@gmail.com> <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 8 Dec 2026 09:05:17 -0800
X-Gm-Features: Aa3M54rl4QqhrmfjgpvFnHV7pp9na82PwAZRSlpt6Bp8tgu0cMMm09xHz1S95FI
Message-ID: <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across perf_cgroup_switch()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+6bf73c6ff8ad908c@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:26=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 12:11:52AM -0800, Weiming Shi wrote:
> > perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
> > perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
> > perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
> > that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
> > to 0 via event_sched_out() consuming event->pending_disable or
> > merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
> > EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
> > non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
> > x86, a later active hardware event never gets hw.idx assigned by
> > x86_pmu_enable(), so x86_pmu_del() accesses hw.idx =3D=3D -1:
> >
> >   BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c=
:1818)
> >   Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
> >   Call Trace:
> >    x86_pmu_del (arch/x86/events/core.c:1818)
> >    event_sched_out (kernel/events/core.c:2503)
> >    group_sched_out (kernel/events/core.c:2536)
> >    __perf_event_disable.part.0 (kernel/events/core.c:2724)
> >    event_function (kernel/events/core.c:320)
> >    remote_function (kernel/events/core.c:96 kernel/events/core.c:76)
> >    ...
> >    event_function_call (kernel/events/core.c:157 kernel/events/core.c:3=
48)
> >    perf_event_for_each_child (kernel/events/core.c:6529)
> >    _perf_ioctl (kernel/events/core.c:6751)
> >    perf_ioctl (kernel/events/core.c:6768)
> >    __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall=
_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >
> > Mark each disabled pmu_ctx in pmu_ctx->cgrp_switch during
> > perf_ctx_disable(), do not skip it in perf_skip_pmu_ctx(), and clear
> > cgrp_switch in perf_ctx_enable().
> >
> > Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>
>
> How about something like so? This makes is less about
> perf_cgroup_switch() and more about perf_skip_pmu_ctx() filter
> conditions.
>
> Note that we have the exact pattern with EVENT_GUEST as well; except of
> course that condition is currently unlikely to change between
> disable/enable.
>
> ---
>
> It is possible for the perf_skip_pmu_ctx() filter conditions to change
> between perf_ctx_{dis,en}able()), causing an imbalance in
> perf_pmu_{dis,en}able() calls.
>
> Therefore mark each disabled pmu_ctx and double check the state on
> enable.
>
> Signed-off-by: Peter Zijlstra <peterz@infradead.org>
> ---
>
> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef..e21abd652350 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -972,6 +972,7 @@ struct perf_event_pmu_context {
>
>         /* Used to identify the per-cpu perf_event_pmu_context */
>         unsigned int                    embedded : 1;
> +       unsigned int                    disabled : 1;
>
>         unsigned int                    nr_events;
>         unsigned int                    nr_cgroups;
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b9053434ad0a..9f465d022f51 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -807,8 +807,8 @@ do {                                                 =
                       \
>         ___p;                                                           \
>  })
>
> -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> -                             enum event_type_t event_type)
> +static inline bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_=
ctx,
> +                                    enum event_type_t event_type)
>  {
>         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
>                 return true;
> @@ -831,8 +831,11 @@ static void perf_ctx_disable(struct perf_event_conte=
xt *ctx,
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               WARN_ON_ONCE(pmu_ctx->disabled);
> +               pmu_ctx->disabled =3D 1;
>                 perf_pmu_disable(pmu_ctx->pmu);
> +       }
>  }
>
>  static void perf_ctx_enable(struct perf_event_context *ctx,
> @@ -840,8 +843,18 @@ static void perf_ctx_enable(struct perf_event_contex=
t *ctx,
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, 0) {
> +               if (!pmu_ctx->disabled) {
> +                       /*
> +                        * Warn if we would want to enable a context that
> +                        * wasn't disabled first.
> +                        */
> +                       WARN_ON_ONCE(!perf_skip_pmu_ctx(pmu_ctx, event_ty=
pe));
> +                       continue;
> +               }
> +               pmu_ctx->disabled =3D 0;
>                 perf_pmu_enable(pmu_ctx->pmu);
> +       }
>  }
>
>  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pm=
u, enum event_type_t event_type);


Hi,

This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
pmu_ctx once nr_cgroups drops to 0.

ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
events that ctx_sched_out() just scheduled out stuck in INACTIVE. With
your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
after the cgroup switch.

Checking pmu_ctx->disabled in perf_skip_pmu_ctx() too fixes that:

    if (pmu_ctx->disabled)
        return false;

The WARN_ON_ONCE() in perf_ctx_enable() is under !pmu_ctx->disabled, so
it still tests the filter condition as intended.

Thanks,
Weiming
