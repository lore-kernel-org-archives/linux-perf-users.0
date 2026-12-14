Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797283949;
	b=ivMt9nOCCpc5RQoQSyEH8pORwlqsQYrRPnqldC6Fbp0zFhbmZp2sOnqX5DPWS0p1MQW1
	 CdxFel/wj6+Cl9FhKm7XM5NigBRlcGmrHlq7IAxn2HaEoC2tqm8fLpjK+5WAlq0Z1PFwv
	 996XIGvJnsY92aVJSuGE1fjQ5EOrwuKtI8RGKFjLgaR46yFEobqLgVfL9jfCdfRDrzDR+
	 ifneFvfdexLekSHIvuLd3o1//zSNGs/AVLyvxDk/+u6PVW6zz+ztn/TZn9xiogYOL+cr0
	 TflfSG8YwgdfBLWeH3QEDGEDK0XvT/oFM73Zgp75M4+fc6SjBcC4Z8PlagJVhDHIRKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
	b=QTheRglRv4J2fl1DiCoN0GY6Jj3vPRUGjd1ZbVl5TUSQJFfVCPvW5jbjr32Cpzj+PgJf
	 Ys2I+hU3bDo/yJQzSIvoWbrqd4nXe/5UceKNguRVZXO+lX6gmWI96tt/ZmWqj1SDGXNmy
	 XDEFoRIZrM0+NU3OoY2z3Qbi5oAvnVLzFI9c3XTg/0ds6+mDpIznfC0Wwpde2ReDwZRq4
	 mQuGVG/3GFGkkoJ/rW/UxGpWE+VTesDhVzBhIIHFwyeToJY++seTBwE5icyUTZdSL2N77
	 sR0A5jQmHzjhsGFGOx6IwpiAqQ0q9ePGVsLK98R+eaJEyV6tSm58ovm80BursWGXFiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znU5bF0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07968606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 21:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07968606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znU5bF0v
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so338724f8f.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283947; cv=none;
        d=google.com; s=arc-20260327;
        b=O00yItOmqbU3opkodcGYUIA+ZdNoajylsSQJHo+x/Ft+1qhp64ecjmmdQc/d9r3mml
         EquJuLnJE1/JGgUoTadiCmvsMkapQsC430SbaMT1tYvPA3zz3g2VusPNf9adzxk4J/2w
         YYySGLfGoAiZNRIVRxqBQXiTJQKCfBMdVzJUathuXPHIZ+EtwWxiis4t5zN14wGzRAdF
         n7xfcMtg/3ZjAqHj72qEcyXVhIkS6eq2cefeRl6R6jGTH78N09Kv3OYOYM1XZULKGa0C
         ElAkDDUaaWcF035DS9g5DHCkDyglrzKVXIzrqdWIutKyq8soaLA4/CB2Wh7K/f3xhNqe
         eALQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        fh=3RmIqJDSVEtZLnQ3JxB3zeOhuEA1c6iG5SoGoj19oo8=;
        b=WjSy1OvbArDY68INEVhi60n08yXLA82t0IloZFX+WJFGaOAHcubDPhGTP4SB/9yXYO
         ZuHnQHLMfS6Hx97fhbRuGLYPFGUh2ivvOeFxaObeVQlFnsHLn1i43MKBOcD36IJZ3bjV
         tF4aEP6N8gECqVofqUaojiHvChTQUF/+18P0cCyPN9DYXIrRlogMp/c19jPdM/ORbKA8
         mZcmmBmQxgm19IKsQaajuZMFkc1UEfYIR3hbcQEbZIZ+aioavgryCsNI2mac4W/YmnQ0
         +WZPuWHseTBRRQQfHXNANFqsCXn3ayQ9iyCLq1+KogjwzWgWx9CV/85HHeWAwSIQXJx/
         xyWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283947; x=1797888747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        b=znU5bF0vGOcw25g8FCQlIEd/EVfomO0dkWm3z2C9bmopIiZKcjImcJcnCHgXtr2y8w
         M5p6R/Ns43oAK/F/fgGo3Ja2WUjxOsJA2sTZMFkH+v2iAXzI2TTVjC4YQLIYHZZvMckT
         kldZb+tDHQ+8j4rhsAgACNiiVBvHhKz6LZ//jlzJ8V7Q2XhWBIWcTpZIP+cM2lEi9Det
         Pa0ZVh7VC3HL0q+lcotRyXAaJAxhqF5PnVqhsdC2hcPm7fljz4AC4PRZdWRNj973u01X
         KKrN5jtwFJGtu0ITFpNjvjmnkzQMd8hRZRiE8xQruC36AiQDi37qUnlUV27tjti6xsl3
         HrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283947; x=1797888747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9zwPd1MZ+cagm6BdwB+Aurmp6NU4gxHFDf0LHZVWEU=;
        b=etsU9a/npBbcDq4u6OZSu5Nw3T4YEJ9uUWqqIoJtiUSDLeEwGTgkZHhHqwmWKv2ChW
         e6W3NORYqNCRW4d3fFSt3HkZDBSoVvfhdIOpxrZsLj36TCpmKO6dG2c1A32VRCG5PHmZ
         e9qEWsyHVmLSBnkwaP5mAUCjq+nPCZzdCEmaOh6BrKpRQF6zZr9xs4qPfS8Z49W+hEJL
         i+6o7vZI60CGLWu8NJrzVfxA9wSIksOZekQpkdBxkvmPsCgcZJh/z5rGi1vC7439R1Ni
         lSxj3Y/rYabE8I4AT/x+zYtqPRH7aFQ6xO5GHLZeL/dAqpBUlcQCgktnHGauEGrBJeEQ
         xrgw==
X-Forwarded-Encrypted: i=1; AL+hErH8sFTCKjVgekXlZ6P9ixk5D91ePCDYDTDCCQYSEaDHeIUAzh2D4gdixR41SMXE5w9HKOQYSm2yBBswSWLwpto5@vger.kernel.org
X-Gm-Message-State: AB4q+uHoDKfursTvAL2oZxnn+Qh6XXJ9JYukzpx2iJwq9zeYGJ9KmrUl
	F1a264DhXaPaApuUvWOsXaRddfLSrjQE5mCFasPHfIh8oqHPh9BOfb+vVanmiy4VonmZeYtqkEQ
	T7oRcCbVzoCV5dIVUezi9alQiFNsYvXenaA==
X-Gm-Gg: AZFdTZcwpCWBOW0GTEJz8/dRl+ndeFjJ0vjehdtjT509dKkYnH5g9KQ1IPLE/UUGamW
	y46ZnTnfb8OBN1Xyva0DJdQ2JacBVkh7ZOPxUXVNfXfS0PSsXWQIwEGjszJpvSlYXCUUNTeqcwU
	haU0Xf/faoJIoFzlsTHWY6wqk6eIds+ZideZqqaSzJmclyxjCWLzwI5spXHf5b1poL1zvaj2uPE
	lWndJHn7BGD2++GwOqHtpiX6otElp9rptMF1SeZ9u6l8BZ0dLMg6eyryU0ntoB70t67zah43Y+K
	kxPNwevZPa241n+3QtFmJW0zj6t6V4hGxk4/EiwMOccXb3ODjTW9esML1xugSmCCExz8paXRPLz
	mTRWNfRm5qTNIJKO6eBAiVXrpB9Fdfv4T0BbXwpE5oq0WY0I5uCJ72KcCV6vcdk/we1uOV5VvH8
	xRmKbl7NLCyeld16WismfZ535PhLHSwojH83yXIlcG8ZJQDkcszS3QmeGnE/btxesjhG4UlKXi/
	/2d
X-Received: by 2002:adf:e98a:0:b0:4e9:211:4f3e with SMTP id
 ffacd0b85a97d-4e90946cde2mr287019f8f.5.1797283947169; Mon, 14 Dec 2026
 13:32:27 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230247.73877-1-andrii@kernel.org> <20261201230247.73877-2-andrii@kernel.org>
 <ax7K9P47YsNEPQaO@willie-the-truck>
In-Reply-To: <ax7K9P47YsNEPQaO@willie-the-truck>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 14 Dec 2026 13:32:15 -0800
X-Gm-Features: Aa3M54qgRx3x5jxbPKH7iZA31EETa1mY7EnUPx2tsvIlu601u1-6a88zc7Zq3PQ
Message-ID: <CAEf4BzYKO7VrOWs1r5EW0qqxaaThBihhK+9-KZ9Ge_itRJyosw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Will Deacon <will@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	mark.rutland@arm.com, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org, Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 8:42=E2=80=AFAM Will Deacon <will@kernel.org> wrote=
:
>
> On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address. The arm64 unwinder reports regs->pc and then unwinds from the
> > frame record at x29, so the caller shows up twice at the top of every
> > kernel callchain built from perf_fetch_caller_regs(): tracepoint
> > events, software events emitted by __perf_sw_event_sched()
> > (context-switches, cgroup-switches, cpu-migrations), and
> > bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> > tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> > attached to sched_process_fork:
> >
> >   __traceiter_sched_process_fork+0x44
> >   __traceiter_sched_process_fork+0x44
> >   kernel_clone+0x250
> >   ...
> >
> > x86 tells such regs apart in perf_callchain_kernel() with
> > perf_hw_regs(): perf_arch_fetch_caller_regs() sets regs->flags to 0,
> > while hardware-saved RFLAGS always has X86_EFLAGS_FIXED set, and
> > regs->ip is not reported for regs that fail the check.
> >
> > Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> > exceptions taken from the kernel never have (the kernel runs in EL1h,
> > or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> > to the frame record at x29 before reporting anything, so the unwind
> > starts from the LR saved there and regs->pc is not reported.
> >
> > regs->pstate of software events emitted by __perf_sw_event_sched(),
> > which BPF perf_event programs see in bpf_perf_event_data::regs, changes
> > from PSR_MODE_EL1h to PSR_MODE_EL1t.
> >
> > x86 had the same duplicate entry, fixed by commit 6d08340d1e35
> > ("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"")=
.
> >
> > Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kerne=
l tracepoint events")
> > Suggested-by: Alexei Starovoitov <ast@kernel.org>
> > Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
> > ---
> >  arch/arm64/include/asm/perf_event.h | 3 ++-
> >  arch/arm64/kernel/stacktrace.c      | 6 ++++++
> >  2 files changed, 8 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/include/asm/perf_event.h b/arch/arm64/include/a=
sm/perf_event.h
> > index ee45b4e77347..7c5ab65d0590 100644
> > --- a/arch/arm64/include/asm/perf_event.h
> > +++ b/arch/arm64/include/asm/perf_event.h
> > @@ -13,11 +13,12 @@
> >  #define perf_arch_bpf_user_pt_regs(regs) &regs->user_regs
> >  #endif
> >
> > +/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
> >  #define perf_arch_fetch_caller_regs(regs, __ip) { \
> >       (regs)->pc =3D (__ip);    \
> >       (regs)->regs[29] =3D (unsigned long) __builtin_frame_address(0); =
\
> >       (regs)->sp =3D current_stack_pointer; \
> > -     (regs)->pstate =3D PSR_MODE_EL1h; \
> > +     (regs)->pstate =3D PSR_MODE_EL1t; \
> >  }
>
> Sorry, but I strongly oppose this hack. There is architectural significan=
ce
> to EL1h vs EL1t and it's likely to matter soon:
>
> https://lore.kernel.org/linux-arm-kernel/20260918161407.2300-21-will@kern=
el.org/
>
> As I said before [1], the unwinder is fine here. Fix perf.

ok, sent v4, let's see what perf folks think

>
> Will
>
> [1] https://lore.kernel.org/linux-arm-kernel/avxJjTWOp250aDYC@willie-the-=
truck/
