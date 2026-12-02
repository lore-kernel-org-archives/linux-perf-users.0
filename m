Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=v51vUvRPJNxq7o/AEBXL8uqyNZXnvwrKJp0q8ijYVDQ3GGFmNT8qw0ZFrR3yeG/z3efS
	 EFp7UFvfP1cLXsTSiqa2Kx7/3aR/y0fZjSfFm4MmmdRZtq5XL41nf9i3eprj0QMQQAzq9
	 s/bkj291aQEnPrEjPegUMuH9rGU3FXDvCEMOT5bxi5K42P5M/Hn7jgU6nw57DfkUGIE3f
	 xJiA3w2LurQZGHb2vw9PSAJuBprxoMfJp6cGp3dY1AJ0+C3RomzZk54hoC9meXp/i2oOy
	 T1so4uGivYJkMCODvAXMdki/mjPlGDm9PPBb9pKi+GY7v9DmvXhUKoN6PO8no1Km/fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=q0HOdaVE5Nryq8/WTcjFJp5QeDvlnP9jjuGCgb0qsJhnVs0iXzUTsZKTOKyRZ1iM31ne
	 lSpNcPRPUuQZL9ForcRI1xL6KHAiPWdTgzk5NQRfsgbKWqZ1UP4Nw6+X1tGxN48keOwAY
	 bP7I1hiMquoOL4nfXoXekBFTuTMcSz+m9KMNKzllysKorNg47O/qr+TWriRsRL29fQ/Ue
	 CM9Qh44CrTnFYJSmEZDMjzDVMO+YH3xGGsWPQz/55Uma1ZeQSTK3/qkHDl+HVAAxe9l+m
	 QBjMaOTRZpkLEciwfHW6NHiFQF4epqji/rkh3VQJefGrQwXoOCkH1XbHezbbRKR4eOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A985E606A325
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A985E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722662266b.2
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=FHGSJ7/f/BGmma0qgTmIhSdvuUthXj9s6Y5nV9ntBJjidO6NOrtQ496RYo3+kSNoRc
         HQf1IgIwXMKhRldVgvYH/Ihv3kh7rUol7l1NhtP7tLmXywqHiXh7AlKldQUrcfhtEbbD
         eS4qF4pG0WizMg1siCBfGIhdwTwGE5mG8RT8R9t688V7P6sFl5hXzC3/oE1T0kRvvokp
         gZ88+x4mxiFTYRc9//RrGIuCiF9NwgddqlE69YFMJpGUJ14Eni6FHgIuo2Kejlne9y43
         Ez8zepcmcCqXHqk3B5IfX/h7z8y5wJQORyxhCenladmOs4+butS3zW0okTenJMCEfzFW
         EInA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=gdK1RX/vn2cOkVTyoddMPt220GXpSHu5VcteImB7L24=;
        b=V9A52SkvyiZaeltPfItvQ6Sf4wMsxfTggulVTdSaT6rqcQ2zKr2KO5RQm4Y5veCrWF
         7bams9oKyu6DjEWnNeJUmxBjR0W9JsOGgc1lqglOi7R8gIHzovDeLW2OSpafhFH3ZOJf
         M5qK5c0eEMw1bNdQpgOLCW5RM8phNJOarBT+uMb3kJuIB+vt/C+CuzTbJwHyeFrCDoNH
         kQs5hB0Cuu7w1NiuSHy0qyzE8svPOrYp/fmNDunO6K53BL0v3oM1XxKFWJSyvg0U5I03
         cNWltTt/jSr4RElyV3+EsjACY+k1p55hOimL67U0ay9WfeH0Lk9yOPmuVzefmETxZHnt
         LXbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=sm/ZkOVNHvlGFcMnsHDhuNBucnApsEJKOjwaTtCUS88yvmp+S0n7dOIfA7kX4htj3/
         8uayvIh8vqRpnOgHp/4icDCPW1G3jD6KDdyPzrk/EfUC56fsM4m34bpvDhVzV5QPpneh
         S1siMzXR6ZEfH4CXbazYWztHLA1MIoYBouZv/6EO3BVdv3HyGx2Lf9JQlp9j+c9tyQkF
         X+4+cjqMIHXDm2ME0ZlkOfKqZF1nf4jZLo5KIIaGxefDZvtMeCNsllv28UQICwNnPE97
         Sd300GSg9KgiXb1DGHdRO3qK6nwFqFYcqfU02rBVzJbVeZ5pphgZ5nzexZGDJ2DG7i53
         x14g==
X-Forwarded-Encrypted: i=1; AL+hErHQ8goj0hyGPCfuzn6Lt9dmY8pWG+DK94YVWvgDxplaw/wPDaajBm3+Kfl0ffV0aPBvHuPOhEOPPxAWyz1J6H+K@vger.kernel.org
X-Gm-Message-State: APuU4Z+ys1TcsEz89Ou1IKoW8h+3/jt7Zg5OrTXEbXx3ee6coyM0sgnm
	0Hfw4IxOWBBy554xNMR5Cbt1zIDP//8GLa6hNPh/yjqgzSly6ZGdWI7hZruAmE8M3vEdc/M1391
	nSLtqk4fhC8gIOdpZuOCUKtiW3kiZQ8v5Aj3l+sie
X-Gm-Gg: AZFdTZfC7e7vwwUWQ8VT40W+Fq35g3wnfR1OShi9fiS0LKiGiWIbgejcdXnVLot2ClT
	El7xCtB8aHZsiAr8A2CK8DbOFHfS4Kkez2eThSfyLyEYgIzXW7AxhZDW1DdvvTXVovHJdnPoHgZ
	BEwt/J8sA1ttomaVZODLPtaMJrfQ9DLOOKBSviH3lsKcM65hTqWrIlUFGAKTAG3g01qGzhrw3Ta
	lJMaSZ7a5scFWfkK6ebed2TGFGzK+25uvlSj4n38Yqg1dIhro31YCnWI2/3w0vXG+e1gNXMHBHQ
	ViLJaX07pnfoiHuMbGLTijqNS8G/fZdjiXDAzlsBE2nLO86E3MBid2t1kQ3HCd6chx24w0OhLkK
	ScwkNsnsGRR7ic+68JZms49MJ8BeY2N4qgJUFrT6HSAjJUou99ajaX8BPO5R1HCiDtW+AQ8S9jR
	HFoMtrvXyohEbMnESOsF5e1xxAL2q08vCPDpOolKNJDaFMYfi3kjOGEXiLInedC8ojQzPqraxyn
	zMMmIAt
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
