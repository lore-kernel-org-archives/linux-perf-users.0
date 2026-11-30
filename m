Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063972;
	b=FH8PmXr+umfCjUYRqfepLbjDYMTw6D2kyn7JxQxIDexqrS4wOq0IHGhGEzodV0Didhp5
	 l2EeT5tAHArArk9orPy7S+T7JFgfRLj6tWl+XaTBGTTyx+YjLBZMQ1h0KM9nr/86feIGD
	 14bybvFo1tJYl+vPfLQZhyt3Uxg2ssZOWIvLUOsxg8wu97LhtRZEti6RWVMePnVtcUZ9q
	 IxekwXbsD3n+eW/6LUnmhBASV0YJvEG5sQTFyL8+BcBQKHWULGDUnwAQwdwkSYawXOfZd
	 5TqYKIJAte9P49oTlqpaIHStAtHc3xYwP0XqAka7LdZRXs7mWVA5ATxgj0N/4N8SyAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b4XzizcNVP0/RYhQMDotpHQNbbKTqPElGLXElklvDl4=;
	b=0yWQ2PLDHxpTC+8WMqyTDbv6D3DJHmMX5auRi532Hwxir8mKsh8vNZgA93uiq/6SnHRR
	 0/PfjKIJmICF1oqVMCywMoiDKw/CMgA5XV0q+ZImJopixXO4lv3Now0QEc9cczU4Vr2qE
	 uKhh54JHSzQhKh0TG90lyIUBEYuq3PG5yDMsKpgYKKNsfZDCkgeTk2wrXX2VbZTfdwy3J
	 +qcU7Hbk9Z17MGF6vB0ogcm+ozgk/xnb/al3Fz+g1my10VJfeAwknZjZ7hkNI6CJLLPhf
	 lDFReKhak0443rL6LTagNlvj+WUrlLAZbIWuhSvGzTL51rHDbUkK2bGFGW7AffxsY9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STIOW31N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780A7606A31C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 18:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780A7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STIOW31N
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-54492d8a988so2639151cf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 10:39:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796063971; cv=none;
        d=google.com; s=arc-20260327;
        b=sGmdihJX4c6yGTbgRk0qWbg5jWL/HMgAI/Su4bFDIh++YOIaHXjFvPrrLqsHXv9DvA
         5bioX0cujT0JysQjztBmqwyFQqYgcYnzq0BZW7pIp127F2Out6VT96C8SIPbl4hzpwdt
         +YPRv1adz9fwvhr72BJwS1x5sEPs2N4KTx/cMgfjJOBgw8We8fLLA1HvOi8eqkhaPZQB
         UBRMWidA7kH1D1RheyrzhahBAsMWJPHc+whXxkwJ2TZLCxRcIycEKJRy3awtt2A4K74I
         YXgvIxqZuolSCunkYpxwAKbmPxjvNVok9PKIZJxaoJ6zOT86qNAx47crujlHT4AR22mc
         HKig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4XzizcNVP0/RYhQMDotpHQNbbKTqPElGLXElklvDl4=;
        fh=h2+i2krAIqI8k0w3br5Kmkvzb+pClmZ3gEEDopBJdgI=;
        b=rc5Ffv+PsK/osCvhLtciXm9w99JVsEhnGiZc241DEN19+Nb4enbmxY5RsHCemeVhCR
         vfcbRT4cG4YilTkzwIgwDsxdJtZ1bAurFcKLtntRx5sI6ttgn0fcVBAmsiPl3FiO5by4
         zHLesJxfdVM67agIod6OIQlwfTmrWiUfRlwKyCq1m76fxE9p1B1g0Z9q/FkfBEeqN7as
         P7cg20Ykhp3qDfe3QzuqjcOc4gAd4OewT7vb7HerPxaDCM5gziFaBdUlZ7dV0bWcIl5L
         2wD9BOlae8/N5nYHifpk1UFFH8ExwtoG8YWTxsG1vqwLG9CBqwjIeT4CHoPbWphsCLL8
         EQpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796063971; x=1796668771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4XzizcNVP0/RYhQMDotpHQNbbKTqPElGLXElklvDl4=;
        b=STIOW31N3PMDBSTewG9rWjoWQ8/dPFdsxHnDDYR+17xjE9M5bynwcWDMvGnLAvS87E
         /A5zRcRGmFH69IdD2028zg2IJCMIrugz5floXdcE5Fppax6IC8cDmeo0LB+JHO2Q4O5M
         71QPAgc/OEPk8p7fGKVS7TZHOniX9sQQ0IN7kQuuq03VD2ZcSwUswJB8UwUxXZJksOKQ
         SiFh84LIHaGMpONqEitr/9acxQz4d8RIzil6T8u5pTELZoLQ3dVl/soglOTe3Xhrdy8Z
         zKjyYNQ1GbFra9fTFpzCB+CGSm7Edn3OjBEn9oHnJ0nmJ8BKO5fobnb5CXiPcq/Z1MQg
         Pb/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063971; x=1796668771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4XzizcNVP0/RYhQMDotpHQNbbKTqPElGLXElklvDl4=;
        b=TMN83gUABlZQWhlbo2448TlerBTy71mDcYCcRfXoMy96FvYO2VBNz0jC14ni04bgE5
         XK/XX1ZzyFMnKsBN8u2BX5QCwcHxkT5IRRteyTsysNQDgjzz2Y7TAhVVrE984uN2Wdc0
         kSNBVLcTXgEml2A6bKmFiLnpz3beQLlzDNvG6lYHOaq6ruD892CLUYYeTk9O1hX7qczE
         Jrzwtx+l9+/nufbXW3++wUT0zO6sCzJin08RQBrpEtEcAGnaiK4XkU02x7Iz2ZzTV8fn
         a1glywSdjJLQFGzwSZvPPHID696qfdAFTTAB7C3UKyZ1ywqUruo1PV+kZ8JfLsKZLYGm
         3WWg==
X-Forwarded-Encrypted: i=1; AL+hErGQAXG4zX0p7ltc6BQpJmhc2pKMScyu/z/0Eg8hFH7jhaeHDCflbBjs6juKVcbH5it94XUKmAjDoyRftfEqKjki@vger.kernel.org
X-Gm-Message-State: APuU4Z9Haiorso4rCyhLfzKcV1urEt/ulC4b0IYKRxiHcwoa9TSUlyX3
	ADmgT2Htku0nqK8h/CZ2oweLHFiWXZS7QRs7I5T0M3xChigy3k/vW1EyOwRFE0yBbkr0cF/Itl2
	Jx+xhis4OUp3oHUH/NqjqyM2ZVeCUErr0jth0vzJ6
X-Gm-Gg: AZFdTZc+QhEuqcfb0xO3L3Lh+GtymldBVxOk8fKFqDW9LaTph7eP2aQ/mTGsTckDmnR
	ObW97UnIaKBwRNm1LmQNS42NtEGk1dT9+GFFN9v69NADPL1xRACYdQzHC7j1HPsjz7XD9qfYSz5
	A1nJwSsrbPCswGOmdCWVzVEcafbvY2yt5hrI29ZulBRTIj8V0xGmNO2Ly7NEA7j45L4Nq9kv437
	HudTKdPer0B0LkN9HjtnIRwJm1sgpDmoBKlmnMLbEPNtJNGUZIaF7B6nrj+MrORp0d4HyVtX+Q/
	m398TK1rFu3SrYuP6g1bDN1lJ/VtbV1JYiQKHLEax736gmO6ZDuW1PRbIvFKEVc0YqZWc4YxkOv
	/PYxD7V6Gn5wP66Al9lWxlO3llmmZF2dNJlMd/YFaz2lK1tojOjsz8BdyGwsS2+Ndk+I=
X-Received: by 2002:a05:622a:1f17:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-55d890644cbmr71016501cf.14.1796063970581; Mon, 30 Nov 2026
 10:39:30 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <b0b0ae91-785e-64f6-348a-ca6edd448b74@maine.edu>
 <CAP-5=fVivxz-TPVap6-+6U=ueU9W9fdZSH3w5F7e-h=uN--8kA@mail.gmail.com>
 <CAP-5=fVa14Y+0a=nrxo85uEOHfiEJRbQXt6fOV7E3dQJDf4fdQ@mail.gmail.com>
 <2c759cfb-41b2-6f50-e893-1545a965d106@maine.edu> <CAP-5=fXHgzhp6=xrVi1GK6gO_dtVAAStK__eKKoaAvvge4oNow@mail.gmail.com>
 <CAP-5=fWYfMe8y-xcZkkEnppA11+H0r33Xnn0Mn2d4_y3dortmQ@mail.gmail.com>
 <20250617181738.GD1613376@noisy.programming.kicks-ass.net>
 <CAP-5=fUbEuwHKOAJhvgHbbfg_f=KcED=9a94ra++cPbNLJP5BQ@mail.gmail.com>
 <20250618084522.GE1613376@noisy.programming.kicks-ass.net> <569b3882-5862-4f6f-96b7-302910e2cf4e@linux.intel.com>
In-Reply-To: <569b3882-5862-4f6f-96b7-302910e2cf4e@linux.intel.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 10:39:18 -0800
X-Gm-Features: Aa3M54rd0MtFMd53zhNgpxLYxBYgULLkHilJWFdy1eiJVUoG3G2NfYyhdoKOZTk
Message-ID: <CAP-5=fUq_t1Rp11gsxZVvxRh0jKFk8gKtZC92uGWBECDSaHgzA@mail.gmail.com>
Subject: Re: perf_event: avoiding gpf on rdpmc for top-down-events on hybrid
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, x86@kernel.org, 
	Vince Weaver <vincent.weaver@maine.edu>, "Liang, Kan" <kan.liang@linux.intel.com>, 
	linux-perf-users@vger.kernel.org, Stephane Eranian <eranian@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 4, 2026 at 10:17=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.intel.=
com> wrote:
>
>
> On 6/18/2025 4:45 PM, Peter Zijlstra wrote:
> > On Tue, Jun 17, 2025 at 01:36:40PM -0700, Ian Rogers wrote:
> >
> >> Thanks Peter, out of curiosity, how does the RDPMC fail? If an event
> >> were rescheduled (even with RSEQ assuming the CPU the thread is
> >> running on doesn't change) could the RDPMC with the incorrect index
> >> also fail?
> > So the problem with RDPMC is that it will #GP when used with an invalid
> > index.
> >
> > Normally, when counting using fixed or general purpose events, this is
> > not a problem, because every CPU in the machine has those. So while the
> > index might not be the event you were after, the instruction doesn't
> > trap, we observe the sequence changed and retry the loop. No harm done.
> >
> > But for the top-down thingies, the P-cores will have a RDPMC idx that
> > the E-cores do not support. Using this index on an E-core will #GP.
> >
> > So the following situation:
> >
> >       CPU-P                           CPU-E
> >
> >       do {
> >         seq =3D pc->lock;
> >         barrier();
> >
> >         index =3D pc->index;
> >         count =3D pc->count;
> >         if (index) {
> >           width =3D pm->pmc_width;
> >
> >                       <migrate task to CPU-E>
> >
> >                                           rdpmc(index - 1); <-- #GP
> >                                         }
> >
> >                                         barrier();
> >                                       } while (pc->lock !=3D seq);
> >
> > Where the task is migrated from a P to an E core after reading the
> > index but before doing RDPMC, turns fatal.
> >
> > When we use RSEQ, the migration will abort the sequence and the RDPMC
> > will not be executed.
> >
> >
> > Aand... while writing this I wondered why we don't simply fix up the
> > fault in kernel space. Something like so...
>
> If we silently drop the #GP for invalid rdpmc index, it would make the
> kernel's behavior inconsistent with what SDM describes, "Specifying an
> unsupported PMC encoding will cause a general protection exception #GP(0)=
."
> It may break users' default assumption and cause some issues.

It could, and users could catch the signal and deal with the issue
themselves. That would be very messy and inherently racy. Since there
are no known users of the exception can we add the cleaner fix for
userspace?

Thanks,
Ian

> >
> > ---
> > diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> > index 9f88b8a78e50..90391526acf7 100644
> > --- a/arch/x86/kernel/traps.c
> > +++ b/arch/x86/kernel/traps.c
> > @@ -677,6 +677,43 @@ static enum kernel_gp_hint get_kernel_gp_address(s=
truct pt_regs *regs,
> >
> >  #define GPFSTR "general protection fault"
> >
> > +static bool fixup_rdpmc_exception(struct pt_regs *regs)
> > +{
> > +     struct mm_struct *mm =3D current->mm;
> > +     u8 buf[MAX_INSN_SIZE];
> > +     struct insn insn;
> > +     int len;
> > +
> > +     len =3D insn_fetch_from_user(regs, buf);
> > +     if (len <=3D 0)
> > +             return false;
> > +
> > +     if (!insn_decode_from_regs(&insn, regs, buf, len))
> > +             return false;
> > +
> > +     /* RDPMC */
> > +     if (insn.opcode.bytes[0] !=3D 0x0f || insn.opcode.bytes[1] !=3D 0=
x33)
> > +             return false;
> > +
> > +     if (!atomic_read(&mm->context.perf_rdpmc_allowed))
> > +             return false;
> > +
> > +     /*
> > +      * So userspace RDPMC is allowed and took #GP.
> > +      *
> > +      * This means they got the index wrong. But per the ABI described=
 in
> > +      * struct perf_event_mmap_page; this means they'll also fail the
> > +      * sequence lock and will retry the operation after re-reading th=
e
> > +      * index.
> > +      *
> > +      * Fake out the RDPMC by returning all zeros and continue.
> > +      */
> > +     regs->ax =3D 0;
> > +     regs->dx =3D 0;
> > +     regs->ip +=3D insn.length;
> > +     return true;
> > +}
> > +
> >  static bool fixup_iopl_exception(struct pt_regs *regs)
> >  {
> >       struct thread_struct *t =3D &current->thread;
> > @@ -812,6 +849,9 @@ DEFINE_IDTENTRY_ERRORCODE(exc_general_protection)
> >       }
> >
> >       if (user_mode(regs)) {
> > +             if (fixup_rdpmc_exception(regs))
> > +                     goto exit;
> > +
> >               if (fixup_iopl_exception(regs))
> >                       goto exit;
> >
