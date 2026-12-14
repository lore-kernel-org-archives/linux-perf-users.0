Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255166;
	b=eJBHZeDSMXFvBm2Nbms60+SAqUttJFnMGgWjXXjqRufz5zQFBd3Lw48i/1So+CZi9+9+
	 i7L6mISXy2mXPSjLl1Nylh41rkzR92994EkvgdEAfIypmxw4l+VqyL8kC9kIA2tYmr67p
	 z9t0Wn8Ht/uoSsZ404saA02t8r6ymHas91pPhVc5ZtDqBBAz1U9n9L54lULcm4V+nJErF
	 Au+8W3BQA144V8eJVEK3RWmkzMYRad/8Aw//rIvLJUW7jQFU8hNpeIciXBbHdcEITmJl+
	 9BLBLR3w37R8Y0ccmT8EJU/NzCR1RDqU7L7Ncl7bRXFjECY1NDTDGp949qNCp0xkhXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
	b=PEtPoFnp1GfCDhFcher+qJF8scqIqCslo6d2owPNezPbU1qFgoFQl2QGLuqpRxiWfcGT
	 cGsPpqypoNIUnpGuBo8BKDN00vP6n9baulaWLMZd/6PX5TQ9unSwlr5CblaT9O+pJAuTN
	 5zLaxAFaHbglypBSRpU4DbBxJOD4CHFB4mgZ2N2KKvR3zdfRVfdiWg+Ur4i5SKvAVEIwx
	 Gzonnsjxu/yBi3rIIfSeN+8LoObmrGz/j+u+E/9rKLtXgJqAi5HgoHQCcafkBOT+iev5h
	 dfTGbR4gtL/oBK7ux903/3r1dkzx4TRm/3a3ITlqkAlCUnUP+WB5/o+54MFUgLv8llw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ivSR0inu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BD0606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BD0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ivSR0inu
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b76e3c8cso1584614a34.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255165; cv=none;
        d=google.com; s=arc-20260327;
        b=WIqpDeEJ2ClTrNLiNyvzJ07Rsn/PfhNr4umQj4QvnM9tXDQPUWWKPHDafqqr0gJxJP
         Ht7rt5oGudKY8co2qSbi9wUkepEedMmWT5z+6yO2Ek73aRmKm/1ojE3sSyQcAxdorIko
         1z3g5HWpRS2cm7jAanTbOlcJCQRrpF1QV9++lcfXw7qyoKb7i8SQmqhAQOdf4AtaDiwt
         /kXn8YQwb95WUjNqpxTl8zOOyMLq+2yxBlk5x8vrVz5zZRch64LRFW7Gohm0i6T1YX4a
         kjCKTc/GVc5aA7J0kCn8Sw+/vniXQz6/qXUjqy1voOW7OD8K98NE08GGRm+ZIDTLd5rp
         FpSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        fh=1CsMxq/yK5FRGnr+Ntnai5LQ9UdOeJsl+kGaVslDPPM=;
        b=lTJquc9ewEwYcyx5sNrG2A8UQeGaHrxVaVkCS9AwDBLsrnb3c/2PxvY+TjLb7AAhgL
         10jtfIvswX8TJ20610/WP/Ynnox1B8yt2t3zF7Orc0X66DDQPDSphM4CFjNQCGmIv89E
         d3H4aS7EYydu4DfKwemkolAyAjPiBBmK++L6cR29i639ho9LEeFlwH5FyEneyqFGl5vU
         AYYRJJLCzMoPfxgVhq0vvBCNrMF41a2D8YR9UilZIUNxHhhuJ7IUHooJ/9pUStOqxRDV
         d/VDUYzEeXFuL+xrdv3fn4lvz7Y9g7m/hNCG3HA552BpY7zDKoGt4c/XnbZFUv7ho98F
         laSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797255165; x=1797859965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=ivSR0inu7LGOzC+YRyNnddVIUy9q0WsyF9A0xRtA9u+/TIty0NQ+EBxaEKUz3+gUtI
         4IriEYIipRU6rmsjzKgNQsNgNZrLbtHe/ATSouSLFIIunskkSFJhoaLTeVtxJNG9M+mS
         aT6C9vCgfd6hvgRBPXCzIZKdAf5uUMZuYJVCFwqBdbWOMKSTTBft80gFs5H0N14c/m3c
         UrfjAD4x24s3gbObDBtAIf7DxkOWCZudyPm8hti0Ew+M3brxFKD8ECZt0dlhXMIL1T0S
         ysBGgcvg+8OwoZ1YWW7D6fAVaXXqOUpITY/lnxarXX8PU+ulW77qhmzWGxrZx24crc5q
         048Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255165; x=1797859965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=Ee72wMzOuY5b3xIJ44Mxl1c7hABh7DB/qDF7VXKG8/Z2AszIpfWWccMwNTpOkWg8UB
         Z6RoRuwfvxhsjo2I4rLjmYJVBGJPhcXESG+1LyO9HnhNlPg0qhZ/nhEoO1hPieauv4Bv
         rRVVpTn3b6IwMFHSKbRqBqDZKBlT056XqHKRLgeeKVVQ30kHURUqxkH0c5fxJL62pI6U
         oyXV5fHMok6YyzVHML/SS8NaKHBS00RmcrLVyBtO5gDJIdanIiAfuasMV+2Wdc8vCb/5
         KwiBpfwf2ocmiZRxRntUhUBTFJl2e36sD+0vaLHqKmCq55JI2sLQSuEZmDRx0mLWAln/
         8jzg==
X-Forwarded-Encrypted: i=1; AL+hErH8Ol3nNw4VH/oxjlwW/zBP9XfZOI2pEZLAW5SHgt/uPY49tJFckMZtlsT0QXBIIHJop3sDb3QHROegisNlApS9@vger.kernel.org
X-Gm-Message-State: APuU4Z/mRc6YjfvTllrcCQd79sdtqvtTj/j/G9x67V9GqGlnk2TVlXHR
	lZmBx+QN+Vj4CZQfEkVc+2A30ZxeLzkLNrClJNetk5huVZp49KOc7ei+njnrrk7AT0MExkfL9uu
	VqBHlG1x/4eMhF6URx023u1BXIlr5oUs7/2lz9p0yLQ==
X-Gm-Gg: AZFdTZe1i/zyYu2fhuKOOMx3WkmDhhflj/qxDoSFvODKplIawlH5yJQV88I9Suj/1/b
	lShx0Yhn7i+r69Uh1TKYNeMlMiN0nFyeEHES38ZrsJ+7AWVUNkgPdGsF8qLJIe5+JhzEKoSTx+z
	qjMUaf8cz76bUoZCAKmw54Rkafkn4CJnGG/3L80QksdLAWUpgx/3x7U/OfB8E6iT7iN4KPcHGif
	Ytj+mlA37tHXcNpHzGYZcOHtVOk/UThDmROpKkuNUBoRaXad9PbqNDBJWGo9her4SPNoFasKza5
	JlSfzgt62vL6e07CzyDQfY4R5oix7AlJ7i2vOQUDalq3Dpo9JQzOTJr3jUXlHY38076TlG8XE6w
	PDE0lQzAgU1N1qQ5JJnQEqlSybf0WX63mDiqb/0P3b8UufAXWjysFoZw++XJp
X-Received: by 2002:a05:6830:4120:b0:864:49c0:eaab with SMTP id
 46e09a7af769-8646f5983c0mr7759950a34.4.1797255164578; Mon, 14 Dec 2026
 05:32:44 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev> <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
In-Reply-To: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 14 Dec 2026 21:32:33 +0800
X-Gm-Features: Aa3M54qRtLYA--2w0y-EBC9oXKoU8tEGHCXNGTWCLI8krHQRPmmu6B_ZPdPFoA0
Message-ID: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: Atish Patra <atish.patra@linux.dev>
Cc: Paul Walmsley <pjw@kernel.org>, patchwork-bot+linux-riscv@kernel.org, 
	linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
	anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Mon, Dec 14, 2026 at 5:24=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/11/26 7:40 PM, Paul Walmsley wrote:
> > Hi Atish,
> >
> > On Fri, 11 Dec 2026, Atish Patra wrote:
> >
> >> Hi Paul,
> >> I have sent a v10 based on riscv/for-next that you can apply directly =
after
> >> dropping the existing patches.
> >> If it is too much hassle, please let me know. I can send the fix commi=
ts for
> >> appropriate original commits that
> >> you can squash as well. Please let me know whatever you prefer.
> >>
> >> Thanks for rebase and queuing the patches!
> > Thank you for updating the series so quickly.  I went ahead and replace=
d
> > the rebased v9 with your v10 in riscv/for-next.
> >
> Thanks. Sashiko found couple of minor regression against mainline this ti=
me
> due to previous rebase errors. I will send a separate fix for that. If
> you can squash
> it, that would be great.
>
> The other sashiko review comment/proposed fixes are new corner case bugs
> that I will
> send a separate series that can be merged later.
>

Thanks for the update and for working on the fixes.

Sashiko review:
https://sashiko.dev/#/patchset/20261211-counter_delegation-v10-0-f1cf3eba83=
ab%40meta.com

Some of these are real functional issues, including:

- Patches 6/10 and 8/10: with perf_user_access=3D2, a cycles event can be
assigned to hpmcounter3 and advertised as readable from userspace,
but reading it causes SIGILL.

...

Personally, I'd suggest sending a v11 incorporating the functional
fixes along with the rebase corrections, so the complete series can
be reviewed and tested together before it is sent upstream.

Thanks,
Yunhui


>
> > - Paul
>
