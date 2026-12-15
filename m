Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315197;
	b=I63hqcEO93Q57H3kJQs1ckQ4Z6YB86LE5f76WsIfu6m6JkaE3OH8sVl+KFKKdN/N06Ri
	 Lgdw1gc21FzDvevq8HeJ6ss7IMZ7WE0cLVaO5IYyBOR63ZfRJfN/WJWR0gAg9UA4+caFi
	 UtkSa4FIcGiAfVN0wH3n0KSSs9A+/Xove1crTlrrZprlHSaUc2kJmOxBz8asdn/v9V6Q9
	 pyc9xfVbw/nTz8aVmMcEaIwJstW/ZPB/CPgyLuDDv0GLtbQuyLEgjlm015AaWbzq9Zfb2
	 ul/Jnm263WNWBBQfDhmlsY5sd6mxPSTbY8qXYdrYpO1tq+GO3F5uf/O47GqzVG1zDew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
	b=EBquIvpzzx8PlrDWuHMCUWKpqVlw0/BfToKyEIyGkmaQRmn6LRjWTfcE8Vju4Fim9E0m
	 9gC6LuEZt58zCHkIKqqCyTPWQW5rb1ww8Z3iBC/6cHV9u0RZRjQlKLS/Bz3QUdVitSggp
	 +pisYfpe2mVPlIooZ909Sfr8UyoZoD6FU+dn2OpAsT7OJpgqFhWSWyivb3169hAa0rOtf
	 rootX7fRI4oADAHRyGeQ02/1OxBk/A6I298y3lyQ+Z30P7IEz1yHnPfYkgpAp2nO78/w8
	 /lL1OGziUbe+wb0LwRxtvO+8D6PnRJ2IMFeTSwelTzpuPOyDaaUFaAbfXXd1pfRHyJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VijhMN6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC162606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC162606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VijhMN6P
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so299031a12.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:13:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797315195; cv=none;
        d=google.com; s=arc-20260327;
        b=S3hxm2MtONxHI+vMWFjkKWD3/+yTmX0v8wb4KGqABMwvDK+1pBwWceRwfaTzb9OflL
         lUc+H+Rho9FRMfuZVBrWcfEGRdn/kf5fFd85glIOYOiwS2aEtQBVJ4/DcInWOzMDolHn
         G+R1UxdQ/4mapXBEN7f5ox9ZeDMrGSXz4I4nMHSvQ37liS3or4satcRrtWuYL43AafCv
         tq+6c7jIirHXSfLulo6vd4mCb75JIR6JGVTaJK8FPmkGqXF2lAXdQEMQhWR2q5xlenc3
         qjMoqyVP9aGvn3qZ9Z/Cqqxjz9tD+KRyaTnLhgf9hI01Ll/J2zSsN2e5gPFXEOtEZ7pz
         j31Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        fh=Xxj1U+bqRO0D5atCJWhF0BP/q4zM71n817/u/YAepx8=;
        b=brjPffCkTTIyZSNXiaDliGJyOlmrObZrmBMnf4dDrdh2tq7MWpcQUJ1DavyaLpOW1y
         2U6yCYp9qKMQjulezmqCKmDN21K/7IRqVcn5LNySEWFC3DV/fN5RAfKmeO3QVBZjF7n9
         oYBzrtij+mTjtVpOWGHHuQx+UprGO7qzQLk3DZcF2se1TmoXGp1hs2Plk1q6FQloReeR
         oJ3p4YQUl/v2FfuYOwIrPz/wNKFDnN8tlZS4ZJy0hhu2Xu5offtJZZNIAavlWAT2UaTs
         i4fbIpubL87Yvvv/rclAHmtRY0p8kYdhpG/9msokx7kWDKDPNSBDoaH824CHZoulhP6u
         NwIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315195; x=1797919995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        b=VijhMN6PjOaZfT2154utRYZav0tcfFWm+Lo2duj9iUKTU8IIgHp8rFqns+X7MpSBGZ
         d5gn+vfEwTsS4HRmBN+qbYRn1xPpswEvSX2OhxdKkrrMzHigZVzkXmgTx0nqTYJgkfKQ
         LxK0It0iJpFVbHLfQp3weNXLAELMEpem/ZGNpl/O0C4dGOUq8DmyIpl9Y7AAGznETOdp
         HrLTSkimH2Tu5vMq2+W77qAu+i0xwUlsIUT6xOOh2jZdH5rMyK+moxzqpIERhm7SYZrD
         75gw6llndrFtqzKg1tIzYd1zHP5QxT0niuG17DjRXXkikLRU1r2OQJFCjmfpIG4RKiTv
         zsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315195; x=1797919995;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        b=cLsaVIdOAmd0MPOYiiDG2H+9+uQD09QT/AcmHuh4fsVB3dP1qBqOKIC2KpNiRdh/tY
         iWRdq2WlUmY0ydUvd6ltMjwrB4dvsSqCXZP5+v+Pz4tOR0ei2JTu1RyZJhsUH8dM6StC
         3ih5oc2N/ojjSeGCSRAnQ33M8f6rTrt9nWXiLdjHW5kVpznbprVMG9hhKYjB0SDcCUZi
         HWmo3oKCkNXlH6xVeFYDTQvoU2EE0v2q40j3TQiMK9fuXoWxMxbH0F/HNp8WaInyWxS/
         VWIXmwZgADQmTCc6HpHYePhe/fkBI87bnfYPGn6gksijqJz7imhfoZ1K0Sgd+3Dx1lM+
         o/SQ==
X-Forwarded-Encrypted: i=1; AL+hErF8gtHBVB7VvHD6n8MUuTSt/UoQv+H/pzweJwygsl0gFWRSZa5IDk6UhOZ7w8MkwejWZYwWL+PnqvFTNk7UYh48@vger.kernel.org
X-Gm-Message-State: APuU4Z+NH4MyylG71i+Jxcny1ZXy7XdNdFh77NO5lfHtyuZyKuoHvrRx
	hP0mYw0oojA6Czcd+kXnrbh1BznYb2I+81r6kl5eA22SdsiuyQUGCnLz/tFlLnvBjN+g3mgv2s5
	bWlDABqxo6wSWoDjKHounZ7wppQWJjBc=
X-Gm-Gg: AZFdTZf2CoGfaOFFhiPPQlj0uQZ7akeKKMI5T++vdUokxomj+U/79hygmTq/jU+H48y
	5himFGBhYNOUFGjOKdKthYACUFlR5DNeY/PJoVZWGIC0NovtjRM1YgQuRS6ZMyHOas+g/s0rZeE
	hBPiJN1wj6K+BwceftkGRPwBF7adaxOKoFmfhojK5wmFYFPMHCuTDVvrKFmCBPJLLH+ACMsyC1C
	63CsKhwR63Nb9A/p7C8t5NLDpqVTypi9We/0Cd3IgutwcQKNVVXarwy+nfdYQ9kAzZ4bnDIUXG8
	bwjzeUcK1pUD89ZFluOQfW/d6IuvEicMdt+6aHJBKCayhWTcE19D55i37qB+oMON8bUeIFFayeQ
	FcPSp4Jvk9T/oH30BNl0rzDfepNzc7pwHnTXXbmbq908zvhJoGaYbxkJ8Tt6n0yK1O/teXwoFFR
	sVGFpYMvgr0qvdBg8e2at32CI=
X-Received: by 2002:a17:907:5189:b0:c55:a853:5d98 with SMTP id
 a640c23a62f3a-c55f3853f3emr506263366b.10.1797315194808; Mon, 14 Dec 2026
 22:13:14 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
 <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com> <ayCsxEtrZPbJ6t02@google.com>
In-Reply-To: <ayCsxEtrZPbJ6t02@google.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 15 Dec 2026 07:13:03 +0100
X-Gm-Features: Aa3M54qM2TEGe9xwu1n4JAimigQ7rt7NmZqYhT70R7wsy7WSaYbj_iP9CZ7z5yY
Message-ID: <CA+=Fv5Rr4KAf5Tx522REghHx=YiYCh7yREvgQha1SvjK7Om7kQ@mail.gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
To: Namhyung Kim <namhyung@kernel.org>
Cc: Matt Turner <mattst88@gmail.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, 
	Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namhyung, Matt,

On Tue, Dec 15, 2026 at 3:58=E2=80=AFAM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hello,
>
> On Mon, Dec 14, 2026 at 01:41:06PM -0500, Matt Turner wrote:
> > On Fri, Oct 16, 2026 at 10:02=E2=80=AFPM Matt Turner <mattst88@gmail.co=
m> wrote:
> > >
> > > Add the alpha perf register tables so that -I/--user-regs and
> > > --call-graph dwarf work.
> > >
> > > r9-r15 cannot be sampled and are left out of the mask. Perf register
> > > numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GC=
C
> > > uses as the alternate return address column on alpha, so libdw's
> > > frame_nregs is 65.
> > >
> > > Assisted-by: Claude:claude-opus-5-5
> > > Tested-by: Magnus Lindholm <linmag7@gmail.com>
> > > Reviewed-by: Ian Rogers <irogers@google.com>
> > > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > > ---
> > > This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> > > HAVE_PERF_USER_STACK_DUMP support", posted as part of:
> > >
> > > https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-1765474222=
6a@gmail.com
> > >
> > > --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> > > and frame_nregs), which I sent to elfutils-devel:
> > >
> > > https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760=
216dfb7@gmail.com/
> > >
> > > Without it, libdw rejects the thread and perf reports the error;
> > > -I/--user-regs work regardless.
> > > ---
> > > Changes in v2:
> > > - No code changes.
> > > - Fix the link to the kernel series, now pointing at its v2 (Ian).
> > > - Link the elfutils posting.
> > > - Collect trailers.
> > > - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-reg=
s-v1-1-2a5940e22548@gmail.com
> > > ---
> >
> > Arnaldo, Namhyung: do you want to take this through the perf tools
> > tree? Or should we take it through the Alpha tree? I would like to
> > make sure it's in v7.5.
>
> Is the kernel change merged to the Alpha tree?  If so, I can take it to
> perf-tools-next for v7.5.
>
> Thanks,
> Namhyungll 19 failures are known C-variadic cases reporting E0658. They'r=
e scheduled for the subsequent opt-in test run.

New regressions: 0
>

Yes, the kernel changes are in my for-next:
https://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git/log/?h=
=3Dfor-next

I'm prepping the PR for 7.5 merge window now.

Regards,
Magnus
