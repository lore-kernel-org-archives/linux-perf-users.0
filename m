Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=HT/TDBXa5Tu6CloaWZ5Wvggh898YEBIa8z1zMfPA/HKHG2RFTewtnEHu8MyopkDJ5Fiz
	 +dZ2Y3refB0zCIdhjHbDwSI1XMtMtMXsXfvi8KHpAQh9UpjtIU3ewBgo2KxiSZwXwlorz
	 3g5E37TW8zj1xJ35bQs/DwzX3LPs8O08yYmOeP5iBqT8QLKbn4jUQxVZUzhxEOnR9hOzn
	 RbAwYMYbhemptDM4Ng8u49s49eBn4+mfh08A4+I1UvslEy4SYWdZ0kld0nmHFa4VO0L5H
	 MvS3v1HJsCwl0fsSPBjPi9NFfoPQbvkOeVe5iCmAOAPDO44CZHmYE/mkWj5daw+ej9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=zfhijY75Oya0ljf47iNaTen2SmIjLd1/eWbisJJhleXjue66nQCaSaTO26QegF/Jh0m3
	 WxQx/xBUtfzorNYn78jcGNZE3qdQ7agUWkBwrFDQm0b0PqxtQcbFam9nTfbfJVaRToiAu
	 hujb/AB2myIvclNlxjA2VKYCSszStwvOK1HchvbH5zt/NjFpGp6hWdkwdIet5N5S5EIFp
	 kai7fIwOlj5XsrLBj3tmYEuSJL6C8la/f4DkR8uoFm46l3vlaw5zNyQfb5DJaaTXoWZNY
	 088KVCqj8eUIH1oFl8StiBTGfZscrZ2+cfp9VqCPBT/lxTp6F0UXZCeifkcuIqFTnlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FC1606A32F
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FC1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso154953866b.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=isC+B/dWeIyXgnM+kweywNORq12mJfKfQZdVEaP8m9RfWSull+2Qwx/3o1PjfzE5rL
         wPRgKJZ5Pr+2ds9PRbpzVb3yd0gCgC/smEXIT6X/3YYYwlAuOWGSniAKIEgqEQOovefH
         sWvFI3/Fm1pOwMilLkxW31RAwMWq86LlTNZN8XS8vGEUM2J90FIsnW4e9zdwBu6Q0Zag
         5HvjFLVk6CfAnGEfFA5U6NiZDRWpIGtkkVBJoetwXMW5niybCARngchmU/jw3kd7UKWK
         UJ6f7/CFBkiXER+nV5oYlGqW0p7eyxydEaVDkstJhkrOFNUcjeF+YSba3+/8tT8EJiQJ
         EXTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=IcXuAbqumrZ2NBkbmPpcZni3DL1d/wLPYdgMG7WA6ss=;
        b=bFdB+B07/6/c8anRTA+FW9G9bvA9sT0Xe5MGTCdqCsBuuZxGS/7kS+EsyPh/YUG3/9
         jjGb9vl+c5QAwO9oTsQ1wAJsaXcaLQcWJprqhO3oYEUKmOtHbwdJwjufdIBehGynoV0E
         imOH+R7kmFXZKX+zpSkkZFRZ7zmNfDlOJIG8f5NuUJIbblh7rGCaP8yrlrSQyFUzOgGq
         Dh+8mDl55bcBXH6G7M3GpXEIFzRV1bJrmur+5wtcoSFKOfngsdryCTsvgJ8ispvgyQzL
         zkCQUTt+vfbSRo9fB2qM5XdPOBCVizRJPGPlPdjvpEwuE6vqQHnnflOMSgCOr+B1dsN3
         I6hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=hZ2G0Js6z/Vfq9d6QSnQ9KUmCCtUnPWHWsaprOWc9pt5JzQzLrjhcQdN6oURHJ4Pz3
         hDaDvGBnqcGEolc/R44zM5tb2vcEs34DBjpApt/ZOhffT6uFMeJQtLPHfbj17gjIOnNu
         T+su8Qz/M14XHiz14orSk/hu4jHe0WedHRROY8U3q5r5xLs95iTvAfuZLs/oEpX1qNho
         XFFRIzEP2ThSq6o6KVF/Nm3eK1CbuI2upboaDzCG9+tBKwtDa20et5sce/Fm3ciSXLcO
         yQe2WAcOz5f10jROYf4VAbfHF0IQwGl7kwtYqVEAPws3w1fn9+74EltaRenZF5R4cUUh
         F3EQ==
X-Forwarded-Encrypted: i=1; AL+hErESa4sjcwfNBqyxpP9jcfTMh7B6k1TfN/0ke/EVtPyWBVFBsG6vvk4LY/MUYM/8Wk0sgCc3R3ZWluKY/2X/C1Fk@vger.kernel.org
X-Gm-Message-State: APuU4Z9GGdKL4eyLS06PURQNlwDSdlm7qZZlkg1QOne0oi6YuBtQKQhv
	dARmVZlHIgy8Z0c+H7nyqsjaM6/lOswaCHduIwpaDZorzPrQ74/DOciJM5keLjvLtODhHad3xQs
	B+jm1b6+uh8MOsFPuIYjuMlMZqw188lNKNAsD6393
X-Gm-Gg: AZFdTZc9jjHtWOMIBFAxpAbhZv2KXas90UBDPXuP1EqD5+SJIgeH+UiSOw3bEQfm9k/
	rWQ93mwlA9O/YqCbIlIMW9TLKefzORlX2Y0JrvWMJEaPtFmD8rdstEaEH3EKW6NsvVtRUBtqxBO
	Vx70+vUsgJhcbu1SHBI1wpIMKxyvbehL71gFCI4Zge45gblg8rHpEWDvEbJTXxDvEjWnj0Xrv9x
	tlRaTfPeKnQIlF4BNaFVO2wcx1jZ0IFrGXniSs3KS++A9y5ILF4VIJNb3cqliQ+sh9LqN9yLKJs
	A3IdqkplDxchPuJYWaG6AslVwnhWstr2ZEKo8Djn++pEpNwLf+GrLSh4QIRV35Ula1a0aCF0eLm
	YDmWnZ+5dGGd/sRVc9pWOrA+wTkWyJn1JJJ6XwN3D+Mf1M5yNEhbnYDRpLABdqzp14H8gByv5Ju
	BWLf5VlkuJ1u7i1MvC4ySFVrC0y4P8a/V2SX84Ep6eA4mz5owLkI9B3ALmJprpDdwqUNkpMwRf6
	ile5p70uhjdCEdZkdPQa9ic63ikZGfStBaLYwv5JAzd3Asb03MrncUb
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
