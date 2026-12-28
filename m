Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450394;
	b=OVNapgNAXD9mckrOO6X//+bstDyT5I7/40+bh1wLtEaw4Tu9NNpx4z5XYGfeaknMhKDZ
	 BTg/MFRSCYQaapCVN6f2t6FqWmyBVk08u6x/FtulsNKqLD/44VSUqaAscmKag+kDAH6Y2
	 L0InkyWqhAAjtT3Gyga7bHipad7zy5oNDd3Vx2g4nbnKrCJbe3sx6qXPCqSfKjgGLXw5D
	 TxBbxsJAD3bTBWCpl4jIASBLSLaM7iSIVgILfBptT0k+KLnIIRfN2IR6ekv775sqzlB7X
	 Fudgs/ttjtLrnOGPtWOyIKiFRcVz53XIUGnmbqkVLEqHwLbxSYTbjIFYO1wOdZrxv0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
	b=AmXJ7Lu9jAk3hAF/t3SSwoRTQJZ6RfmCuWaeQz4Hurw6oc5+7rlkFxLRHTvM63I8APmD
	 Bs+Yv0PvioEySoPZoivFwu1lp8zJCm0BfWsY6kvdd997cWCAUNOOoylvUR41KfCIwtSdU
	 jkTpMLhtKbeXxMemYTFyWYeG7ahloqTjGlqGpvB7d0Xik/RwHnvGasyfEBjeUD4vPV66u
	 JxJxFY8NuuZIy6QjAIO9quDy2BqJrWENBekgfisC8ZIeVe8Y4i17rG63jwYHwdjPzlkdf
	 yV+iIZrGTjQGyhB/N02vWVz3HYDtGukfu/MA/DVuPVxTJi7EkM3JsEzWnlsy6scy7uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1604D606A683
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1604D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681e3bfaee2so4444246d50.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 01:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450393; cv=none;
        d=google.com; s=arc-20260327;
        b=Gnezpfg+84z0100iORqkho/bw9TjWw5+BKkM1YPHHWwXAwMchDwlR5s0xF0+NLg7h2
         7bHGxl0460T5NVE0AztPXoAOXbOXhXOqPYijanzLcRwjLpz5a4N7o+egZlVdXN+8vIaU
         ywUGqFgvkPaDpJQKJ2FxajPiE5PUy+H8l7QFmz0FZvQ2hWGkHt0lWlMxwrIU5C2myAep
         mSiNEpyVC8l7DlUm/QAmAKvLwEF07Vs+yHqQUaWJOMfDuaHaGn1Uugk3eSUSuC5tdY8d
         HG6pqaAJJWit14FqrMdx1CHOpklanpiAgJYj2aBfatotnxS0IA6eXRg8X4KDnPYOmgnP
         jB1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        fh=fNuWNrB4cTupcR/VmsV+GnTBQZ7nzpSLp7apNzegfi4=;
        b=XNvFqDVx4G68ax/smJSYJorS2Qh2D8QBUvFvUVR3Smg/spKkHg0DMjbIN2lk0zpTqo
         KjiwdKnTyk8hemJUqCseVIu3jl3QkBQ4cBTs078opVfxSar/1NXVKAteMkiEVywcfAl6
         Bpuc31gfbAj44egeNamQO7k9zJqniDaf3f+2oqgUVjFbBEQlIRW0ZUp4n7rd88gxteY6
         IxbrgpiF9guXOPM5sG1XRHYOKmiFjZG4ml5/eJ3PMy4XjHDr5QpptW350gL5mHv4/52H
         KS/Qug9eJb9cf7V/GyyVnoOz4SWANhd0U1lhCPl5L5d73S3tVS5Hqb9eL4mHCm4RgFCd
         4ZVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450393; x=1799055193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=fjO4U7xkC2x29GFfdQCq/vsIwG+tNzEidXrp45Cr0lsZR39QhJXzbhxgVboxo0coPd
         gUtP3vLh+UXQ57IsUVNzoSz4vJU5dyeWLPyhuCAf8YLTjZ9HrGwE+ihdSxRxU15NzFnw
         /IqfC7uW4hPDE2r4EHJNR3nU+MOU+QOBDKmmvujsbeGlROoPzd56+E+tRdKPWDzeBw/s
         yUoEpOzFFpgZaR/vre+K36mXrSADp2z4SP8ohK/fIP47q836og0Su3GVSfBNBisu3fe3
         cyr2aJ0QmtX6u7nQm3tsp6hLkOCq32je7dzlQJyJPtEZixcUaLfzXJlWRMrWGQhf7gRG
         Efrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450393; x=1799055193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=cb8dqasHmQBPJNMMHptDVvQLIfUI0Y+LLbGcG8D+2gZVz5MvWvI9f3eDtr+m138s03
         uWAu+JY+fcZgYGVh1A6QswwoHCfSklfFORVqd9lmFnLENoRhWUwsoE40XRto0JAJ0Rl/
         eqmOcpNvvLFuqlRdzhA/75UTPCiCcLEnrokHuREX3vVXT9zYL+uoZFIG1LIGaqPTvJ9c
         z/2CCRESM8vbvKMWhgrzoJpSKF0k4/4YApK0MQ7i0GihtLI4KNHYpGrqhy82twKfkObY
         RMLZyiNWr1BR0Rk0ynR4XLi9jd7LucUpuqvVASVc/k0Xyb+JCgiJt55lqaKc+sbawR5p
         vp9g==
X-Forwarded-Encrypted: i=1; AL+hErHGHGfy2LtUy3sUrp+pLQwf40ccbVCfPjng2SKsHB/TjeO6eDhqqMswn+tvI2hfMDINnYXd2db9rJabj0CtgFSn@vger.kernel.org
X-Gm-Message-State: AB4q+uGpY/xLJY/4tckRK6AEoQNlCz2pS8ink1Almy52S+WDaGUNxERE
	dxfP2XjSsHXUcpaitqt6uoNTRXsJAq1F/9s/6v72L2y8xLYL12kOUTBnPoaXVXtMuuoja0UvDYc
	pTNzfR++30dDTG9mjP4GX7lI3xBHJgow=
X-Gm-Gg: AZFdTZfpj3Uwx14gVe8Z/TidtC5/BO1OwbI0c438S//8PeYB9ZL2hqnI+S+qIlvHu4w
	jGNnf2RBMOPGIWNmZZXbOj3cHyjnkaXJCQQfypLRH2XLCjk+bcecAREGqHm3y+i9SAxLHI6Wk9g
	cHCpTAxXbEYmemdbUMlAC9CI2rxCp25pAuxZoNCMamVHbDNMh+ACBUQZc7C9ZgtjSqwHbDVNlW4
	lSlKCYDPkFzKPNl8XxUiHG47uPRqvq2m/hmJUtjfg1EQxBU8cVjjgsWxzgG9zVNP3C+vyzVmajY
	jMQnaEvhO6HuELyBZhhsOL/jgb/+YFVCiloeV1eGKJz8241w8UkU9YJj37+LbmIADTrGN2rQuRU
	bY59kwCaR6mcpRbd4gdl7K2FrtykBtNkJNU0VBdjCVMvW3V9CrZwEgcfmr4zbqD8h/25PDDMh1a
	dhzN22J/NXilmB8JYtQCT7f+b8pQapAPl3bWpAOho8mA32pXGpKBJVD1DIFD6YNj/PCCxOSVS8l
	gfaSFcYZHpWrMmhC3FHsXzIhMsE2GzUSuPr6+s7lDWk2zr05JOCrBpzSwsquA==
X-Received: by 2002:a05:690e:1906:b0:682:53ab:c511 with SMTP id
 956f58d0204a3-68253abdd77mr1629361d50.33.1798450392891; Mon, 28 Dec 2026
 01:33:12 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:33:02 +0100
X-Gm-Features: Aa3M54oTfxzAs3nNN7W5yIycZ53ro6lhn64g-uGL-Ize_h5aD8EAlqxs53WE_bo
Message-ID: <CAOiHx=kHuo8Ls1RL0tYXYhYYY=j=EXR8iP9Mw7qfvWcFvDrhUQ@mail.gmail.com>
Subject: Re: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts
 off in R4K TLB flushes
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:50=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> From: Florian Fainelli <f.fainelli@gmail.com>
>
> On UP the flush_tlb_range() and flush_tlb_page() macros call the
> local helpers directly. Unlike the SMP wrappers, they do not disable
> preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
> smp_processor_id() in preemptible context on the MTX-1 during exec
> and mprotect. local_flush_tlb_page() has the same ordering.
>
> Move the CPU lookup and the context check into the existing IRQ-off
> section. Use an irqsave guard so that interrupts are restored on the
> empty-context path too.
>
> OpenAI Codex traced the warnings on the MTX-1, prepared the change
> and tested it with DEBUG_PREEMPT.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index dd8d002aed78..608c72c17fc3 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *v=
ma, unsigned long start,
>         unsigned long end)
>  {
>         struct mm_struct *mm =3D vma->vm_mm;
> -       int cpu =3D smp_processor_id();
> +       int cpu;

I admit I'm not very versed in preempt, but couldn't you just use
raw_smp_processor_id()? Now you are always taking the lock even if
cpu_context() returns 0.

>
> +       guard(irqsave)();
> +       cpu =3D smp_processor_id();
>         if (cpu_context(cpu, mm) !=3D 0) {
> -               unsigned long size, flags;
> +               unsigned long size;
>
> -               local_irq_save(flags);
>                 start =3D round_down(start, PAGE_SIZE << 1);
>                 end =3D round_up(end, PAGE_SIZE << 1);
>                 size =3D (end - start) >> (PAGE_SHIFT + 1);
> @@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma=
, unsigned long start,
>                         drop_mmu_context(mm);
>                 }
>                 flush_micro_tlb();
> -               local_irq_restore(flags);
>         }
>  }
>
> @@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long sta=
rt, unsigned long end)
>
>  void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page=
)
>  {
> -       int cpu =3D smp_processor_id();
> +       int cpu;

Likewise.

Best regards,
Jonas
