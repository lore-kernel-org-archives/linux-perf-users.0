Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477100;
	b=iaq2mKcTNqaHjpHEyBhsxfvXzBcFQReEUKTNGLigmpMEECr7+aPJYd8HG9wQR4ELGRP6
	 jck16mZfAbjlD/ay6pBlwHenkDOdPQJAq5p+A/beC6bMk86usBTxFF1b99xkjtmF0KGqG
	 fyV8R6346LcC7RznEu/fAXVBbxpIasLCPFjuz9ERmOgfRmOhLqy9YFWaYqJDHOqAYQbpA
	 uCVFSrknyQlgYmmUld+iOMj6w1yMoWI3z6vw/22rIFl8XfAu9YV6SVrfR9oWBY31ddM1d
	 8QCTdG4PTeR0+TZRAvS2T3iw9UERqU6iXTmuQm3zYwJVFpmmS98KLRRg9RCsW6owS0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/vm8/T8AS/Sou8OXTVdSv3jZWLHHiXQAjWabSmE9eVg=;
	b=NFAi3ppwOj/TMLFLuM7o7/tTKVae4vkH8HmuefQYPmZBI/cx8NETYxlrjtXqJuxSr/ml
	 jxiVptKdd34WxRvU/vff20A34IaS3Atlh5jlX5GE3QNRFtNFeLALEu2BFz7OJsU3bigCL
	 Iv0MBXH2oLVjykF0wlyhVuNEIUakSTf+aGc5BxwQDY6f0BYgmAQFLkZTtrQclJxwqhyeD
	 kNWCghvBp+FogYm/XqgtHld1kBHR2oozBqzcOHmozzltXVg6zB1RtcPaLgDxNP0V6wPRi
	 e19kyRYQrKQWfVHoofC4gx+kiJ2aAG9WxUHMr9BObD5o3AYjNnhQBgiwlmpo8Vdk4LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S83fGaU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE23606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE23606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S83fGaU7
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560369c1dbbso148011cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:11:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477098; cv=none;
        d=google.com; s=arc-20260327;
        b=JEvTErCeAkELZKwlATWtvGU2dFCRn9Xm6x+NfIiCAb1NP2vhGkKTCzzVX3Pz08q9jT
         RWXEki6/KQHBDMCTadtGmuVPOO/XP+zlSNfSSXIHvuexueJVrEMKFo3mS7X9nXrUmi9q
         AusvkQiXZD4rVgwUYI1oPNj7mK2Owc4X48znAD+7eUqs1/PqMwrj9PAw40l/njF5wV6J
         AMeN7zi3L/RLsGFchUb0nbWNrIvLVqBgBJh4WE43H+189Gejt/xW4L5QpDmikS0sOxO8
         TJnh5hamNAq1RziICLTd03BKTnTpowf8NqO/q5p/cYzNyOYrTnsjF+jFUd6HFCUCAg3s
         G40Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/vm8/T8AS/Sou8OXTVdSv3jZWLHHiXQAjWabSmE9eVg=;
        fh=p2YZBeWk3oT/67+QhP5+pRirz2OwHxt48ZBZJ1B4ZLE=;
        b=UwWLa+aftIcqsp+vsdy+1QrKbLQRQgj0C0KFmm7tGvzB9cSgc9Timjf9WIwBJ4VyS6
         KHsEHe37IbN28uSz/HuUHuQfINZkA+vTZ5ZTW/eTFDYKE8KI2tme42rhlcCc0GYu8YGz
         x+dysE89fHTA75p1a+erHjDFN/6MANFmB8akRzF1ffLYyKzKvk3F35xmyx34EOPDqI0r
         AHCU6G8cDhyh5IT+hZQLAc9nzenViaFbRGHLw+2TVDjntF5+fwSD4Wp4y4EAq2UOknVa
         9Zf05BsbXrmw2p+NsffI8+qkds76nSW7wo7I+v7IHHns/U7eqlmNErWuduw+HjJqs32A
         StZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797477098; x=1798081898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/vm8/T8AS/Sou8OXTVdSv3jZWLHHiXQAjWabSmE9eVg=;
        b=S83fGaU7d636N6pyx8XcEv9ECOo11D11KR8mUx6DbVoUXfIZvoPiYtLpn0l3GD1bZI
         TGEZvhetuGg8vvkIoc6Fqe9917Hxfb7pNdppSugwQTh52FjbUoGSFvci0sQCfKhInRey
         +tyTUD566U4bfRhLlwVbMF2fG4khzn5L82z4KoQZ9Bu3W1iVWFL9IMRhqKhdjTaUdc2n
         nJoNEL3+6fhCbdPFbjhQbhF7RS2Rd6d2HAppjmZv8DATyWYiuhbgRedV602fHmsCTCIZ
         BXNOkO2oeazAcM/TOLspstPwixQvaRoxXRK6hOCxftmWN/4TJPuwUidId3Deyt8VgcGc
         3oeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477098; x=1798081898;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vm8/T8AS/Sou8OXTVdSv3jZWLHHiXQAjWabSmE9eVg=;
        b=hGRuZhDjBHQBmGo32RzDFbwS2gdLwp+Ta+Oj9ytC6jerlK7RjQg3Xh9zyC+hFBQ7UB
         sqpdjMrZYE7WL/cae1SdrJ0AJ7nIZ1skXDj67LvWPw5ivOlLYg6hyTCXKmUDt1TQ5Vxk
         0D6dXHoOIwdXHCfoaz49UQJ+DPcJztgAnnlZ8krNFUPT7uodtYr0ncp8/y6DPXazLo5V
         oRsBkMOwXiVIjGi0+SKZo0U9IZg3MpeoHKPiUzpJxrA7dNdfkD0gG+FHORjSZEagdFr3
         L3Cku4DZ+X+crjK98nTsp+d1neBb2q7PC/fjik8vi/wMe3h38gu8/HYwT+pdvPgcGLZk
         gFbw==
X-Forwarded-Encrypted: i=1; AL+hErEuSJgmn5dpmXHCwi1bTLCbEI075fuoPDfh6YHf76cLLYcAjey+gJ/P+b+YzyEg6VZ6pa9gal/+fEUjvtb8QBV1@vger.kernel.org
X-Gm-Message-State: AB4q+uFlYaLwIM3kGO8nZW8MGQ1jleMyHBH+6ZS+XM89nyFYgKjmejuo
	uIM6xsPeOEVaGLzOARUaNo6he1Y5OMVdrd1H4xx9AebhzLspSQgmWA12J5Ycl8Q7eoozmrS+69g
	aPPI1CWDTuJ6r5tszb/Tq8mBYpB6DlSf/JpVfJiNfAo4lp2wV4toF9rEv
X-Gm-Gg: AZFdTZfm4XtMVBpmAdH7H1ks0c+qdZePUOQYaxDlvoi41lQPXc2E1rZzpUT8LstRqBM
	ASqO3jSKQxgpKkY1ZY5SC66HqtZ5Qg4DEeQgV0KPXOzsynNS4FvmOHF3HatlxDOveMwb2y2kz9Y
	PVpiMu3NbmKWKvIanyYVJpRBFl9uT+2Duwm+kLRxy7z00AhuylIJLR7YsccbY6OvYWdtff4WAgc
	gMKoB6ltd5CA1khGxOeU5+umoBfcC+y8hxI3Eu0WQgdwnLcK5nZbM++tLziWU+ioBtX3ed997mi
	ZRieO32azX0xKBO1XZASmODO+HgsOQbayh/F7cfLxjFTwvfHejM2YbAIzCeg7JxzCl82inIVJtx
	a+PRAJZ4zHvbLMDnfNx38R2Fk9Ma2yqcwcLpSx+/Bp46drU7Y2mH2aO21n7YtdrdV4kpcnt0wYB
	27fiBg
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr6025881cf.31.1797477097424; Wed, 16 Dec 2026
 19:11:37 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-13-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-13-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:11:25 -0800
X-Gm-Features: Aa3M54p8g1WP78gqA2k2snLTyfRzZq7yTDaZgt6PNjvrVIGqvAPdH-LP0VWuEvs
Message-ID: <CAP-5=fVaQ1a51=up6KHbRaghpNFE29r=BPxJ1vDCx+nMptai0A@mail.gmail.com>
Subject: Re: [PATCH v7 12/29] perf dso: Maintain separate fd and cache per
 binary type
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
> Move the per-file state (fd, cache rb-tree, and file_size) from struct
> dso_data into a list of struct dso_data_entry keyed by enum
> dso_binary_type, protected by dso_data->lock (rw_semaphore).  This
> allows a single DSO to maintain separate file descriptors and data
> caches for different binary types (e.g., runtime binary vs
> debuginfo/symtab) without 64-bit atomics or dso__lock(dso) contention.
>
> When closing a DSO due to hitting the open file descriptor limit or on
> dso__data_close(), close all open entries on that DSO and update
> dso__data_open_cnt accordingly.  Run check_data_close() before
> recording the newly opened fd and adding it to dso__data_open so
> eviction cannot close the new descriptor itself.
>
> Also return -ENOMEM from dso__data_set_file_size() when entry
> allocation fails and propagate it in machine__process_ksymbol_register().
>
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c     | 386 +++++++++++++++++++++++++++-----------
>  tools/perf/util/dso.h     |   6 +-
>  tools/perf/util/machine.c |   6 +-
>  3 files changed, 279 insertions(+), 119 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 749eebfb09943d69..368ac76a568587be 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -523,6 +523,14 @@ void dso__set_module_info(struct dso *dso, struct km=
od_path *m,
>         dso__set_short_name(dso, strdup(m->name), true);
>  }
>
> +struct dso_data_entry {
> +       struct list_head        node;
> +       struct rb_root          cache;
> +       enum dso_binary_type    type;
> +       int                     fd;
> +       u64                     file_size;
> +};

nit: 'data' and 'entry' are somewhat generic terms, I think some
kernel-doc would be useful. The commit message describes what's
happening but I'm imagining looking at the code without that context.
For example, `type` could describe the file type for the entry, such
as the executable, debug information, etc. The file_size could say a
bit about the file it is the size for. IIRC the cache is for
maintaining a limit on the number of FDs and node will be for the list
of entries for a dso.

Thanks,
Ian

> +
>  /*
>   * Global list of open DSOs and the counter.
>   */
> @@ -533,18 +541,60 @@ static long dso__data_open_cnt __guarded_by(&dso__d=
ata_open_lock);
>
>  static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_l=
ock)
>  {
> -       list_add_tail(&dso__data(dso)->open_entry, &dso__data_open);
> -       /* Assume the dso is part of dsos, holding it live while on dso__=
data_open. */
> -       assert(dso__dsos(dso));
> +       struct dso_data *dso_data =3D dso__data(dso);
> +
> +       if (list_empty(&dso_data->open_entry)) {
> +               /* Assume the dso is part of dsos, holding it live while =
on dso__data_open. */
> +               assert(dso__dsos(dso));
> +               list_add_tail(&dso_data->open_entry, &dso__data_open);
> +       } else {
> +               list_move_tail(&dso_data->open_entry, &dso__data_open);
> +       }
>         dso__data_open_cnt++;
>  }
>
> -static void dso__list_del(struct dso_data *dso_data) __must_hold(&dso__d=
ata_open_lock)
> +static struct dso_data_entry *
> +dso_data__find_entry(struct dso *dso, enum dso_binary_type type)
>  {
> -       list_del_init(&dso_data->open_entry);
> -       WARN_ONCE(dso__data_open_cnt <=3D 0,
> -                 "DSO data fd counter out of bounds.");
> -       dso__data_open_cnt--;
> +       struct dso_data_entry *entry;
> +
> +       list_for_each_entry(entry, &dso__data(dso)->entries, node) {
> +               if (entry->type =3D=3D type)
> +                       return entry;
> +       }
> +       return NULL;
> +}
> +
> +static struct dso_data_entry *
> +dso_data__get_entry(struct dso *dso, enum dso_binary_type type)
> +{
> +       struct dso_data_entry *entry, *existing;
> +
> +       down_read(&dso__data(dso)->lock);
> +       entry =3D dso_data__find_entry(dso, type);
> +       up_read(&dso__data(dso)->lock);
> +       if (entry)
> +               return entry;
> +
> +       entry =3D zalloc(sizeof(*entry));
> +       if (!entry)
> +               return NULL;
> +
> +       down_write(&dso__data(dso)->lock);
> +       existing =3D dso_data__find_entry(dso, type);
> +       if (existing) {
> +               up_write(&dso__data(dso)->lock);
> +               free(entry);
> +               return existing;
> +       }
> +
> +       entry->cache =3D RB_ROOT;
> +       entry->type =3D type;
> +       entry->fd =3D -1;
> +       list_add_tail(&entry->node, &dso__data(dso)->entries);
> +       up_write(&dso__data(dso)->lock);
> +
> +       return entry;
>  }
>
>  static void close_first_dso(void);
> @@ -723,50 +773,66 @@ static void check_data_close(void);
>   * open_dso - Open DSO data file
>   * @dso: dso object
>   * @machine: machine object
> - * @type: binary type of DSO data file
> + * @entry: DSO data entry for the target binary type
>   *
>   * Open @dso's data file descriptor and updates
>   * list/count of open DSO objects.
>   */
>  static int open_dso(struct dso *dso, struct machine *machine,
> -                   enum dso_binary_type type)
> +                   struct dso_data_entry *entry)
>         __must_hold(&dso__data_open_lock)
>  {
>         int fd;
>         struct nscookie nsc;
> -       bool nsenter =3D dso_binary_type__needs_ns(type);
> +       bool nsenter =3D dso_binary_type__needs_ns(entry->type);
>
>         if (nsenter) {
>                 mutex_lock(dso__lock(dso));
>                 nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
>                 mutex_unlock(dso__lock(dso));
>         }
> -       fd =3D __open_dso(dso, machine, type);
> +       fd =3D __open_dso(dso, machine, entry->type);
>         if (nsenter)
>                 nsinfo__mountns_exit(&nsc);
>
>         if (fd >=3D 0) {
> -               dso__list_add(dso);
>                 /*
> -                * Check if we crossed the allowed number
> -                * of opened DSOs and close one if needed.
> +                * Check if adding the new descriptor crosses the allowed=
 open
> +                * DSO limit before updating entry->fd or dso__data_open.
>                  */
>                 check_data_close();
> +               entry->fd =3D fd;
> +               dso__list_add(dso);
> +               return entry->fd;
>         }
>
>         return fd;
>  }
>
> -static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__d=
ata_open_lock)
> +static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&ds=
o__data_open_lock)
>  {
> -       if (dso_data->fd >=3D 0) {
> -               close(dso_data->fd);
> -               dso_data->fd =3D -1;
> -               dso_data->file_size =3D 0;
> -               dso__list_del(dso_data);
> +       if (entry->fd >=3D 0) {
> +               close(entry->fd);
> +               entry->fd =3D -1;
> +               entry->file_size =3D 0;
> +               WARN_ONCE(dso__data_open_cnt <=3D 0,
> +                         "DSO data fd counter out of bounds.");
> +               dso__data_open_cnt--;
>         }
>  }
>
> +static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__d=
ata_open_lock)
> +{
> +       struct dso_data_entry *entry;
> +
> +       down_write(&dso_data->lock);
> +       list_for_each_entry(entry, &dso_data->entries, node)
> +               close_entry_fd(entry);
> +       up_write(&dso_data->lock);
> +
> +       list_del_init(&dso_data->open_entry);
> +}
> +
>  /**
>   * dso_close - Close DSO data file
>   * @dso: dso object
> @@ -783,6 +849,9 @@ static void close_first_dso(void) __must_hold(&dso__d=
ata_open_lock)
>  {
>         struct dso_data *dso_data;
>
> +       if (list_empty(&dso__data_open))
> +               return;
> +
>         dso_data =3D list_first_entry(&dso__data_open, struct dso_data, o=
pen_entry);
>         close_data_fd(dso_data);
>  }
> @@ -827,7 +896,7 @@ static bool may_cache_fd(void) __must_hold(&dso__data=
_open_lock)
>         if (fd_limit =3D=3D RLIM_INFINITY)
>                 return true;
>
> -       return fd_limit > (rlim_t) dso__data_open_cnt;
> +       return fd_limit > (rlim_t)(dso__data_open_cnt + 1);
>  }
>
>  /*
> @@ -1031,61 +1100,79 @@ static void dso_data__set_status(struct dso *dso,=
 enum dso_binary_type type,
>  }
>
>  static void try_to_open_dso(struct dso *dso, struct machine *machine,
> -                           enum dso_binary_type type)
> +                           struct dso_data_entry *entry)
>         __must_hold(&dso__data_open_lock)
>  {
> -       struct dso_data *dso_data =3D dso__data(dso);
> +       int fd;
>
> -       if (dso_data->fd >=3D 0)
> +       if (entry->fd >=3D 0)
>                 return;
>
> -       dso_data->fd =3D open_dso(dso, machine, type);
> -       dso_data__set_status(dso, type,
> -                            dso_data->fd >=3D 0 ? DSO_DATA_STATUS_OK :
> -                                                DSO_DATA_STATUS_ERROR);
> +       fd =3D open_dso(dso, machine, entry);
> +       dso_data__set_status(dso, entry->type,
> +                            fd >=3D 0 ? DSO_DATA_STATUS_OK :
> +                                      DSO_DATA_STATUS_ERROR);
>  }
>
> -bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __mayb=
e_unused)
> +bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
>  {
> +       struct dso_data_entry *entry;
>         bool open;
>
>         mutex_lock(&dso__data_open_lock);
> -       open =3D dso__data(dso)->fd >=3D 0;
> +       down_read(&dso__data(dso)->lock);
> +       entry =3D dso_data__find_entry(dso, type);
> +       open =3D entry && entry->fd >=3D 0;
> +       up_read(&dso__data(dso)->lock);
>         mutex_unlock(&dso__data_open_lock);
>
>         return open;
>  }
>
> -/**
> - * dso__data_get_fd - Get dso's data file descriptor
> - * @dso: dso object
> - * @machine: machine object
> - *
> - * External interface to find dso's file, open it and
> - * returns file descriptor.  It should be paired with
> - * dso__data_put_fd() if it returns non-negative value.
> - */
> -bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
> +static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
> +                              enum dso_binary_type type, int *fd)
> +       __cond_acquires(true, &dso__data_open_lock)
>  {
> -       enum dso_binary_type type;
> +       struct dso_data_entry *entry;
>
>         *fd =3D -1;
> -       type =3D dso__find_binary_type(dso);
>         if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return false;
>
>         mutex_lock(&dso__data_open_lock);
>
> -       try_to_open_dso(dso, machine, type);
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +               goto out_unlock;
> +
> +       entry =3D dso_data__get_entry(dso, type);
> +       if (!entry)
> +               goto out_unlock;
> +
> +       try_to_open_dso(dso, machine, entry);
>
> -       *fd =3D dso__data(dso)->fd;
> +       *fd =3D entry->fd;
>         if (*fd >=3D 0)
>                 return true;
>
> +out_unlock:
>         mutex_unlock(&dso__data_open_lock);
>         return false;
>  }
>
> +/**
> + * dso__data_get_fd - Get dso's data file descriptor
> + * @dso: dso object
> + * @machine: machine object
> + *
> + * External interface to find dso's file, open it and
> + * returns file descriptor.  It should be paired with
> + * dso__data_put_fd() if it returns non-negative value.
> + */
> +bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
> +{
> +       return __dso__data_get_fd(dso, machine, dso__find_binary_type(dso=
), fd);
> +}
> +
>  void dso__data_put_fd(struct dso *dso __maybe_unused)
>  {
>         mutex_unlock(&dso__data_open_lock);
> @@ -1120,7 +1207,7 @@ enum dso_data_status dso__data_status(struct dso *d=
so,
>  }
>
>  #ifdef HAVE_LIBBPF_SUPPORT
> -static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
> +static ssize_t bpf_read(struct dso *dso, struct dso_data_entry *entry,
>                         u64 offset, char *data)
>  {
>         struct bpf_prog_info_node *node;
> @@ -1131,13 +1218,13 @@ static ssize_t bpf_read(struct dso *dso, enum dso=
_binary_type type,
>
>         node =3D perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_=
prog->id);
>         if (!node || !node->info_linear) {
> -               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
> +               dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ER=
ROR);
>                 return -1;
>         }
>
>         /* jited_prog_insns is only valid if bpil_offs_to_addr() converte=
d it */
>         if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))=
) {
> -               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
> +               dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ER=
ROR);
>                 return -1;
>         }
>
> @@ -1152,10 +1239,16 @@ static ssize_t bpf_read(struct dso *dso, enum dso=
_binary_type type,
>         return size;
>  }
>
> -static int bpf_size(struct dso *dso, enum dso_binary_type type)
> +static int bpf_size(struct dso *dso, enum dso_binary_type type,
> +                   struct dso_data_entry **entry_out, u64 *size_out)
>  {
>         struct bpf_prog_info_node *node;
>         struct dso_bpf_prog *dso_bpf_prog =3D dso__bpf_prog(dso);
> +       struct dso_data_entry *entry;
> +
> +       entry =3D dso_data__get_entry(dso, type);
> +       if (!entry)
> +               return -ENOMEM;
>
>         node =3D perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_=
prog->id);
>         if (!node || !node->info_linear) {
> @@ -1163,19 +1256,20 @@ static int bpf_size(struct dso *dso, enum dso_bin=
ary_type type)
>                 return -1;
>         }
>
> -       dso__data(dso)->file_size =3D node->info_linear->info.jited_prog_=
len;
> +       *size_out =3D node->info_linear->info.jited_prog_len;
> +       down_write(&dso__data(dso)->lock);
> +       entry->file_size =3D *size_out;
> +       up_write(&dso__data(dso)->lock);
> +       *entry_out =3D entry;
>         return 0;
>  }
>  #endif // HAVE_LIBBPF_SUPPORT
>
> -static void
> -dso_cache__free(struct dso *dso)
> +static void dso_cache__free_entry(struct dso_data_entry *entry)
>  {
> -       struct rb_root *root =3D &dso__data(dso)->cache;
> -       struct rb_node *next;
> +       struct rb_root *root =3D &entry->cache;
> +       struct rb_node *next =3D rb_first(root);
>
> -       down_write(&dso__data(dso)->lock);
> -       next =3D rb_first(root);
>         while (next) {
>                 struct dso_cache *cache;
>
> @@ -1184,12 +1278,26 @@ dso_cache__free(struct dso *dso)
>                 rb_erase(&cache->rb_node, root);
>                 free(cache);
>         }
> +}
> +
> +static void dso_cache__free(struct dso *dso)
> +{
> +       struct dso_data_entry *entry, *tmp;
> +
> +       down_write(&dso__data(dso)->lock);
> +       list_for_each_entry_safe(entry, tmp, &dso__data(dso)->entries, no=
de) {
> +               dso_cache__free_entry(entry);
> +               list_del(&entry->node);
> +               free(entry);
> +       }
>         up_write(&dso__data(dso)->lock);
>  }
>
> -static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
> +static struct dso_cache *__dso_cache__find(struct dso *dso,
> +                                          struct dso_data_entry *entry,
> +                                          u64 offset)
>  {
> -       const struct rb_root *root =3D &dso__data(dso)->cache;
> +       const struct rb_root *root =3D &entry->cache;
>         struct rb_node * const *p =3D &root->rb_node;
>         const struct rb_node *parent =3D NULL;
>         struct dso_cache *cache;
> @@ -1216,9 +1324,10 @@ static struct dso_cache *__dso_cache__find(struct =
dso *dso, u64 offset)
>  }
>
>  static struct dso_cache *
> -dso_cache__insert(struct dso *dso, struct dso_cache *new)
> +dso_cache__insert(struct dso *dso, struct dso_data_entry *entry,
> +                 struct dso_cache *new)
>  {
> -       struct rb_root *root =3D &dso__data(dso)->cache;
> +       struct rb_root *root =3D &entry->cache;
>         struct rb_node **p =3D &root->rb_node;
>         struct rb_node *parent =3D NULL;
>         struct dso_cache *cache;
> @@ -1276,25 +1385,25 @@ static ssize_t dso_cache__memcpy(struct dso_cache=
 *cache, u64 offset, u8 *data,
>  }
>
>  static ssize_t file_read(struct dso *dso, struct machine *machine,
> -                        enum dso_binary_type type, u64 offset, char *dat=
a)
> +                        struct dso_data_entry *entry, u64 offset, char *=
data)
>  {
>         ssize_t ret;
>
>         mutex_lock(&dso__data_open_lock);
>
>         /*
> -        * dso__data(dso)->fd might be closed if other thread opened anot=
her
> +        * entry->fd might be closed if other thread opened another
>          * file (dso) due to open file limit (RLIMIT_NOFILE).
>          */
> -       try_to_open_dso(dso, machine, type);
> +       try_to_open_dso(dso, machine, entry);
>
> -       if (dso__data(dso)->fd < 0) {
> -               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
> -               ret =3D dso__data(dso)->fd;
> +       if (entry->fd < 0) {
> +               dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ER=
ROR);
> +               ret =3D entry->fd;
>                 goto out;
>         }
>
> -       ret =3D pread(dso__data(dso)->fd, data, DSO__DATA_CACHE_SIZE, off=
set);
> +       ret =3D pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
>  out:
>         mutex_unlock(&dso__data_open_lock);
>         return ret;
> @@ -1302,7 +1411,7 @@ static ssize_t file_read(struct dso *dso, struct ma=
chine *machine,
>
>  static struct dso_cache *dso_cache__populate(struct dso *dso,
>                                              struct machine *machine,
> -                                            enum dso_binary_type type,
> +                                            struct dso_data_entry *entry=
,
>                                              u64 offset, ssize_t *ret)
>  {
>         u64 cache_offset =3D offset & DSO__DATA_CACHE_MASK;
> @@ -1315,14 +1424,14 @@ static struct dso_cache *dso_cache__populate(stru=
ct dso *dso,
>                 return NULL;
>         }
>  #ifdef HAVE_LIBBPF_SUPPORT
> -       if (type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> -               *ret =3D bpf_read(dso, type, cache_offset, cache->data);
> +       if (entry->type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> +               *ret =3D bpf_read(dso, entry, cache_offset, cache->data);
>         else
>  #endif
> -       if (type =3D=3D DSO_BINARY_TYPE__OOL)
> +       if (entry->type =3D=3D DSO_BINARY_TYPE__OOL)
>                 *ret =3D DSO__DATA_CACHE_SIZE;
>         else
> -               *ret =3D file_read(dso, machine, type, cache_offset, cach=
e->data);
> +               *ret =3D file_read(dso, machine, entry, cache_offset, cac=
he->data);
>
>         if (*ret <=3D 0) {
>                 free(cache);
> @@ -1332,7 +1441,7 @@ static struct dso_cache *dso_cache__populate(struct=
 dso *dso,
>         cache->offset =3D cache_offset;
>         cache->size   =3D *ret;
>
> -       old =3D dso_cache__insert(dso, cache);
> +       old =3D dso_cache__insert(dso, entry, cache);
>         if (old) {
>                 /* we lose the race */
>                 free(cache);
> @@ -1344,23 +1453,23 @@ static struct dso_cache *dso_cache__populate(stru=
ct dso *dso,
>
>  static struct dso_cache *dso_cache__find(struct dso *dso,
>                                          struct machine *machine,
> -                                        enum dso_binary_type type,
> +                                        struct dso_data_entry *entry,
>                                          u64 offset,
>                                          ssize_t *ret)
>  {
> -       struct dso_cache *cache =3D __dso_cache__find(dso, offset);
> +       struct dso_cache *cache =3D __dso_cache__find(dso, entry, offset)=
;
>
> -       return cache ? cache : dso_cache__populate(dso, machine, type, of=
fset, ret);
> +       return cache ? cache : dso_cache__populate(dso, machine, entry, o=
ffset, ret);
>  }
>
>  static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
> -                           enum dso_binary_type type, u64 offset,
> +                           struct dso_data_entry *entry, u64 offset,
>                             u8 *data, ssize_t size, bool out)
>  {
>         struct dso_cache *cache;
>         ssize_t ret =3D 0;
>
> -       cache =3D dso_cache__find(dso, machine, type, offset, &ret);
> +       cache =3D dso_cache__find(dso, machine, entry, offset, &ret);
>         if (!cache)
>                 return ret;
>
> @@ -1373,7 +1482,7 @@ static ssize_t dso_cache_io(struct dso *dso, struct=
 machine *machine,
>   * by cached data. Writes update the cache only, not the backing file.
>   */
>  static ssize_t cached_io(struct dso *dso, struct machine *machine,
> -                        enum dso_binary_type type, u64 offset,
> +                        struct dso_data_entry *entry, u64 offset,
>                          u8 *data, ssize_t size, bool out)
>  {
>         ssize_t r =3D 0;
> @@ -1382,7 +1491,7 @@ static ssize_t cached_io(struct dso *dso, struct ma=
chine *machine,
>         do {
>                 ssize_t ret;
>
> -               ret =3D dso_cache_io(dso, machine, type, offset, p, size,=
 out);
> +               ret =3D dso_cache_io(dso, machine, entry, offset, p, size=
, out);
>                 if (ret < 0)
>                         return ret;
>
> @@ -1403,32 +1512,60 @@ static ssize_t cached_io(struct dso *dso, struct =
machine *machine,
>  }
>
>  static int file_size(struct dso *dso, struct machine *machine,
> -                    enum dso_binary_type type)
> +                    enum dso_binary_type type,
> +                    struct dso_data_entry **entry_out, u64 *size_out)
>  {
>         int ret =3D 0;
>         struct stat st;
> +       struct dso_data_entry *entry;
> +       u64 size;
>
>         mutex_lock(&dso__data_open_lock);
>
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR) {
> +               ret =3D -1;
> +               goto out;
> +       }
> +
> +       entry =3D dso_data__get_entry(dso, type);
> +       if (!entry) {
> +               ret =3D -ENOMEM;
> +               goto out;
> +       }
> +
> +       down_read(&dso__data(dso)->lock);
> +       size =3D entry->file_size;
> +       up_read(&dso__data(dso)->lock);
> +
> +       if (size) {
> +               *entry_out =3D entry;
> +               *size_out =3D size;
> +               goto out;
> +       }
> +
>         /*
> -        * dso__data(dso)->fd might be closed if other thread opened anot=
her
> +        * entry->fd might be closed if other thread opened another
>          * file (dso) due to open file limit (RLIMIT_NOFILE).
>          */
> -       try_to_open_dso(dso, machine, type);
> +       try_to_open_dso(dso, machine, entry);
>
> -       if (dso__data(dso)->fd < 0) {
> +       if (entry->fd < 0) {
>                 dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
> -               ret =3D dso__data(dso)->fd;
> +               ret =3D entry->fd;
>                 goto out;
>         }
>
> -       if (fstat(dso__data(dso)->fd, &st) < 0) {
> +       if (fstat(entry->fd, &st) < 0) {
>                 ret =3D -errno;
>                 pr_err("dso cache fstat failed: %m\n");
>                 dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 goto out;
>         }
> -       dso__data(dso)->file_size =3D st.st_size;
> +       *size_out =3D st.st_size;
> +       down_write(&dso__data(dso)->lock);
> +       entry->file_size =3D *size_out;
> +       up_write(&dso__data(dso)->lock);
> +       *entry_out =3D entry;
>
>  out:
>         mutex_unlock(&dso__data_open_lock);
> @@ -1436,24 +1573,48 @@ static int file_size(struct dso *dso, struct mach=
ine *machine,
>  }
>
>  static int __dso__data_file_size(struct dso *dso, struct machine *machin=
e,
> -                                enum dso_binary_type type)
> +                                enum dso_binary_type type,
> +                                struct dso_data_entry **entry_out,
> +                                u64 *size_out)
>  {
> -       if (dso__data(dso)->file_size)
> -               return 0;
> +       struct dso_data_entry *entry;
> +       u64 size =3D 0;
>
>         if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return -1;
> +
> +       down_read(&dso__data(dso)->lock);
> +       entry =3D dso_data__find_entry(dso, type);
> +       if (entry)
> +               size =3D entry->file_size;
> +       up_read(&dso__data(dso)->lock);
> +
> +       if (entry && size) {
> +               *entry_out =3D entry;
> +               *size_out =3D size;
> +               return 0;
> +       }
> +
>  #ifdef HAVE_LIBBPF_SUPPORT
>         if (type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> -               return bpf_size(dso, type);
> +               return bpf_size(dso, type, entry_out, size_out);
>  #endif
> -       return file_size(dso, machine, type);
> +       return file_size(dso, machine, type, entry_out, size_out);
>  }
>
> -void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type =
__maybe_unused,
> -                            u64 size)
> +int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
> +                           u64 size)
>  {
> -       dso__data(dso)->file_size =3D size;
> +       struct dso_data_entry *entry;
> +
> +       entry =3D dso_data__get_entry(dso, type);
> +       if (!entry)
> +               return -ENOMEM;
> +
> +       down_write(&dso__data(dso)->lock);
> +       entry->file_size =3D size;
> +       up_write(&dso__data(dso)->lock);
> +       return 0;
>  }
>
>  /**
> @@ -1465,31 +1626,38 @@ void dso__data_set_file_size(struct dso *dso, enu=
m dso_binary_type type __maybe_
>   */
>  off_t dso__data_size(struct dso *dso, struct machine *machine)
>  {
> -       if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso=
)))
> +       struct dso_data_entry *entry;
> +       u64 size;
> +
> +       if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso=
),
> +                                 &entry, &size))
>                 return -1;
>
>         /* For now just estimate dso data size is close to file size */
> -       return dso__data(dso)->file_size;
> +       return size;
>  }
>
>  static ssize_t data_read_write_offset(struct dso *dso, struct machine *m=
achine,
>                                       enum dso_binary_type type, u64 offs=
et,
>                                       u8 *data, ssize_t size, bool out)
>  {
> +       struct dso_data_entry *entry;
> +       u64 fsize;
> +
>         if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return -1;
>
> -       if (__dso__data_file_size(dso, machine, type))
> +       if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
>                 return -1;
>
>         /* Check the offset sanity. */
> -       if (offset > dso__data(dso)->file_size)
> +       if (offset > fsize)
>                 return -1;
>
>         if (offset + size < offset)
>                 return -1;
>
> -       return cached_io(dso, machine, type, offset, data, size, out);
> +       return cached_io(dso, machine, entry, offset, data, size, out);
>  }
>
>  /**
> @@ -1644,20 +1812,13 @@ uint16_t dso__e_machine_endian(struct dso *dso, s=
truct machine *machine, uint32_
>                 return EM_NONE;
>         }
>
> -       mutex_lock(&dso__data_open_lock);
> -
> -       /*
> -        * dso__data(dso)->fd might be closed if other thread opened anot=
her
> -        * file (dso) due to open file limit (RLIMIT_NOFILE).
> -        */
> -       try_to_open_dso(dso, machine, dbt);
> -       fd =3D dso__data(dso)->fd;
> -       if (fd >=3D 0)
> +       if (__dso__data_get_fd(dso, machine, dbt, &fd)) {
>                 e_machine =3D dso__read_e_machine_endian(dso, fd, e_flags=
, is_big_endian);
> -       else if (e_flags)
> +               dso__data_put_fd(dso);
> +       } else if (e_flags) {
>                 *e_flags =3D 0;
> +       }
>
> -       mutex_unlock(&dso__data_open_lock);
>         return e_machine;
>  }
>
> @@ -1981,9 +2142,8 @@ struct dso *dso__new_id(const char *name, const str=
uct dso_id *id)
>                 refcount_set(&dso->refcnt, 1);
>                 data =3D &dso->data;
>                 init_rwsem(&data->lock);
> -               data->cache =3D RB_ROOT;
> -               data->fd =3D -1;
>                 INIT_LIST_HEAD(&data->open_entry);
> +               INIT_LIST_HEAD(&data->entries);
>         }
>         return res;
>  }
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index d0b86793a9fb795e..9824649796617b65 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -305,13 +305,11 @@ struct dso_cache {
>
>  struct dso_data {
>         struct rw_semaphore lock;
> -       struct rb_root   cache;
>         struct list_head open_entry;
> -       int              fd;
> +       struct list_head entries;
>         u32              status_seen;
>         u32              status_ok;
>         u32              status_error;
> -       u64              file_size;
>  #ifdef HAVE_LIBUNWIND_SUPPORT
>         u64              elf_base_addr;
>         u64              debug_frame_offset;
> @@ -947,7 +945,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine=
 *machine, int *fd)
>  void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
>  void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lo=
ck);
>
> -void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,=
 u64 size);
> +int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, =
u64 size);
>  off_t dso__data_size(struct dso *dso, struct machine *machine);
>  ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
>                               u64 offset, u8 *data, ssize_t size);
> diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
> index 3bcb8b34939d15ea..f11bb87c99245ad5 100644
> --- a/tools/perf/util/machine.c
> +++ b/tools/perf/util/machine.c
> @@ -799,8 +799,10 @@ static int machine__process_ksymbol_register(struct =
machine *machine,
>                 }
>                 if (event->ksymbol.ksym_type =3D=3D PERF_RECORD_KSYMBOL_T=
YPE_OOL) {
>                         dso__set_binary_type(dso, DSO_BINARY_TYPE__OOL);
> -                       dso__data_set_file_size(dso, DSO_BINARY_TYPE__OOL=
,
> -                                               event->ksymbol.len);
> +                       err =3D dso__data_set_file_size(dso, DSO_BINARY_T=
YPE__OOL,
> +                                                     event->ksymbol.len)=
;
> +                       if (err)
> +                               goto out;
>                         dso__set_loaded(dso);
>                 } else if (event->ksymbol.ksym_type =3D=3D PERF_RECORD_KS=
YMBOL_TYPE_BPF &&
>                            is_bpf_image(event->ksymbol.name)) {
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
