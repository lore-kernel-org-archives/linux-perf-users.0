Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=MS3y3rrIrKVYZM9TSU/PKkAHRIVIb95fQfhtjV/c7k+e+5AbYdOgou50vY9E38YC8tOM
	 ZyT25KU1dlZoCu7hTPDYxb9aM3qLPuMkBoBFTKC+xj4If09ODw0/X5xN4PBgKO9d7w/PY
	 4FhvRJBbG/yw+1wmXuN1YSlpJKWLxZFw/Bruu5qdIg/c3QJjbyUq7lp/vK+Srg9xKdImn
	 PBHoU5TqQSLO7UbI0Prq6W8dAE2nQSCYqXgmCkda7IEKprD7EsXRIDLNR2ON468YfSBZt
	 v/6SBtaZuIYEjVVdI1MrDFksSxe0KMNvMLHu0swbGQG32u5iAmuYFcBaHzgGsjQtCXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=0sxD4NAeqHq71Zu0/oaOHobLXxIY4hoPuKl8VS+3VUbrmqako17PB61oVy/I+qZsBX/r
	 3kBZsfQiBFXIbbBbiqtt6rOEYwh/FTCD9AAT+ofE3gJ051aRaxn6Ny9Yr3l+lWbWOiriu
	 9tSVtJhXwJMad3q/Hag0kdNxn4xPSeW+h8BQbhdd5BWdVxo/mjd7zFywzykNjVsyxRyzl
	 DCnTwq32F//3nuWkvCCnJ7dAe33wwFl69wVWkd9O9T6C1Kzl79rhQYwezC0De4wKsP4Gw
	 YxKKNjVkNGbjWSOdHMh3eXUS2vptFOdhSDGzb/yvB8F3pv4selDhvVpVwBQ7sZhBQ6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAE9606A33E
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAE9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso853471a12.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=ZXli0prwrz8vovjv2DLQMlRZV8ki0WVDrzfxN94wcq5B1CmVcwesX8rxxgrn+/6Y81
         lrqVLhMup3IsBzwS/MekB9gSJxsgIDQQdPrB8Tmb1bbJG3+nUWbrIuHks9aBkB3fZ7lu
         gLHlRRYAg0Q2D10dB2u3VIVqlktrUEGKB50msOmnhiBeqRcmTnljsQLk0uvYRvwLN7Q1
         rLidyNBjGRnE5s3yOtmRkhyydTgI4Z347D8P88e2xU/4h3EfF1cnxzy6vaGug9hwBWgu
         C+aRJV9nlddqC9x0JJuHEEw72pG1wTtip30B1vHJ4AisXmf2MCCGmscU5HjwhK9csLiF
         DyEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=NcfwwAHZ7jQgepuY/y656y8dvKt0bKE//hA1kUOvE0s=;
        b=WI9wDWzI5CCDQEDfxbZPpBd79Sw88pTmbmsyJqaT1Ae6G8bSnui6oKifVSj3ycOp22
         dbvI2XUX4nYjTJNT3aj1bsqQoA2e10G20u7FqmrIdrvJplqnJoXXh/QxHQHECUYOgsw/
         80l/NIYclT41FwG1LYYIKROaPwf3ScEBdHPcs9HqXUkpxHYPLyz2bDKKIDI0Zq3ZQHnB
         ao7d9dM84RsiPdP9TxZJsjVlgi5WGbCGOcR1wZw6gHZ8JLFCb9VjdC16uRQ+qmf7zq/g
         PJx8xaFByYMalcctlLvgcdp2RCd1gQuS8JmJm9OjKBFwfTlUM9jqNcmmjehxL7elqg2e
         iABA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=gc87aCBL0SbsfB47NeDJiMIt6p9RWMiLOSnHmsqWuA/scNr5t7xD9b8Vnno4HaadW4
         beUpSxTIuDYM0R3fhgdI0icfgyjYLswHMRA6ICN2r1SfCPxJCPwAuUCz4CcRGgOgIY5m
         uJlScvXS4KyjkrGRrz+tZPknnsl9O50ITa15yjD4bV2PwiCms7xl0QmujAVHL9FpZeim
         TdMYTqhjHgghnT1yIlQmlKFqCZiEIKWpmcGA2xkATxf97nebHVj9w1Tr0CjoBBQFmyOC
         JxFkIrLucgpK36BJmjdwjeWzOVlIUxN0iKS6uu5CLTVpZoKo2p1NFz4VLamrwH4ZNYZJ
         VRRw==
X-Forwarded-Encrypted: i=1; AL+hErH4cldVRA/Ynk7OhjfRdg0kjgsN00e6kxIigH07bVxf/R3BA4Xa1i6Sm/DfsYAwXFvJNq9TApAQrCXdbcaJeUtn@vger.kernel.org
X-Gm-Message-State: AB4q+uFE3EuJNH8B8if/ElbJwI4xZJ9hE4U2YMU9/q8zREsNTbDo0Ohw
	P8GczGiqsFgT14y0wv7xoM6ygxFt5XGhAIzozKlStL9fvarCsQqd8xNOyZ5PfVtrcg7VtscZ9en
	xdXYX1oW2921qsnc1ab02uLnFDgy65nlqJufIkySH+w==
X-Gm-Gg: AZFdTZdIWTX/bLhMtHa9qTJnP7NgFGskaM8D0sUNSjB4mebLonTPKrWwIiAebZKaT2h
	R7bd4/yGvK/GD+OcGrVGdyx6++FKPX2I5Y5Ze/pY7qXLa01fkODbDSxA6X0gsyXQHLghnAIQn9r
	TtcAkFC1SQQ4JdVZJ5C+BQfl28MAzwBD7BWTjfmr1kkBUi9NakjeF2LadoK93yJtpd5N+oEh5oy
	KIxnVtlwhKGN3Pwmpc6StqocUTb/HeC31uPE4OaDdNnJoPk0C6BFn3EWvOS1VRmwlVvr5uXq8kH
	VKTIwY80JGfD8s3Hcm3y6ACFcFYcOZr7qCtECjqmpbDNdSxwVg6eV9UZspvNZW13OMMFDUl+8fK
	TSOCp4tkZOIUm+jL9ubpmy5YRT5jb02AFVNperdI/azb95gM4kI3EfP6rspOBGLqKbPA6jv1jFB
	ra+71lanlM8hAYi7DUF04BIht7gAsYpEbuFvcdiG6ozIjorQhJFaabHauRaiCtMOH8+xwdWMfrA
	dJ7po4=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
