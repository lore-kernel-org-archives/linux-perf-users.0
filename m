Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107125;
	b=Xi6zgr61mufo5zb6BuYotgWxm2rmnyRgQ6/nbF5U+AKoZXJn7wCae950ROC0HsMrqp62
	 4z9eXUnzQOMJmqI0hTXroSxsytc2dG5NNXer180SuSC0kSBIFmCTdOLS0Bx4pm1jhDS0w
	 VkTPxqm3zUZ7JgVqiNgprFgdcrdXniV3P3VqAsg7kwp5+xzB6B3VTBkYwt8WXhVOG/At1
	 4110ltLc2FiCWULDadIqhJAQgaiw3I70xLEl6R34Zjdh+3vZi83gqPjkBvMj+UuCzHGwg
	 BWEF7qIf8A8Jbpiex4Y9ZVBHX2ufShwQSCVFDtYBbQcfAr1JNqUbmkMSG7ykX4yBJ5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RoyhXK3ztQCFtFtR8cUnaZJ8Ivx20jD0T7GxqPK02zw=;
	b=CLwfmh+Wjaxp5Xg56Q08GSl+//eV+mmNH+y3RtHeWv1NhGOMwVFwmAb743IISrrB0kZT
	 mADxbte+bWXGJuVaK9RztkjMI+xnNRALrM/35j8y+kFQZ7Q3UqZtb6XAZc8Mb6YixKCgY
	 m+7czn/AB3DSYUSZgVScJOSAzYr0asEz3BWGl1ZRDhgm63yI1RQ2tGyI5nRIc/gjfIarN
	 Xj5HGZhZGFSfuSvF6Dnt5cIZXODarlPkYwZc093UUr4Ivp4CSUUZR9Vy/cWrVDh/jGVZr
	 khpXVrcxlYJJdAAKVzGamGvOk4Oz/EiVbzsKybG5z8Y1ZCDyKdFomFP1dQ4w+knVSag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hzqmiFsX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6256E606A320
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 06:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6256E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hzqmiFsX
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-54492d8a988so2806991cf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:38:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107124; cv=none;
        d=google.com; s=arc-20260327;
        b=ZjacYBm7owEs4YNdXabT51jDvCkLC9732Zjmjqpf662SgRKsMD6M6XKKqhkWtfRAAP
         7uvTNc8+mVLSQlhUcKvpPfcft/nm85lhknsACHItbmagIvuS8ox2zZ6iQK/vdYSfJXVc
         rpKMkojJtu48ff7tFFPYGYxTkekUR+BZnl8HL5gnFrEnNZ3icrZ3EunSn8FHN/oEvH3L
         HWj/mem8lwneNzYKpiE1o5UNQ9nFuKu5rB3NvTFNMrSqtzpr8y82W0wSsG9F5pnC/rCc
         v/G8f/8lZ/5M6/w3zAC45Ce97mtaxdPGmgF53JPKFNUB9kVis6g/ldoEwe0mE1v5XmnF
         gh4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RoyhXK3ztQCFtFtR8cUnaZJ8Ivx20jD0T7GxqPK02zw=;
        fh=ewWUR5JvYLPcEx/yyRiUFyKFe4/zBFe9FEhQz7ABOWI=;
        b=Vtt0TSH9SSLDJxMg05JhrLgjEoZIs0Cvu+d16sGw0xxQ7Fo+w27ucxuMIke9qKZTgy
         FEp96zJR9LUMwc+Y//s8VunYZB8xJRVXFNadd9gE4UYPzNtS4wETA2fHA+K1yEmS0i7d
         xXyaWd/W09oWI+WM0fsmvhWHT/VVUaM5Moa030AKsMbXNeD3Itj+ogB8s1bhXl5X0mfa
         EARb1olvh0Dg8oHLQ/CCc9Q06wsbPxyVsx02S27sgKSdrOnoOuxxLkh11QLn70Sv25Eh
         f2XxP2rZBqid8jwyhOjeVviGLvWILtNE82IJfusKFDHP7pjRETr+0KJH0mkvdnJQ54UM
         xSDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796107124; x=1796711924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RoyhXK3ztQCFtFtR8cUnaZJ8Ivx20jD0T7GxqPK02zw=;
        b=hzqmiFsXqSiV04p/ljAxVue4u/CQOFg9OsOlrh8BROfWIFCdzbp52MAsY5ilxU9v4k
         M7O/DwBTwel6Ju5eEdawueHG9zQaO/lzwZO76QCwLcsOkUAba5fmuGBrvb15Z6/Blv4q
         3kabhiyTy1z1oTgSO9z582ms1WOGhZJO1Qayv1CJ0/LKDW2WVGbjlQDtUtRnZfD1v7C6
         Lt4Ck16dc0MHAnID2HWrc8PoTxvovcd2Wu34wsefy8SuQxawV9utZOkwsNByUgi57GKb
         JVTODPDZYT3iUe1VqGEFEH3Z65nHs4urwq+wIP17t7qewDe88o0yvepeZV6eFVBIkZ1b
         Cjqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107124; x=1796711924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoyhXK3ztQCFtFtR8cUnaZJ8Ivx20jD0T7GxqPK02zw=;
        b=pWVzHOBL/9Ia6NqYReftZvdz0XRVb3OTIuwghhaIe6e22UE7n+crWfV9qCS9DxRNkf
         tvbONmfgfvXIrhea0leBWrQqrA3VrSdl30AufD5Az1uZ1PYdoNcXkDJpJkURRTwlyYht
         DiuDACOb7RnjChdCXI4x+TY6tRCehAaLD1ptpMjF3Bya/nwDKeQ8TtRTjUiHnOuOdFE8
         kl6vWNpQSz0vgrPJg0H6746rWAQPMnUwqbOyuN+e0ru2NA0Pw7SbJ8G2UYrdIXpdkTM5
         92CZqttKzj150a4GqFcQyLi/5RXJhgYM0DJfiUEKsbA84IIXFPo9xPHrKn3EAlKoXvyJ
         mWtw==
X-Forwarded-Encrypted: i=1; AL+hErE+Jz166nh3gMWqCoImBGNttlsdM3rraTffEOelPeY4QKjonDQWGsA3X2NhNHn2RBFSiVkDlRFJ308FIiGnKvlN@vger.kernel.org
X-Gm-Message-State: APuU4Z+WYCgN3hTGaPbKlwX7Cm5hfPt4JWHdPTjCfYebV9LNG5neilhe
	JaRUXUjk6003ASiLJnIMgNqjOfaJC1DiPWhrGM3qT9SOo6p9iYpgt7103TRBoDTK0e52MP3xAx6
	tY4Pm+6+iDPEZnjrR6MLZhvOt81UkpN/hrsuu0Fki
X-Gm-Gg: AZFdTZeNPKCOfrJP4vsK5det9H9jO/IM9nFt5VAqCKBnCipjy2rMOqJqJvxESnkafd+
	x440jQDUok3oq11Jd/FF7ARatWxKzievVjTU0BDf6YSEV6DCgsa+0SybpHYbQxpRcKhbLIxE4VM
	mGLyf5Cy7D37djomNFCv5zn1JoHaP66CARQzSotrRaDP6sBfdgmVx0pRtBJxOxeKcCkis0lPgz2
	Bq0tCwM09UBiEQkKSOk1PqS1bZwqtZQS/9bdKhXuzEDHDTjOJVYdj08qNaDdK5IMhAHeSMBT7fV
	uVg0RSv2oHCZyN5DCJ5Kw7twVB/IRR3wxWWvDEB648CpUchTJ8tyUI3Hx1FnSbpYIMrIX2n6e6e
	UxFoXXPBreyZ/RKFDDMPp5hiicuGEWnuSjyafVyL66Hrn20elSmhu4tmufA==
X-Received: by 2002:a05:622a:4d0a:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55d88ff9c22mr85315081cf.8.1796107123714; Mon, 30 Nov 2026
 22:38:43 -0800 (PST)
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
 <20250618084522.GE1613376@noisy.programming.kicks-ass.net>
 <569b3882-5862-4f6f-96b7-302910e2cf4e@linux.intel.com> <CAP-5=fUq_t1Rp11gsxZVvxRh0jKFk8gKtZC92uGWBECDSaHgzA@mail.gmail.com>
 <756915ef-0bf3-4142-8add-cc89d0b4c9b7@linux.intel.com>
In-Reply-To: <756915ef-0bf3-4142-8add-cc89d0b4c9b7@linux.intel.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 22:38:31 -0800
X-Gm-Features: Aa3M54qhQ-Syilyfx1gnDK1oILeYMzTx1fwGBIN7KY2zH5sVAxb8FfevXYA4uas
Message-ID: <CAP-5=fXeQD6diq5c-+M5JB10JLi9_if9CcnBxOFX4VyoFcC9BQ@mail.gmail.com>
Subject: Re: perf_event: avoiding gpf on rdpmc for top-down-events on hybrid
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, x86@kernel.org, 
	Vince Weaver <vincent.weaver@maine.edu>, "Liang, Kan" <kan.liang@linux.intel.com>, 
	linux-perf-users@vger.kernel.org, Stephane Eranian <eranian@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:22=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.intel.=
com> wrote:
>
>
> On 12/1/2026 2:39 AM, Ian Rogers wrote:
> > On Wed, Nov 4, 2026 at 10:17=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.in=
tel.com> wrote:
> >>
> >> On 6/18/2025 4:45 PM, Peter Zijlstra wrote:
> >>> On Tue, Jun 17, 2025 at 01:36:40PM -0700, Ian Rogers wrote:
> >>>
> >>>> Thanks Peter, out of curiosity, how does the RDPMC fail? If an event
> >>>> were rescheduled (even with RSEQ assuming the CPU the thread is
> >>>> running on doesn't change) could the RDPMC with the incorrect index
> >>>> also fail?
> >>> So the problem with RDPMC is that it will #GP when used with an inval=
id
> >>> index.
> >>>
> >>> Normally, when counting using fixed or general purpose events, this i=
s
> >>> not a problem, because every CPU in the machine has those. So while t=
he
> >>> index might not be the event you were after, the instruction doesn't
> >>> trap, we observe the sequence changed and retry the loop. No harm don=
e.
> >>>
> >>> But for the top-down thingies, the P-cores will have a RDPMC idx that
> >>> the E-cores do not support. Using this index on an E-core will #GP.
> >>>
> >>> So the following situation:
> >>>
> >>>       CPU-P                           CPU-E
> >>>
> >>>       do {
> >>>         seq =3D pc->lock;
> >>>         barrier();
> >>>
> >>>         index =3D pc->index;
> >>>         count =3D pc->count;
> >>>         if (index) {
> >>>           width =3D pm->pmc_width;
> >>>
> >>>                       <migrate task to CPU-E>
> >>>
> >>>                                           rdpmc(index - 1); <-- #GP
> >>>                                         }
> >>>
> >>>                                         barrier();
> >>>                                       } while (pc->lock !=3D seq);
> >>>
> >>> Where the task is migrated from a P to an E core after reading the
> >>> index but before doing RDPMC, turns fatal.
> >>>
> >>> When we use RSEQ, the migration will abort the sequence and the RDPMC
> >>> will not be executed.
> >>>
> >>>
> >>> Aand... while writing this I wondered why we don't simply fix up the
> >>> fault in kernel space. Something like so...
> >> If we silently drop the #GP for invalid rdpmc index, it would make the
> >> kernel's behavior inconsistent with what SDM describes, "Specifying an
> >> unsupported PMC encoding will cause a general protection exception #GP=
(0)."
> >> It may break users' default assumption and cause some issues.
> > It could, and users could catch the signal and deal with the issue
> > themselves. That would be very messy and inherently racy. Since there
> > are no known users of the exception can we add the cleaner fix for
> > userspace?
>
> The difficulty is that kernel has no way to know if the invalid rdpmc ind=
ex
> is intentionally set by user or not. Some test cases may intentionally se=
t
> an invalid index and validate if kernel returns a #GP.

Why do we care about these tests? Can you provide an example of one?
What do the tests hope to prove by causing the fault?

> I don't see there is a good way to fix or work around the issue from kern=
el
> space. We could still have to fix the issue from user space. An way to fi=
x
> this issue (what AI suggests) could be to register an rseq critical secti=
on
> around the index load and the rdpmc instruction, then if migration happen=
s
> in the critical section, then rdpmc index would be retrieved from the new=
 cpu.

Requiring rseq/librseq on top of rdpmc is kind of frustrating. Do we
plan to add this to the rdpmc documentation in perf_event.h? We use
affinities to avoid this in the perf tool, but calling a system call
to set/restore affinities per RDPMC defeats the RDPMC purpose.

Thanks,
Ian

> >
> > Thanks,
> > Ian
> >
> >>> ---
> >>> diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> >>> index 9f88b8a78e50..90391526acf7 100644
> >>> --- a/arch/x86/kernel/traps.c
> >>> +++ b/arch/x86/kernel/traps.c
> >>> @@ -677,6 +677,43 @@ static enum kernel_gp_hint get_kernel_gp_address=
(struct pt_regs *regs,
> >>>
> >>>  #define GPFSTR "general protection fault"
> >>>
> >>> +static bool fixup_rdpmc_exception(struct pt_regs *regs)
> >>> +{
> >>> +     struct mm_struct *mm =3D current->mm;
> >>> +     u8 buf[MAX_INSN_SIZE];
> >>> +     struct insn insn;
> >>> +     int len;
> >>> +
> >>> +     len =3D insn_fetch_from_user(regs, buf);
> >>> +     if (len <=3D 0)
> >>> +             return false;
> >>> +
> >>> +     if (!insn_decode_from_regs(&insn, regs, buf, len))
> >>> +             return false;
> >>> +
> >>> +     /* RDPMC */
> >>> +     if (insn.opcode.bytes[0] !=3D 0x0f || insn.opcode.bytes[1] !=3D=
 0x33)
> >>> +             return false;
> >>> +
> >>> +     if (!atomic_read(&mm->context.perf_rdpmc_allowed))
> >>> +             return false;
> >>> +
> >>> +     /*
> >>> +      * So userspace RDPMC is allowed and took #GP.
> >>> +      *
> >>> +      * This means they got the index wrong. But per the ABI describ=
ed in
> >>> +      * struct perf_event_mmap_page; this means they'll also fail th=
e
> >>> +      * sequence lock and will retry the operation after re-reading =
the
> >>> +      * index.
> >>> +      *
> >>> +      * Fake out the RDPMC by returning all zeros and continue.
> >>> +      */
> >>> +     regs->ax =3D 0;
> >>> +     regs->dx =3D 0;
> >>> +     regs->ip +=3D insn.length;
> >>> +     return true;
> >>> +}
> >>> +
> >>>  static bool fixup_iopl_exception(struct pt_regs *regs)
> >>>  {
> >>>       struct thread_struct *t =3D &current->thread;
> >>> @@ -812,6 +849,9 @@ DEFINE_IDTENTRY_ERRORCODE(exc_general_protection)
> >>>       }
> >>>
> >>>       if (user_mode(regs)) {
> >>> +             if (fixup_rdpmc_exception(regs))
> >>> +                     goto exit;
> >>> +
> >>>               if (fixup_iopl_exception(regs))
> >>>                       goto exit;
> >>>
