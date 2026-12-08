Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755497;
	b=MMh4bgXcJkaICNushO9RQZkhrdBIsC5vbU1BWDYLITYZyNkhhVY96G6UqyN25WWll/uY
	 ke0N5vtNebmaNWZHdMmPTY1YyFYt2Cf6S8s7uYAGo3c+ensLbRQ3CnfFigP5Z3CNR4Q6A
	 m5ih0s8k8sry9BBqC5D1f4mnrnmWtehE2TBUF+Cjsg38hzM9ynsj5iyvZR23ZjbQFE6em
	 tvZHDIudYwKpqPYKySgkmClMfhyv42HV+AvwkoKjatE2w3WrQm2HlYMpkGbCT96EoU/JV
	 FPyUJfwzuoG5jZv8iuJe3kSP5cMsbEf6UEkhqYugeLQAz0tCxa6lJI84+KN3culSA8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
	b=aqETunxXfbSIVzUmkdgJJinjCCOmJz0xgS0PkN7NyfiB9fSS/f8lCebwj9X94dPQQSnl
	 hKo3S3RrY8T5NuoKk67b7hfcrdOlJhH2UF2OKGhR0gvT5a/Dtz873sP+AI1fzjurqpEM5
	 7WSJhRRYtHjszp7BjMfu6aDi+1lfSG8WxYye7KMTDVG0aaFDiM6+bpA/e/L5Lj+d3StFq
	 yWMuP33ACKKQFqPqUtN15jLpbN/tyTA/Z8gC4+uuXerl4DXTaoDvxxEkpNJa0NutVvBrD
	 xTzHiq1CnU2Sy7z3P78V0IbWoILuGwH10TaAyPY9AVR4syrR9fxsYzc2zQqiE2X5Fag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHHm3a+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE167606A330
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 18:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE167606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHHm3a+t
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so24711cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 10:44:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796755496; cv=none;
        d=google.com; s=arc-20260327;
        b=H+OUvCcrWmHBD8VJIeW0GYEzuBllYYIPTmlb4lexi0jUVWnWLf+QJq/nolecDBqcLE
         Irv9KzbPYuuYY0u6D7ppDUzx4CZOYk80Vtd4uug3xpdbSi1v5/IYXKwcPHgSrCAcRFh+
         lVSSM+3LyuhDZxrgwSo1bjUVoQpc5TyrGwYUXwIXYdrTpXDoCoPBsGz6CYFY2FKhyWy7
         SO8LVNCxfD9kTITluch+HK/VpTedwpH3WPwVU8IVMi+U/P9eOefINt/ubHRJVh+oxwTy
         P+GwsTiufIdD6igj/kXo+ObO+R4dOdgbQdyn/IWnRM2VOPt0DlYiR8FjqLMhK5YmxfCh
         ljKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
        fh=R0cZmk/aq9JmyZrc4Ul1vl7MryAsmfV7GeAaCTu1Voc=;
        b=IB9P2CLw7Tat/BJZ9oxaXNdw7zcr6dNX0jG4PWPoy7wTQKQ88Py7CSMHeUMw3aAP+1
         gF50dIhtd8G7Xih3KFLfewUj/M0pjhLh8JGyhGvsUD5thJCWnVU2OAmDjTsSPX3wE2GN
         qWrP6TC2ePA73MFkR+0nRdtoPl6BbyfifS1O6BLonVcMRQyPW8xtHd0po/rMesdYb4Ed
         WpBzNCe1wCvjUytwbvmQs7l8Vjken9LWmXXfMKfBIvFwD1bfgTtNW6Zirlrh+QpcheR2
         qCFnVYA/RrRzmvwEw4pWfUVDh6S5h9GJRWfybyusNX1TNq3VDlS2KcAp8jYPtL6sLXSG
         uAFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796755496; x=1797360296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
        b=oHHm3a+tlKSLFsLUVEQOKEzz/ER9Cpu2rPkGLZIWph/GFlodMBYSy/a/0xdBsH+5Ld
         tlFSWSEG/BF9GIvxBJgAiQR3oYMaqoDr9gBpxIqKYaNvN0XUVChFQ2Ja9ozwWgcSqIGY
         p6jpw0HaYFub/I1b641ZvRHuUyndbnuV2HWh8kQAsJtjyB6ukSCCFwUg9dqxTPHzlqeT
         IiycwflUZFgCdbtgvLROx5X1ZtXtglxIhX/s1EhJiKi77O91Fg4832/nJdhZLw7XbYY6
         JBDavnu7WYelHQQCySvs/kgp95ZUthJlJqrnSfo38Vl86+b9HaC+JT7r7KZ6OGfywzS1
         8l5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755496; x=1797360296;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dsXMxLVeMNsE10sW91tUluvSd/QBlRdaZHmUTTMVMxA=;
        b=Uzj6fQu8VnnKDnVDdI6nWuEi1vIDAEcDy46oH2dnFOqwvsT5cQuceShuK2ooztBx6z
         +Z6CvvMps9DAcltFVAFBNfGyLs0oUGP7hKe4QTsuP6BVLOLTi8xkU1tzu7uhZbnMhcQF
         aXcLOSPzP+4TDj+h/5TGvgqmU0UgAV0VvRiVpaYUK0ld/TLJFBETsBcLnVZchhCL+dG+
         1L6gofnjAPN7eP5h/d+rjUtrzfnXOOG6NprvGlO0ZzDHoYO5RfTWSTLWnvsK1t10h5yw
         dvIVrRijN1ot0OcLuul+8oux6I5yGGZuPSEz0Ckh6e+mEnfqmzeSWdAZ54fABVhdFuq1
         JXfw==
X-Forwarded-Encrypted: i=1; AL+hErFeepVcFRe47eWWe1pdxneGfLfNs55oiZTE5Mjoj7hL0lZAMoxP65hXYwIKIyF9pq+G70GpNL9zBdBbYQPvA8I+@vger.kernel.org
X-Gm-Message-State: APuU4Z+YyQBobFz1QmgvIjd1HWjRtQTX1fIaUCs0BMOcC+cNGV+OgIO3
	errMsNdsw+q8vNx2PgKgRJmwE+XeD/TGlS+krab8NLD6tgKfZ9mGJwc73f2cVrN82eNLQN+cDJt
	00f6mh3+Q3qnJDsYM1XzFDWvmFbP7Dz61qROaeuX9
X-Gm-Gg: AZFdTZc/cjWQtCmWNMC0D4epY5dHPSeKg/Db4ZpjRCmO9CFJlwmfufkKLl07ZNHmfRv
	Cq74HJFmr8aZPLyeGSS+xFdEDB8bKI9lgg+XBOSnsaqroWvfVEkGVaPEUksrrjyx7EXRbxOCl1I
	VjhhvXdjaF/O42+Wd7s6JuKMXbvqnqKYEG+xFgmhlKmopNl7R/dTb1El0KAN3XYT+tZ2KdUHfwP
	a1dtX3Gz7mo4Lphao3XiggZDdsNpWCRyu3zgA6khrYHMea+cVOJCfNmy6Uhf+JDj/1g+Ivq+lte
	XpeXw8Cdv+1J7uLiVba9XY51o3Bo1udnWvxlDzArb7pDcEEt2rnB95B677ArpVGXUcEHQICikfU
	bNoXyvbDBgpBe4n++EgKAt+k5nCn1BnZ8kJS3T8HmUGtL0h+pkpbrpojdd6Y//R/0JuZm5TnOMo
	C0eVwrROw4EQ9xoFdgL7+Q1+IduVNlCYrJkg==
X-Received: by 2002:a05:622a:5e14:b0:55e:6ee6:d0da with SMTP id
 d75a77b69052e-55e7d3d8550mr383391cf.20.1796755495043; Tue, 08 Dec 2026
 10:44:55 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207161601.1483420-1-lalitmaganti@gmail.com> <20261207161601.1483420-2-lalitmaganti@gmail.com>
In-Reply-To: <20261207161601.1483420-2-lalitmaganti@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 10:44:43 -0800
X-Gm-Features: Aa3M54rhWAwb3hw9VvR7BBQ50TcAQa5QY-OJD9qQbLFkeu7u0qX4Lq8Mzt3TX5Q
Message-ID: <CAP-5=fU2BAc1ArpQMyknudBb4b0UeJRL9sOy6Tf0H3rAMB5JSw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] perf python: Add is_kernel attribute to callchain_node
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: acme@kernel.org, namhyung@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, peterz@infradead.org, mingo@redhat.com, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Lalit Maganti <lalitmaganti@gmail.co=
m> wrote:
>
> Scripts that convert callchains to other formats often need to know
> whether a frame is in the kernel. A callchain_node only has the DSO
> name, so gecko.py guesses from names like "kallsyms", "/vmlinux" and
> ".ko", which misses kernel DSOs named anything else.
>
> Add an "is_kernel" attribute that is true when the frame's DSO is a
> host or guest kernel DSO.
>
> Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks!
Ian

> ---
>  tools/perf/python/perf.pyi | 1 +
>  tools/perf/util/python.c   | 9 +++++++++
>  2 files changed, 10 insertions(+)
>
> diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
> index 525d34ed08dc..a206501c85d2 100644
> --- a/tools/perf/python/perf.pyi
> +++ b/tools/perf/python/perf.pyi
> @@ -354,6 +354,7 @@ class callchain_node:
>      symbol: str
>      dso: str
>      sym_offset: Optional[int]
> +    is_kernel: bool
>
>  class callchain:
>      """Sequence of callchain frames."""
> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index abb34776bb83..2a9eb3fccb40 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c
> @@ -988,11 +988,20 @@ static PyObject *pyrf_callchain_node__get_sym_offse=
t(struct pyrf_callchain_node
>         return PyLong_FromUnsignedLongLong(addr - pnode->ds.sym->start);
>  }
>
> +static PyObject *pyrf_callchain_node__get_is_kernel(struct pyrf_callchai=
n_node *pnode,
> +                                                   void *closure __maybe=
_unused)
> +{
> +       struct dso *dso =3D pnode->ds.dso ?: (pnode->map ? map__dso(pnode=
->map) : NULL);
> +
> +       return PyBool_FromLong(dso && dso__kernel(dso) !=3D DSO_SPACE__US=
ER);
> +}
> +
>  static PyGetSetDef pyrf_callchain_node__getset[] =3D {
>         { .name =3D "ip",         .get =3D (getter)pyrf_callchain_node__g=
et_ip, },
>         { .name =3D "symbol",     .get =3D (getter)pyrf_callchain_node__g=
et_symbol, },
>         { .name =3D "dso",        .get =3D (getter)pyrf_callchain_node__g=
et_dso, },
>         { .name =3D "sym_offset", .get =3D (getter)pyrf_callchain_node__g=
et_sym_offset, },
> +       { .name =3D "is_kernel",  .get =3D (getter)pyrf_callchain_node__g=
et_is_kernel, },
>         { .name =3D NULL, },
>  };
>
> --
> 2.56.1
>
