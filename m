Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477830;
	b=4MCWW01yZHOCmRPVZtujTA1fvrhbmi03HTYiVbp5hE6q13zCc7jl0YlIZMN7RCwHfYf3
	 RGkkcdXMnkOj1UvbIKPkBsBIuJvWks9g9Za8PBY15xrGJ4SZrbu9aoTrnjaTStsbZq8nE
	 DicCuzutnjwE40J2Ma8nWv1pdjInCkbSN7EyUTdtexo1GWNTtjf6XmcYq5usVFx9YyPz/
	 4SxJ+sitZAt3lG8L0PBznuEUiIGnlSVDYLdWvx9iYCUmb1R8CzphnWcziou26w17fyNET
	 6txDrQt46SUL9AF1GiuXypuEBm6v06sodwPWAptJr3cNGdYBqwbbMgculBIx/8OwEQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
	b=QrhO6bVJSJGcKZgIPC4zuhVwdwyECTGdYKnwCCjFOjVerrxv6dFqv6EKXHFvPtOpr40O
	 B4LvuIY3r6pneFLwFiXgO1tVkGfheSIi3h1g2p9BLImz0HvLsC40od2iRAJEslGw4AJ0A
	 nobOVQnhX5x+Ja1pP4+lqrXYAWVk1QVcTkzrJa30sc1McvpLzvP9gLf1rFKt9wxB3v3JS
	 RA1o1SI+pi71wqlZXgAFRTvQ39G3mwZuRn76x4VUMZjjA4pFWalKvmuOfnrW3zaxDZshD
	 oHmLtBKW9y3svjl0pMyBLMymOYli+mIfmw8qDMozXRcNftoXEEsmmxZdqtgUzHOyasw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sw+8yK4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA04C606A324
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA04C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sw+8yK4m
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54492d8a988so179131cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477829; cv=none;
        d=google.com; s=arc-20260327;
        b=DDNZ5SmteBHK4YEQzcch2pj7gGZpSR0pE21H5ZcUlgRtPRKnxLHmdRZaaiLyaxjSlU
         GNofI43KO/S6y4Q2AbEk/4ZRbKn6AAVk2YivPrTnz9tPWJ++WU4CRhtc4PISP1eEWtOF
         UnZP4/p9mHdnoFNePyOOQayDkhijJzbIyM/kQSQN0xVr/gE4tyENkFbScFkzgMkF5QeI
         fvVk06CeYD4jnCbSEJOS5IGWXBqIG1mV/hwEUwzM9vXi8lK8PMka+/DTuM+CHjCAQRKz
         0aWQKJ0dy9UH3z4UGZeU5ScyjbtYjRVA6H/mjeavD2QpBrPu5EVubkLPa7K7Opbd/tKo
         DntA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
        fh=UkAiY4rKNjryA8QDP6IPepGN+yPsYKGRjm2ncdLal54=;
        b=MzPM/ETOkM+tBccotCSzndIhAUGrGoF5I+PW72GoM4tKg/bgUNxxBIZ99p+PHCOqs/
         CoYN6s1eM8GJ5BygMJWRxSrNAejrulDMzMACZiLu1A8C8mPFef2MzkoQMOGZvfGyWNaN
         TzLrCuLyp+g6Wmv70Dvaudnj6tGfupaCCi23MqKpH5/y3d2RHz6+dHo5fd01XH2lgnJw
         frJs4k02mppNTPfvfv+y50k/Qj+YrJ2mwn0dmmrfMutrfhPMjJsQGr0BJZquND7frcVU
         oB5pvGwklqqplpJfzK7vbCGxLzExgYDILQ4mJspDN5s/3NCvDKDWAS4tvyKTJYgRUGuz
         uXOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797477829; x=1798082629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
        b=Sw+8yK4mXJvRB32kAWLZwFDbs7SbFiuiuRHNuBzIrn2uiu0ZQU9gFlx1emYYs1FnG0
         qVC5xsQckfI0LNX/W3HLvv2EUOGRT9ysxvaJqOeQL9eHOPDW/g5YFG/jztVcDN3vxmY4
         lE5rJyFuNloiWLlW6UICMF/wI9Mj7Gnm+wa1e4CLY3Om1ZUd9sOOGHtaYrZ3M0qBdKW6
         fZIHFvFpNPtziiLwTnaYcvNgvfVPuEvd7MUvzWz8kX+NR/eTK77CUK9TePRa1VWqW99H
         nLTXcBVwg5nPDjdwfOmJ3IMWBs2aN/dQmsIFOnukypElht4ACWshUlcwOx3r+83Eo4pQ
         Vp5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477829; x=1798082629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
        b=ROxWtkFVZNsKivIR0/m1h0lbBw/evKeFSgBZinLDaHtZrP7IS/YIVxVNsAoPTCqlj0
         KroZnPWjcNCKeFTD0IcF5B/XeJnHFzlgNMAV6tbDvEUsoxMzhA+ewDsidnZibL6q2uwv
         iMYLyNnCMs0zZ2PS7Egbl4VWZptrJvSVBCsBQKsXlcUOx9gzuidxBrhm/LsVdviPFEuG
         EqOhoblPxLNfSyofxCdYelMsAvsyA6M1S6l6KVCkRb2P+8dwDx9Uu2uXExeqOSEfp3pe
         0b9bTzv2RtYTL2xgGuabXQLCQOS/spe24r9zZQsPvzfQnzC45UuZMvk/JFb+/RbbtNFs
         fHXA==
X-Forwarded-Encrypted: i=1; AL+hErGhwTsDzsTHqNNbpSef3roeHp07IbJS/z6ZF0NozSSe+D5p27w5uXKBN0gfFCUKn7suG2M82/CLdNQQQtxxE6Mw@vger.kernel.org
X-Gm-Message-State: AB4q+uHMVypt8A5AIXkG6Bt8hrIDzfD+1NrJdIjIx9+JCMf9UWqG8OpX
	jdnQrTsw5lZcoKeW7tbnhuMkkObCbd5iPv1gz4grou79kIddt/ZiQZ+tTGoRDiCzM8sekXAJc9+
	l79tv9ZuHOGLYEECCvlOsYcpsalg+WIW6OMoH//Jf
X-Gm-Gg: AZFdTZf0Y6Al4GLYy67a4GKxhR+cFaBXvUPgzsaDBz3bLT/MR9uJLc/lkR74/Unfe+q
	swysbngRWS/dMMDJ64c+O6Wd6g7fn79PpeOvWCux8UtP933w7pq1mXc/rWov5RUI7Q1H8r2sGCT
	/bgY7MMSUnl0g+cwNEMvI5eu25qA7pfuqxtiiIoOku4M9jpq3LN96of8peUoErBLxP+zVWA9H0t
	kNpAgPprgp/IGHeHlOqzcn+lLQeDqdwfCB3keoPNePNrs+9Oban2LljcQ2pCEHfr3NGIGF6Lb7z
	zrH4fGldyOiR8oooSFrYydn6XE722S5hFbZa8SDS5NpLHVxh4E/OUgTkZWqDGI/3BdLJeNF15w5
	c83Wd3V1ykQ7nGAFgaI+BhhnQHuagikM7nJ6CfNXD2pFsPDpPqzNPNecb0A==
X-Received: by 2002:a05:622a:5c10:b0:560:26ac:e803 with SMTP id
 d75a77b69052e-5604a1d86e4mr6883381cf.10.1797477828139; Wed, 16 Dec 2026
 19:23:48 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-14-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-14-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:23:36 -0800
X-Gm-Features: Aa3M54rVedVA5U8pBw6SKgUZdP36rUSwp_zEkezvauUO6QkF0PjIRu9G0qa7c5M
Message-ID: <CAP-5=fXBejkx3cJ6G4rzg=+PyhVe9ardg7TOOqhn7FN6Q=mcow@mail.gmail.com>
Subject: Re: [PATCH v7 13/29] perf dso: Add read fast path to data_read_write_offset()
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
> Every cache hit in data_read_write_offset() previously acquired
> dso_data->lock for reading in __dso__data_file_size() and then acquired
> it again in __dso_cache__find().
>
> Factor out __dso_cache__find_locked() and add a read fast path in
> data_read_write_offset() that looks up the entry, checks bounds, and
> copies cached pages under a single down_read(), falling back to
> cached_io() only for uncached remaining bytes.  Also reject negative
> sizes upfront and clamp size to file_size - offset so reads crossing EOF
> (such as 4 KiB-aligned symbol tables) return cleanly from cache without
> falling through into an unnecessary cached_io() call at EOF.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 74 +++++++++++++++++++++++++++++++++++++------
>  1 file changed, 64 insertions(+), 10 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 368ac76a568587be..4b2153a02e42177e 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1293,16 +1293,14 @@ static void dso_cache__free(struct dso *dso)
>         up_write(&dso__data(dso)->lock);
>  }
>
> -static struct dso_cache *__dso_cache__find(struct dso *dso,
> -                                          struct dso_data_entry *entry,
> -                                          u64 offset)
> +static struct dso_cache *
> +__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)

nit: Could we carry forward the compiler context analysis annotations
something like `__must_hold_shared(dso__data(dso)->lock)` ?

Thanks,
Ian

>  {
>         const struct rb_root *root =3D &entry->cache;
>         struct rb_node * const *p =3D &root->rb_node;
>         const struct rb_node *parent =3D NULL;
>         struct dso_cache *cache;
>
> -       down_read(&dso__data(dso)->lock);
>         while (*p !=3D NULL) {
>                 u64 end;
>
> @@ -1315,10 +1313,19 @@ static struct dso_cache *__dso_cache__find(struct=
 dso *dso,
>                 else if (offset >=3D end)
>                         p =3D &(*p)->rb_right;
>                 else
> -                       goto out;
> +                       return cache;
>         }
> -       cache =3D NULL;
> -out:
> +       return NULL;
> +}
> +
> +static struct dso_cache *__dso_cache__find(struct dso *dso,
> +                                          struct dso_data_entry *entry,
> +                                          u64 offset)
> +{
> +       struct dso_cache *cache;
> +
> +       down_read(&dso__data(dso)->lock);
> +       cache =3D __dso_cache__find_locked(entry, offset);
>         up_read(&dso__data(dso)->lock);
>         return cache;
>  }
> @@ -1644,18 +1651,65 @@ static ssize_t data_read_write_offset(struct dso =
*dso, struct machine *machine,
>         struct dso_data_entry *entry;
>         u64 fsize;
>
> +       if (size < 0)
> +               return -1;
> +
>         if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return -1;
>
> +       if (out && size) {
> +               struct dso_cache *cache;
> +               ssize_t r =3D 0, ret;
> +
> +               down_read(&dso__data(dso)->lock);
> +               entry =3D dso_data__find_entry(dso, type);
> +               if (entry && entry->file_size) {
> +                       if (offset > entry->file_size || offset + size < =
offset) {
> +                               up_read(&dso__data(dso)->lock);
> +                               return -1;
> +                       }
> +                       if ((u64)size > entry->file_size - offset)
> +                               size =3D entry->file_size - offset;
> +                       while (size) {
> +                               cache =3D __dso_cache__find_locked(entry,=
 offset);
> +                               if (!cache)
> +                                       break;
> +                               ret =3D dso_cache__memcpy(cache, offset, =
data,
> +                                                       size, true);
> +                               if (!ret) {
> +                                       up_read(&dso__data(dso)->lock);
> +                                       return r;
> +                               }
> +                               if (WARN_ON_ONCE(ret > size)) {
> +                                       up_read(&dso__data(dso)->lock);
> +                                       return -1;
> +                               }
> +                               r +=3D ret;
> +                               data +=3D ret;
> +                               offset +=3D ret;
> +                               size -=3D ret;
> +                       }
> +                       up_read(&dso__data(dso)->lock);
> +                       if (!size)
> +                               return r;
> +                       ret =3D cached_io(dso, machine, entry, offset, da=
ta, size,
> +                                       true);
> +                       return ret < 0 ? ret : r + ret;
> +               }
> +               up_read(&dso__data(dso)->lock);
> +       }
> +
>         if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
>                 return -1;
>
>         /* Check the offset sanity. */
> -       if (offset > fsize)
> +       if (offset > fsize || offset + size < offset)
>                 return -1;
>
> -       if (offset + size < offset)
> -               return -1;
> +       if ((u64)size > fsize - offset)
> +               size =3D fsize - offset;
> +       if (!size)
> +               return 0;
>
>         return cached_io(dso, machine, entry, offset, data, size, out);
>  }
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
