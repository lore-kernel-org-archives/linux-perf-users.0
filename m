Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817877;
	b=LnwnY1+6F2CXLNgmAT0BI/bIr7KvxTQNUgGu1jLH29Jf0/VJ+tLIWure7GxPBZ0f1dLV
	 U8ZCzgvyCsnGFxY2ORyOPFT556H7y0yS1Hq8MmkWh7P/ilgpdtIrJdeVecjMorMdFhPaK
	 Ojnw4fRxA/e9zV7VBCqLeEjb6r3kP+rwbVMwVLFr/AHE+pDRAuKZdyv7EGUqSuTfxfjBc
	 7KQEqkQ02uGdBqBI13g0SE8R4lOkCMYrT3ukTHldYz0iu27JW1/8DKB69XFQGqERQJC1S
	 TizIKW8/7JjLs0l/Ph4iC9XN1EpM06lgTWGpxkuNJuDeALEZyLB1iSdG/l2HnYkQioA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=EBoq4Uu8fxmshrmn16e/pQOg1DxYR0LJUGTMb0UVlQzxMODC5RwgWMgZx9nfhf6Mtf1i
	 r7CeqBw4VmCSak9M83EjKsfI2i+eiwyJeijmBhlwXeRkZXowk0owoSA0C29+R4AdT2TbL
	 TE1oVEP4bDQNMR/k+cqwK5QCerB8SOI/lj45Z0Lq6df75e1rE4CAw6EPYFr7vN7u1VWXL
	 CzQT3dw4R4WmWvdwxnrx/2a9JYkeEbUlAw6DTfbJh7SV7g/nLEZCK7XwbTlXLu9zclucQ
	 e4OY6S7YWFbXbrPPPhbn2XUMtlukH0uNBl8DS0K1WUM+JWgETJD3GXxHnGJhzVhE6bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67831606A682
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67831606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so5852505e9.3
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=HjDhWeiLYumnpiyp53+Udx74OKWweeQA3JPM9g4G0DHv79voZPi78ghBKQeang0UVm
         XUWMZopYZZKr6Ihg2aDYdo6n7jidKhVD4t8bsaRlCG58YfRNFI0A7KNCiGG7exlYBLXv
         zN9G1+hODT5w1zaDElM4w9sfqXqh6yHBES6EZwOKClftLl9vP40dUxQbZBOn1t1aLxZG
         PhXu3D2M0QHZzEklBdY0nrMbYGOe6FbEuPj3NESCQG/mriey/w0jJ3aN1iHgn6iCUpIV
         /F5W9CE5C9e3OAvJAiA9nBMapZnS2fVUXUiKOsSXxhMSaM17+rSqrycQVK8+oz98rYUU
         rO7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=XIUW9EjKl1eZ1RswSVB7Whv3pz2mpPqGdUjYKqH+fZ4=;
        b=cxDxv6h+29NNsl1SxgMqKf3FC7TxX5owDbJ/25TVFlhIEiOSBcgPK6+ECnxOBRB1/S
         vZr8zl43S6Bf0y94vTMOq7Sqbwh7CQetckMLkynqmXusJVGsUvUqgueluWu9gVdYVT8r
         /YkQyyPMDC0UZa4bX7DBQdF0MPOSZIN9gBxWuXYSGcVcgMDUJdqF4TyDMJuFloptmhae
         zdUEHb9p4j2MV4E3ctpWU307VMhXC5r6aSZXnHCq/cP0a8c1hJcFgX2tuX6F8Rzx9z2Z
         P5B9qFq+u7gxh9QnqO1uh7vc9dGLPoqi1Uio+T6wj48B8uVEuudByrBqtUb7cL0ULzwd
         +T0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=pWJAI2HC/eG8Jd0b1MhLxa8XzWhJSvFKzO4wE+PZMyUuEW2iipOMp1LSQAtU5igPZJ
         e6SytGwQ3RlQYs8v3Hn4UeCe6V76cHqqVqJJG7WoWHbe3m+nMeu0Ec3u+TorA98IWt7v
         paGKKm6hNeS2XFG1FtnVpkkxP2AsulrzP+LhuqURKsocG0bjHvXakI0YOhTOn+DNsfIl
         08FINr6jX8lxowzO9GiH6X2+WoZkM55nDa/nSFcu/ylrp9lVON0XBjx7AGRm8FpElcjs
         Uf/sRbSGneHbUGaxeT7xNG1F62vQtSHhdwTaKZuAxRAnCfr2Pqt870Pj0s1arW2iUXcP
         /mKA==
X-Forwarded-Encrypted: i=1; AL+hErHb7n3z0qRMpdogvcYxziXmqhPLKxr+7w2iwfNNnSm19IjdvoTDyI2DojTFwOgM38jCuf9kjNYavcMGDdUuVb6c@vger.kernel.org
X-Gm-Message-State: APuU4Z+MGEUpFKAdHgZT7fO7MA1nWCgrc3gJFFatY7VVQPq8M7Kn7Be+
	bZVHOUtVVlSekuyqmzM9B+3jp/rmRTE+DwX4nsrPl8ASJ8dNOCYkC2VZwJ8BluBWS3flXxVUUGI
	3+kJ7Ivi47jFHpWje15lgVhDef5PAH0bl4/xrrajBDg==
X-Gm-Gg: AZFdTZdqng2TA+7vjjmC8V+bZiwChLM0X7eo3cx0hH/dvGC9r4X/dZR4TCpmGw66Jfm
	2DS4xniSPXTTHNeN7LFYBmnF33F2+FLSHrfEXwcPoM+7Ls+fONCL7fOFLDFM63SqOyP79m9Twzg
	YdP2zfrjHQkJCf2SX21vgsJdq5yMSw+hiWif85qH/KbN44yw4BFj7v9WpM4iOI76bW62TfnAbUn
	GmQKcO04J96vv0nVK5kgcMLQQQQqpkxtTnSsahAb+322a1fmYowSNns7NTreJyzuwnsYR1Uv7bi
	iEKrHE23hG3NovQ3I1tKANxIsMKzKb6inOnFi7jmG1FG9B65xltzfbjDND9WxzFVOd/0CnnqjfZ
	e+xVfzMHUBmAQgGktSa+1E4MQiSg+X+dLYwuozgOe0drheclUi+GnDo2awhxWgmEunyCtCMvZv7
	cNh2bkdldqxxIC7WqB1cvXkFG+mB24P9D+u0FM1xWA3j/mivHR3J+Pp89UBldHnJFA7KDxk9miR
	O1qLA==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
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

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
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
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
