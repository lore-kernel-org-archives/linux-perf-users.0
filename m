Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157615;
	b=JWRiZYs1ZJMNpD7dsnBVIaACQe+iI+OVoMlbohLAbn/RHfcT9yzrfIUK5FHrj8XJ3x0e
	 atRBSzr+GeSd30/wpjBxaFjoHgDoDvfh9JcY5M0XzoVnfrRXP5nqpqd9gq6cX3GX3Q/av
	 f4FMllAtie0869MKybtJ/71mYxL7Kd18QnyvE+q/I99tzrlEUdfSOs3FUgfl9/+wmHXoY
	 W1HJHToCrE7zjSlHSH+eZEoLWJ5mqxEcaGv10YqFvs/QLAQqkbBzOQlW/I+KxHYFgZl3N
	 Te8qw0szlNxDaxcht2hZYxJUyn4tIJaD/QA3LXGKsoYLXeyQIYwjT0EQU1wYHeW8B+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
	b=mdRkxS6f0GMLvqaXlDTZFh4AMhh8gHzzygZ/bwyD1HqklIsM68+SburjUVwJLYeStAVy
	 Yb4wYxIiUPFxYxuZus+IuE4l+rr1oFePm71dN9O2l6F/8ZmI5cnAfLMGIXiAKBKaerKcN
	 kBARFCZ+opF2ysRvowmKOlya2s5Dp49DjH5l/LtIUlq8Vzqf58e/LdBaC7nBg5iiMqteh
	 q3SJN6jtY4Pw28Yx28kWzjB3n0TBcv9NKZ8Mk91lhhHnGV7g5E7Kmt3K4BzpsKBTw9NEl
	 2cAL4rZzj8rX2FfqV/1UD59ZaP5nGbWIxffnYibti+tb5GC6HgIspTGsYHFf/1CIwig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZOiFIbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85781606A322
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 20:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85781606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZOiFIbz
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so7811845f8f.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 12:40:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157614; cv=none;
        d=google.com; s=arc-20260327;
        b=l0jv7zk/NB7Wu8S3lrFaL5suZzsEp/SjKALhiN16jp+gybrMVRSODoVzhE7VVjO030
         RbO0PbyOs7TbEHW6wgELwEqD8xVknE9uQfbamjybnAO4H8RNQri/c745aAZApfRD5P0C
         YR6YHocSzWhhh+V9+C2mGtYJJRZdn0+60DcFDFx5EGYo4I+U5yPsoIaviuyBpRu77LjL
         si4UZIWoikx56zGLXB29RPeB+6KxRVFQN1TpUFCa+KfKdf7W1suiGLbvVz2HDtSFLHT0
         cDcKCnMDtgAk4Fr9srhfSs6BWMlxlaiJ5NHY9jJa0qRbXb4Ijab53EIWSydhn7CHabra
         eXww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
        fh=ZH13kSjVZUh7VlxdXot0x5dG4Z9oeA+FFQv6m9dPBBY=;
        b=NnKwWMYvD4nO0gKw6HWmD6dR2PC8AA850WI95Q07BTkBpWS0GB0hpDSIhHEgVuyMHi
         vYm6J5s19qIKsUvyc+cqohLLE+SJsaulR3CZk0Ss0I+SgtxTQtvb7qUJoI2XwxmgTUsa
         /7Vj0KeGtKALK9ytgQgXKrQ952IjrFbqBjU6k0n7qVQbl/2aRO61Ax26Rd5GlSS+fMNX
         +qmHju7Ee4ydLG6NLwM8HhIgqv4K3ZDLPZ1RzA0qRZDlIawx5+FDot2uxeAiTUBZSKKY
         +GnwK8b+y5tWpbqA3EDw68ndGGZJL091fZfWeIjeaR4KzmQuSiF53iCc65AvrFyW/V5O
         9ZXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157614; x=1796762414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
        b=EZOiFIbzsLCVmuNHjJ19EgoSB4cdKe4DYTJEIYz2dZG+mMMFXYFYnVD9UMVoK4iuY4
         rITXu76EkvEpKJ7WKyyDBZuZsMARIu/2ALsoZdRvZUme7nNzFxU1pB0dg97v9XX/WOFe
         VQgfBK/v0l0VljTjXQQsEPTfdUU0qWxvbX1gq06cqMdeUvQRwyG3CUrzX9RWbEDVoGvy
         1j3vSWJnBZ2L1exzRwSxRPPioB0eK3ux85SBk9icuKPxodiCJg8vqibXdsklslQg2fP8
         OD0iRmftEXZb/MBs7hf29uj7tRU1DjzQPeUr5Y6d8JYhfuVUxlBadeI+4DqAAxyS/Td4
         uGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157614; x=1796762414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
        b=JL6/+wAZPQwJYVxbdRid6WQP23aIlP1ETBmdHpOiszV/Q5tWvLvOgLYOjYin+S6Cum
         PQHyHwui6DjVjrtX7pXTyaiixCeFjKzE69VTlw8MDBp+3fivQiSDf4A5rr3FHiT7JXZk
         T9rRs5QcEZ07LCLuH6WPj4CUb/8ln0PMXolHSxBqP//TUr818bdEAudn2SgSINplRoAF
         QysLcgV5jIPxw6yXqinCAQhZHxcQWeqFMTz3DN3gDknFFA+EAtNYR76mRV1ENpQcFjgf
         S1slada+JBEfL5niMuOyS9Lq1iHq5DrcXidcP7JPyMpOfLrKohVxc3g8hkwJ5wG8+9cM
         oRhQ==
X-Forwarded-Encrypted: i=1; AL+hErGAoZU9zGCtye1OpdQ0x+bP/+zNC7vHcdbu2MTvUAZxd8JgpCIPBIdh5l2JR/uUmH0iUSokjj5eHEnJqiMCiOXf@vger.kernel.org
X-Gm-Message-State: APuU4Z+opgiTtRC2b5oJ66FlWjwt9ZsxvjqjtOqScy7w0xTni8fU9Td+
	hOIkGcIEaUyqLcF6A+N0hak87p+v3eAf6XBKQFMcUrI3knYeld4QzrIWQhh75dt6TvOoAJviRbO
	7hTHNkNavjCAi5SnO0prCX7aP99ozdzU=
X-Gm-Gg: AZFdTZcOQawDQDONvsr63nDuJNzA7PGZscgGZe3HGCE2dJPK9imAkCPxmFDMttITQw+
	7Jvlmu8x96BadlH9Dblzn0tjFt+JPkxrC2QqhJxboxCEUuAWhTR6cmIKY8NeKD019kvxmTzdhmJ
	DmDIViqD0MCj4TC73y/qOcuA4eHxMNo54Bnn1190wz8MU2l/Dq1jjVwoqRAMakptuUJLrcTbYaz
	ay/olDTUJCGKBRkJ5Umzg4LJqX92O8DrEJC8kK6/3jECETUrwld5CNTBvrXoE5c72+X70F9TMgh
	hd+BUEqfD8Bq3PSh9oe9zVbRWwg4AyLH4mja9RdRZnI6GLox+NKlSSmh4zJIyofLOIzJHHYj562
	OKLNreM/mXbz+9OPqqeY4ujB0thr9hrzWei+ZKpuvuk5meSCb+8Ar4eWZlfK9Drke+T4mshKFg9
	6rN8k8Ngwgft2DjatmT0M9I25JOp93wrzuPT4=
X-Received: by 2002:a05:6000:2c13:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4abab02d216mr72153527f8f.7.1796157613642; Tue, 01 Dec 2026
 12:40:13 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130122035.1586780-1-dwindsor@gmail.com>
In-Reply-To: <20261130122035.1586780-1-dwindsor@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 13:40:02 -0700
X-Gm-Features: Aa3M54rdT2stOTbDPzB3xcwUcuHEhWC6BY8CJF21EA278Y9gvnFm__pnWi2lQQ8
Message-ID: <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
Subject: Re: [PATCH] uprobes/x86: Recognize user ENDBR64 without kernel IBT
To: David Windsor <dwindsor@gmail.com>
Cc: peterz@infradead.org, oleg@redhat.com, mhiramat@kernel.org, x86@kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, andrii@kernel.org, jolsa@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:20=E2=80=AFAM David Windsor <dwindsor@gmail.com> =
wrote:
>
> When a uprobe is placed at the start of a function, the prologue has not
> run yet and the return address is still at *regs->sp. To capture the
> caller, the unwinder checks is_uprobe_at_func_entry(), which looks at
> the probed instruction for a push %rbp or an endbr64.
>
> The endbr64 check uses is_endbr(). On a kernel built without
> CONFIG_X86_KERNEL_IBT that is a stub returning false, so a uprobe on a
> function starting with endbr64 is not treated as a function entry and
> the caller is missing from the stack trace. Most binaries start their
> functions with endbr64 since -fcf-protection=3Dbranch is on by default.
>
> Whether the user binary contains endbr64 has nothing to do with whether
> the kernel was built with IBT. Compare the probed instruction against
> gen_endbr() instead, and move gen_endbr() out of the HAS_KERNEL_IBT
> block so it is available without kernel IBT. is_endbr() is unchanged.
>
> Fixes: cfa7f3d2c526 ("perf,x86: avoid missing caller address in stack tra=
ces captured in uprobe")
> Signed-off-by: David Windsor <dwindsor@gmail.com>
> ---
>  arch/x86/include/asm/ibt.h | 39 +++++++++++++++++++++++---------------
>  arch/x86/kernel/uprobes.c  | 11 +++++++++--
>  2 files changed, 33 insertions(+), 17 deletions(-)
>
> diff --git a/arch/x86/include/asm/ibt.h b/arch/x86/include/asm/ibt.h
> index 5e45d6424722..c0cf481d50d5 100644
> --- a/arch/x86/include/asm/ibt.h
> +++ b/arch/x86/include/asm/ibt.h
> @@ -17,6 +17,30 @@
>   *
>   * When all the above are satisfied, HAS_KERNEL_IBT will be 1, otherwise=
 0.
>   */
> +
> +#ifndef __ASSEMBLER__
> +
> +/*
> + * Not dependent on HAS_KERNEL_IBT: userspace can contain ENDBR64 regard=
less
> + * of whether the kernel itself is built with IBT.
> + */
> +static __always_inline __attribute_const__ u32 gen_endbr(void)
> +{
> +       u32 endbr;
> +
> +       /*
> +        * Generate ENDBR64 in a way that is sure to not result in
> +        * an ENDBR64 instruction as immediate.
> +        */
> +       asm ( "mov $~0xfa1e0ff3, %[endbr]\n\t"
> +             "not %[endbr]\n\t"
> +              : [endbr] "=3D&r" (endbr) );
> +
> +       return endbr;
> +}
> +
> +#endif /* __ASSEMBLER__ */
> +
>  #if defined(CONFIG_X86_KERNEL_IBT) && !defined(__DISABLE_EXPORTS)
>
>  #define HAS_KERNEL_IBT 1
> @@ -41,21 +65,6 @@
>         _ASM_PTR fname "\n\t"                           \
>         ".popsection\n\t"
>
> -static __always_inline __attribute_const__ u32 gen_endbr(void)
> -{
> -       u32 endbr;
> -
> -       /*
> -        * Generate ENDBR64 in a way that is sure to not result in
> -        * an ENDBR64 instruction as immediate.
> -        */
> -       asm ( "mov $~0xfa1e0ff3, %[endbr]\n\t"
> -             "not %[endbr]\n\t"
> -              : [endbr] "=3D&r" (endbr) );
> -
> -       return endbr;
> -}
> -

would anything break if is_endbr() detect endb64 instruction even if
!HAS_KERNEL_IBT?


>  static __always_inline __attribute_const__ u32 gen_endbr_poison(void)
>  {
>         /*
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..bbb71ec44c6a 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -15,9 +15,11 @@
>  #include <linux/syscalls.h>
>
>  #include <linux/kdebug.h>
> +#include <linux/unaligned.h>
>  #include <asm/processor.h>
>  #include <asm/insn.h>
>  #include <asm/insn-eval.h>
> +#include <asm/ibt.h>
>  #include <asm/mmu_context.h>
>  #include <asm/nops.h>
>
> @@ -1928,8 +1930,13 @@ bool is_uprobe_at_func_entry(struct pt_regs *regs)
>         if (auprobe->insn[0] =3D=3D 0x55)
>                 return true;
>
> -       /* endbr64 (64-bit only) */
> -       if (user_64bit_mode(regs) && is_endbr((u32 *)auprobe->insn))
> +       /*
> +        * endbr64 (64-bit only). Compare against gen_endbr() rather than
> +        * is_endbr(): the latter is a stub when CONFIG_X86_KERNEL_IBT is
> +        * unset, but userspace can contain ENDBR64 regardless.
> +        */
> +       if (user_64bit_mode(regs) &&
> +           get_unaligned((u32 *)auprobe->insn) =3D=3D gen_endbr())
>                 return true;
>
>         return false;
> --
> 2.53.0
>
