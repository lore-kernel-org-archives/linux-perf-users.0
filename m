Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=OSQoNtm41tcLo+1a+voG6HEsuVzkQuRxCesPlGXi6BtcQMwaGpbu3pghxyZBBXKdE74q
	 7dVufP8XXoDOSWEAsDDce27twuGCOk63W8/T1fgw6abuC5oL3+EBhb/pHGLDuAn5KJs7R
	 7OCmOUuxOdyYrnRwP95RSsXOORFsgjOTlWdj+zYLdg5N9+BOs0gztlyypS7SU/aJ5m1FW
	 7+XXS8Kfw3eDPQxgFip91A+8hPLEak67e74PhwSEcDtRZUe9HqMF+yG7urMVj9/WyQ5oQ
	 gQLX+WKz4NioIQQ6tqM0opmXqxFkGxmaT3Jbplb42kR8auCQWgzhSaCFi1AAuqJQHIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=d2kD9cNgr53iRbaFF2dj0TTf4f0aEJmPeldla1E9Etlifg+cSx3jXYqutLNmACFH0CAI
	 PIHfujG/hcucUsPSit8luh6vbIkMw/CviVk7Iqiycj85qq0ja3W7M3F/PS6B6qrz/ex83
	 WUi+94IFDG/QO6oo5bmUxAdNu9B82JLyqz4bGpQMasgxnzU76781qSoxeHuRkZzN6xuw9
	 UAw9ML1UQ2rl3RUATMeCpGPDvvZuN5IRiA6UKaZQJT7WIP1b0DDxHmB6QX3a+BrraoYzk
	 skGd0URddloeUC/TvULMx8gA4wLVBI6PgiHRuZzWbvjcV8OSyum7DQuGrABRnYgEpRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE188606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE188606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1479960a12.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=LaC7ih5MWfXqQzHBvybkeSe7h6bbxaj3bXsSXhvTa2eBpGmkPrvaqYTIvr7RACsZHS
         OHaEYdIq6A9bUSBRUYV2MkdQqdCbWDurPhp8BTF98ZelXm3D1qFoLzE1csmMFjkItM8u
         ZYf5cwR6BOGN8KNG8SqqSvi5TNdyTqK3Jz7X2opCALGoDy3Pt+j+4R37rVhE5jKBc4Gz
         jdpMXljFOo7rFDYVJhTqiuaUJNDMjYP1imyb3IfOMUaEaJKWlOxQztJoXfOaAUw6MwnZ
         5UCi+BNKgZkJNDvjDsFYmLNHbb1r5e57uiNY1fQ0FVQEqFNwGLxbW1sT05UZQxob2Juo
         up4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=Hfdkb2cyYf/zI37hiY4k4HoQMez25KkjaXbkYInUOVs=;
        b=ay7UfUQmq3vOJPDADZVxBoTv053lIwZELzb28+yUS88Ds5sdrzfMmr7RqwbBaRA4IT
         nbKNi08pUJH6JuTZcjPW6m1TftBJ3YhK5d8lERV2rt1MDmVrsmOQGlNyPb6K4HMut4I4
         PEHOw7+lGwoatbKu8TF23QA/F2ppd0h8wxr2GWomUqrTK3dzlMnydoupCJPJSMkHK33d
         I6sO0j+MOa4U2fiirOKpWOcMhg1nXZY3IBVq9ISjmdgWnF2ItPH4ivC3JQWhkfwCfpwC
         +P0gVBMpSizOGictdaeJtTD26lY8wS1WB6+KuQPk/3ih5oaH32VmrTs19mcJ+XNoVp6G
         wgJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=atrn0L+AhuLmq2ZespPp2LndeUzRh9Ma19ljAmXvF/UlE2MVCar4fC2O1B0H5K/+FQ
         4Wv5NC3RKSrwNz7cQZScB5/mPPYBs7tX28WiXquAXhpAZStlGH2lQSwsyM5ao63k2JJz
         895PqK+/buD8e+LrRS/lLSMpXQtJQxlaYhB649lxX29ZZXplHp67KslD2H2JipAPcI0U
         dy/N39RRo2q93dSIFS0BEWkgZK3r1Rm+t8EM3iEBpm4FDnQS6TwQqRx5uh++P9WmCU6g
         2uRHtJ+KnQv7SENLMcgqAYoJ/KeHi7MdhXF+wdkv1MDBx1gP5wHrVRLpXh7RrCgdhib2
         Kuzw==
X-Forwarded-Encrypted: i=1; AL+hErGb97f8X+2O/RnEr1EUzS2b29U7okXKorQBuR1Zxmo5IKM+WEFdE5RwffDCm3ou6s1K6XI/CmFHJVpADfyjj1mS@vger.kernel.org
X-Gm-Message-State: AB4q+uE3y6ABP68n/05uC/SfDUrqTc2xqa2trHtfCy8DN49m32U5okaR
	zWSBCJjnZK/e5aPFgdvTLnDj0JtsAGX6GWfbHw4CjjvdJsKH6+LTsXD0MFTkc77jGjcnLNYkdM6
	Rd8EpNWByWZl/QbAEr7yp8O5tVSbc/c22oQsXzuhF
X-Gm-Gg: AZFdTZdx3wf9b1EVFERqG2St0Vjqy1iz5WXWGvQIJYj5MY5/viVs0YGHKjrpAIORLBY
	LDQHDx7AbM5MKX9nbpYX/BiyXnu3aNnmXN+4eUZaGGAWWD2DJ2w1HN1RJMob2mEQfrXPfRaZhvm
	FQC1wKuX6VNoaBKAeMKh3PISiPI/qG5nMa8OxopL4OseFqXuGuwQrMZlw7LFbCkDE+N8ImSyaUU
	PjTZLhOaso8VOZYDKEN1OSp7rFPvfCmhcooj8BKebe4pi808vg0swPRic7J44zIvPaafm9yQHtP
	RHQbm6yoKmIXv5u0is5v6pRQ4Y9cc4pkKby0FZBfYxJTyywHePakag5za0cs17A+4efj+HharlA
	KYk5WZCIy/OTyp9p7VzA38MscVL/TX+OlgZhjMmziA0P4qM+IZxb+DCKTwmLUG+eY+u+N9Msoh+
	e/8Ku4wKY39v94PJ3RDOh+BqJOEDBonwdknv1AIe6dEvDqNPJYXNm51vhSihszQv7jUBQugFphj
	ybkluGeQCRaON15XNg3ahy2bZLTkeog3A==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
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

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
