Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843003;
	b=KSL0Ytf4QnzlpeaB/jVXtTh7ztkqT0lCZwhBhwbJ1y/BHnPKgf8ad5GcaTyTX3hecv2a
	 P/MSYfYbRV9UDtIkwMVjVJuvz3DTWbywiGwAZEG+Ms5OZPURay9lh2dx6N+mMXs+l45MV
	 wkYHch9dXGP0I9VAqHk66v2OzUDqJEJbqdCxwzTZpb360nidpgHLEZqiyjSHQ8y5HJI/4
	 K1IA87E+DWvBNhFl9CIcCPcv5izj+J70tj4rjV2h2laT79fsIM97Kc78CaM0ai02S7dX+
	 XRodEOBk4qbn/ooTQxxc5e47FIBkDJvjBrHEZ2sjBwX3q6LAVs0EvFMaeotiYTX9Z6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=Q0ZmAVbGbDx3C5oVOwjmJG2R6YzaQzV0zGAn7Par7mhdmhJI9UJAGGovvPQ+B2WP6PqL
	 F022xh+rRFXRBGi4ZFDznjpzdw5guEPe2i0hs8t/TKwDK0q0NMGc4jyLFgRdGeLBySe+T
	 om1mELOa9ni9QO83+JDg1nFQhu0/oRm2iVqwXgWoss/ekDb+0HyYvc7p5WcMb2y8NEpcr
	 SO8SdcUdQ7E/phrnARAZL8qHEh2DY7wT7MlAcCAmz1jrAUhf2iAe+8QWPplKRwBSNAL+j
	 6wNGQ1RMwvzhK+4wjPsbQTyPUc1/MjDLJg1o4srA1kIukWYoM/hauHzjGV21LdewsUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53080606A68D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53080606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5235be7be9so182788666b.2
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=PtPYfjGobuJZlZuus3wUzd8S7x67kdePrLR261aFR129gl76bffDPoVR4s1SyUVlxe
         nK075lJ9WfD/fexPsHtb/9sIR6kI05kyu71rsnn2lqWdMv/DvU6P9uzgj6h0WQ279meI
         whN0yhIvZGX2yyCVuNKPD+PgldfkQs9+DCMactZ7hJVXgPoi3mv1UXPQxX9/7g3F3wn3
         td82ivqen/mv30pjRJ3zDZKw1XVwa+vaXAyjDo8YuXDV84MmHAQEE7RQ8uwszFKYQlzG
         FIrgy3lVAkn3kdkXPtRXOu8yUu7JTvOZ2ir72ooKBRtP7pFUPmOU5lLstxMf7ywZ3d0R
         siCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=VJANzykU8AA67UkDQiOzyjO16P2mqJPbV82zwXrQ/iE=;
        b=fNFvaZJKnpOEaXeyBvDZBIEtwTS8LWzIebrqqGpVCQd0VcJDyJeqFx5Rjg1CqZXRJS
         WcsxfrwDdY7bYWkSFwXWRmSet534LFTBOo7P3qRtvmmCWZKCrycmK8BR9NN0NO2RG2LL
         +5SE/TVVHBiXasELIJIlb2FZJSm+6YPJnhbcOCewr7jrstujze+6BIARzQsQJrJX+eZb
         l2m7OPIywBdXl8lOvETXHa2AHojhBdR2iti4Wl0wopyHvkbyCgmn6DAzExMsgZqC79KJ
         mY6+zjJgJ/PEtn6AGKIVii+49lXCDjzz35H2z+4BjfWysazWBXxQsAHws5+vRols6qSV
         jp/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=yhtkOXsraK8tmHqsk7ma2M3LyH6vhkgMWJb9Er8uJYR9KEObHtR5GpRk02a1752+pV
         vgw0Wt4YXv/IMuLfYORabygouYHYwznFxvXRk3pXY1tDAJX5e1RUUTX88OiRj0B5lDZA
         zo8mmt9OabHNRxomK0FsD+TG8yuugzk7CtMOYw+vmV6C8mMKUi65XQqnnri246MbgZwL
         OV9g6w1MmgQAad1b7hwHix8f23cr5LTZa1yniLH+6UyCkZUTKSib0m2X2K91IpXHKp1J
         EcM1b7oHZk+hFFRzB/zXO8NM5/bGzAClo3NX0S3PyvWMMv4p+TXhMo2pqmJ0u48IzjXR
         wqCw==
X-Forwarded-Encrypted: i=1; AL+hErGnHI4Y6+TcKsEeG4WpxqIRStOuiD8VtVqRpeHosl1Xk8NxVFMadtA8yVHbwNLvhyTWxFCFFIfsnHT14BSCF4em@vger.kernel.org
X-Gm-Message-State: AB4q+uGDy83t3Fym+jKiSkFJerzT4ND8maw80fP9FCU+OZ1OKM5w+uhj
	eCBJqdfLQRLVrM65pY/ThHW//O+bT2HBrdtfkPSJ8FAaxw1SU8Gg9UdJcJn/faMTCwgu81rWrUs
	IAdBNFK75mAlC2lv+FP4gpQFHlhi8fIWlY/itIXbP
X-Gm-Gg: AZFdTZe/jZQWFAvgyc7x41Z8lKIiZpw7iA4DNdDk9NQWeRSeUSz/KG4edZhDhaRWXm0
	+yMpb+AgE51QmKO7NTDsRzcH8awR8c5ZiwGfPtu0S46Y3r9ZBGWG0M1zVvTKg75AY/9OHSeWvtP
	6c8tmBDPs4DxFYEHHGVXBQSzojJdVE5iJWOn1gysLJEHctmCgH845AAxT8hD+cmGD8+lMYq19t/
	BdJxxNNFoN9GoemzimHIN1bqQilgkK7o2u386A18UkPsoBqDfgp2wtvw7NfUNPhslpVQOrWYnTE
	2pZpVbh/IOsxbn1GLVfA/HEWmHuH/TPxsABFEnyzw6kUz8QcJKLTDmkUDBp875hKtYj2yozaGad
	B3yHf3oX4bS4CEzB7dcFyMNuy20DU9QNrGRLsldAje5GvDLZXbBPX2FfxjjD5JymA7vyUujhUOt
	2uCab3o+WHwWdjg4U1tir3gRWvQv6xZVLG6NrFlGzE39zIYrDb//+33l0MzaP+tFm18monCOQAY
	JAjq+894r/prWMLVTJsXBgs1dKiKwMFxw==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
