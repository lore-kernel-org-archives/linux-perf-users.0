Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235287;
	b=Mfm1o78me0zCvsJVkSwqAhyBB3FYFDm9N0ndUQyUtOuURc9P90etqfzWhj1P8mzrOoX/
	 0xo/vtsZOgXIcHY1YWpydAqNhBs1WP9flvJbjFOTx4jQVULttsWT4tw3tpTXQwzcziase
	 ihTwN2lFMAUzxpS5wB6hVil6NxyChBk3aqySepkzPtwYzAGoXMLFa2sLH4qP3+fSADS/O
	 VT3P6ij9h4OQteX/+HtK7LnY2bk7w/h3+9iUVEE3jicnsveITJckG4J7kOO4OkmS8qoMz
	 wPfLavkb8ccSmk3JjvAxdn/oAwja8iXFm4786dcnfTNE4Laprh4GeRXKxsCzF8mN+wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=ol6ab2MS205ykQUDtvxs4A01M8BY2CmXiXZxVaFiCQy86e+K8rpLSRC29fcVk85F2Bss
	 Z28AORzGtEq+XxhiqQsMYVSe5+UNxQplj54iTT5+pAbIMmnDv0NrOy+r0ByvCHrfflWbv
	 7a+BRtNMlDKy/bJh5oIG14OfwqHvd2UfS4Ky6WlItYH8NciOv1SuJUMJ2kA703nW4SEXG
	 k0o1BZYCurgvwkLRezMd/eCGSK+bo72smfpwkTeRzoA2NPJFNGBCEfpWHEWvjvtSN4Hzj
	 ctx01jTlwtJbHlyThScVKJVJ/Hgpz+q/WQUt2wTKmgz9xjtUktG7/TgigKJmqjqPtRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCB6606A335
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCB6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51c294cef6so740037666b.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=kNgDJjYSijgCSz3WUEeAmfYX5/eFbGecvZxdZd0ivJa0MCtwOJlOh4/DSSpFpOZ0Go
         5ifvjFpKPDDQTfWf1dZzu0QVVE1nLAizySmTUDAHoMpuK/6ckXa5eka9F8uQxXaRvzsa
         46pzkliZjtdX4ZOBmf6atfg/Knj8yQM4rOxk0Rr9syhGsWZI/xfJjqm3MWxo0UQEdkO+
         +gFXzCyEYtTEfRgYS4QPCLQgNVi7NDyNY3WlxlEETyuiuk9eqV+z8/rdEwAP6HTLS5Hw
         JMihk65+9SLt56iNNh67M5m2GLqM7a7WJp4wSdt4n8EyVQ5NXvc6g5+FDfx/OnEovQZd
         He8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=OY5AnN/SMKbOn8EDq0bZ+c7/W4t8JHI/eBgrdwUZlkc=;
        b=YcxT6xC02YuLbHi2XuPuRdq048LERLS0f2XMvu24qHDja2+Jc310Hv9UARG2yJCwQ+
         uySKGn00Ujl7q5ZQvWMJInKBkKyX9loX6PF4O6UNVWVoVJzlsy6M6G9QZaakU0oiAJ/J
         pg/8ddIYMiu6GokY/zBDtLzIfCapuVpAH0skId4bjsj1HkAmVyMApcp1OJKT9Vr7SL7T
         EjRmcYvp/lcpTsERHxgJBGYL1K4emqxl7qsJXHjMpvZZzu75Izdxuzi8blXxGYqWtDnH
         bUJt8tdTmZoWw0DCODfwHOTP8qWZSMsqAC7p9s8b1kN4wTnj+uEBt2CwGnPCYMSEa6Te
         x17w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=gbRw0a5h/tVczVJ6f+Nz8z/She8GGh6Kkfm3ivgaQ0/XDb7DS+ZGB1mxb3NCvA6+FF
         EleUgRTWARFxPAjcQri46w78oH0Lv6B256SkVGwvFmOileU4LuAHOMqtN7+/+Y4FKm3S
         9hLMf6NPWH72JZzTuKZbHE5fmeuClpQA/kWe1TphXakQ+E4qrtVLrDiJIWVH0sEnq/GU
         1nIZk9srRSuLj6qOw0npOC/8ItwZVDetL48YqzOSXq48LYFYyXXhFrDgnKYp4vb6MNFz
         C6c0FLt4xbaiAQ7QhHdA47WmvMj8YuUzMf6nYZLh81ybBKxbR0taG/KWX/IFjXfaQf8j
         tczw==
X-Forwarded-Encrypted: i=1; AL+hErH1L0RfA+e92qFKXdkSpk+TTyvf2hS9r6+NdP4Ic7doXY4uaYVNCUp7TphjSji3gIku6oKyfokjRs5JWTm4vcSB@vger.kernel.org
X-Gm-Message-State: APuU4Z9k0Tkzgi1p7GcuJU49PwpZiWvctVOxqgnQB1qYF68LejTsfYc4
	1KsI0TcVLdciLiA0OrmiUz2u+uzdNaML6RizQXHI4XfqxssP4uQOORYwsJG/WYnG+AEhW7vNOUM
	9bdbA4MOtNTJySOt8EPKDHAltNUg5CUG/EcB9BcOV
X-Gm-Gg: AZFdTZetIqyhWnOQkKCcgKs/mjBPGQtf0Z1q7F+NlJaRiewLwtejabSW6LSaJ+uGxqc
	W+4fIpKdKEGtv5KAm1lp2KzGSs+MyMVpWxGZWE3rHrrJRO91bOA99OZavSjP0LKPbpu/zE3lzSB
	U3n9GbqMXGZOOZl8Y5JVsElfOwzAYWJ+Hcc1gqtsSvqTKUfNcCDFRKLvX7qetaH0soW+MiZN4LA
	TtSmP81xCLudylPlPKR6eBxUOvE6OR22sxwfGTCTWoaJ9V68KcnT4Mat0H+bQkWMCUIFnJ3qT9s
	P2CniL1iuDoTsLu777ck751ciyUoxnLhJflZRxMlyBeuGontzlLZTLj6eRhjSJ1B+MNuqUwWsol
	jIVzuIk+IqdaKyAlyRAUhgQ7XkoZNNCrkfkhRsSne5M4PpuNvFeysbRsxFB/7OmGJbVvSfWWCmz
	2dN2K63n8zNbK21e8C94xo2LY3mAXOGF2H/JnLIvpfD5G3Nu/BFsofLOlqjCQ01swsxEZVeJcLl
	fLiVfba
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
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
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
