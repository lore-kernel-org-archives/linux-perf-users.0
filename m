Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487205;
	b=K5MqgbIKJaEx46g9q/IMxw6Tsr7U9+RBr2R5ajrlsbW6cpcc2zyJePfFUXa0g5Ccetoa
	 ovO3eCG2ndrIOUyJDIqHwd8NpALnx4Ma5whdtA43pMoijEuI/8LyXDki1FeUEWztXac16
	 a1XKQF/Yq96hL57TwcO1mNY73bZ21IkQFmVX+V/wGsriIv5NOLYkFmPiYUhnCgQOrj/tM
	 jhT3dVS6K9lPU70F14cuqsdfSlJMwu9Rv2iyBYU63HxhIzUsDDIleoY3t3fgjZyEucevB
	 8vHbPx+33Ggyt9jUAlYIWEUF5xGRzT677YBBypQxw8o3yUzVr4PTuZQoGlpz+GESotw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
	b=V5dkC9A44UBtoJFmGztFsTglAVSX6qjVUdzLnmI+45H6Lb/psKhfxoJzw+mJamrbafAX
	 A1OLd1HMWXgugHnxuaLGXycK7/tFc1+UyzXP1wNZKJTTEPf5RwB3xRNf7P6qvH5GsB3K2
	 /pDxCdf8E4+ijYxf2XIn7C1h6/UfCcGuZfAcIFAsFWMPgHLwTzE6K9iHoPCetilO1mBsI
	 L63XdNyTfGjoMqEqepZy5+dMeH0GfraG3XFz6PPg2EvvfRUjq88yoMB+X2C+tjvkQCO2T
	 vGcDQYzuYQp3mt0vh2GhMd3WlMhcSPIHU2EIUzzbRj5W1QQhx0fw6GbZGy9XH5aIs5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719D2606A326
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 06:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719D2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-54492d8a988so203181cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=Ccuz7MMJ/t/rZWvqDZtgq40k02di/Ingp9XaZxlNhcvTfaapQnOSxjmekmR5Wbvw2l
         ZCtWph64tLxUXI16jnaEopxYdE/AA0dYMbOF7KwbPJOSln7SzXVI5IpzUjgVNq3OlI0O
         H0FuQ1BzwT/CkTNtqzknVbleEIfoU7+DBqi1ATdTTD/SC73a6jQ8wQ0hSJdwLW8GuKTd
         YEJydI88tMpf390saKLNZuH4m4e1bXLuM2vhO5jkMxehDfoz9y9bF2TotoE4Xc7HPQYo
         B6dcwTEyai5xofk6OTZDaPFz811SVMWl8ECqfiY4qzXeEGdDOEiKqBzp15XFENm6Gqcw
         lqRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=WedPcw5jpHCCwOQBdmwfKQycfFYosRlt7F1/brNtsT4=;
        b=E2mJXlybMIx1ecJ12/+VIiwW1x910E0bpEDpSGjOTMFQ25H1kijN2rbzv3TREPganq
         wJNSZ7JMqX6FbBrT14IEzigtq9GA1/gY6PAHuLzm1k7j2UMZ7fDLIsxJv10kaJlD79nK
         vJgjuNgmYis8WW5r6zEE/zxlgNQCb1gSK8S6kSYZCwVSZOVuCatFzYtbUi7xRjPC7qfg
         PRFyXLMASVZE0mtm6wQCJ1Bmhyv/g0/j17hWr4H6IQWA+dZfh9W25XlL0dNTVJ1e41KD
         HJ8iqow+WVeFmt0TyiQNzM0lwC3rHrCq7ZECrqks8+DQYWxdHCOygLYBpHl/Dl18824h
         WyVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=n+jPJRJb5qw+IFVyyNJwGypjHAeGLIECx/fW1mDG+hw3KWA0EPO4YKb2GO8bzFCysJ
         9ejFmQY5E8MIzX0Wh28nUB+lHozPY9hJPsilWjNOqZmI0HgZ7b4rKNMcEG5S294jus71
         /rVBMRkHXf2/tvkZH8iytS3pf+gIxrLfshBLcWkXxcRIBbqns88Snhi6/7mHYwDAR3Cl
         EotqGkkAZq8MAtU7DGnYD/MXr6kotPDjdmMelYAGXXEVYS57NyCsZu3Apj/3zx/KxgCu
         XX/s8VxXTm1MTPayM4SWh/FeZa7kJGzZ5P+yC0FkGtlFh8erV5LNQRY+jenq3ZOzuxeL
         wTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=AGmRA3UdPrh3aA7TtsQ5tTeyfQcoI8s5R6Qh4AxbcCJ5EraSsmjmXTk7MzRXkprwDG
         qfuThvBiU0q/VpmD9XuNJT74jBZwqmJxF9/HwWy+yVTwEOaFimzd0gEEiRm52eKZKOcu
         sYVfz8dmae4kveMaJLkjCk38igw6fBEDXXGJ2m2iCXncAkovQxlF0C3CuGWqSsWJQCk/
         bdXnE2GLA1a4jUF10O4Gcdby9Vh4xiQ51iS7720usR0tVoiHuSkx34rEcoN7jfeGwx/f
         eHOvIjh3sojy6GaXIHmS0mZxhdHhMf2lXLbFIwaKkaEcshyZRax8NGGWZ0tx+xlKtA94
         cN8w==
X-Forwarded-Encrypted: i=1; AL+hErGjU+w+5xDoHhUPKbo4I5Y36epAgHM1DnZmo6EDAbT2IuMISkhJmfdx9BJ28r0dqgx1v3gyytppyBo/xhRCqmci@vger.kernel.org
X-Gm-Message-State: AB4q+uHb5ZU7AKGojZ3vFj//sA/xwREU7h7a5cjkj+ceFExtU71xPzbm
	dMqH42wQndIcFJiGBwM1rjUfSxi3Ks3FTYY+pYOscXwtjkmd3Rgiypdyh2SI+NeUYpDcfpUrjES
	sxmU4hF7K3s+CQBrsBWeUZKZDl70oOEfCuONoXFXW
X-Gm-Gg: AZFdTZe8HPoPtORpNtYM7uLd023e51sdqcXhAutoNBBEAhpk+aXMIE4I57qCE5320lM
	+Rmth/x70+ZzofOVaH7NqaBaPgFTv2m/7X7stj8MkWqqnPSOQ4WnKVomLwdFRUE0p3311MrP9JC
	wDsqTk3LFLU/jId46WhFswkT9M2uJR//rR9JX4hOFrV92DGMiZ7hj+fINWupsWRSBl6U4Fape5v
	UW45A4fjvICoc2JcfjEcTdPJslY7jRjNfFl5Zr+XEOo0bHhJxWg1i/8KtRQOtiQdf1esAiksK43
	LlRP+rDlwIRaEzRFay5MHnesRvO7muwqekf0ALRj3nmlR4rh6YKre2Ql0pBTdV5IyS9oouyp/u5
	chLOB6nffZLDYY3+lXBlI41R/H9+sSoYaB7vIWyxRj46yaGN/mwuaxK+Rvg==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
