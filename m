Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475636;
	b=bv7vSIAtwYVES9c3DZe8JxS018JDbX9fRCYaBfgCefbanTHBWnPcbuhxfwWceeKndgjv
	 4gjL8m/Scv90s95w+X/M46fb091CySXOa691KtcjMV3zY4GTiNl/MYP7Ufd5LDm0dxKKX
	 KeD8YP1Sqz2v03qyvcyObyKYTuHBdxC1rDehIKDCMdoJYOQPpEtdRtNg5Y/Ds9JQVpBco
	 yw9CcgaOts7a/rIzQKDL9gIkkZYvXkHFSDH3mTqRuC7JQQfZCQb4n+zVuIgcqZFMPrAfp
	 F8RKTzk1eT14esfZierf63C1vq+TFrsv2uGVVa8ePsTbDCQclp9iNZZBG8zc4AqQLKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
	b=TsDjc3qaVTj+xDrfgOqMybN9HQn3isSPunhfEzJpW750QXtAqseDVKLXzNQ8XiHKfJWV
	 g7KMDO0Yj/0gMgn1rDU1Ot0RuqMghPYk7K6D1Vpm4Vx5X/TS04+n/a5wESeYknZdiL5Fm
	 DsIluWyc0Qsm7v0ZoPzToXQRkdOEmyVZAYx09QUeJeO5oVq4U/vVzlgYjMl0K9jlHkrDg
	 XsJhbwxC7M76EWx0xm0+MtzFMEuHRtlaTmvoJVY/v6rXJlcZc1rw1kLBXB3QMHD/iUlkk
	 C9o6nvYW/Cu8GLm+d2WXMXBEHNaaQCKWWY1tc1/xzqwKtkYtuyE/6N5zur4ubEUZicw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Agq8I8A/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50AB606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 02:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Agq8I8A/
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-54492d8a988so173031cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475635; cv=none;
        d=google.com; s=arc-20260327;
        b=BztCEfSToohx4wE9FrWOwog7gaVli0/n96OVAEdOhwO5LdsK3M+Y7P+VJcldNJ1mHw
         SiQpz583u9x+EfJjSOxjTuPAdmbX4M8Bqfcj3nDy3uuBc/9KaXWU43mXau3AxGis4d+s
         +3ZkEPeEfoppduQIoOg7Fo0G78TN+W2XIOTzo1ZiauraB9wGrBXpEYuCMmM3RPPw8mZm
         h0/RHiwVG87uwyjzTsTmJH9EJmriblIH3w1MkLA2vc3buKXP8PPuGKltzKC6DjudxMBW
         c71AuaV3aWF9D/7GMP/ZHamuK8tjHdyUc7is+ZmBRzkYXjTsiS+lYriz2lsa8ZzbQDNq
         BGSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
        fh=8t6E/81u4In/6/JSJ9Df/dvBKeof299ZitVRMEwxPMM=;
        b=Pc0gSLliyS+vltcwsQDEKMNImk6v6MwnxoPaXhRx0oLc6krwK+meae3Bd6F487GdoL
         GPiq4VyJ8xMMdGTyDQlzfpcyQIysjKyH9y1nyXjO7s/CXYnO+c3vA4m1pDp4sSAvwyrV
         MBVQ093k3Smtnmqmr7HqjTwAlOIOEJr7q60tKH4wxk74fpvHahQladycRksEGwO5OoFG
         zq/dyswXCiLfmvEKZ2NVbYXOj8yO/nY72a4SAmsj/L0BqvQZFVZpGBGf3JdKCkOckK12
         u/NTyA6tBJV2x1zJ81M/mXzZSVwnJPHkobsQE/N3DfGUirSv4YS2dzYkWb2hU0KVw3j0
         mHig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797475635; x=1798080435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
        b=Agq8I8A/5MW1Nz0Bu2O3Q5C8V2g3P4ugqrqt7B6ugazV1Nv391XtT0gZRn5Wpbu/HT
         Emg7fDZ+x65jFdxrxEB6s+jUbtxdMZ02w3QcpWhrmVB7QohD5/40I645xZGIOargVru+
         DuME6zRJbiWK1KDvPXAwWpEeiTWTgqD0UiSTRbo5ON681w7WK13595RJYdUI3teQSCCX
         QmNnZ7mmqtDA4j5B1YDE87S/ueuVW83WFRAOaeDrTlgG9hGkPFnMsrFzGEqFCpaYOBIc
         KctIHW2YQsqRwlqcUKa7BwA7ieNpSvqDczf91VToCbXMdzCf2JNoa1S4fkK7NKO6oxsZ
         VIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475635; x=1798080435;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8kox29mfpPy5g2J7dRQLeZPzKZeb2YKbB051GpuVtE=;
        b=nqKBcMPCDyzn89mI4ZqTRJPJWu+fI1ZBD9R690p7mTYzFo2wqrechVEjy8LWsGe9JU
         NsvEo5OLfwckxZrIS8sBQIsb+BDuRseVlUDryTuMS+dqSSMsquCE+DK/A6itQBrZ5VId
         WLxajhAUaWsGLzwcE92PoY+OTeYuetbj7jnH13GuzFbL5/GK3mIhQtulnMFCgdnBq9C8
         OKuv5IsTYG31fFxgzQBABJIHnie2PvGx/zmRDjzrGJKtY38rM79dwjV9zZWpo+J70TGo
         f0MKTupaICiRNmQcJdeTcVDgFFRymfTDECJfAC/9ADLkXvSHkOnokNDv0I6DaleNUZp+
         iXYA==
X-Forwarded-Encrypted: i=1; AL+hErF2WRitEWzZvL5WbY1I/+xirLs+zd5TErFTapPaeME94JX8N8YJPwieISsHS+URnKdDwvBObmpLUL0cUIyJyYb2@vger.kernel.org
X-Gm-Message-State: AB4q+uHxjGlOaOGDFue3IVnUnIvaMkhNJY5D1W13QYr4mYVSRrviQS+i
	OZP46pr38hMJpyg+rZOee3YmZAnI0atqjDqCgN8yHPyWibDUcf7HKnNWgVskxI4mm6pTVyRNNIZ
	iyAuYHtXtA6G1SFbNiZGyn1PfEPXrB3ND3x6cEJWItdACKp8xuS+k288X
X-Gm-Gg: AZFdTZfnrPMalCsOQoccCt02Cg+TatWJZboqY+PhIqzDY750+A/IooPljYJ1aiA3D/b
	cgPq3V6Zm3p/etxFDUsFdPSfDgfe0PSKvYHmVbbHlJkrdsESFEIZWceP/6EeOQIoYzIC9Ti5J5l
	Hv7OkEBjlFkPhU+4rFSm04lDlsp8KEemm49wa/uXOmFhVMqPQ5Shi0Ck7JECFTa17ySvwtSqkB9
	5Q+R5+lZLUZ5JB4z6a8X+dfs3GiVPQFmVd7oydqak8dCWUhAyHQWp2SGw0n0cd5V/5qMRfcYgLE
	Kyx0w6tma9cXLfShzm8Cuvs1FvQLjWq8SouG/JLiUCRRBi9HNgWhIGAuKU9wWAWMbKZAX2hBNtE
	mgvOVXxHkJb/1OhgX07d5pq6VltF5X25kyJg96mkp9cx4tO24jjsuzjq97Q==
X-Received: by 2002:a05:622a:4cce:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-5604af2ffdcmr4952661cf.19.1797475634130; Wed, 16 Dec 2026
 18:47:14 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-5-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-5-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 18:47:01 -0800
X-Gm-Features: Aa3M54o2dbizc3PAC7HytNsRrgduZxTzFlmPtgTNA6Cp4GqJl2ubT9Qr79yqz1Y
Message-ID: <CAP-5=fW8MVNkdv42nc9=5SEaHaSkaK_2qe50x0JqoCaKneG7aA@mail.gmail.com>
Subject: Re: [PATCH v7 04/29] perf dso: Use rw_semaphore for dso_data locking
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
> Add a dedicated struct rw_semaphore lock to struct dso_data and use it
> instead of dso__lock(dso) in dso_cache__free() and dso_cache__insert(),
> and add down_read()/up_read() around __dso_cache__find().
>
> Unlike mutex_lock(), rw_semaphore skips pthread locking when
> perf_singlethreaded is true and allows concurrent readers in
> multi-threaded mode without contending with dso__lock(dso).

nit: I think perf_singlethreaded needs to go, so I'm not motivated by
increase performance reliance on it :-) Do we have multi-threaded
cases needing access to dso_data?

Thanks,
Ian

>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 22 ++++++++++++++--------
>  tools/perf/util/dso.h |  2 ++
>  2 files changed, 16 insertions(+), 8 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 74e4ba1c0b5e1e2e..f1c5649f7b161a7a 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1109,9 +1109,10 @@ static void
>  dso_cache__free(struct dso *dso)
>  {
>         struct rb_root *root =3D &dso__data(dso)->cache;
> -       struct rb_node *next =3D rb_first(root);
> +       struct rb_node *next;
>
> -       mutex_lock(dso__lock(dso));
> +       down_write(&dso__data(dso)->lock);
> +       next =3D rb_first(root);
>         while (next) {
>                 struct dso_cache *cache;
>
> @@ -1120,7 +1121,7 @@ dso_cache__free(struct dso *dso)
>                 rb_erase(&cache->rb_node, root);
>                 free(cache);
>         }
> -       mutex_unlock(dso__lock(dso));
> +       up_write(&dso__data(dso)->lock);
>  }
>
>  static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
> @@ -1130,6 +1131,7 @@ static struct dso_cache *__dso_cache__find(struct d=
so *dso, u64 offset)
>         const struct rb_node *parent =3D NULL;
>         struct dso_cache *cache;
>
> +       down_read(&dso__data(dso)->lock);
>         while (*p !=3D NULL) {
>                 u64 end;
>
> @@ -1142,10 +1144,12 @@ static struct dso_cache *__dso_cache__find(struct=
 dso *dso, u64 offset)
>                 else if (offset >=3D end)
>                         p =3D &(*p)->rb_right;
>                 else
> -                       return cache;
> +                       goto out;
>         }
> -
> -       return NULL;
> +       cache =3D NULL;
> +out:
> +       up_read(&dso__data(dso)->lock);
> +       return cache;
>  }
>
>  static struct dso_cache *
> @@ -1157,7 +1161,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache=
 *new)
>         struct dso_cache *cache;
>         u64 offset =3D new->offset;
>
> -       mutex_lock(dso__lock(dso));
> +       down_write(&dso__data(dso)->lock);
>         while (*p !=3D NULL) {
>                 u64 end;
>
> @@ -1178,7 +1182,7 @@ dso_cache__insert(struct dso *dso, struct dso_cache=
 *new)
>
>         cache =3D NULL;
>  out:
> -       mutex_unlock(dso__lock(dso));
> +       up_write(&dso__data(dso)->lock);
>         return cache;
>  }
>
> @@ -1902,6 +1906,7 @@ struct dso *dso__new_id(const char *name, const str=
uct dso_id *id)
>                 mutex_init(&dso->lock);
>                 refcount_set(&dso->refcnt, 1);
>                 data =3D &dso->data;
> +               init_rwsem(&data->lock);
>                 data->cache =3D RB_ROOT;
>                 data->fd =3D -1;
>                 data->status =3D DSO_DATA_STATUS_UNKNOWN;
> @@ -1940,6 +1945,7 @@ void dso__delete(struct dso *dso)
>         dso__data_close(dso);
>         auxtrace_cache__free(RC_CHK_ACCESS(dso)->auxtrace_cache);
>         dso_cache__free(dso);
> +       exit_rwsem(&RC_CHK_ACCESS(dso)->data.lock);
>         dso__free_a2l(dso);
>         dso__free_a2l_libbfd(dso);
>         dso__free_libdw(dso);
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index 1423a7348ae79993..ea3294b4fbe6edf2 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -13,6 +13,7 @@
>  #include "build-id.h"
>  #include "debuginfo.h"
>  #include "mutex.h"
> +#include "rwsem.h"
>  #include "symbol.h"
>  #include <internal/rc_check.h>
>
> @@ -303,6 +304,7 @@ struct dso_cache {
>  };
>
>  struct dso_data {
> +       struct rw_semaphore lock;
>         struct rb_root   cache;
>         struct list_head open_entry;
>         int              fd;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
