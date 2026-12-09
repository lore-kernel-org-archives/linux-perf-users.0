Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817821;
	b=PYN6w7vegl+JcPByiN95muGSq8Vtp0IV7fSjX/frF9fkP/CPSx2EOHv0PFcgotHQyddJ
	 xOUOBF1VECxuG/KajWo+6o7iLHmqD1sCMx75uKOmXrv9sOpr24M3EbAbv60LOmCmxjqSL
	 2Fci8dn08H5kh75OSS8xOHtYt8b8I8RqDhEoPJj9HugG/mSGXIt+Z7DXT1Xbz6DvD15Br
	 0KIrBWuntIKNarsO7+539XkwmK4//MOQIwG0KDFRE2myI4dzJ9yllxH9B6LFmkgUS2uMd
	 llyId8oZWiQuev0vCACTcf/uhxS1VKygUMV5Uji2byPJ0eGAzwGWdUKgTiawYsM3pow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=bR7EUONN2GtlNvL8HEw3E08psXuA9EMO1v8TF6b7p9BW2rtBW6AiJSTjnjZkCWdpYx5o
	 3zFw9tTCM7hos5yDXYFoOdDb4geQwKXRWwQaW4/8Wzr7mGHHvmMJLkQ2f5+ivabCneO+N
	 omWiAtNpsLczpKl9jQ8nw9DQXySI0Lp51VgAceRlpgcA6N6kiB5DdMRVc4G86E9pALk9X
	 6WJv/qbdtfhmrkYLw+hsrCzAAEmEwkujijNOnfNa79C9B/PYqyoVn5/IVxf6ppIqZBLIl
	 svYC5Yt6foQQB/+mqBeg9K0NC5QeoNf71hoDp/+ucURZsnu0duB0iqWUHSHV7lHz2bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=U1aQcWpu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C9D606A334
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C9D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=U1aQcWpu
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so621879f8f.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817820; cv=none;
        d=google.com; s=arc-20260327;
        b=bqXT4ZsAK77ZEg9ox9LovHPf7NoDoh9n27ON+Z5/y5xyPwxPhxVUgFDPXwnpAVRO2o
         oTAr8jq6qPZ81eOY5EcXPNmBNI6DOWOx8hN/vGwKaQlGa5326SuAe5x2IHBCRYb154K6
         xEgpwnXZg9KRiNCnJuOy2TpgccyxJRh0kqvq5192HBNVZ2SPXektZzJaEvmY7XEKm+QI
         /r6/EkSbK6H8PVGRwDAR3YIcqqYP+BuRaljZdIwzcycheDmGBwq8xSypxWowLTLSLtYU
         fLJR2Lq8OsI2ulDOpQZOqcAmS3+frw7Hfk9a8MiN6hMNNaK4L6kmzlt8xUdQyS4TXjGI
         Ji1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=T39j0i6FzfDA5ewhT0zGBrV72MIUnQWFH8vLCJoQSew=;
        b=QYio7Utlev1ZUNV4q/sGrGByFQef7RFSV+4h42gEnnJGjZ3UmfUmjKUVbN/K/dRR0l
         9dMSpX5xxa5B4H3mQP+raLY6O61+k7EiPXhWGwC8P6qs8HqqDlQrZp3rs4OThBBzOb/Y
         zCOHMhKJ61NEhyUMsPJ1MFxhCtNUy9Rhiwb5v9hN1YAguIQLLpFFkRmXkGhfkW7LPSFv
         jP7H6TPaliwGMccfl+mwoVNmhrdToqZLOW3pL/X9fSVpCKgJDuSg1r4n+mWOW36egq01
         WhZCJO8XYwdI5vSfHdtbuUliZ+FflYTf6FGV31477x3HntJfYGE2WVJ6m3Z2OXlSAkjD
         aukQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817820; x=1797422620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=U1aQcWpu9PnbJ1YcQ1p2GMmeDGUdH9UivAzqEBmsmPoJj4DWeR6R6DdUEkBrR6q2WL
         W5L3wbHoDsFLa8xm+0/v11R/OxxNhckv2pWHIut9hLDG/5akepRzZyFn3kM2oqhzvk68
         642kkuzdDuWtR4wY91jYVUANIp5iAjikKNjnji7FcDX9aefV95PFj2OBRzEwa/o1d+n7
         9/JjZ5B/UmjnmO5MpSVsGtSshxq86RSqRswu7eM7bQJqgkGAywcGoghj7br8lZGcnhD3
         xVx4ViIgf5H5IY+vxE7w+tiTBp1gZ1ozZjq9E2pRb29E46z9FDuk+vXQcQgI23GBZYf/
         UWaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817820; x=1797422620;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=25Z8OXy+bQeeXEJVPYD7GiEL3UX/LYdzdI8CBjqSYVB/Y88KQ5LioSpdlgfhC4ZvOw
         pD5DcqeMm7KYTJgQtYqL1AOeRIJXdNs382rDGwDbukcUL0h+x4rTJDDudXOkGD34nVza
         cYlmIVxNEAkVjKOMGkq3XB/ksFDJxVRphv8NblSy0LrAJa5lxCSb67V9VKHuuJWADlm5
         rkGgYB99R1Gl9KQsKuv6sej+mYffSUUmZvCufpu6JpH1Yka/A5GocTzrHmsJ9puTOQSp
         5+z3ybHv3pnBOhLBiUJNl9iFZI63ow4Q1mg2lCcuecicOqqRXZlzvpGuUfx95gajMNsQ
         yQIA==
X-Forwarded-Encrypted: i=1; AL+hErG26YbzCV78mz7IIH01RzaWiBwBEutA9S1w4D0AgOX+1oHSO/GCyYx2hsPlDe4ZNqYtTLhvuVzOYJEDGe2Gw+Ck@vger.kernel.org
X-Gm-Message-State: AB4q+uF8kru4gsusrKn9YweROuVPfEwc7fgcDnvpgDEvm60tu0mGhrDr
	GMxyWalICe7DUnc9JuUbkBHeutXTsYjoXzVTGqPJ7ZWRdPgpl+HG0vAGADGSPBpP02iNtTd8L+v
	Ftkc5hIii4DIUOxGtCCSBRiRp0fn1D0wNF49n4dArhg==
X-Gm-Gg: AZFdTZcsDlnaYujF0CQc0B3VA6H4b/+Mr5MwF5mxE0q30fqAwLrzc9A7hPWYIYdNmEO
	eRY1bHVEnpfk49wgRFe6qduoNrwIVoHiAeF7kxegZEpUUpF2puReECygqYZNE402KVWYPZUEaml
	izifSQQ1kkOD01W1j04pXZtP7wqGChamShiV53n7isJkn8AVIzxtBcLGyWZI4c/axNqCv+Ic1i4
	EqyMs2imn88ADlI+MZyuYrSBmolJHyvkSOFP0DfCRwQMimcFMWNGxyzI8ex70hVhjxj37YxR1nS
	XrVn6xi/ZL/RZVXKrlGfSKNTbx9ziaSMt6OCEOSsQ6WOSM8e0FCpc7Pttz82uz0nBCCKmq1LHBO
	y/+6MSvhPeokRbi/K+NFLBFeOwlxVWju8Y+9hhu3cFTyK5tNMRjunmG3St7YWUi9tr49sYwfuEa
	nNBrADuqXrzRes0tpKg8gGQAti1K3ON+gty0T83VlzbA53YH7Ncu9ds0AK
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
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

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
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
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
