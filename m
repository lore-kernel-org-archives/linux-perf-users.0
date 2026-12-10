Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922046;
	b=EKWbYVq8Ypd6ffmrHcwlkVxx/JLNuagLC8HJEOEHynRnV0x9m29xE5Hld8hpSBtgKVns
	 ZN2KtqWBvzgKhVLs6Z0tHaKTsNhM1qnXQ+LW+S+Qif1hGcUjtjAz2MR9tiO1SCGaz2ZC4
	 0yosFN4gAco4P1Pgt6XkLg2bzPYuXOivnLQp6frTXTXy9U4K8miKAkEK7NF+oIRFdMBtn
	 bplxGt0MxSlgWX8If7dGVWeJtgfoFEko6c4LYWGzQVUj9CicxUmVPx0tZfhgOP+8sVcTS
	 E//HhOzI9Yjo6G6aiKMkZoBfJpv97rx3WtcyDulAazsMDEfUTZ8L/Le4bEanv+nfjbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
	b=X5BAxtrTyV87QzVTn/oFexdWNfvUw+pddGGEJPSBNURGsvFoUIfRgcRRIBy19DtEj0ox
	 vxrz9KF4QCgOXYEedLGlqd3oeyQZ/t1FXGGQ1t33h5iQxrZ+oi3/hBq71NXozsDNJckbO
	 6DqdZb+C0AJzVTVOFkuNbgFunBxC7r8FV3F+fB7HhgNQoxVT3SwBxUcsp4PmIOUkmXoXt
	 PEOjv68PnRvIh4QSDGKvlvfWBviTA7oXHxR1Mwom35jxPKE8SFMSB9f8RtSpiUA88PWR+
	 req3FhMIHNaxm5tD0klAzbxB/pmVORl2qOURisPlLP4Hg4Os6XHywmimONaCLeBdjXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mohEFPpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B2A606A688
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B2A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mohEFPpa
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55995a9ca3so3758366b.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 09:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922044; cv=none;
        d=google.com; s=arc-20260327;
        b=K5SIA7iYVLW+c02/fDEyu7mXA/jURGpg4pC7NBtv6L3ykNxQzBY/3IXQVxVoke9m3o
         DiKKtnnI9mG9ZBNzNroMY9W08FmTnoevUaXfrD8eH441+GW2Mjo0cEA20/Ldj8PF3e86
         /qAOhYAkY5AMUhBdFIlTRygasl44Lk1TlaDolUQJCqEeOXBawJurr9Zl2zQ3QXC1D6OG
         Yyiv5CkpXv71h8u8cQydvaQz9wgiucWupCq2t38Xd9Ys/kUvAtdREbQp54TbIJ6fcz3t
         ow6fMiwqgMQlcrA0r/TsDDqCRWhD9MO0CzaRW3va2KE13GRpRkwsv6MdxaW5Fevnz1gD
         hRdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        fh=2Xzle+n3m+LwpbED0s65foSBxvmqF98Kj13dqKuRRrs=;
        b=kxaIGEZsOkvBcs8MXCVub0Aa3CDouAmfSAu/XuxyweMRFOcXSEnB4p29BeIFFs1+aw
         zvG40mOY2qL+y7oU7yuCypdpG+P5bIlVVXaXcQpK6FYDBS0qe/n79Cv+sg903CDk9PTN
         LntStjTpnqxJwxh5f69BwM8Q3xWmHeDP6vU6NYF/MyCilM0wMjP5psfApyLLkizb8xUk
         y+TEAOIfgEWy1WwzaerLr6uyYqI90jIur6bK75BbCTtXm7/swn5j8fW+BcCYUNiILsQW
         ip9f5vwKujvCcrw3kf/MCK5yepjiaOtYMUWrSAim5g7nOHRn2WDaRp2a3GdLgTBCiKl3
         lh6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922044; x=1797526844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=mohEFPpa6lTQ+c+IIU+uP3gHkeV4VlmkyLh6SbX8NWvN9IXLxHfxGdDWLxWahzHspQ
         1O/j4MVPxLd3TK0V+xLTptsB4QlTgP9sUDFkzjkx7EkzGZI4CCR2ENNeUpfH+mQxPjn7
         kIu/Oi7H68CIE1w6CB6z8ZfBxnxeKYeaKodqBuPcBBiz4wcXA6bugBNPwJZDAuILpNp9
         fuLhCcxyS/NyK+TwFg0l7IqsRdah+g8b/Nv8ylmxwdXd0/YPFk75O2u/StyyYZDPFezo
         uvGdDCX5h+OQk6pEUAWvDGQN+9d9z7TCfB8A46AJD00qonTHXqKGWeMBB41nYVm1dxbE
         VERA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922044; x=1797526844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=BA/0iM4WMW+pwjLozvJvpU3e1mpGdlhk4ws3b12pyz8TzeVVZwQeWNuwE6y4nEiBO9
         33cqS+DlKGQl43SwEN0Flk7mRJZOZ8w8lsFGqIZ6idC/N4CSvEPi7XGWFdqrQx95B7cd
         rbfSNuFJIypAKcPW5ArzkxA4nJVA4LFEf+/OqpaCuBdEZ2XBYDO29Zo/bd2hOO7SWzjG
         dJRvDG3s6PAfd0I59w3yS0DzrDRgA/2j0uUtE6LhI4ZC7TCkXeQcWY6s/MYQUjqNklxW
         G38B1Plxs8Lx//EVG0on+EepnGgRw1yricuqYIjBlHkhItFwf2z10WUjretI84dqpmRQ
         /SNw==
X-Forwarded-Encrypted: i=1; AL+hErGAJMvejpXieQvylJPNu6u0T2Em1vmFE8oZxCPGGd7VwwutbXOygDonictT7o2IUK6haRf39bdwGiDE5tpW9aiC@vger.kernel.org
X-Gm-Message-State: APuU4Z83RLekDuutqvxONwt0jb4cYeQ1nkZsqJqvBqIuk19kwFmJd5Zl
	JCMkPBETm6wFXNWqe2wpwNu9A+98339ENWHANPXbcPPxHy3H55y5ZG4X6sJs3cMTZ7i31x5B/f0
	HfxozCPc+mIJj5WU5pzqXZQQgHBL0FYvCEDvAxQAW
X-Gm-Gg: AZFdTZe4sIwNPVgk7EkWce3K3/xb3KrqO8mmna10FXZgraOLPAqBi8U6dPDxZmbzIeK
	DISqmqI/ToFmx2BiRvXEuWsxjNSEJ8ccucGD4cRrTn9iQO3Fmrc17kUPGn9NEPYIzdPO0wEctR/
	0rHIgg5l1sWQEOnEWshEIa06Z25oGhU5Z1P8hY6Z27d4DqBn3i5tM0FxLewgKXOViK2nxMdNO1I
	yMkgVSw+dTvCqvLvhyRcZEtaxS9/rD0aazlLvokWToUDqD3yOzwk8cFqkRZqCwgaNx3WmCocSFd
	3l7m9LZTBEZFUDH0mXZECwL5xkYK7UZEdJaX2SaXCOpA9eyLxnCMk/jSPgO4HApU2LsaXd3/cGY
	BVVGf+s0ZUnAn+kINQwEuQ7HbR/xGRYsCZA5betQRteXRF0Di3b7FPnPLiPpwbwF/u451dnITaq
	1FlTwtwu00zcGXV44k+mWED9c9TcZs0IzGDCQc6Z1E56qtrXVrkiy1eU8bS0D3MQDyBZpOgQ/R2
	8cgmWoZy1bfPxKCrf8jnA0t+Q0UEt6tHg==
X-Received: by 2002:a17:907:8511:b0:c55:71c1:4ce3 with SMTP id
 a640c23a62f3a-c55960f3f50mr480694666b.3.1796922043580; Thu, 10 Dec 2026
 09:00:43 -0800 (PST)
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
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261210100636.08ecfdc4@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 12:00:06 -0500
X-Gm-Features: Aa3M54pRkx-UmyKZIT17Za5989crNGevXwPO9_kKesc2zfqOxd69a7ulNPWyiPk
Message-ID: <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:06=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:27 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > Accessing user memory from a task that has no mm is always a bug. This
> > can happen from a kernel thread that is not using kthread_use_mm(), or
> > from a task that has already gone through exit_mm() (e.g. when the last
> > reference to a file is dropped from task_work at exit). KVM has had
> > bugs of exactly this kind, and other drivers may have them too.
> >
> > Such an access does not reliably fail. The user portion of the address
> > space belongs to whatever mm happens to be lazily loaded, if any. If
> > the access faults, the fault handler refuses to handle it and the copy
> > fails, but if the page is already mapped, the copy silently reads or
> > writes another task's memory.
> >
> > Add uaccess_without_mm(), which warns and returns true when current->mm
> > is NULL, and uaccess_should_fail(), which combines it with the existing
> > should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> > in place of every should_fail_usercopy() call in the user copy helpers.
> > The copy is then refused as if it had failed, so no access to user
> > memory takes place.
> >
> > This covers copy_{to,from}_user() on all architectures, including with
> > masked user access, the user-backed iov_iter copies and
> > strncpy_from_user(). It also covers the unchecked
> > __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> > access_ok() done beforehand, possibly from a different context: e.g.
> > KVM checks a guest's memory slots when they are set up, and then
> > accesses them from whichever task happens to run the vCPU, or to tear
> > down the VM.
>
> These look like hot paths that really don't want all the extra memory
> accesses and conditionals.
> Remember should_fail_usercopy() is almost always compiled out so
> can be ignored.
>
> I'm sure you can do static analysis to locate all the places where
> copies can be done that aren't always in the context of expected
> user process.

Let me respond to the static analysis point first, as that's the crux
of this series.

The KVM bug we hit in production (nested_flush_cached_shadow_vmcs12()
-> kvm_write_guest_cached() -> __copy_to_user()) was not trivial to
reason about *at all*. Several of us were staring directly at that
copy knowing it had to be the culprit, yet we still couldn't see how
it was corrupting another process's memory. It has many direct and
indirect callers, and tracing which paths can be reached from a file
->release() / exit_task_work() (or from io_uring cancellation,
workqueues, BPF callbacks, etc.) is hard for both humans and static
analyzers[1].

And new bugs can always show up later. The consequences of getting
this wrong are severe; user memory corruption is never acceptable. So
leaving it up to static analysis to get it right is insufficient.

If we could make "runnable without an mm" compile-time enforceable,
then I could get behind the static analysis argument. might_sleep() is
a useful preexisting analogue. If might_sleep() could be made
compile-time-enforceable, then we could make the current->mm check
compile-time-enforceable too.

Now to address the performance concern:

`current` is really hot (and is declared so, e.g.
DECLARE_PER_CPU_CACHE_HOT() on x86). It's pretty much guaranteed to be
in the L1 cache (or somewhere really fast to access, like arm64's
SP_EL0 system register) if it's not in the register file already.

`current->mm` is *usually* hot, but it could be evicted from L1, like
if we run user code for a long time without taking faults, context
switching, or calling syscalls that do uaccess. If current->mm has
been evicted, we're going to be pulling in lots of other cold cache
lines anyway when running a syscall that does uaccess.

And the `if (current->mm)` conditional will be predicted correctly
essentially 100% of the time. I'm really not concerned about that
extra conditional branch.

The microbenchmark results in the cover letter show no meaningful
performance regression, and that was with v2, where the check was in
access_ok()! I'm happy to try more microbenchmarks, but the results I
have in the cover letter give me confidence that this new check,
especially where it lives now, will not meaningfully regress
performance.

Thanks for the feedback, David. I'm curious if this argument has made
you feel more comfortable with the series.

James

[1] I'm not really an expert in what static analyzers can do in 2026,
but the call graphs can get very deep. KVM is full of indirect calls
too.
