Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476400;
	b=W7UJkhnV1e1KKG8ANiHVai4ltaY96stE9Yq3EvlS1JfOKBriZ338+pGMTnzNJlDI85ov
	 q+uslCVFqRIIvWp+c+yWqpZZhemon5IxdaHlgxIztfLevHIXp/f3iFqq7oubPVFIdftCu
	 8hNcgtjxrO7ftkSuAHFZitVdmB3eFZ3G+3bWCAt10P4arH7B8mSd0FMlQO2whGs3/MMUQ
	 9I3qXg/YzRwmsZYpyHO0fOLJ3Wb409Bte34TXUiEpBP0S3JN+HtA3OxnDHGk8ylGBJ4Mm
	 h6z1GmD+BOpDUtyBUt64Mw/xg4V5dxZVJNGST26S4y1FgCAIIXUFDT7JnYd6UyJkHaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
	b=5L3RnEf4b7JmP/OM/dqbcwM65G1pdGB97gYnuzjKjM+cezydwfmh9Oz0texNGysPWEzJ
	 9PqLi6iMOJLIGkLcwleMXvDir87uqnG5G2LH5dyaylTk3P9o1hitn4JC5tXiGYUxo4O8S
	 HWJ5g3hRp5FoDQU1OxbE6KtRPBmS+XIPdi8wyDwyuy22D3R5f+Ji+B08JF5Q+Y/0b2HfR
	 YaGE3b4D6MdXVIo2K+CfLRxGG61QNbT5eo6hB3MuVrX1kZKhWt8Rz3azTo8ukwto4lBbK
	 ihgJm2RSY8VHmStlTECpOvvoB8FbEPDdyTwRH7FGNe1I1ywuv1pu90D/7q+3XwseGMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KWySf34/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E91606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 02:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KWySf34/
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56020306a65so136291cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476399; cv=none;
        d=google.com; s=arc-20260327;
        b=gg4smCnSdb2Yxe1Zc/HxaLjoL68G5LgBBXYhN/x5PM7CUsLMBVdqhh4TLZkM+jUesO
         JWFQ7j3GzMKESjSp1f4iK9iGSdE/Ig0Hi0/kjobi/8nZXEmTFrPOmplFOZTHLM6kWVqy
         35Uj/T9N1lPmgaiJSkRFQkuLUzout3VHQN65RGT8dCbzWt1j7pps+A02wteQl5IUIpLt
         RsQJnbXPz7DesWgmHtgTUPS5HWRGv+5i4Ll5TH4PUYgNdI3C7ADGDzQ8KCIvuwdjdPh8
         UT4AVxzHoLa+SLCmYhgO8oa0CHHGnt0iLzk3RgARyMM78DAvc6lWCiF9ahh89RsS/Ur9
         DR9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
        fh=+qZGbqD/sIicU6MMnpA8itLXuawAnPVv1iw0AVwr3jo=;
        b=nozugbjXXuSj5ZtpoFMgvOLXHJkFsYFMu4FUmZ8ATa/onubYJOxKkbqEoQypFY7aIB
         gjNzZU1F48NJveH9s/ST98smZ745bhC2KhhQkbqoYe9mQzFPWNl6BBJzLRMuN7KaV9De
         f++tCK9/5RGU5mBnXG2sQXdfPvGyPTV7ed8h1wD9CQ++tkmMrQlTbSx54O1sghYdTCFZ
         w+tOPClU8H0k61U0wNv1GmFG06DVKUWoka6u6Erqq63dKCJTZvosOTz0Jjlf6VvLzyJH
         VPY8CzaaYuzVsVNCogfq8Yhx+zEejDolgBQpNHSPsUcv2vULSKCbnV5vQZatuWYlS+gK
         enMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476399; x=1798081199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
        b=KWySf34/GAWuT9wbry4g4ivC4rZ5xMDamfkq+fFYdbdAADOy1ZHYdPb/dRJ3UoTacH
         paPXDKmcVqgcpPz4Z5sghM7e02lMMv1Z9OALGn2nMjVBS75sGG7zxdiWRmziiXi0YbUj
         hRm0NAZpSJ4bpQLb2RiS88Kvx5GkIXuOFD4c6e0HTbLkBFLGjU9jpsJ4QbfMeSILjY98
         X/1MshUf1jOsozTQrdZRsJcsxX6qlP+8GIuTKI05HkQ7oOlIbRNM3W42qfsRZT43BRVr
         lBbk3jq1BIUtu50cWAquEdJrTf8vi6GwHSYTqC5UdSxiCQSXiGwRN7h2MluWmPG5G5qm
         BvRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476399; x=1798081199;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
        b=hLOgaq0BZX1QNSLsPdzffDlaLEGN/FLQSN/UVhuv2B7souGVa0nuB84mhy5vSVEhkJ
         O6gV/9Km1E1rNts6PLpcnMeXKwlTkPu6Q32vdcQ0tXBkaOFP+j/XjYLYIZNZ8aZZivsZ
         BL8lsoh33q8FSkNdnXHB7zKr5DL0QMur+LwImnloaAUN9RJjopRqP8dq+1QPFyqIlHEl
         U5IKrXrlFneBGt0/5MPkFNhZ90m/Pfyi0dEnKu/eTnNAH4p/5GvG5gSD0TB5nS0V28hy
         2fqSkcGLSOAk6E7XQ5x1NJGGG8UkUOU5/+qOfLcAcKQObwFkfTLPTMh4x4XAjBJVavej
         e+pA==
X-Forwarded-Encrypted: i=1; AL+hErFY72MEGy86JpMDtfx7J88tDokh5DI1GzN60XNFn4A/LlKNTkKHCS4Vq4EWoxjT1fgpQpUG6YSG/ERt05MmhgBt@vger.kernel.org
X-Gm-Message-State: AB4q+uGiCn+SONEYdJyw6Y4v/VpiJ0UcJ6BTuWk7MA4pHnE7aFCy+743
	t30w0y8W8lNPSppsYLAFWOac0P0bKHrxipLlG5Vc7CQMm9yy9XOT6E6xs8h7BJlt74C6dM4P/LE
	+7ymOTAyAi9dBBdH7Uhp2l+D4Gud7Nd/uozTsi27k
X-Gm-Gg: AZFdTZeNW1fljn8jpT7wWjwYzJDYJT02Ie+ABdAmhN0EHxtbYh+i3TDhvALvhmJd2wJ
	ihXHpiMmXibUgF1P9rdjT/1/VCIqUB760b6IUuBGxTjJXNebumJ0LgtHCBa3A3UqAKh1IWjjVAZ
	PUqKhlSmmajsdnP6asgvGrf1dEdH+6fnqc7b8STSZRWUhDSBDIjHnVaz1WEDq/pryKWSJ2uCS1n
	i0TKEFgaTUqFJIx+6v0zu0lHaZ5ig5Ho4NDazFkwpAUzMJPG7JbfFbPeIXoghjK6PUeYTNOylxY
	517eKZevQFCVNLpHOt3BJ+oL78cWFbI2nNBuODUt9ndo5Y0YUGly5cgr8a1OtpPLkme5ka5vMB5
	BYjItA56gpP00DE0eeB6eTvIxNr383oErGQRh6fT1+AteqCoFglHMGsSo3Qo=
X-Received: by 2002:a05:622a:4d0e:b0:560:2a9c:6055 with SMTP id
 d75a77b69052e-5604a19fe13mr6527881cf.5.1797476398325; Wed, 16 Dec 2026
 18:59:58 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-12-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-12-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 18:59:46 -0800
X-Gm-Features: Aa3M54rhR39XDY_jKhMuriQDvvCDTeV2IRz-Pj7VJLYKegXCVpZAdWs6jwXQNUA
Message-ID: <CAP-5=fWCyJ8biyKr9ss3z28mTfZrNMc_AKz4=ECb-M9XQ0-yJA@mail.gmail.com>
Subject: Re: [PATCH v7 11/29] perf dso: Track DSO data status per binary type
 using bitmasks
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
> Currently struct dso_data stores a single int status field across the
> DSO.  When tracking open/error status independently per enum
> dso_binary_type, a single field can conflate failures on one binary type
> (e.g., runtime binary) with another (e.g., debuginfo or symtab).
>
> Replace dso_data->status with u32 status_ok and status_error bitmasks
> indexed by enum dso_binary_type, updated with __ATOMIC_RELAXED atomic
> bit operations in dso_data__set_status() and read locklessly in
> dso__data_status().  Remove the redundant upfront status checks in
> dso__data_read_offset() and dso__data_write_cache_offs(), checking
> per-type status inside data_read_write_offset() and dso__data_get_fd()
> after resolving the binary type instead.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 90 +++++++++++++++++++++++++++++--------------
>  tools/perf/util/dso.h |  3 +-
>  2 files changed, 64 insertions(+), 29 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 47a8182ce26268fa..749eebfb09943d69 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1000,6 +1000,36 @@ enum dso_binary_type dso__find_binary_type(struct =
dso *dso)
>         return ret;
>  }
>
> +static void dso_data__set_status(struct dso *dso, enum dso_binary_type t=
ype,
> +                                enum dso_data_status status)
> +{
> +       u32 bit;
> +
> +       _Static_assert(DSO_BINARY_TYPE__NOT_FOUND < 32,
> +                      "DSO binary types must fit in 32-bit status masks"=
);
> +
> +       if ((unsigned int)type >=3D 32)
> +               return;
> +
> +       bit =3D 1U << type;
> +       if (status =3D=3D DSO_DATA_STATUS_ERROR) {
> +               __atomic_fetch_or(&dso__data(dso)->status_error, bit,
> +                                 __ATOMIC_RELAXED);

Rather than the compiler reserved versions of atomics can we use stdatomic.=
h?

Thanks,
Ian

> +               __atomic_fetch_and(&dso__data(dso)->status_ok, ~bit,
> +                                  __ATOMIC_RELAXED);
> +       } else if (status =3D=3D DSO_DATA_STATUS_OK) {
> +               __atomic_fetch_or(&dso__data(dso)->status_ok, bit,
> +                                 __ATOMIC_RELAXED);
> +               __atomic_fetch_and(&dso__data(dso)->status_error, ~bit,
> +                                  __ATOMIC_RELAXED);
> +       } else {
> +               __atomic_fetch_and(&dso__data(dso)->status_ok, ~bit,
> +                                  __ATOMIC_RELAXED);
> +               __atomic_fetch_and(&dso__data(dso)->status_error, ~bit,
> +                                  __ATOMIC_RELAXED);
> +       }
> +}
> +
>  static void try_to_open_dso(struct dso *dso, struct machine *machine,
>                             enum dso_binary_type type)
>         __must_hold(&dso__data_open_lock)
> @@ -1010,11 +1040,9 @@ static void try_to_open_dso(struct dso *dso, struc=
t machine *machine,
>                 return;
>
>         dso_data->fd =3D open_dso(dso, machine, type);
> -
> -       if (dso_data->fd >=3D 0)
> -               dso_data->status =3D DSO_DATA_STATUS_OK;
> -       else
> -               dso_data->status =3D DSO_DATA_STATUS_ERROR;
> +       dso_data__set_status(dso, type,
> +                            dso_data->fd >=3D 0 ? DSO_DATA_STATUS_OK :
> +                                                DSO_DATA_STATUS_ERROR);
>  }
>
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __mayb=
e_unused)
> @@ -1042,10 +1070,9 @@ bool dso__data_get_fd(struct dso *dso, struct mach=
ine *machine, int *fd)
>         enum dso_binary_type type;
>
>         *fd =3D -1;
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> -               return false;
> -
>         type =3D dso__find_binary_type(dso);
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +               return false;
>
>         mutex_lock(&dso__data_open_lock);
>
> @@ -1077,13 +1104,24 @@ bool dso__data_status_seen(struct dso *dso, enum =
dso_data_status_seen by)
>  }
>
>  enum dso_data_status dso__data_status(struct dso *dso,
> -                                     enum dso_binary_type type __maybe_u=
nused)
> +                                     enum dso_binary_type type)
>  {
> -       return dso__data(dso)->status;
> +       u32 bit;
> +
> +       if ((unsigned int)type >=3D 32)
> +               return DSO_DATA_STATUS_UNKNOWN;
> +
> +       bit =3D 1U << type;
> +       if (__atomic_load_n(&dso__data(dso)->status_error, __ATOMIC_RELAX=
ED) & bit)
> +               return DSO_DATA_STATUS_ERROR;
> +       if (__atomic_load_n(&dso__data(dso)->status_ok, __ATOMIC_RELAXED)=
 & bit)
> +               return DSO_DATA_STATUS_OK;
> +       return DSO_DATA_STATUS_UNKNOWN;
>  }
>
>  #ifdef HAVE_LIBBPF_SUPPORT
> -static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
> +static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
> +                       u64 offset, char *data)
>  {
>         struct bpf_prog_info_node *node;
>         ssize_t size =3D DSO__DATA_CACHE_SIZE;
> @@ -1093,13 +1131,13 @@ static ssize_t bpf_read(struct dso *dso, u64 offs=
et, char *data)
>
>         node =3D perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_=
prog->id);
>         if (!node || !node->info_linear) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 return -1;
>         }
>
>         /* jited_prog_insns is only valid if bpil_offs_to_addr() converte=
d it */
>         if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))=
) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 return -1;
>         }
>
> @@ -1114,14 +1152,14 @@ static ssize_t bpf_read(struct dso *dso, u64 offs=
et, char *data)
>         return size;
>  }
>
> -static int bpf_size(struct dso *dso)
> +static int bpf_size(struct dso *dso, enum dso_binary_type type)
>  {
>         struct bpf_prog_info_node *node;
>         struct dso_bpf_prog *dso_bpf_prog =3D dso__bpf_prog(dso);
>
>         node =3D perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_=
prog->id);
>         if (!node || !node->info_linear) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 return -1;
>         }
>
> @@ -1251,7 +1289,7 @@ static ssize_t file_read(struct dso *dso, struct ma=
chine *machine,
>         try_to_open_dso(dso, machine, type);
>
>         if (dso__data(dso)->fd < 0) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 ret =3D dso__data(dso)->fd;
>                 goto out;
>         }
> @@ -1278,7 +1316,7 @@ static struct dso_cache *dso_cache__populate(struct=
 dso *dso,
>         }
>  #ifdef HAVE_LIBBPF_SUPPORT
>         if (type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> -               *ret =3D bpf_read(dso, cache_offset, cache->data);
> +               *ret =3D bpf_read(dso, type, cache_offset, cache->data);
>         else
>  #endif
>         if (type =3D=3D DSO_BINARY_TYPE__OOL)
> @@ -1379,7 +1417,7 @@ static int file_size(struct dso *dso, struct machin=
e *machine,
>         try_to_open_dso(dso, machine, type);
>
>         if (dso__data(dso)->fd < 0) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 ret =3D dso__data(dso)->fd;
>                 goto out;
>         }
> @@ -1387,7 +1425,7 @@ static int file_size(struct dso *dso, struct machin=
e *machine,
>         if (fstat(dso__data(dso)->fd, &st) < 0) {
>                 ret =3D -errno;
>                 pr_err("dso cache fstat failed: %m\n");
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 goto out;
>         }
>         dso__data(dso)->file_size =3D st.st_size;
> @@ -1403,11 +1441,11 @@ static int __dso__data_file_size(struct dso *dso,=
 struct machine *machine,
>         if (dso__data(dso)->file_size)
>                 return 0;
>
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return -1;
>  #ifdef HAVE_LIBBPF_SUPPORT
>         if (type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> -               return bpf_size(dso);
> +               return bpf_size(dso, type);
>  #endif
>         return file_size(dso, machine, type);
>  }
> @@ -1438,6 +1476,9 @@ static ssize_t data_read_write_offset(struct dso *d=
so, struct machine *machine,
>                                       enum dso_binary_type type, u64 offs=
et,
>                                       u8 *data, ssize_t size, bool out)
>  {
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +               return -1;
> +
>         if (__dso__data_file_size(dso, machine, type))
>                 return -1;
>
> @@ -1465,9 +1506,6 @@ static ssize_t data_read_write_offset(struct dso *d=
so, struct machine *machine,
>  ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
>                               u64 offset, u8 *data, ssize_t size)
>  {
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> -               return -1;
> -
>         return data_read_write_offset(dso, machine, dso__find_binary_type=
(dso),
>                                       offset, data, size, true);
>  }
> @@ -1657,9 +1695,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso,=
 struct machine *machine,
>  {
>         u8 *data =3D (u8 *)data_in; /* cast away const to use same fns fo=
r r/w */
>
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> -               return -1;
> -
>         return data_read_write_offset(dso, machine, dso__find_binary_type=
(dso),
>                                       offset, data, size, false);
>  }
> @@ -1948,7 +1983,6 @@ struct dso *dso__new_id(const char *name, const str=
uct dso_id *id)
>                 init_rwsem(&data->lock);
>                 data->cache =3D RB_ROOT;
>                 data->fd =3D -1;
> -               data->status =3D DSO_DATA_STATUS_UNKNOWN;
>                 INIT_LIST_HEAD(&data->open_entry);
>         }
>         return res;
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index a46e7ae4cc204df4..d0b86793a9fb795e 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -308,8 +308,9 @@ struct dso_data {
>         struct rb_root   cache;
>         struct list_head open_entry;
>         int              fd;
> -       int              status;
>         u32              status_seen;
> +       u32              status_ok;
> +       u32              status_error;
>         u64              file_size;
>  #ifdef HAVE_LIBUNWIND_SUPPORT
>         u64              elf_base_addr;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
