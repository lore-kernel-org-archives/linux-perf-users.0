Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479562;
	b=GpsBbfkcc75Bnc16LzFANKfLIZ1h+DGL+ZuFem8GBNjvJMrOq3SqzFK2ggTAqoaiFc0o
	 iBu3KvR1DTpCJS2NsKktJUAWxIRXi5laKt0Dm2R3oSjvbgjW7NbRZAX6tHgqvgyGlPCp8
	 /lu74ZiudIZAgblDSYqJU+xwADjP1C90UVeGG4JPL4PrP1yTSt5kq5ndbd0KOVldZAsGH
	 ESs2EMtoMPKUwJg4eOpb+Wa7QYpKVt/Nwpv6ieYx6LoKbrBbFqbTPWVwCGHh3rLIkpC5z
	 9N2BxE6+hGtz1JV56Xjv8rU2ZAhawitPu/EyK2baXcUOWVZ8aGYFxUZWXzPvetBtTLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
	b=oTT283QMBuyR+uQfXRs8o4jimzfUjHpEpmdJnzyh5qbPrP3Bd0RpDNg+IZxKXWte89vb
	 NXP/eisNCyMFlPIowE1PqZbg8A857FxCxmJJO1Ebgz1yCyNuDEhdrLoQrPMbf603+Txus
	 7m0F/IbyzEqYMJCpbOybNpgYdHdhpR0SdSo9WVsdE6kYDzcCKiTc7cXTXSIikB6+VRAmg
	 7P5x0bQk77ZnZHOZtoiYzs7nipZ4hzH4g6c6EVyYJwayBLCrA37+Q4k2AX8FcRJUq/4CC
	 FCaqhVNaGZtkEOiVPtyo1D9sTldRyThQVHB2Ecps2I5k5YOCLJos3fIdyeqWEbHcIsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X763XU7a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E533606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E533606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X763XU7a
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-54492d8a988so185041cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:52:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797479560; cv=none;
        d=google.com; s=arc-20260327;
        b=HHUOwA7yam0S2Zszp9DTxO2XHyCvn/Rsou7e7YNA0grbYkCyk6pYEw6FOeUudhw2kK
         7rKzNS28cqFh7lAXrhpPdQEuGdSQpugo7h0ZAbk41OQWnXSGICjSOKyz9sjy0kjmehj7
         LayxUuGFeKdpBo9yGj3eOVo0FXi/VQUmZMG3pKpumI1Fi/FJAKzj1SUr1uioLigK3bal
         85187N3jpx9We8UArTZHvYAJcGdTupQyPjEFUsgLXRUiPrTkAZH4YAgYlo3KmoXV1YB9
         LXrB+pvY/w5fqYVRL+yOrdVZu4cl29KBgAgyMz9O8+HpoNSMD0CEf2CLhVZbgwZ8u99u
         GgjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
        fh=W26iGsSeAXZqlIXuyHpSW+mn7DDb9Wj2/MvlyYuU1IU=;
        b=WEKRyQxCnSU6o8+Mme5t2itp8mhgi37pvIIWpCxhBwjlgQh/Q9OfTPBAjZI9x6Cj0E
         akajBSusgZZVNrh4u3B7PX3ZUvr+wqc0vw0MYwHGc4V8ddueBe24Oys80wicK0kf7dnB
         ucA49Ikjc/rR8k0bbh78EpFNZ6YvXF3Mk87wZ2GFw4fZy0zVlCU4UxS+eMH83m/XzqlD
         dGFjNUeZQpoEdpwW/ibyFkCTb2isw0Bm/Azily21ELeYlIUD7UZNeP6t3GK/L459S0WW
         4CLjsbG5X56gkX5quG7L/D31ZI5ktHpG7ZYLNDogKPmHkks+kPkTiEpeMqS3YTG41j+W
         maSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797479560; x=1798084360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
        b=X763XU7aymYY3ww/kZcJ8nlwLi1eGQS6iIc+Ir/X9bK669wz7zUyUQqj8J12YaZ2JD
         Wf92qtLN25gkPTaC+bYfJJhZzoabOMf2l/ltrFswZBL8Bd2gdSrhtP745s0N0Pv+LjNQ
         X4SxchUUVOErzXFia6DSr3PQhiqiRN+nurduJkW5j7hwTCAAX0KINXqd+MUsqNyiW574
         JFlRhh9hs+nd3oMQvnLUbI04QRR9iy7L+LwGhlkZtL3O5hooG5NTHSq+OX/8reZt/1GC
         vwp4ciVMQ83u8b549DbjeoSrUmA0Xmp5gTOGKkQ7OdKL46652KdnWMJSjEe3J9MiQFfv
         Q6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479560; x=1798084360;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
        b=H/3Z5M/UY6mERSf7PVEvRmnZYYr9wnn0hTc9kWdwjUNkzHYfIfj0R6VebUpwziqHeP
         BC/9oAKXYwgrviQ+hUbqkrQIidfJE3hkWk8KIFIZKRPQQoFsUJssekecFUWJ89Rehyu9
         PpDGSuEjVWSACDqFnUH2ll26zENKvo9X3eSC9v30Jjd3gW/6aQfa0dufnSK5JR9+0WrD
         3tn4bxMqS7w/OnORyfQtu4obvZghtGsovGqLD+KTiib/+JJsul3wGho1qAo507ZQAX1e
         wD6AVAEMavBYvRryOs12EqRTwYAhNhKqBzgKoASXLllCW6qXIIj02dipcX7mAzbPAR6e
         NIiQ==
X-Forwarded-Encrypted: i=1; AL+hErGIYChSm565fEiXj8L09KPURXJjaxD5C9G7nUugJ9Euz9jVe569rRe2oMzgKioHaGJuwlDZ+bb9fv8rMMoH/4Ey@vger.kernel.org
X-Gm-Message-State: AB4q+uH2CC4QyNc8itXkVnpvhEQ9N8gPBdBiEOuV2wg7VHdzhvefhX3M
	JwXKdQRnZzKud9JN8OhB4v4ZrC998LI0dGHGDAnDak+zdx0ZGqwbx1AWlfvm/Vk4Gx3O2LE72gf
	nMZ9Mf84+056P7qJRxqKE6XoNaxS6PbXdOYduTytA
X-Gm-Gg: AZFdTZdvUS24JPPfRQWtPkMU52yK/p7anN6cqyAf8vkCKZQzhk5XxPQn3iBrnqaaviy
	Gc9tTmahVdspP759KyjNWl/fHqVF8GkNHSGUE3hgS3rRum/YP+cGGHund6m/EA9nZcoyEo8Akek
	YsagmNq1nHv3GyeiBbl6UuivEJ8yQyC/BKnkcGTniGVJU2brsNqimqHZke6Ojz0bEcpeCr9e4ZF
	6TVgo/WjJ5b/LWBna0bSxV5dflTnpNAr4FzNetKB5d0h74wWxgmtOeN7F7rN+Du4qfXnQKhrOca
	79lDYEHfDVrTdApX2GIn+SWUCqN9iZo3jB8upxgpySlRLjSRwEwWS4lueR6bXifA9PAmOwvepRk
	QYQQcDTCjuN72qQUmpGntSYZ7fO0L2hC3VHccxN3vCSBTS57mDMd3KVpu0g==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr7362941cf.7.1797479560014; Wed, 16 Dec 2026
 19:52:40 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-23-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-23-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:52:26 -0800
X-Gm-Features: Aa3M54pXRXOVHZ_8g_n-OEF9lQMBu2CYl_pJG98BbBKMMGKQgRALud8J5ovPUhc
Message-ID: <CAP-5=fUBDLnYO8-oJ5oGhaAHPmsqo6eVWy1QekX=k=JtLz565g@mail.gmail.com>
Subject: Re: [PATCH v7 22/29] perf dso: Do not mark permanent error on EMFILE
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
> Clear errno before dso__get_filename() in __open_dso(), return -err from
> do_open(), and avoid immediately setting DSO_DATA_STATUS_ERROR when
> open_dso() fails with -EMFILE, so transient file descriptor exhaustion
> does not permanently prevent reopening the DSO data file later.
>
> Bound consecutive -EMFILE retries per entry via emfile_retries
> (DSO_DATA_EMFILE_MAX_RETRIES) before falling back to
> DSO_DATA_STATUS_ERROR, preventing unbounded retries in hot paths if
> file descriptor exhaustion persists outside DSO data caching.

Scenarios like EMFILE are where the shrinking changes would be nice.
We catch EMFILE, call shrink as a result, and retry after hopefully
DSOs, ELF code, etc., were unloaded. I think it is okay to take this
series first, but we should remember to add the shrinking calls for
EMFILE.

Thanks,
Ian

> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 49 +++++++++++++++++++++++++------------------
>  1 file changed, 29 insertions(+), 20 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 19bfd39da927ed26..661dc2aa0fd4bbd0 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -523,11 +523,14 @@ void dso__set_module_info(struct dso *dso, struct k=
mod_path *m,
>         dso__set_short_name(dso, strdup(m->name), true);
>  }
>
> +#define DSO_DATA_EMFILE_MAX_RETRIES    3
> +
>  struct dso_data_entry {
>         struct list_head        node;
>         struct rb_root          cache;
>         enum dso_binary_type    type;
>         int                     fd;
> +       u8                      emfile_retries;
>         u64                     file_size;
>  };
>
> @@ -602,9 +605,10 @@ static void close_first_dso(void);
>
>  static int do_open(char *name) __must_hold(&dso__data_open_lock)
>  {
> +       int err =3D 0;
> +
>         do {
>                 int fd =3D open(name, O_RDONLY|O_CLOEXEC);
> -               int err;
>
>                 if (fd >=3D 0)
>                         return fd;
> @@ -617,7 +621,7 @@ static int do_open(char *name) __must_hold(&dso__data=
_open_lock)
>                 close_first_dso();
>         } while (1);
>
> -       return -1;
> +       return err ? -err : -EINVAL;
>  }
>
>  char *dso__filename_with_chroot(const struct dso *dso, const char *filen=
ame)
> @@ -753,6 +757,7 @@ static int __open_dso(struct dso *dso, struct machine=
 *machine,
>
>         mutex_lock(dso__lock(dso));
>
> +       errno =3D 0;
>         name =3D dso__get_filename(dso, machine ? machine->root_dir : "",=
 &decomp,
>                                  type);
>         if (name) {
> @@ -1100,19 +1105,31 @@ static void dso_data__set_status(struct dso *dso,=
 enum dso_binary_type type,
>         }
>  }
>
> -static void try_to_open_dso(struct dso *dso, struct machine *machine,
> -                           struct dso_data_entry *entry)
> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +                          struct dso_data_entry *entry)
>         __must_hold(&dso__data_open_lock)
>  {
>         int fd;
> +       enum dso_data_status status;
>
>         if (entry->fd >=3D 0)
> -               return;
> +               return 0;
>
>         fd =3D open_dso(dso, machine, entry);
> -       dso_data__set_status(dso, entry->type,
> -                            fd >=3D 0 ? DSO_DATA_STATUS_OK :
> -                                      DSO_DATA_STATUS_ERROR);
> +       if (fd >=3D 0) {
> +               entry->emfile_retries =3D 0;
> +               status =3D DSO_DATA_STATUS_OK;
> +       } else if (fd =3D=3D -EMFILE &&
> +                  entry->emfile_retries < DSO_DATA_EMFILE_MAX_RETRIES) {
> +               entry->emfile_retries++;
> +               status =3D DSO_DATA_STATUS_UNKNOWN;
> +       } else {
> +               status =3D DSO_DATA_STATUS_ERROR;
> +       }
> +
> +       dso_data__set_status(dso, entry->type, status);
> +
> +       return fd >=3D 0 ? 0 : fd;
>  }
>
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
> @@ -1400,13 +1417,9 @@ static ssize_t file_read(struct dso *dso, struct m=
achine *machine,
>          * entry->fd might be closed if other thread opened another
>          * file (dso) due to open file limit (RLIMIT_NOFILE).
>          */
> -       try_to_open_dso(dso, machine, entry);
> -
> -       if (entry->fd < 0) {
> -               dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ER=
ROR);
> -               ret =3D entry->fd;
> +       ret =3D try_to_open_dso(dso, machine, entry);
> +       if (ret < 0)
>                 goto out;
> -       }
>
>         ret =3D pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
>  out:
> @@ -1552,13 +1565,9 @@ static int file_size(struct dso *dso, struct machi=
ne *machine,
>          * entry->fd might be closed if other thread opened another
>          * file (dso) due to open file limit (RLIMIT_NOFILE).
>          */
> -       try_to_open_dso(dso, machine, entry);
> -
> -       if (entry->fd < 0) {
> -               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
> -               ret =3D entry->fd;
> +       ret =3D try_to_open_dso(dso, machine, entry);
> +       if (ret < 0)
>                 goto out;
> -       }
>
>         if (fstat(entry->fd, &st) < 0) {
>                 ret =3D -errno;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
