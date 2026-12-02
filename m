Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228627;
	b=Aw4T9+S3YbarAKhYeG5ookqCGhee7ds6y5O3+sDbclATJFo0lUpanK+OJYRuYKyFhjs6
	 op4DzDV8einqm+mwqtU34F/CY416yJx4EZg3z5mrb0nWm1Byp9UxYrgY1VgpAa4Mxwou+
	 N6+oH72zJdb2RRPjrv56P15LZIm7XTQ+WJE0MOxIw+xX7PTrkGmLETdfUckvHwQCYgTM0
	 COAvWXEm9hU+tun4AuwKXUszmaKkp+96qZ2uFXBzn0VjRGFHLcyTuXxpHyLbCgMe429LX
	 BUwkHPeCJm+nBBYRD19qH1Qs6O/J0Bd3vIXqX21U8UdJtqPop94GWdFQrK98VlJpuDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
	b=lO/JnF78WwRRRNh+aPuTI0M1K9JZBcLh9Vc+UZ13eKbJk+Q2t34sfSHWsA6WFszAkG+S
	 5t5CzcTuEh56+mJSZxuyK7ai3/1XwC/t7sI/0DKCkn5gClJ4OeOl0U1x39Jq95wgZgWaP
	 mbHu0igjIeG381yf8Lx/Ynwd8ngSKkPbquhOFU/HUVMvp/YxOl5pEJju6rtySW6t6yYgp
	 ge4p1/JgVUX9iGfPRiQe4SMCIF2G97xdB4XhSXyCCSPrToZRO8vWiyj0Jhk+ujjYNV2YM
	 Ol3hAYc362zNO4fYi0ixKUT64yINqpcX7Cd4QaqpzCyVWJZ7o/sByzAxlMXlTsF5XPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZQyUo9G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA20C606A332
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 16:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA20C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZQyUo9G
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c523e545e45so111366866b.2
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 08:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228625; cv=none;
        d=google.com; s=arc-20260327;
        b=LeUiD2myx5GFV+SfuTZnKIav1NAep28HBxDhoRolfwgPx1kJkNo23GuApWUh+M623I
         mxTYI8m2iMx/jLEvAdjgfVrF6/2aGFS/z4H18dA/gq3Du2adcCmiu2W1VEhgrEvUwO7Y
         q14Mu7r9Mf4mq6FWfq+fUZ90JwwL8QTdu7fYcdM4pBqEwulyYMPBEyvKRU5aOErStIA2
         k72X5tgsDqbHd8PJ7Ad30o1DWYH0/P51X4aYHrDNfKqJgbAM3Y3bkB/0JHHTayuFVK36
         82W57tk5haK1mrgLaUlNypJrX3tBt8y+Pg7hNN/ZciNAnNx4TfBx5f9s3cLYnbMp3Elx
         ypdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        fh=782E6fSM2TmcBFOEztaEubQ2s2DA/L8et3orj3rZw0I=;
        b=N9MK1TVd1SN3V+slrZHGNG2Le4rNUuJat2rMFKgILxs+uYbM/c020Mvenu2f+TfuoY
         jOxWLn1VkQTJR4qw+7IPtaj1hCSPB5Awn5VXrHbltFX0zDMzHzCMMafw+ifeUu4ee+t+
         GCVKXuH25xnSn0xsOREUgA4OIestPnZSNdIVQ8XONm4R/lM3ZIfyxjTaa4tlatjSJFdv
         UcAP3uwqm3joNaGmbe9TQGlEAuLoy5sD/JqSHdnL56NDbbEBhnf+VrXrvFsB0b/hfVle
         ekww8GaMeicNXaqIfqo8PxmNBrkzuTWYrxO2A6mkOX7ja3gtbmEg0wfrVD6dgGxB5vsU
         iFmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228625; x=1796833425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=eZQyUo9GfF5u/laLG7Sv+uLvbNMgAs+Jy2cSyTDc07Gt0/tb/XTKFocTht3Oi2Jeod
         RVV4i86qcOm39YPHT00Wu7atP1niklcp7UGN651LFE2z9AMzx4mT4NYoTVxhdg+xEEbn
         BDxC+FUnbOOKrbZrhB7IO+RMbouA+qAIZvXuVEaLgA0m4I8cbzVz5BRaVdME5pkiTTUI
         jztlG8XtqK2V0eMYnrOMiJzQnvlKL8+IyzKoVtpog97VkfSMh1gLbbdqmPr0Tn/XSGxZ
         2li16DyZCoQSsmdmKbHDvpip82y1T4JNKUfTDpVhLpLRnvoqYmAZFNvh1Lujh6EOuO3O
         JElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228625; x=1796833425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=vwC8bO8MlYWTBP9VOd24O9isY9ZoVUC+wOavur7K/FVoavh08VGLQcOvZGRzaoZcDm
         NuuL4pawBZUNmotTH+JLAepUWVZIFpeE+hMFlEjN51SYZmQtx0QIbf6+zpUbZllfvoKh
         9ASLwLw4cumbnbtLUvUAD7RtGpII4npIhxDLT5qE74cH9Bm0r+sDL06/FXrnHRY0diDG
         rH4D1XZ4Wlu/3oIiPwJXkhWAic8rGcdqMY308pfdn3VSVDeJFsS0LOeRI45NeQ+4lOyl
         W8DYkmVtSF+G6xbuNHH+UZ2iUrFtJR26eXIzLnXOnOeXOwi0wEY/sIHdcT27P9YqVMlM
         39Fw==
X-Forwarded-Encrypted: i=1; AL+hErGQljLUTYBCwn0A6xdSxydgakDF7PHRlWm0ZjvBvMp+Ou86huPe6scpuvQqWwyl/gtZr6774zRcU3MovJA45unV@vger.kernel.org
X-Gm-Message-State: APuU4Z/lSTUgi/z3yLJ9J26espbE4bCDxPn+mO0Mnv0gW3b0e5AbGAI4
	kBBBaDldL+n8HXeZPIzS0Z+JIDW0Pa2Pr2qYg5LaErzlRXdoatVPE/drrfSLyatA7YSzGIITpyV
	mf+Mk5t+WEJa7+19gWuUVM0gp9w+zazE2QVARavg3
X-Gm-Gg: AZFdTZe3xbpo1+FyVS/7BIG+2zG68xOHqm7LzBvGnGqUNXRRaT04llzhUeUVhLAcS6l
	6Ii3vb0IU3ZX/3jlI1xgQAkwQ8TQdQgLsHk4yj9RLRmeet7AJT5i1tOj7ZMedt6QuiRcjJIi/XZ
	h6FDbK5mzQzuijWNPKoTA/2/L1P9OEiwIYhory4jkTSbGHRxoHZ5+X/zebkqe7IzsI6+e1JulBB
	TmpzJxmhknvbnrhdKeqKXU5pkcow54Z/ZRU7/66oTvTQMj8w/h/u+R9kwXye+XK0D6ID7YHZtLF
	dlpg6sFjckeICegh6Gx+G9pVCAoQhDaiWmklH5mWUmjbb5MvYfzwE7AQzIYIgQQDVYYnibzHffT
	yZH8Gb/VYuAUisy4Kgp0MsUcCf2oSZwaRla9yZfIQ9dSgiLbkn+HkLxEhAxG9JhsLigA2FjPCXW
	RIN6Bp0jMVJ4L7LvtRng9RvftdFHrvFzPqRGzZVc5BAK3znhO5ZmWXb2QqjnyPmjiB/xIroBWH3
	OELW8fi
X-Received: by 2002:a17:906:1d47:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c513a84df53mr1996816966b.11.1796228624521; Wed, 02 Dec 2026
 08:23:44 -0800 (PST)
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
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org> <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
 <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
In-Reply-To: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:23:07 -0500
X-Gm-Features: Aa3M54rEzvucN-exrgwhQS48oEb8NB6TYWHteVRBx0lM_B4ZxbNrnUKuFgGcF1w
Message-ID: <CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4-AcysFkw@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:06=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 16:24, Dave Hansen a =C3=A9crit :
> > On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> >> Also about the masked user access path, the principle of that path is =
to
> >> be branch-less, the whole purpose was the remove the test/branch from
> >> access_ok(). With your new check it is not anymore branch-less
> >
> > Branches themselves are OK. The problem branches are around access
> > checks because they potentially allow transient execution paths to skip
> > the checking.
> >
> > In this case, the new check forces a return before any accesses happen
> > or any bounds checks are done. If the new check was incorrectly
> > speculated, we'd just have transient execution doing what the
> > *architectural* path is allowed to do today.
> >
> > I _think_ that's OK, at least from a spectre v1 perspective. But it
> > could definitely use some more eyeballs on it.
>
> Thanks for the explanation.

Hi Christophe, Dave,

Thanks for taking a look! (I didn't know that the masked access
functions were intended to avoid spectre issues... interesting.)

I am happy to go back to how v1 was doing it, putting the checks in
the routines that actually do copying (and already have branches). v1
also added the check in __scoped_user_access_begin(); I won't add that
one back.

I could put the uaccess_ok() check behind a Kconfig (that perhaps
depends on CONFIG_DEBUG_VM?). What do you think?

> >
> > I do agree with you about the code size concerns.
> >
>
> Behind the code size, my worry is that for a simple get_user() with is
> more or less a simple memory read, we end up with 3 memory reads because
> we first need to read paca->__current, then paca->__current->mm

For what it's worth, I did some text size measurements. :) From the
(quite long) cover letter:

   With defconfig + KVM, patches 10-12 grow vmlinux by +11,702 B (+0.027%)
   on x86_64 and +65,428 B (+0.15%) on arm64. v1's last patch, which moved
   he warning out of line, is dropped: it would save ~25 KB of __bug_table
   on arm64 (but add ~4 KB of text, and ~3 KB overall on x86_64), at the
   cost of warning only once system-wide, and of fuzzers like syzkaller
   reporting every such bug as a warning in the same helper, instead of
   in its caller.

I did some measurements of v1[1] as well.

                        inline WARN_ON_ONCE()    out-of-line warning
    x86_64 total       +5,884 B (+0.014%)       +9,714 B (+0.023%)
    arm64  total      +40,948 B (+0.10%)       +24,609 B (+0.06%)

I was quite surprised that v2's text size increase wasn't *that* much
more than v1's. I'm probably going to go back to v1's approach given
the feedback I've received so far, so if v1's measurements are also
concerning, let me know.

> Other point, is current->mm =3D=3D NULL the only problematic situation ? =
No
> risk to have ->mm not NULL yet not the right one ? Isn't it this that
> had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to
> guest memory if current->mm !=3D kvm->mm") ?

That's right, current->mm =3D=3D NULL not the only problematic situation;
current->mm can just be wrong. I don't think there's a good way to
check that generically. In the KVM case, the current->mm =3D=3D NULL check
would have found the bug, even though it was *also* possible that
current->mm could be non-NULL and wrong.

[1] https://lore.kernel.org/all/20261026215226.3713941-11-jthoughton@google=
.com/
