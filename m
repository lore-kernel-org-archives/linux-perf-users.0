Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007103;
	b=gr+R463d1hicsMbkQOjrNzaMudYGwN+8zO7Mi349aAPk6Ts8r3m5Kak3It6xt/c4Lo5h
	 YXVK6vkuuv6t9/nCCyJEYNlMKP3SdhvwLZSSZ61zXBfpZkbs9f3rJ56oleZ84219AzT7D
	 i5oZgQGWco9NF5Vs4bD5GDvfqV3FkOHPU8WRJHFKCUvmVAyJoCtq2KNq4cP6KSisj6Q0D
	 UnHa6CxT4femi1xLUOs9h6nLYOlBNmpVzUrCv5lTDQGDrbz10Cd/zht4wGcNDXDZDpUWi
	 8aIorWe1NJ2PQXT0qM3LYqHawhgicuLPPe9frWvcoDYOY/HK1Yzz++EWGzQ6/j+/y1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
	b=e/6GVSCUOkM44plreM6ktMDlX7ugb6dImDOPgZlHhH9QJU4g2lpPCv8IJnwOTaeLNH0O
	 Vk3CJs1pdwF9ChcXmc7Va1uFFZMDXb9/obM0PMfcQvcPAUr++Urv7vzkTsdhe7hBN+KeN
	 PXcCZWTIyxSpMQvTed8EBQgSQkuOLDGnkzil1AWlKMBwKdbz/6/d5uaXTy71oLDdGPD+e
	 kARJw6dHpwexong4t4FOd2VvP+4Q1JO/S5iMGqa+BElhVWHeHYuE4thCvQfEeuAl3k1rv
	 RE3VbS9PwF8/nFMN68H/Pupi3tNr02eyF4skzY/b/J6qH7i8xdxTeCbZi2SN6Svj9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE157606A336
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE157606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10061885e9.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 08:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007100; x=1797611900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=oD86HquEdjsyvWfR/ZhqfV8Xwv3D/vuZHuLD4aOVkyrvAwI6rU4KQ1hxTGdVNSsbGU
         pV0QToe6KD2spgNxRvdxwjsvQjS8OciOus2VB9m/wShTTnazhXXyDPvM3Rfi5HGfF56s
         0ybROR84jZM7F1w+xKf/WTcjWZ9TYll5Nj7Nb52xfPR6H/DY3FcHcequzD7KjFIQFJWm
         EWXlmUJ/c7kPFCWsbMc13Lj5snrTbuo0eeUD6fg7dXMVHJfDXH3Rz0kd/pH5yI6B7dj3
         m80RoJugnk9luYhqLDbEx5gOraoAwGBL/qET5q/YPx0udIAADq+9LBINsjEndYG/x8jZ
         EWfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007100; x=1797611900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=Ddf1ds6f87mYmoftAtownZEBGeWoAXWU1xEciOehkkXvGtSUiaekUicfXo36YANd/h
         NRiVGOWbX+vjgvylQNgkrkbeQJGJrzJvDwDhj1FkAlfna46G0cRKHlClSj3wg4cHvpWf
         KJm4PPlM2E1OLyVOttqdPFc1Ujy5IwXvxUKuKuGca+GARH7pzsBhWi0xDayQtX6mkiKA
         +wXCcKqLE4Fe5FLrcbXg36Y0ZgFvdjHHwh4MBJEzpDA2Ve/bB6lQHWKNRh+2xBoojPvv
         LVvrTMcY5QaueFQ8ATPUvxfgkTYQ5olgsAL8zmMMYsccSJvZS3Yj09yYDbB3i1CZ7Vkf
         XtkQ==
X-Forwarded-Encrypted: i=1; AL+hErFanhmz4w+ZsP7beURXimm74w2RZ91C16BCZf/jJ2wtIQkC7vqskF+D79RHDFree9WB9frwdchZy0mOv+x7DC4K@vger.kernel.org
X-Gm-Message-State: APuU4Z+AEC92AM1ItLgUxxoOOunsGwsFyoGJzwJ5YtgDc7QJzVbv5YtE
	/AmpAnefpKQG+dv13My5vlvYmMlYba85Jz4SnY198xlqwUn45Xhv9bEA
X-Gm-Gg: AZFdTZcRD9QcLJB4oMZsyKxXhhGdH3PSInEALoj5UYKp6jX3dsdZs0U5MJfA+9YcZfb
	HwRuFlvMGUEmEW8s4dx8CI6G0CIe9JhsYIPfeQyvBzIUhFgSwIoVgY3mnB/n6gln1HjsAuhpO6L
	tfPb6eRbZY28NrwNGd84nG2lKMPbZvQCORjO9eevaxjjHnlxNLbeyuh9YU19WovCM+uHmLGNvhk
	KmlmEWL1E3dmnNoa5PpkoqcSskQnfSqrOapIH0HxEwm28cgSJwwsvcJ/t0SAcrfVhNDset4eW8z
	2VPs44gKivFjkEM5qLYJVQ2YVEPJ+AwGi7GqHUeK8j1R1RjVwYyodBoV49sDTRcxlrDlmId8LtM
	zBDUh15i4xcfl+2qJdCq41N4ruRcU9ot9Gv68k2AWJ52mGvgLpzvhlWUHQLPEyn+5YmwPq1+iXa
	XN8wTQIjeTioqcIkFbMbgb+BlylK2Ak92bjyyWG5BanbsS9SlNOLR8rgBWz3EWxveq27kE13xCS
	YLWwihkYFBrf6ssCSdxdyZmV+lNMZmJety5kuGpXXK/3GIgLBDEWaYXQrB8xoL49BYPiGe0xtUm
	cCxYmlhTJ45rpoQIp0uvg1yH7dtMtv3aP0V9mws8U50Jsv2cSqwR2aqEb/Kmw8f8iw==
X-Received: by 2002:a05:600c:3f18:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc279a1a21mr56619805e9.1.1797007100279;
        Fri, 11 Dec 2026 08:38:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm49102275e9.11.2026.12.11.08.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:19 -0800 (PST)
Date: Fri, 11 Dec 2026 16:38:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, Christophe
 Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)"
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung
 Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261211163818.108a6263@pumpkin>
In-Reply-To: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
	<20261210100636.08ecfdc4@pumpkin>
	<CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
	<a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
	<CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 10:32:26 -0500
James Houghton <jthoughton@google.com> wrote:

> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wro=
te:
> >
> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
> > >
> > > If we could make "runnable without an mm" compile-time enforceable,
> > > then I could get behind the static analysis argument. might_sleep() is
> > > a useful preexisting analogue. If might_sleep() could be made
> > > compile-time-enforceable, then we could make the current->mm check
> > > compile-time-enforceable too. =20
> >
> > I think I'd also prefer a compile time option here, but perhaps
> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > turned off in distros and mostly used for debugging, while
> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > and by kernel/configs/hardening.config, though the default is off.
> >
> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > itself, as both the current->mm check and the object size check
> > deal with runtime detection of usercopy bugs that can lead
> > to data corruption. =20
>=20
> Putting the new check behind a Kconfig (that generally =3Dy) makes sense.
>=20
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>=20
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.

Hiding it behind EXPERT doesn't seem right.
Isn't that usually used for options that are likely to break things.
Can't you just make options like HARDENED_USERCOPY enable it.

David

>=20
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)
>=20
> > =20
> > > +static __always_inline bool uaccess_should_fail(void)
> > > +{
> > > +     return uaccess_without_mm() || should_fail_usercopy();
> > > +} =20
> >
> > I'm not a huge fan of mixing these two concepts here and think
> > keeping that in the caller is more readable:
> >
> > @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from,=
 unsigned long n)
> >
> >         might_fault();
> >         instrument_copy_from_user_before(to, from, n);
> > -       if (should_fail_usercopy())
> > +       if (uaccess_without_mm() || should_fail_usercopy())
> >                 return n;
> >         check_object_size(to, n, false);
> >         res =3D raw_copy_from_user(to, from, n); =20
>=20
> I agree. I'll fix this.
>=20
> Thanks, Arnd!
>=20
> James

