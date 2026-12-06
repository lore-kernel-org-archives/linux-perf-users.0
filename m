Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596920;
	b=sgxubfepyvHDGeT5A+yeoUD1ziPjyJCFa1MU4lKoQTXIncP13zo7DQVDYw+VACqIE6ls
	 UTaXwMYxJMRGiA9XN24nDodlxYB+6DRnm8R4tXUyyOlvyJgJVrcbKMwKz49yDgLyhobA4
	 0TCOpQveyFZ9F7gGc7BbuLKXl/GuQ1ZxSs3sfqh5ODXZc0AAq+op8V2nlFasHtruQ6uf0
	 Ybr6onpgHSBy3zBstUueoTTbRfgTJ4b/ygbKVNvohS1LEkAlV5MzatoigTHDyU0NbXi5d
	 0pkCx8855BnVyNIAqgUrAjhgeiv8GESoa2hfjOAadq0CALEoetTihu9R1GNnOICfFOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
	b=wntzrxINUxZK54W/YaY8JxQ9yZciOcMP5IVJwtRsDvGd7NU9amGmW+8IshfzDpA3eohC
	 y5ecBJ+kgj1b15bSMKZ+awRSABa4BaYuF1ewzUogy2v4SoXPpv3CQF5+tRbaWCDT6TeZJ
	 OQQVw1J1g3It/49LzHn/8neXB4JBZvOQYnX/lVjBpOgmQPlUZb9YfKc5E46hE6VWQfT6U
	 PqsDTVIF8MuPDiwfV/jXcfjon7/bW1ZyXK7hxTT4PhBnq/915zqzPo6POCgqeS0urBelC
	 CUYUsDc6ObdGBWx22K7NgY+HV2nvymC9c/INlsn9nklzZ3Cx9N6/YVGeLnjqWbPdb9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGb78Bzl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4F0606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 22:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGb78Bzl
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-677bc4704cbso2716229d50.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 14:41:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596919; cv=none;
        d=google.com; s=arc-20260327;
        b=cH5rimIzXp2yNloWB+aL7FRu80GtN49yiNaSHcsGB1QgRAU0V/HCcYNzBHChQblGsm
         FWHDj5hjTz9otoaDZc8RDmqREJVD8et2CMxU88Glc8bs0zfC11q3odbRY9B1rPAm06E+
         5uglAmqySqcWkt6p10sz7LHICwmeonBF5O/g5byNEg7kZeyBs91MzPidJ1P2NcFnCNAA
         JW0SjSqAYJr6IUIMilXaAfhiCclHiiltp2C50GFyVfJyRmOTYyzEzlbfrjG8sDJcB7MM
         CKe86kLJhIVtCGBNYlC3dEHuKFBVGj/1+j2IWLxdrni/iiUyuN2aZabDnfNo+3CWTw6Z
         AD9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
        fh=hKnQ5EXjRm1BT3HVuXZVDEqEWgoxWFo1yfMQ4PdHQu4=;
        b=nRVpjB+MXHbidovc14utFMPStKBagHfVe9gwfY5XRHfWD9C8J6kHLZSAuhzQ+bZkKt
         xw9SX1k/5huef+7T5NxFMu+KUHY482kwTRVsO2/DPoOSdmkGWvAtouQ2zvpl6hoC0huc
         emb3cbxV0wrdbvfECwseIDM3AM+d4RfLrm+DvCWAa5aGrI4eb0V8vJEIhb1BrspFQO5+
         U5n6AxvtzZ6EsCfC4pj2tmRt9qGw4+0bZhy4itOhkwWwvnQOHWT8YxQsld0fsJcPdglW
         gwC4i3PfYbRgbMTJ15cuefMoMRoumn9oxfE9VVUW5BmrpVBY5ZcOhCIhSe2yEGeibtso
         0jiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596919; x=1797201719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
        b=fGb78BzlfykuBbReO3CFogM3MWqbjtCTeD32WBf8TtUg9unWy7WZpCFvWsf69/nEut
         7bdbxX0TEYVBYETdPoAi9HYUc3SBhv4orqmiW/ZC2EDMcANXTnlzttDIWbsZmGMBK4qY
         eouFLR6hS/A9QqvUW3WrVw/QlBWGu22z6LcMuzvnhrh12h+7duMYZCnB6/cy/dhfGMVk
         JH47gKN3h2Owaew8gTCvjaySmFAbW7+3zsQ1Vl7l1ZJYt9oDj8goK65pBC0ira98H+Us
         maZgIu4TMMn8xRyto+MRl0Jjg27A7GnvKqzdHngOBh3kZbm9O2vjS/SxD1kXDk1e5MqR
         3VSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596919; x=1797201719;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3JfIgdwTeNi2gQBaMiLt655t0GgklIVk7PtPTGUvKA=;
        b=2GhsG49l90qQ/EFAwAJT2fDgR8joGjQjGOs9l32tfjzNj3B1nCYmfXWXVZ4RAykZYr
         zmP+p2qz7EnDyryQdF3S8L/UCSQ+iahmXYHdPBIbBfsDINXDMkPXR99/KwxCZWKdPxXH
         LqT6+HVGjOCT0UKSSuebiNF+4yXnuxHEZtNU3npOsEcVcSwzPWMr8vc+V6O7bTlsbHdF
         +1AnRbKL6u8uJtE4lORzygAuxQjeMhAj7Y+r57zy8EHQMq+WNZ3PZInDyB5KfVNJjqRr
         eIVs5nfGKv4jPTsEt23ev4CMwYKcJvDGcbLLhehzvyVZFsxokfmzCvxf2T8VZtkuLYpi
         m+aA==
X-Forwarded-Encrypted: i=1; AL+hErHTNeO2wiRvo1OGwhDE0Iu4v8isTJXgy5PSspMgle3rwhCyqTSnWfzfZrVXjh797o2C51lPGw7NVCvBNwUxgwGM@vger.kernel.org
X-Gm-Message-State: AB4q+uGXiFucaI3Z1VgpkyljcheMEUeJjvRn/Rq2SWE6ulquihXw1NQg
	oMONAmc88Wa//bgdlMDI7Lvpky3KMKlkTPQWl+2c/F0+laHKEvHhlAAi1zgtUSAxDal2SLNJt7w
	4cLSTYRUpDC7sdh6ikmUJxO1KHjh+ewQ=
X-Gm-Gg: AZFdTZdN+3C19vwVoIf2sF3/xMklFVGYjg/KaCgrBCGT1APKVM4sj5Hzjag5haWjmTz
	UHEFB+z+WC0K9Y7UrfGx8ifTLebI2wqX53ETlN1yUPnF230kvhvg2Rx+9nIO89UGjVah+X67yAc
	urPWpbb1q39lwojAF/icro6AEP21j/ZxYp7PWhJeJf3s7zMKRbcvmA2VUlnoyit4Jk8E04qwQn7
	umyU31COqYoZqMR7PRskI/7r/wyvOBG2PdNbwDToeTYRqb+6Oe1cv7ziJ/qbPzmErSwkfLLkgdm
	iA8n/Ndow+iujlMaPmCUeOsY5JzvzVAAe887IlkFnPs1uPMyOSHtLQaZdGMiMyNQ0yRw4zsHrRc
	0xRp0wyB4rAnr6nQ7OzGUWVJiLS545jVfNHBAHQ==
X-Received: by 2002:a05:690e:419a:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-67f724690d7mr2351433d50.127.1796596918972; Sun, 06 Dec 2026
 14:41:58 -0800 (PST)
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
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com> <axPJa1vWTn0MDFPd@google.com>
In-Reply-To: <axPJa1vWTn0MDFPd@google.com>
From: Tabby <nyanpasu256@gmail.com>
Date: Sun, 6 Dec 2026 14:41:48 -0800
X-Gm-Features: Aa3M54r5sN2K6XkhIy6TgZuvI1vOBVHt3gxf50an5Y3NqpglLEz2vHvMXhc2V3Y
Message-ID: <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf report/script`?
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Not directly related, but `perf record --off-cpu -g` followed by `perf
script` outputs indirect samples at time 2^64. These resolve *all*
stack frames as [unknown] ([unknown]) (missing both symbol and
object), including the same address as `55b121bb0075 _start+0x25
(/usr/bin/htop)` which is resolved normally in all `cpu/cycles/P` and
direct offcpu-time samples. I wonder if `perf script` won't resolve
symbols at a timestamp the object has already been unloaded from
memory.

On Sat, Dec 5, 2026 at 12:21=E2=80=AFAM Namhyung Kim <namhyung@kernel.org> =
wrote:
> IIUC you used frame-pointer based callchains then debug info won't help
> the unwinding itself (it's already done in the kernel) but perf may add
> inlined functions in the middle using the debug info.
>
> I don't know what samply does but I guess it reads samples from the data
> file.  Then it's strange it sees different call stacks.

I could look into Samply and perf report/script's stack resolution
using a LLM (don't have the energy to do it by hand). Would you be
able to make use of any findings (to justify the resources spent)?

> >
> > Kernel: 7.3.5-arch1-1 (64-bit)
>
> Can you please share your perf version as well?  Is it the same when you
> run the latest version (in perf-tools-next)?

I'm currently running `perf version 7.3.7-1` after a system update,
but I booted with kernel 7.3.5-1 and don't know what userspace I
performed testing on..

I haven't really worked on perf-tools-next before. Looking at
https://perfwiki.github.io/main/development/, cloning
https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git,
it seems the HEAD branch is master which is 6 months old. I'll be
checking out perf-tools-next instead.

After installing `perf-tools-next` userspace on commit
0c5b14dd4501568d92fe5b61402f2f4b7089f35c (on top of kernel
v7.3.7-arch1) and rebooting, I get somewhat different results:

- _start >__libc_start_main > call_init (inlined) >
__libc_start_call_main (well this is one more function resolved than
before)

-> CommandLine_run > Platform_done (inlined) > LibSensors_cleanup
(inlined): The inlined stack frames do not exist in the source code
text.

-> ScreenManager_run > wgetch > [unknown] > __poll > syscall_cancel >
internal_syscall_cancel: The same unresolved stack frames.
