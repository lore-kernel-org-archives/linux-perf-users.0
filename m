Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854255;
	b=X3j+C1nV2cNSJE7mdER/5BGHeg7HZy7vZyMc2HoY95JOq/VID+nN1d+wyOAycpVxV5ME
	 8X8Fdx7r7gmo9K0zxNpjlDwGTN6jjJ64te1Hu2HTByAbMppxpvFmP2ZOPJ4h7W8tLuW44
	 XLUpVe/amKkwBgsE7PCWjjnJaxv7JFhkDeP15PfCQutesXs0yoh+rtb9SaAcoETBquwDX
	 25DuuN7U14jrHQZtfKwqEepR60oLh75V7u06AmHsiTr1I9E/Z8MaEhmLH4Hzw4fYMbeO6
	 Ku7idPo0oZPcTB+0RxNj3MfU/G1sdds+VHzpKeIu8y38GFAoqAwepYgkXv7yjgc+9PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
	b=P1yWhY76GuZvk8ea92OPn9mLPnPyYRV/3E02SJvDxxyIaXuGSzmtJnJc0zYgKgqqZIuu
	 5pJMXXVrFgTL+dqk/DXOyeGNl88mgyQUBKxI7c/IesbXsh1TCDRv5WK2lokJLG/Bec/o/
	 sfipNgdzi0p/ldoRYrW3WdqjGVouKrzZCWRg8fzMsU41R/luLvyg4kOk67WFo6mCM+6op
	 Iy4JfGqbjefS1A6qEfEAPnOYuTYeSfCeDayBRcmDTxvx1ez7OEWn7138NXHHgjAN4p/8x
	 l43ZBPXnPHJnztb5mHhdGqs6KUhvknHzHuf2B5CEy1rBhX+O6i3OdFJyTaSZ4YSc29g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2337606A682
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 11:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2337606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1564052a12.0
        for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 03:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854253; cv=none;
        d=google.com; s=arc-20260327;
        b=X3pXoMh7Gk4jL58fEBAZeaGDKWVhY6cfpmwdTbiPPxtz+Ll9I3Fk66DlGJKTKccmEM
         WCf14mnwWp8ibyDc70Vqi1YMUGYDxu8PVGxJfDSVQhNMqApgI0AHEagx0HaiqxgAqVXm
         hMZKMcHQdYW0hT54MvQaEh+1ICxWo8A5ew/1p0/ks3XQFrQMCG63rxcErJqbm8lzxL0n
         B+T5XC4NqDmBMXDq+dod2+X8ckdPHvX7W8KbiU8jUgbVBsEutprKdZcmH9FYZgZyIzko
         Oojaea31B42Cj8J2tcswMQoEBGatkQcCP1V/kDfJQSuALia7ohSFXGDHDm6XZZz0+pSj
         9WAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        fh=jlVRzX7xqKCJuHfF74jFHprHrgA3LeRLOc/hzTXxaZA=;
        b=eqK5tGTYFaF+z+t9d8EY3oWQ7S0gVFnxvAAdnAGtcL7n37U9r9QKZE+p9bQUSt2Ghv
         jiO5bywaiiMZeZ1aYhCrlmvkvRJS1LX3kUbjpr+AWhTOORYywywV1uVW+jLQgHuE3608
         ci32HOiT3DbPiki0AxajhkxtB74MLgn29teWQPtV3H49rXn+3UkhEN8w70YBgVLw8SJc
         rWROpR/3qQKPAjUg2giHP6K3ZV5oSMFQtsd90JTZEoLLiJFbe4eOntWLpLV6PxzDmzAh
         VZbDzOKQW6T+rktwla6NQ3tBqnTDP0WDnsWFoXNWYiiLGKMhczXPfKqrhURnSOvzzaE6
         LU4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854253; x=1798459053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=qFBrreAiuaMOiO8dmmmTRqmd/IB9OVc0MgbzpPNUH+2NE9Nr/ZwwW1aoBV6A34irgY
         QAmlv+0CTghoPQ9/wlNcsoA1ntzcP9Zyq5qwugnDUKPdhpOcXtgyd+Vt+oiO//KwuKDK
         YyL2PbHnPmMXaPBA9m/Vs4hBoU3Ixcx2bXp+czpEywGzaEl7iiTOLXRUJLMMYCMW5bvt
         ZVU4XxljQhMjI6gvikQ9d4fwF6X/jYt3O8fR43mpj9U3IBIzgHhBs1YI2LgzjjolN4L1
         KSvS7ycjRpRjQCWY2Z1H2nFAKDYpAJlbU7L5tkboIr2SvVP71RE/rkBN9feOfEPQ50A4
         jx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854253; x=1798459053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=ygMEoCLogd732ZPjcHcG7Uxok9T9uUtgITFSBfirwWbh90EDMxzpYX6Y6X4+yY6Tpd
         Mwa51kJjVhlyrq3pQ8WDXnb35PonE8RFVT5ofJ3KAebxWz88LJP/+mA+YXnXlQ0gvG9J
         G/uw8yF+6A/0qWStmMdc2lEHuUXWRO8TVwGHulGDogKxnFaHjrZJVpdq8hJ3+IkCqBza
         6U2syp8J9wMOTVSVeDwqyNItEQzuPOJPNXZq6/oK1MEPg77p/moEtV7Ar6SFg+qknA/F
         eIHYg49wU6X6ZdBj7F6a2XXCmFfL/yFFoIEakBQm9jNhIicxX6ZvkD05UdS9pBVG2fEm
         lu8g==
X-Forwarded-Encrypted: i=1; AL+hErH4uif4AFZpMrhyvBWfuzADWwnP7veW19EO0fygkJhWrP++SKIDT3LIxhiVl46BUPd/6CxcyqtLNmv+5dYVih3l@vger.kernel.org
X-Gm-Message-State: AB4q+uFpKr4JGs5SFnQ3DOWAQVicJYIh1z/bXI9iB2NKR7F7pDqwpamh
	3IFe67Owsx//SgGiybdfLC9XJJ3gW5oZb3cr/luNjO2hu63efi6dQu8u3M425DCg3bOV9lOLahP
	D1rgPH5z0ohjUOyDporJhbpoELWss8UU=
X-Gm-Gg: AZFdTZeZaVUOwBdU3TcIUZBzZFJNZ0QraYHUOh9wraIt29/nxBVVpag1oWE4Gq6GRtF
	HNijFXw+BTrchk/JppfpJqMeAfX2PbVj23oQPjMSgb4TNNrAeLY/3MvvZ3qXQ5+hDf9semKhjw8
	hhsZpH9h3yiGE6LNcV7FPL/BszFNRG8mOQiVA9JnujqJF/88l+mvu5cvktGA8KBQfUPNjdUm9mY
	PICk6KmZj0SEkMHE5MwY+E5KzpIiBk7GltPs2or5BZWNLkZO/q3F3qnbxWZ9JISFd4PsFA/S4lg
	qvSVWZRv1UL0qG74WGjplhl6IsQIUtwubb0axADtX+zUtv2e2KtnJvQGKYxGnQnw09bc1Z7ArAv
	RZwG0/ip/5XeFZxRIY3F0+6omosdB3m/clpyCPEUmai9Z+oOhJeVN7pcBmVgXWfxh8Lx326eB4Q
	==
X-Received: by 2002:a05:6402:2488:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ce612ece57mr3260828a12.2.1797854252948; Mon, 21 Dec 2026
 03:57:32 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260810164622.1829843-1-puranjay@kernel.org> <CANk7y0ixo5a3Vfzj_HVhVHRNce2Rsit4pP27GCtXd4jHHzmiKg@mail.gmail.com>
 <CAEf4BzapC=7YM2QLMyKKfyOWGgBTfEJmPPN8e9Jf5xT9SutBTQ@mail.gmail.com>
 <dfa8362e-0dad-4f23-9d2e-dde03cb5facc@linaro.org> <CAEf4BzZ=ahQNtA-1KdZFRONXMOEkV9Nb1OUY==JRQCarkbMM0Q@mail.gmail.com>
 <5c7f4a5f-fe5e-4367-9c60-86f1818346e8@linaro.org> <20261126180214.GB809232@e132581.arm.com>
 <9a471409-04c2-4f6e-aec9-0b23bb9b69f0@linaro.org> <20261127111128.GB861809@e132581.arm.com>
 <20261127112426.GC861809@e132581.arm.com>
In-Reply-To: <20261127112426.GC861809@e132581.arm.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 11:57:21 +0000
X-Gm-Features: Aa3M54pR-76Z5RdDw7DraGuD4p1L1TbjmqK7WvCRPT23vb1v0mHZcE6XGuN16Y4
Message-ID: <CANk7y0hknQTKYwak=nEq0SWVUHQky3hY7Bq3AyS7fD4jm7sYjA@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] arm64: Add BRBE support for bpf_get_branch_snapshot()
To: Leo Yan <leo.yan@arm.com>
Cc: James Clark <james.clark@linaro.org>, vladimir.murzin@arm.com, 
	Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>, bpf@vger.kernel.org, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Rob Herring <robh@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Shuah Khan <shuah@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Ravi Bangoria <ravi.bangoria@amd.com>, 
	Stephane Eranian <eranian@google.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:24=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Fri, Nov 27, 2026 at 11:11:28AM +0000, Leo Yan wrote:
>
> [...]
>
> > > If any sampling BRBE event gets scheduled then the snapshots just sta=
rt
> > > skipping and returning empty.
> >
> > BPF program can be attached to interrupt handlers (even it can be
> > attached to PMU interrupt handler). As you suggested, we can use per-CP=
U
> > flag to return an empty snapshot for the nested call.
>
> I should have distinguished the two cases in my previous reply.
>
> BRBE driver could return an empty snapshot if a sampling event is active
> on the CPU. In free-running mode, a nested call could do the same while
> another snapshot is in progress on that CPU.

Hi Leo, James,

Thanks for catching the PMCR_EL0.E problem, and for the free-running
idea. Not having to mask NMIs or stop the counters is much simpler,
and It removes that problem too. I'll work on it for v7.

Mark, Will, Vladimir, before I respin, could you say whether this
direction works for you?

Thanks,
Puranjay
