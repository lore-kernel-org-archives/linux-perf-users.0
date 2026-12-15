Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797323707;
	b=WyPcC2+hmdCUTZB54w/P4dhnCI15IaXi4dCcJSZbAJdQeGZ2A/240KnUgEF7BB4u3MIR
	 7DYt3pb46JLJFfJ0ICkHOd9gDe/F/RJuawp3iLBsA22sPePQWAV5nsvT5+cmf7CaPLb/R
	 NwvlXWHHq1iDsLJovIkxnvSY/Ty5/X4PBAU09F5WHX4t1zN7hVE52TDwVZmD99E+Agaq0
	 KE2Y8yEOjmRpFXtaJs5Ba/Fd/9ZliAxNfe1pqx9v3mRagR2FeZMLIdxwmhvRiX5u8HNAu
	 F8qc7i/HIF/Petb+m5wvat03pMG2KinwY3RDVRAsQYtwcBZJSFL4xSDSo4N1ZW0DAig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
	b=o0I5Ka0Zz56r8k6cd5+VAKPOcPzuTYTg9CxSKknKCGoDUHhxqlD6jvay86HD3uRgLWYx
	 KOh6QeQOuwuPr/wwMYiY6XITSBS3MAjqVItGzzQLrAcUefsNW3HsiT+zAcSdo/rcu3B/J
	 NC6rLkcxRqfbYBQMLqD+0SiL3yHWaEmBNqGK0CKCUECbBbqLlMufIBaudkO9gESiRqj3z
	 ajfPLH0v5cM9he/UhfCSaTB84/JXVIjHyTzwtnVk7Xd/lk90tICbWk0voEF/BuvAGaejx
	 P/NRTaWMPibAsjQc+XSDzEK2Rgni5wCgus5rvyhYvQzb53hKQwmBG6moK6Kg/acbiVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtcqDVTi;
	arc=fail smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B5C606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtcqDVTi
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4c685c751so4266447b3.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:35:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797323706; cv=none;
        d=google.com; s=arc-20260327;
        b=c6jbd4F+cUR6GpnMfBkvA6KxonF54gPkxbKVDD8mYkFjyfQs0+TNCNnCxkgtDvFFfF
         yeknI7zqjAiECzvD5doApV28ru26s0Nahf2Vz7HAoIvQbxu9DiQVpFFpH45cL3pcOWW4
         jfVflT/PDmcyfJlW0UrjWtw+j71a1SpQh0TzPMa4cQuzrpgTG6UWd9CFLu9wTWotjW33
         SxcXFuPzG5kqqIcy7P9+xy4cV5mGJiaUBB/9AoK5UfcpV1Bee4ZPZ0TNIZP5zE0LD5Re
         dxOo1j8EI+hw0bXmXvkwNvJuRVz2768UcA6UOZeja134CJUoTx0XyKzaYS3nksg/IErK
         gDPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
        fh=kcPvEKMiBQxCejP8zGYzV6QanJnrZiMfBiELUbWjpxk=;
        b=sbVUwW9UPxlcJuSjgqHpWO7Rju3SoU9KzgEkrCB/wcOPCAz/JorVXtl+CeARh9n8yb
         C0A7DLCqX5OeL8aiimuDSIRK4TW1a5WUX3mltohC+Q946QC5qv40eRzOi2AgJcXAA+i9
         oRm/FJHndcINcF0bpaY60gsTXDotNyB4bDIjjfJ8439IhfJs0+l33f97ywatAmYLDBNQ
         l6r4gtRhkTCvE/RCbIwJrZcHIV+KvmPWS1bwKSTGflolw89ZoMjZKl6gM/KVQl1xSm8K
         N9/hE7UoR4r36K7nrIr3+G/C27ApvyZHwYPFKe+Z51rLOf8DBnB015vtDAhurI73f6hy
         Y4Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323706; x=1797928506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
        b=XtcqDVTi3JHS0ztcCwsSOOiJpWSPHvi5jVioTzkT7MvpSH9k24IZT3a7TrNkxQVJl5
         ShMN+mpHduYKNZZhDFOiGL6VdhaIb16Zx63WsQwGIqisInk00C92qbDHXw/ipDkDzIwU
         E19Zj5LIBLNrW04nrkbA9wEF7s86F4EcvXyk/fnqxzl1x11lo4qmA86va9NNFk20viLj
         WvZTwFxMS2jbsZrEykUlq2vqPPSQhidMutnHzPdbxWPS+Nj/8gGwNtiWPMqdWSkQ34/T
         N8Zl4UIT9LXHcJ9bXnyj0NhAYrxY7OwPRuqB4Hb4DQXancGB1IkWU4WYjjHByrUrFPxd
         y2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323706; x=1797928506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
        b=nvy7F6OIUOCAhv/0R8kKh87tdKgeiWtCYWW1xH3gzB0nLjlN6CjumZhYDUQg4394SH
         Ot1A4ot0NJul+b75A6x7eVEvJ+huwUvNOf1Ea5CbeWU4lXbjfZgXkWzBEGM6jR50PlVf
         bYETkUfpunqJ+yc6sYwfcMOqY5GjophOBToB0XctgMPQLwkcNBO5qD8XViM/LtOnwpUZ
         8VDTWHyzqzKSaSZ1Wz68EnOU01lQK0JzcqjQ31o4gwssEaT8GIVtoxueuqJZ2+qKj62U
         pU+gKeZsswpT31YvQqdMk5KYWDE9KIPtJFo6k6GBmB/v6eU2LJx7PbRutMqTE0GPPPhR
         aH4A==
X-Forwarded-Encrypted: i=1; AL+hErEI3UeApGu8Way4soDPOIKjB28APya93SeZhc0QoV9oT7+DZBcvnBZU/DoE2SpI2+DpvJsAWXTFmVALUI83nAJ9@vger.kernel.org
X-Gm-Message-State: AB4q+uHHppFMzU6WtzZ0sBENEGV9u6b2VygwJ1hqhY6Yco9DyPrUNaTt
	Z7YgcBAUXIVdZUKcvpYhqyhOziCzab5PG9txX+HIitiaeTOMYn3bld1A6xhwDMaDAkoySNUmqPh
	n8FUY8AVt4qcrkYNbVaqdXplNeet9+QlntDj+
X-Gm-Gg: AZFdTZcLtMeBvlAXq18VMAvnq4uHqoAPrVZz+rLakdw5APtqeGCgi4kxH5j4ZOx/vEe
	hLpHCLiVc8bYU6sImZU/JzLgNICyw2JbIuUt8wA3UGCRTppZR+Mg7ChxgNSMsY9h4FRUzoub4iY
	Nr19V+pzgQKt8SXE1FXmqQsJgUxljMv7alEFtOL+i3zxM2AE9GL4gxiO40ml78cmVF0p7lAZ3MK
	Ies9yIWvGtm0jKEbpyqYAu2JJM8rep4263meOSjrVcRtadZMzFKd/Fu91SxzntfYA3Dr20Fl5re
	igOkk0camQGGVcbC+bG7+tXuxRqaB6DNunAEb9H36G+hP3HonbaDXzTRQP/Xd2HWb28wKIb4SGB
	QxVnyF8gOqUpEfOj7tQa3E0u30Oe0aiLmc+teeKpOoPgv/RShKper3qy1Iw==
X-Received: by 2002:a05:690c:dc7:b0:8b3:47ec:b20a with SMTP id
 00721157ae682-8b77767425emr43038427b3.43.1797323706510; Tue, 15 Dec 2026
 00:35:06 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL57YxZDQFH4cuv+dRbWwN5rv9K-45XbaznSQTQd9xBZLP9Dew@mail.gmail.com>
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com>
 <axPJa1vWTn0MDFPd@google.com> <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
 <axkBxY4hKwrm6-TQ@google.com> <CAL57YxYsV+23Fw6vOZ+XXWv34z0c_pgqwGO4x4KD5V41Ma6KPQ@mail.gmail.com>
 <ax8pu90R-gKlIFhX@google.com>
In-Reply-To: <ax8pu90R-gKlIFhX@google.com>
From: Tabby <nyanpasu256@gmail.com>
Date: Tue, 15 Dec 2026 00:34:54 -0800
X-Gm-Features: Aa3M54rehtYx_-XQeo6xtFfy8tLhKIaWNeD-FbktTe8Ow7cUuqnKTG68A-2tSyE
Message-ID: <CAL57Yxb=qgbNEGP=okBdcPa90eRu5aTeafzYvPQcZLXxV63EDQ@mail.gmail.com>
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf report/script`?
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:26=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
> > I just tried `samply import` and Firefox Profiler, took a closer look
> > at the "Call Tree" tab instead of "Stack Chart", and found that Samply
> > resolves not only symbols, but *filenames* (eg.
> > `/usr/src/debug/ncurses/ncurses/ncurses/../ncurses/./base/lib_getch.c`,
> > including the rather messy path operators). I'm not sure how it
> > achieves this.
>
> You can use `perf script -F +srcline`.

It seems to error out when not using `--call-graph dwarf`:

    Display of source line number requested but sample IP is not
    selected. Hence, no address to lookup the source line number.

In DWARF mode it *works* but Firefox Profiler doesn't properly parse
filenames in the script .txt file. Oh well.

> I think we can try the retaddr - 1 for inlining.  Can you please test
> the below patch on top of the perf-tools-next?
>
> Thanks,
> Namhyung

It appears to fix the specific case of htop's false stack frames, but
does not fix [unknown]. I do not know if it's generally correct. Also
is `retaddr - 1` actually correct in cases of, say, {multi-byte
function call instructions, fake stack frames below main with return
address eg. exit+0, where exit-1 isn't the right function}? (Perhaps
multi-byte call instruction tearing is acceptable if you just aim to
be within *range* of a function, not at a legal instruction.)

Not sure how Samply and friends unwind the stack in this case.
