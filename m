Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966257;
	b=bKcHWnQTKfKKoHFNISzpCBqGQp29xDhjz35AUNb8ORJJvBh5PeqttnGCd4NynTC5HnVN
	 /13wDGx8CL1agi+W3zA9ri1EmTBYAFybAYotLpRxVFBnSUwRTbCZfPuRTOto/TdOIN8tk
	 rfTfmKK5FRDC4aAHJTX3THMVjmKvKYLEJkrIL8pWlDbQ7YLg1bIKH0z215WkFJaRUShLI
	 TFlCjdUYxtJ4JVM0NSfOPJL5or41I9mKercIu/1sAxdh4Y+VxmJaQWTTLRwTT98SelZJh
	 8LNxZnsKcUE2/2t1pBaU9KWnKaVcDbj13oBJQMXnHT1RE3Vp1s+MA/pMddFXUmcbWzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
	b=4tfqyr6vafBNCCUjGRika57p6ybtCEseiDzN8KgeoN5MzmHrWwJESa5qpE2nc5zOWe3+
	 VxETXP9XgmdlNV8we8moSro8iuweeyrvIpgIgggAjl3cH0X+8iQ6NohYMwB4u2ZniwYb7
	 qs4AGduWiQqtGFZqDHgVTZzZ2fwnGbctxI0ZYdVoiszssR+x0pLhN9Ct9I4RUMHwBo//l
	 fYwfwutDQbo3umpPg/6q6F4+q45NKVx7ygBBzHcKepb8pYD2TCqd5Tn5XFiD2IM1kN/zs
	 CkGZXece7+Fd1pC/B7HPW0W9PIfxXiK+ZQzFGxxTzxIzWXo5Pjf839YLEfbPmgAi+iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQ0KQHo6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF716606A334
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 19:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF716606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQ0KQHo6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so9202005e9.2
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 11:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966255; cv=none;
        d=google.com; s=arc-20260327;
        b=Pg8M2cq/MpFNHwIhZsAwDTlHOTCNXf8QcKsMqmcw2bplPURESUl4wK9EBnBzYsdxr/
         cFjjQX7Z1yTMciNTdvTrnPvkgRkCe4W+1AkgXC3Itc8iLTDDwzmFB9eRX877g0UMHAsQ
         P5FX4rPGfyp7uWT6K314QWq3nenDn5M09Uq4jpauITG7f7qDSCaeU5Saxz2rjUmZir8I
         ZSHUdHA6VxFLN+unZYg6nvFwqyrL/hkHpPMHLDSY+0AfWIF4eWVfAaDdLyqUw1VDd9SC
         Jmy/OzzipeFYRkbve0sPXcBjdqJud9a9MB6SwkJ1h0/0++IqthfadJjHTcLYUv1r9/w3
         nFwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
        fh=cotiS/ytPi2+SCU44oyofcjbApRYknT8P7l7GCNwUO4=;
        b=s/dCKyFTfuUKwsc6RZOFJYXj5SRDLedLEfLn6gp8DsmGKjbZ8SVxSIYVmPdCt38m6n
         su/CQSNU2sLuRr8ZPxE8TlU2lYltKCT8n2aidc5Oe8VWgQVAVPRxtbQiV4aTbmgceinX
         OS2QuwUUZdJo5VWGK0okvAjeEgLQvqUL5HPaSAK6SSLDbSWC7ZInBIMUB5h8oILB4RtQ
         Ihi5ZFXuqhrE4aorytuoJ9Zes3FpduUS7E/oyqN6KiNJ8+ZbVTM2TegQ6lmjChnE4jZ1
         K6DtLcp69Z9QGDqOQNmhG4JHL75HTOFp7Gu/Z8IahreNocVeaGlDXJpSe6s+yusBXI9S
         elHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966255; x=1798571055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
        b=VQ0KQHo6c9ybimUAM+piosXGogiMmdTzZEdy4VUkdQI+FR+FKd9bvM+NJFVazohdAz
         FrqG6rnIgqUO3WaTa2s9EgzzUziQPOY0cGvoO2/p0dapr3sCZVo5bwF4B+D4vkT6IsqQ
         ZiTORccycYLEgZACs/3lD29EMQGqW8tcsGdH7IJpHj/+ZsB1+1qRKUVmRW2abm9r9UKA
         mQ1cosTwOGRxwb5gjvOEZUPyci+UFLLVhBX1kOXnq1UwoqZRWAun7mFgVP3qdKYph5VZ
         VjkH1flszPMcvJoWPkzINhMNzX3Yii2JfjSYYtdJQtbwhuJc+gsPQnkqkGPiig26aUeS
         galg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966255; x=1798571055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IA00mvt5AAJupn4s8Wvrr/HwBt7hC/JSqOtMd7XA4T4=;
        b=TcoWlzN15vQmOyO9Zy/uXbUFRyUNQMjrxQtNI30eVmiXiP+JeoDxedgC1eJIvOD+qD
         reERwQJuFNu7W3vlsZfPdcd8DDA633QStfGa3w8IoyWqSC28HbUoMmItlMPhVBNTx+tp
         eJ1O4tm5KfZFlbGKoTMQJGOGozLM2G1h+aPBN3XB5A2MUWee8PYkDAWL97B5QQ2QLJFo
         vPDP48P3WQrXrsGAQn2H6+Pseg2UE5ZguZAc1Y5th6CUH7TmOViC7S9xg9Y4/+FbddZQ
         GnoIgergnwReCTNa8Hm//08UWFCWqsQJ2ZyvzSwOuQYlcLOxbhWpDE2IWB5abIJ+KHlu
         6DIA==
X-Forwarded-Encrypted: i=1; AL+hErE98UKQAFpDAxkb/xewTJCMYVObfn/Fjxr+VVCP83orL+Uee3ZGhz2U3tW2iTb1jGpWjzNLP10DAU7pLcsLo19D@vger.kernel.org
X-Gm-Message-State: AB4q+uHtLO8s42GIMs+D9MMmCeV+f7cHUmIbOV9q287JNLOdMeg/pbCg
	T3zHneyvmZWi9wV97b3YyHnFZrAXxXqJGE0ZKApmwPlAuI8VYm8iYMko56jIAkOKV92QbFhpIuR
	lxmgAHJs3TL5KXS6bSWKd/haTCk76lyo=
X-Gm-Gg: AZFdTZfzZtr8QLnoRNC496md/VzrppUnVYIIUPTFbslP63yeEftFTMvHL8J4o/BYBto
	WYT1Gsi3+sDjqIw7vrRHa9cWjdfNYWh2GZb/O6pEZX0yi00yGu5n/BD2A0MZ8xSrl8VooFMrftM
	17Acp9mk33NXMcqcwlCvWWccN/tMt3EF09FrujZqUtef6DlhwEU8r6vLG8U3d4dJVrEa/b0DRdq
	H450ASDPwWfkFaZdIekqYP2a9RJI8ZnIy9HaAvkmkJnhVxQ2ObDQZQ07ZAnL6ewf0E0YcxGGxYs
	iOXBz7tilJFA4gRYk8n8sFr1vkTZwX32yYBnsmEtPQrsixYHh1+RmfgBNmNc7Vmdb7//O/7b7Y2
	oBhOGfKAENjGNIr2Nzmht9Dqb3LQ0usM2z8qWOrRUifwvAIzaqzBW1hfm9w0/Cc7gbFRWEuuUhN
	XnaTEgTFVotqv/DHW5hbcmIIxe7mbJc3691QCzOCc=
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id
 5b1f17b1804b1-4bdcf8f1f22mr56813355e9.34.1797966254954; Tue, 22 Dec 2026
 11:04:14 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214202049.2647021-1-andrii@kernel.org> <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com> <ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 22 Dec 2026 11:04:02 -0800
X-Gm-Features: Aa3M54qYCsXyC-Uphmy3Wk5i0_zdebrq4lMV_5wTKUxqLBQj7otX438EirFmmSY
Message-ID: <CAEf4BzZxmRTkQE3q66vLqueJ04cc+1702LgLoYgD5cgG8FYcjw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Mark Rutland <mark.rutland@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jolsa@kernel.org, rostedt@goodmis.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:45=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Thu, Dec 17, 2026 at 10:00:05AM +0000, Mark Rutland wrote:
> > On Mon, Dec 14, 2026 at 12:20:47PM -0800, Andrii Nakryiko wrote:
> > > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > > the function it is used in (CALLER_ADDR0) and points regs->regs[29] a=
t
> > > that function's own frame record, whose saved LR is that same return
> > > address.
> >
> > Why does perf_arch_fetch_caller_regs() do that?
> >
> > Compare with kunwind_init_from_caller(), which does:
> >
> > | /*
> > |  * Start an unwind from a caller.
> > |  *
> > |  * The unwind will begin at the caller of whichever function this is =
inlined
> > |  * into.
> > |  *
> > |  * The function which invokes this must be noinline.
> > |  */
> > | static __always_inline void
> > | kunwind_init_from_caller(struct kunwind_state *state)
> > | {
> > |         kunwind_init(state, current);
> > |
> > |         state->common.fp =3D (unsigned long)__builtin_frame_address(1=
);
> > |         state->common.pc =3D (unsigned long)__builtin_return_address(=
0);
> > |         state->source =3D KUNWIND_SOURCE_CALLER;
> > | }
> >
> > Note the use of __builtin_frame_address(1) to get the function's caller=
. Note
> > also that doesn't create a synthetic pt_regs. We spent quite a while
> > deliberately removing synthetic instances of struct pt_regs (e.g. remov=
ing the
> > kretprobes trampoline), so adding a new instance with
> > perf_arch_fetch_caller_regs() was a mistake.
> >
> > From a scan I see that perf_arch_fetch_caller_regs() doesn't set regs->=
lr at
> > all, and it's relying on the current unwind behaviour where we skip the=
 LR.
> >
> > > The arm64 unwinder reports regs->pc and then unwinds from the
> > > frame record at x29, so the caller shows up twice at the top of every
> > > kernel callchain built from perf_fetch_caller_regs(): tracepoint
> > > events, software events emitted by __perf_sw_event_sched()
> > > (context-switches, cgroup-switches, cpu-migrations), and
> > > bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> > > tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> > > attached to sched_process_fork:
> > >
> > >   __traceiter_sched_process_fork+0x44
> > >   __traceiter_sched_process_fork+0x44
> > >   kernel_clone+0x250
>
> Looking at this again, given that arm64's unwinder skips the LR (and
> given that perf_arch_fetch_caller_regs() doesn't even sample an LR), the
> only way this can happen is if the caller of
> perf_arch_fetch_caller_regs() is passing an inconsistent value for the
> 'ip' argument.
>
> Looking around, I see one callchain:
>
>         __perf_sw_event_sched() {
>                 ...
>                 perf_fetch_caller_regs(regs) {
>                         ...
>                         perf_arch_fetch_caller_regs(regs, CALLER_ADDR0);
>                         ...
>                 }
>                 ...
>         }
>
> In that chain, perf_fetch_caller_regs() is just 'inline' rather that
> '__always_inline' or 'noinline', so there's no guarantee as to whether
> the compiler will inline or outline that function. Consequently there's
> no guarantee which function CALLER_ADDR0 will point into, etc.
>
> To give this any chance of working, I think we have to make
> perf_fetch_caller_regs() __always_inline, do the same for
> perf_arch_fetch_caller_regs(), and leave it to
> perf_arch_fetch_caller_regs() to sample the caller IP.
>
> That's what we do for kunwind_init_from_caller() already.
>
> Can you give that a go, and see if you get a consistent trace?

That made no difference because everything was already inlined
properly. I'll still add that __always_inline in the next revision,
but note that Will didn't initially like the
__builtin_frame_address(1) approach on v1, but given all other
alternatives are not very well liked, perhaps we can agree to move
forward with that.

Re: getting rid of synthetic pt_regs in perf and bpf subsystem,
though.. I don't know, that's a much bigger effort and I haven't
studied all the implications, so I'd rather not block on that (if
that's at all possible).

>
> Mark.
