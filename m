Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482644;
	b=mB2HCXruZh67wcuf1UvwV393IvUPOlIuU+i7kn23qQ2BT0TtvmXGY3JYhmsrQCXbYKk3
	 NT6N/lBKn/ZcM8TehWM1z547DV5KE9cLMOVrmXWbUklcZfC+G0u2ZkLGE7PA4RQQU7f/E
	 SQ14gAeeOR7aEHlOUiFK1K2/MXcoH+ETPGx0PeHLgxEKpxjikPNk2WT5Yr+gMH2LuDgPu
	 0d+RokrMvP9OY7ERzmkMTPgGLv5Q6njVaI6zJexWHVkbgSGNNWuXaPATB91iXHvMshoWe
	 ZpjfAlFF7kr99kelYmShbBmqSezzSUcXAiYJ1597ymRAC1n/F+U3mPwFWrzcQxrV/6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
	b=im5U212VyZKHTJOm9XqwIoJOAZJ9saLcfBp0FoCD/MKluawN1xf6guIJZ676oNCzXXkF
	 CF1CEe7ig/afi7KQ8XBAMDXSuWqtFWp2P9wBEjdt+jQCGij8WomaHyfAtaXyIBzWl1Mnf
	 AB1Up6Yej9YxGlwGHAVmF5O0X7P7T7N/g/bO/W3IQgVr7WflIwkl8LjJvdZIfK6fxfp6K
	 eoKSjzKSvqaJCw3xz0FkHgalxbN1uO+3Q9Hyj3PPFJm1vu109EH7Taj5EjVpoxRytRoDR
	 6dfcVK3XS/Tzrp5TD3rBHJIAgnL7VsTiCalF6ULKLSa4FKodt/j0HI06lHe6slcSY/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Jg/2pM67";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786AB606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jg/2pM67
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560369c1dbbso168211cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482642; cv=none;
        d=google.com; s=arc-20260327;
        b=I02GSI9hfCGFnze0E0yl5Ykl0k5mfxAvhMMZTNqTbvOlaLpWOdwGmW3MdZ8Y+ZIKQ0
         QU//lJJ759KDsrxy8wWhzGX6LEmVxW9+F1XBmUAVDpkzbAY1cwPkmLKvHWZeD+xRXv6L
         4U+4tkzQoxDuB1cYgbf8uTjYEtot9LwjG/Bqi14fdARe7Y7vjh+sWaVh1Y3rPoJO1q6p
         TIHfGTEtSy6GwlXjyZIhGMLHLgN4wC0KshtXI1SdPgjrY9oP0abzX6wjzaorQBH0K8EW
         a7hhUI568rv5qLZ+8qEeFUEUZprBD3J+b+SLjZnB1qO6k0YIJu+5ghPqmoqeZLVKEyo7
         T8IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
        fh=i16Vi0UdbbmwZVUZZ/EmmqDwiqV6DcTUdRZ5YfMBjsY=;
        b=HxClFTjVmbnKombFxovD0W93IMMYn3rFMAOrKQiFAE+//ng4N7+B3VaeNU1lWc7DaT
         vnhipMhnIZYcOnPv2SDcVeUMYujLePOZYQIjUMSwVrP7V4YXp9+xk7XrmpBbdzmbtJ6H
         xbwPWHdtU2UaxjiN5sClm3r6U6m++txayX9ktDhJF9Y5fUvdkkW/hmJeW+r2b0VOq9+2
         tJbNZK51dd/KZsJZKdnm3Rrm+L9CnCUnnUS+heaiW9lKaVZzPR1ZtwfBV9ERfRxhVsy5
         JWu04WyIHvM/gwwpSlpFmHbyYIEoHcsKIT+oGED3ylmMn8N9CCM0itLGlW1LkBq6bwAP
         1j/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797482642; x=1798087442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
        b=Jg/2pM67J25UjlLOI6bQWPD0ig8gegGykY22qiaaSh6g4TCLO5Ygrc9943U7Nen8VV
         /Ld9qSXrdBvV0agt0Eiw4xGFx/JS/rxgdZ5kNoOr83QpFlrOZ0oeuK1yTmYyZ+BULGlg
         y9Yfazvc0sFIBBwNSG+b+VCJGVa/qkR6/dDIZlFM4LMva2I/hN5qll/A8KaGB4FBBrGc
         cqfDHKdfkyPItxxECoWTF1c9snVBNYu+nhfgDMbjB1PzISsPYmzhcGcYGILFp8bmAtV0
         qdXtCA6hzee0TQrjm2kDapMoZ6C9cw+tnznuc9We6NeI0th3hMO2JFin9BpgjcGUuhRL
         QP+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482642; x=1798087442;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
        b=hvWHhb3pBZ8SYNAkyW64HfIZo2kugkmMmWmg2EbNLF2pnWvrrP8e0GSREHjI4/jpPH
         Brf5e9y9l90XTUB3STdlHtO+afEdlRgfKbhJ/m7Kt6qhqnLir/Wbnd49HYUZl0Ouw+94
         V9S+7J0TGe7WnPECxjGAfgXcR2GhajQWWAfQqnSBwklbCkxEeAy31eKrsRiWjl8vQw9H
         OfQRUchebU/TX2ybgMq9It0sL/nZys3UnhhfRYvyI5tRFJ/QkbwkPKkr0KMm5D1B1rZk
         blEQphoiMt7LWugVDTQAhzIiGl+TlFoeXc9MyTh02G/pCwJvJtV+TOsCCdJcXzJfaHqS
         4VsA==
X-Forwarded-Encrypted: i=1; AL+hErG/Wc+2HGIGdhSQGZbxb31o+GR+y0juYDZY/sPmC3mcNHRowpKcSstUVGHPR0K6+QhO8Eh6oPjIHqGjSy55aYEA@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ZJTPrrywA/BKYgvgSATMVklxeozRCoacNh6Go8dRnuJe6p3j
	bugsefTGLogjaWeWglFf2HkpYCazSUFcDxm2LVoXcKePQMqxq+Ygqj0HeWjxubtJcLkj7+40dks
	MV32I4lOB0Day6HruzX4EtL5jWQCW7vhAFxZkfQlK
X-Gm-Gg: AZFdTZcqcJwMDp6+oUV4u9d4+vBZaTKz9MhPzl220v8Ni00KvcGcUB8fRQLzRY+8Vlu
	ZJXlJgmS7seZIhmJXr1EwOeAAbQ8GPeXaBpHcbo6qGtmaynWA32nefPSd60G5gCYmtAADYqHZ5b
	m9zEZL1vmatNxH5S/FlZERa1bmPzQVpuUlVjH8Wm482gVwao2/72Rx0SmC3jL4A+jkmhwTh5om6
	j6P9i31B7hJsSrNlKjKB8Fq9undfpag13fTjeQ3a/27GnnPhUi9H4Wyaax4VYtRgOwY0E9IcCPG
	lcRJt8rOVhfY0Q+SMW9KmKb9bcgHYChSgfydOo/bPG9+dLZHYAe5yUQqrpiJ+zY/0xLEKj4NyHf
	3HUY+Vf7OqKXUvKYDWKvbqjhtyP2vr1I4HpaRq3QP9w1pYAhxMgRe6mHcXA==
X-Received: by 2002:a05:622a:8709:b0:560:44de:3f5c with SMTP id
 d75a77b69052e-5604af313a0mr6231741cf.22.1797482641523; Wed, 16 Dec 2026
 20:44:01 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-24-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-24-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 20:43:49 -0800
X-Gm-Features: Aa3M54rvBl_FpKvzXx82Gic9EQTnwn09S8cKlq818ztBtboU5n53izH3udK9ZpE
Message-ID: <CAP-5=fVK2G+w18gNPcuHkfpmzRA2b+HLcQjEEMoae8P8p=frXg@mail.gmail.com>
Subject: Re: [PATCH v7 23/29] perf dso: Order dso__lock() before dso__data_open_lock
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
> Previously, dso__data_open_lock was held while acquiring dso__lock(dso)
> in __open_dso(), open_dso(), and __dso__find_binary_type(), which
> prevented callers holding dso__lock(dso) from using the DSO data cache
> without risking a lock-order inversion.
>
> Extract try_to_open_dso_locked() (keeping mount namespace enter/exit,
> filename resolution including DEBUGLINK EMFILE retry, and open inside a
> single cycle while holding both locks).  In try_to_open_dso(), drop
> dso__data_open_lock, re-acquire dso__lock(dso) and dso__data_open_lock
> in canonical order, re-check dso__data_status(), call
> try_to_open_dso_locked(), and unlock dso__lock(dso) while keeping
> dso__data_open_lock held so waiting threads avoid duplicate opens and
> the returned fd cannot be evicted before use.
>
> Check try_to_open_dso()'s return value in dso__data_get_fd().  Narrow
> dso__data_open_lock in __dso__find_binary_type() to only guard
> close_first_dso() on EMFILE retries, and do not set bintype_searched on
> transient EMFILE failures so a retry race cannot permanently cache
> DSO_BINARY_TYPE__NOT_FOUND.

It's strange that compiler-context-analysis hasn't got the
acquired_after/before attribute that let's the lock order to be
statically specified and checked by clang with -Wthread-safety.

I'm confused what a "try to open" should mean with two statically
known locks as shouldn't the "try" part of that be known ahead of
trying? And the commit message doesn't make clear if a try fails what
the caller is supposed to do.

Thanks,
Ian


> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 205 +++++++++++++++++++++---------------------
>  1 file changed, 102 insertions(+), 103 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 661dc2aa0fd4bbd0..3de636379aab61c5 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -603,24 +603,16 @@ dso_data__get_entry(struct dso *dso, enum dso_binar=
y_type type)
>
>  static void close_first_dso(void);
>
> -static int do_open(char *name) __must_hold(&dso__data_open_lock)
> +static int do_open_once(char *name)
>  {
> -       int err =3D 0;
> +       int fd =3D open(name, O_RDONLY|O_CLOEXEC);
> +       int err;
>
> -       do {
> -               int fd =3D open(name, O_RDONLY|O_CLOEXEC);
> -
> -               if (fd >=3D 0)
> -                       return fd;
> -
> -               err =3D errno;
> -               pr_debug("dso open failed: %m\n");
> -               if (!dso__data_open_cnt || err !=3D EMFILE)
> -                       break;
> -
> -               close_first_dso();
> -       } while (1);
> +       if (fd >=3D 0)
> +               return fd;
>
> +       err =3D errno;
> +       pr_debug("dso open failed: %m\n");
>         return err ? -err : -EINVAL;
>  }
>
> @@ -699,8 +691,9 @@ static char *__dso__get_filename(struct dso *dso, con=
st char *root_dir,
>                         /*
>                          * Use a standard errno value, not the negative c=
ustom
>                          * DSO_LOAD_ERRNO stored in dso__load_errno(dso):
> -                        * __open_dso() computes fd =3D -errno, so a nega=
tive
> -                        * errno produces a positive fd that looks valid.
> +                        * try_to_open_dso_locked() computes fd =3D -errn=
o, so a
> +                        * negative errno produces a positive fd that loo=
ks
> +                        * valid.
>                          */
>                         errno =3D EIO;
>                         goto out;
> @@ -747,74 +740,7 @@ void dso__put_filename(struct dso *dso __maybe_unuse=
d, char *filename, bool deco
>         free(filename);
>  }
>
> -static int __open_dso(struct dso *dso, struct machine *machine,
> -                     enum dso_binary_type type)
> -       __must_hold(&dso__data_open_lock)
> -{
> -       int fd =3D -EINVAL;
> -       char *name;
> -       bool decomp =3D false;
> -
> -       mutex_lock(dso__lock(dso));
> -
> -       errno =3D 0;
> -       name =3D dso__get_filename(dso, machine ? machine->root_dir : "",=
 &decomp,
> -                                type);
> -       if (name) {
> -               fd =3D do_open(name);
> -       } else {
> -               if (errno =3D=3D 0)
> -                       errno =3D ENOENT;
> -               fd =3D -errno;
> -       }
> -
> -       dso__put_filename(dso, name, decomp);
> -       mutex_unlock(dso__lock(dso));
> -       return fd;
> -}
> -
>  static void check_data_close(void);
> -
> -/**
> - * open_dso - Open DSO data file
> - * @dso: dso object
> - * @machine: machine object
> - * @entry: DSO data entry for the target binary type
> - *
> - * Open @dso's data file descriptor and updates
> - * list/count of open DSO objects.
> - */
> -static int open_dso(struct dso *dso, struct machine *machine,
> -                   struct dso_data_entry *entry)
> -       __must_hold(&dso__data_open_lock)
> -{
> -       int fd;
> -       struct nscookie nsc;
> -       bool nsenter =3D dso_binary_type__needs_ns(entry->type);
> -
> -       if (nsenter) {
> -               mutex_lock(dso__lock(dso));
> -               nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> -               mutex_unlock(dso__lock(dso));
> -       }
> -       fd =3D __open_dso(dso, machine, entry->type);
> -       if (nsenter)
> -               nsinfo__mountns_exit(&nsc);
> -
> -       if (fd >=3D 0) {
> -               /*
> -                * Check if adding the new descriptor crosses the allowed=
 open
> -                * DSO limit before updating entry->fd or dso__data_open.
> -                */
> -               check_data_close();
> -               entry->fd =3D fd;
> -               dso__list_add(dso);
> -               return entry->fd;
> -       }
> -
> -       return fd;
> -}
> -
>  static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&ds=
o__data_open_lock)
>  {
>         if (entry->fd >=3D 0) {
> @@ -1031,7 +957,6 @@ static int dso__find_binary_type_locked(struct dso *=
dso)
>
>  #define FIND_MAX_RETRY  3
>  static int __dso__find_binary_type(struct dso *dso)
> -       __must_hold(&dso__data_open_lock)
>  {
>         int ret;
>         int retry =3D 0;
> @@ -1042,17 +967,17 @@ static int __dso__find_binary_type(struct dso *dso=
)
>         mutex_unlock(dso__lock(dso));
>
>         if (ret =3D=3D -1 && retry++ < FIND_MAX_RETRY) {
> +               mutex_lock(&dso__data_open_lock);
>                 if (dso__data_open_cnt) {
>                         close_first_dso();
> +                       mutex_unlock(&dso__data_open_lock);
>                         goto again;
>                 }
> +               mutex_unlock(&dso__data_open_lock);
>         }
>
>         if (ret =3D=3D -1) {
>                 mutex_lock(dso__lock(dso));
> -               if (!dso__bintype_searched(dso) &&
> -                   dso__binary_type(dso) =3D=3D DSO_BINARY_TYPE__NOT_FOU=
ND)
> -                       dso__set_bintype_searched(dso);
>                 ret =3D dso__binary_type(dso);
>                 mutex_unlock(dso__lock(dso));
>         }
> @@ -1063,16 +988,10 @@ static int __dso__find_binary_type(struct dso *dso=
)
>
>  enum dso_binary_type dso__find_binary_type(struct dso *dso)
>  {
> -       int ret;
> -
>         if (dso__bintype_searched(dso))
>                 return dso__binary_type(dso);
>
> -       mutex_lock(&dso__data_open_lock);
> -       ret =3D __dso__find_binary_type(dso);
> -       mutex_unlock(&dso__data_open_lock);
> -
> -       return ret;
> +       return __dso__find_binary_type(dso);
>  }
>
>  static void dso_data__set_status(struct dso *dso, enum dso_binary_type t=
ype,
> @@ -1105,17 +1024,11 @@ static void dso_data__set_status(struct dso *dso,=
 enum dso_binary_type type,
>         }
>  }
>
> -static int try_to_open_dso(struct dso *dso, struct machine *machine,
> -                          struct dso_data_entry *entry)
> +static int set_open_status(struct dso *dso, struct dso_data_entry *entry=
, int fd)
>         __must_hold(&dso__data_open_lock)
>  {
> -       int fd;
>         enum dso_data_status status;
>
> -       if (entry->fd >=3D 0)
> -               return 0;
> -
> -       fd =3D open_dso(dso, machine, entry);
>         if (fd >=3D 0) {
>                 entry->emfile_retries =3D 0;
>                 status =3D DSO_DATA_STATUS_OK;
> @@ -1132,6 +1045,91 @@ static int try_to_open_dso(struct dso *dso, struct=
 machine *machine,
>         return fd >=3D 0 ? 0 : fd;
>  }
>
> +static int register_open_fd(struct dso *dso, struct dso_data_entry *entr=
y, int fd)
> +       __must_hold(&dso__data_open_lock)
> +{
> +       /*
> +        * Check if adding the new descriptor crosses the allowed open DS=
O
> +        * limit before updating entry->fd or dso__data_open.
> +        */
> +       check_data_close();
> +       entry->fd =3D fd;
> +       dso__list_add(dso);
> +       return set_open_status(dso, entry, fd);
> +}
> +
> +static int try_to_open_dso_locked(struct dso *dso, struct machine *machi=
ne,
> +                                 struct dso_data_entry *entry)
> +       __must_hold(dso__lock(dso))
> +       __must_hold(&dso__data_open_lock)
> +{
> +       struct nscookie nsc;
> +       bool nsenter =3D dso_binary_type__needs_ns(entry->type);
> +       bool decomp =3D false;
> +       char *name;
> +       int fd;
> +
> +       if (entry->fd >=3D 0)
> +               return 0;
> +
> +       if (nsenter)
> +               nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> +       do {
> +               errno =3D 0;
> +               name =3D dso__get_filename(dso, machine ? machine->root_d=
ir : "",
> +                                        &decomp, entry->type);
> +               if (!name) {
> +                       fd =3D errno ? -errno : -ENOENT;
> +                       if (fd !=3D -EMFILE || !dso__data_open_cnt)
> +                               break;
> +                       close_first_dso();
> +                       continue;
> +               }
> +               do {
> +                       fd =3D do_open_once(name);
> +                       if (fd !=3D -EMFILE || !dso__data_open_cnt)
> +                               break;
> +                       close_first_dso();
> +               } while (1);
> +               dso__put_filename(dso, name, decomp);
> +               break;
> +       } while (1);
> +       if (nsenter)
> +               nsinfo__mountns_exit(&nsc);
> +
> +       if (fd >=3D 0)
> +               return register_open_fd(dso, entry, fd);
> +       return set_open_status(dso, entry, fd);
> +}
> +
> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +                          struct dso_data_entry *entry)
> +       __must_hold(&dso__data_open_lock)
> +{
> +       int ret;
> +
> +       if (entry->fd >=3D 0)
> +               return 0;
> +
> +       /*
> +        * Keep lock ordering as dso__lock() -> dso__data_open_lock.  Re-=
acquire
> +        * both in canonical order so waiting threads re-check entry->fd =
instead
> +        * of opening duplicates, and unlock dso__lock() while keeping
> +        * dso__data_open_lock held so entry->fd cannot be evicted on ret=
urn.
> +        */
> +       mutex_unlock(&dso__data_open_lock);
> +       mutex_lock(dso__lock(dso));
> +       mutex_lock(&dso__data_open_lock);
> +
> +       if (dso__data_status(dso, entry->type) =3D=3D DSO_DATA_STATUS_ERR=
OR)
> +               ret =3D -1;
> +       else
> +               ret =3D try_to_open_dso_locked(dso, machine, entry);
> +
> +       mutex_unlock(dso__lock(dso));
> +       return ret;
> +}
> +
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
>  {
>         struct dso_data_entry *entry;
> @@ -1177,7 +1175,8 @@ bool dso__data_get_fd(struct dso *dso, struct machi=
ne *machine,
>         if (!entry)
>                 goto out_unlock;
>
> -       try_to_open_dso(dso, machine, entry);
> +       if (try_to_open_dso(dso, machine, entry) < 0)
> +               goto out_unlock;
>
>         *fd =3D entry->fd;
>         if (*fd >=3D 0)
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
