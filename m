Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=a7em7OOQWgL7g9zlKDOzB9feU6hbg5q7+7E3bMUJiwtVOBjMm46baVA+FXwJpkZjj5At
	 gGszBKthqFzVtJEeBmZU/VSKTuBkvIHdel5mY3QtMIecnNiSyPNleFoznLeBaGIOOb0vG
	 UHdAsZZGK3d+iT3sb13rabe+yYw/fwyCI3gqbUIPTiujH3+V3j+nwe4uvimPE7JbsZewn
	 SIR4ucpkjxTtcRA6yhFuHJd60Y6uKC1/V/ZwUGgijF/6PZxBLq9/YmRvlU6OVw5E4MoWV
	 dhD5AnKxRfauzU3vJXZ7GPzDjX98iB8yrG8mKj0aOHyyAtMc4hhN4gNK2iNgu1c80GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=4CLubkFmYHD7iUstAGWgs/TGlwGlhvr5Y9fuCg58+GRGc6C7eWbUfoyInrAaxHaFe9IN
	 gDYhIX6gfz4iGDYQJZFv3sw8opi3Tv09uTMX4SGnQ4Q3n9WFlnhPRVLXg7R401qjkbu/D
	 0UmN5/VzrPjXln2K5gAh3GOv3OXvn4wG0KkBUovQKoYLAgMJh6m9OMpQpzeBLyk5QCSqc
	 0/MTDQcsaJVUqPT7LzwjzhmOJH18kHqW4h4gMqXSFxckBF/dYODEUKaJX6pVEnmobVwTN
	 GwaSpFxxmh4h9eNTnKC9i8FOh4GxTbywj6JcYw1o5lvm5OBGsC5oAuKtEUMmbmVnFaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDE8606A334
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDE8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7AO7KId
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55df91cf1e0so34771cf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=KDydGbtDXb1ZrlxTQOognxZtvokcehqhAzHC+MfHdKSyvh6ro40e1tWfo3kIVXTuOk
         fOYvtNFjfPzMGZr9kxb2Q6tHcSTnnHK0YgPYifxMj6S4eKeba9Yd5Ow/F0eG8z46RJFU
         ROv0PZJLmzv8d5EDNaMaYlUzcFU0HwD34s4GE2f96HxHqTcFIYkW/gjYVpxYNQbJIHvJ
         FzI5D0shRwtkRYJbCw6108JAXi0xAZIewiLfNx1tUygGfv0Xrjrur40k7OMa+BzUrWUa
         1SEWKMlsm8P0IKK9V2kc3GpPG+Plq1CR/6FTOPAgHnTdGOk/Wzl6gVzXoyU8vGuCEmQG
         RtPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=Xy7usY67yCVRBO0w4+ZKMonQXd2PbmJM/V6NLyYdxlI=;
        b=Fce6YMvLTBNGRMPW1ZB73FIF6MSWxy6WJHKQQmoTf6qgChrgIzgn13zGoD/gb+4+Md
         lpvcm+kd6ytyrnVXeH/US0XxewjHqXuiQu092F/e6pLlzTLPnKbDdEq+qImp+/PfDWMD
         XBwS2Pf24939/BYMtAE4/sOEmBw6EAvg6rQNgFL9S7eTNRmqIlN0TaRIglTs/L2XMCX4
         naD04DfS6H6gsXnlkV4gXT0ik2tWm1R2LNi5B4Xfq2zDyinJpeG4OfHrgVREjYlBQx3k
         WNqhbY/Lk3vMc/YgZfF+RY0eTdPtn4teZnM6K5FJPKVdQcdfnEgkxhg+OUUf+yjIH06C
         KKaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=g7AO7KIdgg9r7wnhEDcZZ1UBct4LNP7hKH8l5ek0XM9/TbE5htbcrRLy/I5P+2yAlL
         pXQi6+zfux2m7y9WZz1SVejMUVZqvaF+anP4taqrjXI3d0oWjCh8p7zolH3/1Ji1axyx
         LrKE419tAKs+T8aQccg435cUwQoSTXwwJ4+Y+7nD2a8ScBMJyUTi9wM7x4TH7gwfJDEm
         0wQVPRpi4oZPfVLrZQo1N3G8wnjyixzsQjNuRr3uEc87AsihBu8LTfi1rDO2NDJ3vQX8
         HGk7cYb7CiMYIpDPjrwl+r+Y+tmjLjZ/I3/d/ThnfT0F1hLTN3thtJO2nCWbRgjcO2li
         Hfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=CfV5UjpMzVqXQjHoYyGex/AdZHI7QwHaJAY/P50TqDRfSTKn7UO5+CauWZxoF8q1fZ
         QNmkDi2+2bI5xHd5Qkll9Wkg+0dxBv/MVxsZLTUxzR2lFHDq3QlW8Am7I5jL/Z8X5m43
         bT0shnt4kmLr2PPSaNISi71AymObcViOT9V5CV5wKbDayJpcL6fOuSyvTfmanH3iXo+m
         Ot8Pd2zNB/lqGUTzowhwXA4ubcUYRcayP77ejWXnQp9Gp3T1PKZXzBwfeND38VbC6X6m
         nuZFyXWO8ihT3Um8fDXrw44kBwjhxnjVvxnq5p2yEFUylFsiYdmb26Ehrah/ilNrAPnJ
         PHVA==
X-Forwarded-Encrypted: i=1; AL+hErGfFJ2ADTyfJfIle8zmZD1lIJtNrF76kM2FmFC/ct4Dp7ZDdODK2LPtAwXCbqTz2I3Hx7ycXG5PO240H45sisde@vger.kernel.org
X-Gm-Message-State: APuU4Z+lCGDnJSi/+egHtl6A+N9ngwBJP5ehTpAiwwzXMYM68uzlGCzQ
	cT7Bq1Aez8+Vc0NUkkJq0iNxbDDymE2a7iGkHUgsKtEqI/rbVcXfVOT/LSlz+4sAKqwT608muNr
	bFE6LIgwR3ZkyZAOygwtRCJ62xMXpmVtz84cKCLyh
X-Gm-Gg: AZFdTZeZmhQObm53TVBKbBI74of0AFA0cFG5EPvyQheIPx04YprQq0W2Mst/XriS9OJ
	iEEmfTcjPNo3WfOxZODY+w9EEktGmBqZENNKEDqFLzLKQ19h8ifQygrhaqgyr5zr9FrMZ70ahyo
	DuD3n4Xs1kjtBrtMy0CxiqjcBZ9T0L7ooF88XzSToPADRKtMFFzWH6qyxyDD9s17Flj8z2tWJHQ
	gF/e/2vYPo7fd0TLms3T4MjBm3/DYBsbIBf1677W/XCGsVKKjbUM7ywpzRWEAznZ7d+ik0XlnmW
	SQI8S2omsgegcgOZoiaFekmplp4MskDEF/F92Aot3VMVcIpHjWVULbwdUAO03ZMQRXJKwyzXrkD
	XEKL4vb4decXQWFGWwPESqedlrB5JD+Id5mz1db22sQidNl92NNU6/I9jUMrk+6qQAsY=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
