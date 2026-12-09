Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838901;
	b=hibTsks0de3bifg6fo3d5XfA8n8CFKzQiqo99INgs5TMtcyE8OYBtlmQJK0NP0Y0TDi+
	 WgJ40/9bk0cj8FLTPzO8TgV451Ji2kBNVeIbcS7MyN8BsChtpEVzqbkzGhSFgks+KHA5i
	 r2zuavJeMppuLVd4zpXtk66zKP+iPiNfWoSoGB+pjn4ZS/DQ8kM0x0aTIIRzjHXiX4FqA
	 8+NAG5BIL7l9GgRvoBNIdk5kT1FlwyE9ZsLFRjh+O+RqfKtnM3vS62DDkVG2fqtFHZIFC
	 1ECnrS8n3rBtKyh8VWEMbwqRYLpz74MLRuTDXILO+9asEYrQS/Fwp3ye2MGIDgiQMGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
	b=wuvCffdisVitVOoncGVl/1EFZ+VMaycuAIX9y3Op+sAqDhTX8aYMEvyBuRUZq+3pvyps
	 H9N1+vOdY7NWa5Sb5v85SpgBdo/IG5WARwYoEV2md83Z33iAS8ICR3UPwMxe1tWdg7Q7u
	 tYHO0k9kpQZTPkNax/oGiF4vcsLdcOmXXIQlvByl+snv/1KfXA8A8xzeC/jgR9jXKMUIk
	 SzZGm1+52m8LIxUf0iDj12RXOgrbH8kMl00kqoArSpj2SFiK72PmHndHV6hoM/EjLl9pC
	 Jt7N5tNZP6vxFRlIyXo1u3utpJyQ4tT3FgVEB/L/yFqHz8wwkQE3/1S7pdcy33cY4Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF45C606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF45C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52640e8b95so233543066b.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 09:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838899; cv=none;
        d=google.com; s=arc-20260327;
        b=iB0DW8Vt+3ery7AdGxxUXsgNwA3WngfbRTvxEjtjkTDD3keL+5VRPQahW/ERaUsBQD
         MblPGwIxb3qcWt2XriTO7FwD0I4sG3JFvdgaWeFlyhkX/7iijvfGPxy59Yy2ebqdpTjh
         MXjlXoyJ0EpRBvcdBz/11dy+K8N8cR25IKdhew9jUaAcP1JtgQkK5IHtNqbp23igxfUX
         F016pnvHPbBVwu/wUVPFGp682ZG0/JDh6iUMqySK0/uROvv3bUB5wggBFoGCqc56JN57
         8BQVvUejvj8rYlMkd2SCkjKuIdC121FUw5LTyRTwBvtnOFwxltw6MsrbUldWbNGgReh7
         MGoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        fh=HvxAyt0BoUEVVwETjB33HQsQTjdRzyTgYhwRSQmMR88=;
        b=oteY7LjaJHZ58Fd7XQwJVsiH8pyOUDqXNFNrtsL16N5IYDkuwJTgUzY4R0Zt9xMBhH
         ivtJz8UZo7brJ0Fqc6Kq6UUCvcUPGrU1ZCPLf9+cKimkpPjD2+/Bbzio9Fh3fyMsepi8
         AXt5eZVO3kUCLyQ7mZ2VD7qUM3MLsGHKwAWCylWnCY53s4khJFuE2DCEWFVUqbopvIJi
         cWThDfiQYWm1AnSXEw9+jNiE1a+kKQ4DnxpuKpb4l89eNE6pfonJaHOPa89b9lGsJYhl
         ZUFuzWPmbE8W6PvTunlPWEiZ8qmWsYAt2GsO/L+E/+FcS40zuWSIDKmAayqAlyrnZnc5
         d2Uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838899; x=1797443699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=Vfl7MlzIH1LFyK5ZnJ7yxN4G1B6KjllavLURWSiMtJUhV9/pgU5rO14XeclerA89uO
         47weJ1U9qwmJnNIiM1HU6G0xwkkJztpQB1W89ZGh2d/3vUStcYC584HfGVXFAxxBMwes
         eoAc2HfXD7Mx14CmAatnLR+TovBpqEucOG7fYrNA1Dnyksf8CaFR51X0XHY9iPmF7fv4
         yIKLgn27OeiNGer54YrvPVo/nNZHCCRaRYeKThN5Et2Ql1fAI374jiKLn17Yd2UGlCFY
         ZzrD5U6VBY+uzjauplj7NtNJ6i6AxAZWPd9ZPZDXXcKvdS31a2Xj08DrGWRlLoz8lFJg
         u2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838899; x=1797443699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=tKqfKdKW4DmZHP4IYZLh125gtj0lgx3gosjAZYSAc/+dSgoleXNWZCrY5xxb+Hahdg
         CydEU4nuqhNKMPZKif1k6lA84J6XjvdhiiOnSquLLf8su8TdHER0ELhkG5J0wssjHDVL
         f5nbYnEgIJQcdN+kWVObBW6Er90XEmMvYXZEpl0LafvVp5WTGa4ebnXdKhJVnBjsnIdr
         o82EyJHDRnNXoJF4MUfV5o/7fAAMcI3woMmNswRfo3MYq0MHKSqnwOx859bq6gJ84YSn
         UoYFldMqmmAHVfsjT16O2QFJ83WrW3FBFzdvwlnxf7Ue8h61FW41v68PkxB72sVUPqIK
         ElqA==
X-Forwarded-Encrypted: i=1; AL+hErFaokReIiRE7oEfELxFbCcIvSaubk/+luQyfaqP2n4Lpt0HbNR+9LVe1nNqvwE+D+tWBEee387p03ZnNdwq+2aG@vger.kernel.org
X-Gm-Message-State: AB4q+uGkPsMd37qTOUjCDv7LPJ5jytbGpyt0eLc/dyQ8kh33kCfuKGfq
	re31yBHGvK1iUWpS55vb9eQm2Xd1frQTi+JMVQ19PWH2NjoL2ev9i9xfNt4GW5epijncmI9g+NY
	5LxVwLCf5viOCluGfVu2n+F1Oaa7T3EuxFUOGH5M2
X-Gm-Gg: AZFdTZc00lqhaRUv43Xyxbejvl5jLJYHQwhntCRjArl0lf67/MUfO4K4kfXGB+9RIVu
	e86VMe6AvjWM1bbz7uBltOfeGF2R40qaSvcirk0pGAPMoXVCOYoS2/06cXWdDB96ZRhCzM/QpkK
	H6KhstvrQRoUYE4HKcWxdvil2Et9/FZ48WG8Nnx0O6R7Ud7mRiXW3vfertLJvQX8N+L0695VxgJ
	rQVKacVCjdGQnJbQGrjcyiplEsVyFkOHUJfqSGC3stRmYSPyp/gF4pab4Eb0YHV1AkCJv6czIx7
	l0wuWaoe7aQarPv79E0E9D2zpRFEY5XdeW/my2VRhPxkkEvhyOTIOV4Ghk7Y8FB6XTJpA+YXGAQ
	TrK4XJqsyAOqiS/hkoqdiqQZb7Eln89db8c78SXQ534kppvpjuq4b9xncTYcnFyRhrmXtaoOV/5
	b51WV5y8Vd2ygBc0wOAGueTrbL1kaCBqx4Rtiht3l7/4X2IBjIcw6OWBC6F6T/kt52zOdp0ZOzm
	4ybBzqobKwOfcuif+YxxPwk/Li87rBGpw==
X-Received: by 2002:a17:907:934e:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c5596244316mr271070566b.38.1796838898980; Wed, 09 Dec 2026
 09:54:58 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <sashiko-outbox-259234@kernel.org>
In-Reply-To: <sashiko-outbox-259234@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:54:21 -0500
X-Gm-Features: Aa3M54pCYXiDLJBQrV4Ml3gTPukSUT2SJWN0QzkNzyhqTSwa-NxLLKwaMAuj3Dc
Message-ID: <CADrL8HUMn5RMdTCUM_yE=HpqLp=uzgncmdajX-OikTw70vLBbA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] uaccess: uaccess_without_mm() calls empty exported helper under
>   CONFIG_BUG=3Dn
> - [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
>   re-inlined
> --
>
> commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Move the NULL mm warning out of line
>
> This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
> a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
> lib/usercopy.c.
>
> > diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> > index 067f919e47321..bb8f5a111b3f4 100644
> > --- a/include/linux/uaccess.h
> > +++ b/include/linux/uaccess.h
> > @@ -25,9 +25,15 @@
> >   * that keeps user addresses belonging to a specific mm must check
> >   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> >   */
> > +void __cold uaccess_warn_without_mm(void);
> > +
> >  static __always_inline bool uaccess_without_mm(void)
> >  {
> > -     return WARN_ON_ONCE(!current->mm);
> > +     if (likely(current->mm))
> > +             return false;
> > +     /* Warn out of line to keep inlined user copies small. */
> > +     uaccess_warn_without_mm();
> > +     return true;
> >  }
>
> [Severity: Low]
> Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls t=
o
> an empty uaccess_warn_without_mm()?
>
> Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
> with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a ca=
ll
> to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
> exports a no-op function and ksymtab entry.
>
> Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
> include/linux/ucopysize.h, and wrapping the definition and export under
> CONFIG_BUG would avoid this.

Reluctantly... okay. It's a small extra diff that I don't like, but
sure, I'll add it in v4 (unless someone tells me not to).

>
> > diff --git a/lib/usercopy.c b/lib/usercopy.c
> > index 9146c729c47ac..3d547ecb74df0 100644
> > --- a/lib/usercopy.c
> > +++ b/lib/usercopy.c
> > @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const v=
oid *from, unsigned long n)
> >  EXPORT_SYMBOL(_copy_to_user);
> >  #endif
> >
> > +void __cold uaccess_warn_without_mm(void)
> > +{
> > +     WARN_ON_ONCE(1);
> > +}
> > +EXPORT_SYMBOL(uaccess_warn_without_mm);
>
> [Severity: Low]
> Can the compiler still re-inline uaccess_warn_without_mm() since it is
> only marked __cold and lacks noinline?
>
> __cold does not forbid inlining (and expands to nothing on GCC when
> CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
> EXPORT_SYMBOL() does not prevent direct-call inlining.
>
> Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
> to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c=
,
> re-inlining would duplicate __bug_table entries and defeat the size
> savings.
>
> Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
> of line.

Thanks, but I think __cold is right. If the compiler wants to inline
it anyway, that's fine. There's no real need to override that decision
IMO.
