Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030434;
	b=mI4yyjhogWIBlJjcczecwzcJh1Q5xQpXA5sIYAeQ7aYrtA70Jrwt7jd8MRX0yN0+vFyw
	 nkFSO9iGWFvuaDmPGZzIB0Lp+RAm/8QYVJxZ7Xg5/F2+iJC9uu4/LFNCvBUHl3a+FHLNr
	 RvWX7iIrSzH7+YhvnfmsqUAZQG2/cd7scDNTaO1RrDVk8Mw/EPXJGAUO13FltpBragOh/
	 oJak1HAtgSBZXa2ao/2CCy82KMyn0Bu10a62BCwqR2no+oihvyLz32NKtCZrWvVS9SQ+H
	 fI3YktWfxymbaZ50PgLRrPQ4zw7m1BJNk7zZaPwpbimz5sGQ8VWmt/awKU5MqTb3QBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
	b=QDKGFUEHuiYlEHoL0ENQuWs+o11qN1bBVOj0ehJadmsmKGmo0MxKq6Z11hswRRGeUg1Q
	 /De2cD/CTOhEIUZHa4a334+423N1OY5/cXHckXsFhmuet9HeGEGPHuFGpJsvFRf3y32r4
	 kWjGCSGh6yzBelAgT4UtJUaC1YgygMvywBRvTr/ovGUXnimiln680oeq4kwx9zHhRuBeg
	 pEakdmpiqSj5cB2q6FdyTngtZnHWmcby1yHR1DMtzgGg8ZIGJXx9BTt2VxJDzOfKecEwV
	 /mTTXmjMc56WMwubadVWWmhjRwXc4KKf9RtPMARqg3zARd9XVIVezahhAUMj4c2ldUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkxCOGOd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CD5606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 23:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkxCOGOd
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so952264f8f.3
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 15:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030433; cv=none;
        d=google.com; s=arc-20260327;
        b=Bv06lm0qof7VvlGjL5eA0R4+pk7X1ephSzs5NDxcEultxaaFONg8K88xyG/SPi20gj
         uM8G/9vWfRp/xTTAEk7p+NwaW9enZtAxLW87aMpW5zV0SOIa4QSX6MpRXKOOkUG8C5av
         yjMgHPyYewvVEvzuoHyQHxb4/8SYuvqZURFYlLQmmQX5TfXyDDayB/DnsKan5B/YkCQo
         AkZR5o+v3x7kzmycbh3oRnM5p4N43u9qAkxb9hrfPYF1/1Y43ftOFuDV32Be31g8PK+H
         fwi5UFf/hooBhVSku6nKOZMqEPPfaOAAf/tbtV10XjXV6/vLXSZlnU2FV31B9zyFp9qC
         agBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        fh=6zuF29T443+/3belM85lD0xW14PUIifmefy+9DVkb44=;
        b=Wyg/4drlxtxTzwZCfV/cCvRDmygereHxkY2zbrjFrxr4id96mNm4AMLU0T0YeyVi8n
         tpAHikyA2IhzMVIg3RmR+nn6O8tJaRdxaLROsuJauilbqLfZDozpGEXfZ1TMiB3S39XU
         ifLm/87mjF1Ff0NUa1Hn3IPhdCmI4srRQWLEjkZuAQ3jqmemQLSRFmQnR8w7cTbFiQLM
         bnaiUwshHOkmqgGwORcth88vig8Q3SZrEMizI7vvavolUap2H2cge8Yl2D/mzOsLmwYa
         B/ceclgSAClwaMlmkacvu86/wYO3kL2rMYY8JI33IX+8HYSwgWO4iRjt03FKnXKBSGNO
         /J4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030433; x=1797635233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        b=FkxCOGOd21avqxGkMClvdyo8pjWVtfpkuGiHMN518cgRATaTyOgEbl7fkY9PGx+Q5v
         0hLgO4IJqDUCMBbRcVWOzDluklfoiH61eMuqTRlxUbuTBCVdoHl4Zj+CqthqKdvhOY60
         QxA/2NGu5Od2+xDxigjEiYYXR6jeZzS808RCkysNgkeEWcrJBlbUZh1yJSHQ6U4dp97s
         kSnleT70btv800Q6WFfTRRBAfA1/+ruxih+g1mOxUVWa6/877qogVJ6Q/JdwXm+aVJla
         RZAjHQ1Wb3CxLTlK7eekBspDO9Uko8o0IMwz+a/yFFMPQL3xUVcjfcWMcDiZG9Ue8PP4
         ZRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030433; x=1797635233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        b=Opb0l5z15DMWhNTVvuKoEfgm8sRSskMV3JZvs7Ky4eWcEm79zzq0AlPi95YRIOeaQ1
         kEINq4LXMeheeFvxfnXSCuNBv3ePzTDIMvnHM32I160Ybmo/VC4ZZColhizqOqX1psVV
         8QrJwFC1qRBdST4NhK1hBqCf3UIFKtT9F5DG+IsPP6qbGt1y1BqaMFGQ4hTgQgzxAKZk
         Aq/6+u5m9C4zKijQSp9Td3BygBvWxMF9Z2DgKgDTKg642rKXxiC855bMbZRpBivTLDdb
         UZo4JzeQ3WUlN493tMoZuuWzyMigZ6bth4amVh/ZDwyIWiWdgm4GbV6Q2WH9YGcwXnk6
         ixgA==
X-Forwarded-Encrypted: i=1; AL+hErFPQiMAo4sHsHijhx4Nj8mMXCDm4UgEhnua1aujy+ZniQ/6WsU/gNaiA/SPluQvb3mMONBduLK/jNJqowhW6Zs/@vger.kernel.org
X-Gm-Message-State: AB4q+uFqolcOqUAWgbOthlha3dHf2e7rMAUFJmegJEmY0HGgfpUJKjOR
	PjgWiKqYu7qJz5hi8HTFyILgJsp/0SzcaTbFbw8E6TlNegKCuFRBNUsYAIIsxJgkfBGuBzxunfZ
	qWUWiAFZoG2IX5q4pFiOV/QRApcuXPVk=
X-Gm-Gg: AZFdTZdd+f75ne/0YhAAmz6ZR7l5k1UIfO2enBnd9zGoEpdON9JPNXhdyJX9cQqJLyt
	Lz0/2qpZqAhxpBVjg1MUC5sXI0m0HQPQhA+6QLWbWu7QJFUo6sOvwiFJX4DDofBiWVWCs7WI72C
	xuhvmdI1MPu9Noaa9wZ0O/jx+qZ2kwQ9ZXBBQKofYlaF1NMEJQ1HXOgdzC8fDE5Yd4139zlpOb/
	nXa3Y0PzH6pc72/XbKdw4PjHKp9pZGokFZ2JVAZqEzn0qB2/G+ISzevM7RP060ctnnDSEalhOCJ
	6RMLPf/1Gi94uxJVwBKCszBFgKQake7mNftvwktKDMlXnyzSD8OcQEJJA2cIPLjm8gGzhPDJ0qp
	ZnJ/bpd4wRLE5kTKelPfRz5W2J76/7SF8GWJH4N2qmwFs3fZfnjY4dAKt2Fb2pm9aFsNZc+WMq+
	mvPAOGoY1c/WPP6FyJE/dQAgkc7ZTQACmVgbWVKt0o
X-Received: by 2002:a05:6000:490e:b0:4ce:31be:15d with SMTP id
 ffacd0b85a97d-4e33ddecd6fmr8539038f8f.11.1797030432413; Fri, 11 Dec 2026
 15:07:12 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201230247.73877-1-andrii@kernel.org> <20261201230247.73877-2-andrii@kernel.org>
 <20261203141343.GA3019743@e132581.arm.com>
In-Reply-To: <20261203141343.GA3019743@e132581.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 15:07:00 -0800
X-Gm-Features: Aa3M54oUAUgHIKX3mIZauGS0XHYedFJkPloUwbXWThFMRhXPjyIWduAxZaoVxhA
Message-ID: <CAEf4BzZw_j6eMiU57ORewuEYcyA=BSgzQM_8_t2hwg+TsBcPfg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Leo Yan <leo.yan@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-perf-users@vger.kernel.org, 
	peterz@infradead.org, jolsa@kernel.org, rostedt@goodmis.org, 
	Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:13=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address.
>
> > Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> > exceptions taken from the kernel never have (the kernel runs in EL1h,
> > or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> > to the frame record at x29 before reporting anything, so the unwind
> > starts from the LR saved there and regs->pc is not reported.
>
> I tested this patch and confirmed it fixes the issue.
>
> ...
>
> > +/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
> >  #define perf_arch_fetch_caller_regs(regs, __ip) { \
> >       (regs)->pc =3D (__ip);    \
> >       (regs)->regs[29] =3D (unsigned long) __builtin_frame_address(0); =
\
> >       (regs)->sp =3D current_stack_pointer; \
> > -     (regs)->pstate =3D PSR_MODE_EL1h; \
> > +     (regs)->pstate =3D PSR_MODE_EL1t; \
> >  }
>
> It seems to me that the issue comes from a mismatch between the IP and
> the frame pointer. Could we update the interface to pass them as a pair?
>
>   perf_arch_fetch_caller_regs(regs, caller_ip, caller_fp)
>
> I've read Will's comment on v1, so I'll wait to hear which approach he
> prefers. If go with this version, please feel free to add my test tag:
>
> Tested-by: Leo Yan <leo.yan@arm.com>
>

Thanks, Leo! Also a gentle ping to arm64 maintainers, does this look good?

> Thanks,
> Leo
