Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478709;
	b=yvgRzvniiaoRddueRMrzags85owwB6SnEpdiX8TkqO9yQwM8FTivW8N7d0hEkPw6TT5R
	 K70zx+igEVdSD2spfkpHliGL0FrzIKDVSW+cq8CliyvOKxsCIxLqf4S4R+L2kjg2Xmq0M
	 zmgYOpn9GRIaTtisybOHUCkaHvXZBVNu5Ob9Z7daQuP6MRnINA6HPHz1rTkQBhy2C9XYu
	 EkV1K9v2jzDlRdBTT1/25fTFpd5y63naNIZtlXQvtgrBmnjVctRccM08/+sSCsqSXmnsl
	 /vLLYODvpHGYmtgwqcGzCd1PEOtMiKGWLF4ahCxHz+gD57GI5UqxySCl7yT5T9MmsGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
	b=dvXfZBy0QKIz/09Pjy9YvozWHqYfUJa/EZG3pKs6gutF5V+5RuQ/gCsXJD+lHAfUn1EF
	 hIw4O0R0Akso3gXwxaDa0cNkjBt+Gi0yOImCq/O5l/ezSrir/A3rzw3fZWKGYvx/EXNgN
	 +n5/9ph/+nRLweMB+WUGOx65ndUfyCrDA5Qkpwc1PigaWKXdLm774FbSqa5IBru0Ec0ws
	 qzGtujEtOOFgleBAIe+eUCLu1olFJocnfeDkFpUUqwsZN5V7bXdnNe+VmaD7LGZYBUcVO
	 wFzWKlBop2OA/bzkK9AwTi6xqEAEGYIcpEAhdA5ZZHKg3prIoHjlMWgK+COSImaKZQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StIkRnH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66091606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66091606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=StIkRnH5
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so182951cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:38:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478707; cv=none;
        d=google.com; s=arc-20260327;
        b=ZrdcJRYXRrA6g+J6JgXNJiSvo9qFVBGX5TCmgu+EQ1cRHEjbyRADB9moc7n9U+ftdE
         C5ePzerWpzaUZd3AXZTvUE2KJE5e6exOangPT3spZgYx1hO5UmKgt2BAM1Kp+KXPxJ2Z
         QEfVCiPWg34T67s3OaDseFgg8NG772cCL2EZJ+PV4FbAOECrXZsVFvlcieR/lIHw/J4K
         /Xh4bMycCRtihrKY+aG5WCJLE6gc4OST4hqdwWWHiWc08uDS1Aed9KYU5FZzeHNhpEQX
         WInaW1L/ZGk3iGyYrFvREbEX86wT91QTDrvjae6FidDP3Iz1YbCyrbyt633rf6ryRwRI
         NrYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
        fh=0c5i1h5c8+KhTMxaNUVvwMXTiFaPjHrwP7J3OITorjw=;
        b=sDOebB4C4zZh0PNXV7Ok6XHd3LriVuMiXkstvgoi4RiGAqWtdxnSZks68Ax00mmMZ1
         dJwi4stSDgLayCPBDHoJg6RKBkZa7h5WGknmPOeqrJ85lNtdLZIz9b5dHKjM7LhZv8XK
         pkQjz7g22te9xJfyEdpqPpkNp8TmjWafXdVEdQaUyQUFZyM6yIQhGb9FjCLCeY1BR437
         OhDYN+C9qvDtw9S8o1Q9VTIrSCO5351DoA8n3YGnI6KX2FyrDqF6Z7r7/aTAFhjZ2Xhw
         uILu5X55vGv3VVVoT8dw9vGtS7kq1MLPyQBl2JB2DBrthiLHlm6tWmwCTTczo6tduzLm
         W7Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478707; x=1798083507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
        b=StIkRnH5zsWbR5xQRDwqnvkOVH7M00gcDqyhiCGrNboqU6/FYWEVGkZDPlB3C442qK
         TQSsrCgWiVxbSEJRIUu6NPCNu53pk1pNGJ3+Ei8DxDYVfhHXSo55VJefkxg/hXMGZxCC
         QWP5HQvWekPJ7wQPfKaNGobE/S+TkqDlxChy5MQjBrR/cKWPXF3PTLCEX9jUl2Tt5HFx
         j6fD2gWalFseseSUeskKk+D+biAGium7LreZk/nPBwgvCmAaAlfbPPY1aJ2o39s2W5ds
         DMLTx9QoMB0VfI5t2zGafwk3x7sqTm+C0oJ2yKAwH/J+LoVFD+u9h3XiuCU97c+QqTG3
         TbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478707; x=1798083507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKLxhxMwF1mHmeD96Q7ALfB2xDqOxKK3Gv3ZrT/CrAo=;
        b=pnDWUQJv+FszU2nRixUxMX+da6Gd7YKqluvagRmDdy8fhU385yPO2xLKXYh4qez2Cx
         Hx8YUPpM3raLM2ug7FrONdIDv+ILLImJf2cT9Tyue7EglfgHButpOOWyLXgefuAjHO6J
         9R5zJgoPghoullWtv6hJCxGm66RK2l78Tawkfa9O2WgAToA/32ISejty2yTo9RD8sBTF
         JkkUqzESC+fKP05MkC05TKkKSjq+J5ThRHTsrXPb4XKog0XS2hvqNtlOZMewC4gpw27r
         NLkcgsWLV17ZzVq11DBFysKf1/zhRhm7eVMhPw1r5lQg6uHEwpfGs2gRMYZvqKbkcSei
         OO1w==
X-Forwarded-Encrypted: i=1; AL+hErEjqxgMedDk8L/jGESp07UBNdL6uxmdvg8XygKO7sQ+myOS+e8PPJNL7yVbeRf8Yvgd1lc1sQldtwlSED2AsiXI@vger.kernel.org
X-Gm-Message-State: AB4q+uHJvX2eK+snTJxOJDn0Xkzge24FjM7246N0TSCXAE+1OHBANvqW
	WgH7lyiZgCEXjWZyTXfTctukQu9fOF9aKI0La98LigZBm1qs8lPeZsHpH/M3wwQvCoiEAXyJ/xu
	wIKtq4geefnDVoDTwfuhKjtG37UajcR/EbR//Z+IO
X-Gm-Gg: AZFdTZdfWaWjlzW/AQAGm4LfpT1jT7xcFOJ8qcAXjhrEtejebKB700SgdLaHV/zkJt5
	FF5ffIjmqyCxbGvft0gH2EkfGKKX8D0/8hOoq7TGKJsVUBJG63Yj1Ht/tLNdqvH7IIePdmm704b
	x6BExt/NmuT3I5XzC8jpCj41hW2gyclFPStzeBun9TGenQHmn2YkWXby+etoEI7a0wEg4+mwmi5
	6Gq1ERW998VNaQiYvh0x/bqvcCsov1cqDiN2z3Hn28W+Qv93eyl9IXRGqyLDZMnj4W5Dngcvm8D
	V2eTuyHjhfF/AdCvbuHbW+AADlRezWgMX3YhA+RrMue+yu+pFc3m+0jb1XDxzOnTAgQxB0s/3yp
	rVFUybJzIwul/ynILr2+P2MaI89yiXszKlhqGsiQo5iKzh4CKsqaPmeamTdzBr5B9pCftgm1auR
	gQ8uU=
X-Received: by 2002:a05:622a:4d0f:b0:55e:36eb:dfb1 with SMTP id
 d75a77b69052e-5604af66539mr4988521cf.27.1797478706628; Wed, 16 Dec 2026
 19:38:26 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-16-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-16-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:38:15 -0800
X-Gm-Features: Aa3M54rnmULt6c5iL9OD4tp91suugGOcSYrRLIju2EEsJavmgOitvrt9z40J6go
Message-ID: <CAP-5=fWbhxE8KTbEFsVetNf892pwWqBpow9UNzFh0fi42Uzm3g@mail.gmail.com>
Subject: Re: [PATCH v7 15/29] perf dso: Pass binary type to dso__data_size()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Add an enum dso_binary_type parameter to dso__data_size() instead of
> assuming dso__find_binary_type(dso), and update existing callers.
>
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/auxtrace.c | 2 +-
>  tools/perf/util/dso.c      | 7 ++++---
>  tools/perf/util/dso.h      | 3 ++-
>  tools/perf/util/intel-pt.c | 2 +-
>  4 files changed, 8 insertions(+), 6 deletions(-)
>
> diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
> index a5d87ff05c065db7..cc8a30f69d6029c2 100644
> --- a/tools/perf/util/auxtrace.c
> +++ b/tools/perf/util/auxtrace.c
> @@ -2962,7 +2962,7 @@ static int find_dso_sym(struct dso *dso, const char=
 *sym_name, u64 *start,
>
>  static int addr_filter__entire_dso(struct addr_filter *filt, struct dso =
*dso)
>  {
> -       off_t size =3D dso__data_size(dso, NULL);
> +       off_t size =3D dso__data_size(dso, NULL, dso__find_binary_type(ds=
o));
>
>         if (size < 0) {
>                 pr_err("Failed to determine filter for %s\nCannot determi=
ne file size.\n",
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index beba06b1ed4a3983..546999993b057d28 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1625,16 +1625,17 @@ int dso__data_set_file_size(struct dso *dso, enum=
 dso_binary_type type,
>   * dso__data_size - Return dso data size
>   * @dso: dso object
>   * @machine: machine object
> + * @type: binary type of DSO data file
>   *
>   * Return: dso data size
>   */
> -off_t dso__data_size(struct dso *dso, struct machine *machine)
> +off_t dso__data_size(struct dso *dso, struct machine *machine,
> +                    enum dso_binary_type type)
>  {
>         struct dso_data_entry *entry;
>         u64 size;
>
> -       if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso=
),
> -                                 &entry, &size))
> +       if (__dso__data_file_size(dso, machine, type, &entry, &size))
>                 return -1;
>
>         /* For now just estimate dso data size is close to file size */
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index dce71154b9ef01d9..011b2d80b5239d34 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -947,7 +947,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&ds=
o__data_open_lock);
>  void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lo=
ck);
>
>  int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, =
u64 size);
> -off_t dso__data_size(struct dso *dso, struct machine *machine);
> +off_t dso__data_size(struct dso *dso, struct machine *machine,
> +                    enum dso_binary_type type);
>  ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
>                               u64 offset, u8 *data, ssize_t size);
>  uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, ui=
nt32_t *e_flags,
> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index 95769d0fc8e5afb4..3791ce5ec23dc464 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -585,7 +585,7 @@ static unsigned int intel_pt_cache_size(struct dso *d=
so,
>  {
>         off_t size;
>
> -       size =3D dso__data_size(dso, machine);
> +       size =3D dso__data_size(dso, machine, dso__find_binary_type(dso))=
;

So I assume the way this is going is that eventually
dso__find_binary_type will go away so that you can get different types
of binary depending on your need say annotating code, or reading debug
info. It would be nice if the commit message could cover this as
otherwise it just likes the change is trying to make encapsulation
worse.

Thanks,
Ian

>         size /=3D intel_pt_cache_divisor();
>         if (size < 1000)
>                 return 10;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
