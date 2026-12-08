Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761894;
	b=M26RWKflgXR8MAAgUCa/yAoYlKuIK3ZwHuCfORFM/bY796EJzxW/51hNsrdQRIaKnDjS
	 A2tx5IrK9cdKxFd5zx1y4AbLZEWDrbCC+/fo2hg0JesSxqCrAClv3M9gBDJBrVqmSyzAf
	 dr+G0YCU+fe/57AWolx4kI7bU1jA/S/s1iFOnoKWNy4lLj61Ndv1ramhOBWRbJ5htM1u3
	 794JpCZjzCrPTYgHmklVlyZE1536NcCjdgczmwenQdnw5i8b4KVuAWXvQkl1aWVd3CHT4
	 zBhFbkq2Mp9IbPT31IG5fMSRrzJ3fK9n3+1c5eBZQ07qU81mylKTwt4Z16PfIVqZnwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
	b=YUl0IvP9cn5G347j/Cc46qQntxxROW10DhMZkUKEus4GzgWOWoJkpet5/Gj1SAQz5sWL
	 26VSypybH9C6wxnPH4NkFydUcUjYZI3Gz1HpOIVf8FL9wzyyQ2L6WFJt9XrUwTPmGy2ZI
	 3h3b862kscTnsn4LvW/x693kO7fdiO3P5RBpqDmNyd6E1yw+q3QTtkJc83qQtt+bMETAr
	 nD6ldxZz1ZcjMsBtBFEPuYWvJBnPXsNYIE8zIUN1D6c1njnv18wFvhvlIRQn2/HZZXXFq
	 ABqFxs1ZPMzX+aa1avwrJUE0zAsO8kqMgimwXVPPQtKTpBjsvjgBo9HaX+ka1T7FwtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=x8SZh1pd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C8C606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=x8SZh1pd
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67bee1f693bso223235d50.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761893; cv=none;
        d=google.com; s=arc-20260327;
        b=mQ5vkAxiS9atwWyyjGz9/O4wtdLe+oe3xn6KuXfxIclE6anssH32I5KIuQ5UQyU25m
         Mv5W402ce949lF1cF1Wma3GDPMAH0AYjsBoa8fku+LFmsgQZB79gobpmF/c7WPfle4+s
         cyso1+5JLJCl8kpfPR+vjaLIpKACsSEV7DU1aJYHcbEH2nD8WK7h2abx4e+OWXJ5zWV/
         UfO/U7EO1hMN5I5FE6uqbYLflxcUNaegDUfi8oyDhy5rWlKMrUi2nrtyumEjasA6/Id1
         uNq2b1duFE2D5LANSl07Gd/6ufn6F99mhJXxciM5o9V0hguD1+X+OkXr5lw20+S/qGIX
         mTGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
        fh=MGlNnfgEnDASQ91hTi31DZN3QksNO8jo3+XkcAXzIao=;
        b=PsOxiQKNYg/mhUij1sDGLgMY5DPzgSzQ1HebmtmYEl8OYigWHG9PATEhA6qrP36lIj
         b8E1J+b9zSmGEzfx71THnThEsARSDR9RjVc+7a8g7UKxZl/JXWGDraz9QTP8Rs9hVh9d
         JFcI8+mqaX5yE9dWHN9ME8E0OaVFAx5gxtGBtg58Sah83BzBJe/x1relHJ/UZw5YyKGc
         k3OMRUNvWfySoAjviQwdMzNtKdlo92BcoDIF1SaWUMIYa1odcmv+j2lpKJCgtrhCLxl2
         j6IxNxFh7OsBaX4OOVSn5oQNKWYMS7d9KBVvVom1AjEoCfwVuacxA9ivTagBHLJCYuU0
         sRQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761893; x=1797366693; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
        b=x8SZh1pd4fKqmJywUH1fcs+1rzidyVyR2x/yb3o6v425b6OrONmDMKZTMjakA11I55
         UrNCcInc/TkJ02IhdWML+FZN7SX9haPsVifpAtOFv61CXKW8ykmZCpYgJBz6lvTAfBr0
         Z2nv8wCS3kuBOspxCE8FfepvPpiIt2SAWytow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761893; x=1797366693;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
        b=uf707pvBz1cEdfVw6Wl5miA6azo1e5OS489bmkn2B1KPolTAPbJ4c56v/ghC4fz5Jp
         4plnRAh5bUpHZBr5Rje7oY76c6mZpGiHRHJPDy3QkRjyIqh+dO1FvHZly5AbGOjutGQI
         0XscrdqevLwe1UjB+gRxVfbfizfm6SQaVZ9KFEeujkRW3AHeJgdFZzJvu78zafDI9b3s
         6Q5YxVrSuWVVkAn1t54A9RzZf9tqa6CtoVQWVbumK87jyqIUTVPH79L4SMhQrX/m1rkC
         e2roAmI2UUGdSO9+BmpzRiOIQbYQWikX4mwkWl0lshuBPUdFeAQSLf1yjJ3bFYVoGJrL
         odmw==
X-Forwarded-Encrypted: i=1; AL+hErFZPzTfjHKoRD66z0v6ArWuK9CjlJNvNrTbP8oSGoaIYR2tGHjQHCxHAuj7F5zAbv5D345k6si2VtU9BTq+N2/f@vger.kernel.org
X-Gm-Message-State: AB4q+uFI+OaD3UTAGr9i0ca8wzulFqFlRC3s2Fc7kPAWbRIVIc0dGcKf
	bqaPRSXu5f6phlZJ1zEaw0DiMXoHhNu7tZR+VxmTtzNnTjUHuVQpKg5ZpTYvDFdl2QXvhdWWbl6
	d13uAS0izYxwnjaBlCY/iVALtE2BDdsD1rcr4sOh/8A==
X-Gm-Gg: AZFdTZeWL0550t7/7f43gQsqjznnj6DxwOkIxyRMZZmJT7fezqzF8pbSeGfIzBJ++7i
	3siX/6uoByhQ2V8uxKIzHtRDmx/PLEiSIXajR+EVCiSsmK1GkMCZj9aGNVIu4gQokuPhvYslV3k
	dsFKUn8Kopp8sfFcrsCJlPwJM0Ve8W5xu0FLCXAQc1t6q5K6lfoYRMTY4KNak/MkGlfu9RK1IZp
	HidEh3/TZ7UI2VMwS9Q8+Tgby2izVMIh6cvieRuyCVxsSOD0rcbJxif9KLRL61U92HUdFGap9Cs
	C/+d0pnZDEXyfaANMwFl/MPV9p7/hyeyNdGhgjEs/AaqjYh3yBrFJrDWD0xySqpmyh9tbe9BicQ
	165KaKd4AIB4fRqqES4zqocvZ0gUNy5eAFQ0bpyKt8WzBdRxIlTQxWtrrslM01GwhMyXyzA==
X-Received: by 2002:a05:690e:400b:b0:67c:257a:cba6 with SMTP id
 956f58d0204a3-6802db3f256mr127625d50.62.1796761892834; Tue, 08 Dec 2026
 12:31:32 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-21-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-21-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:31:16 -0800
X-Gm-Features: Aa3M54qPzqZaBUCSuNqrQbQET69e95tpPA9cm8KbhfBJwy7oa6CeF4PvIg_7XyA
Message-ID: <CA+w=M=QWccO=P+rEXukugtpz3UmJvSDa3hOtNYWjZ4nvJc=xtQ@mail.gmail.com>
Subject: Re: [PATCH v1 20/21] perf symbols: Use dso data cache in dso__load_symbol_names()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> +static ssize_t read_name_bytes(struct dso *dso, int fd, u64 off,
> +       char *buf, size_t size)
> +{
> + if (fd >= 0)
> + return pread(fd, buf, size, off);
> +
> + return dso__data_read_offset(dso, /*machine=*/NULL,
> +     dso__symtab_type(dso), off,
> +     (u8 *)buf, size);
> +}

Once a name is strdup()ed into sym->name, we don't read it from the
file again. The 4 KiB blocks still sit in the cache until dso__delete().
That's small for sample-time lookups: max RSS on my recording was
182 MiB with or without this patch. But dso__named_symbols() reads
every name. After a full walk the cache holds most of .strtab and
.dynstr in addition to the copies. For the 338 MiB binary that's up
to 35.9 MiB + 20.3 MiB.

Since the blocks don't get reused, could we pread() directly from the
cached fd? dso__data_get_fd() returns with dso__data_open_lock held.
For a full walk I'd dup() the fd under the lock and pread() outside
it, or take and drop the lock for each chunk of names. That way other
DSO data readers don't have to wait for the whole batch. We'd keep the
openat reduction (1,223 -> 52 on my recording) and drop
read_name_bytes().

>  /*
> - * A name that cannot be read becomes "[unknown]". The file name is built
> - * again and opened in perf's mount namespace, so lazy names must only be
> - * created for a symbol table file that perf opened there by that name.
> + * A name that cannot be read becomes "[unknown]". Reading via the DSO data
> + * cache opens the file in perf's mount namespace unless dso_binary_type
> + * requires nsenter, so lazy names must only be created for a symbol table
> + * file that perf opened there by that name.
>   */

Before this patch we'd always reopen in perf's namespace.
dso__can_reopen_symtab() only allows lazy names if the load-time open
was there too. With the cache, open_dso() enters dso__nsinfo(dso) if
the type needs it, and map__new() can replace the DSO's nsinfo on a
later mmap. That means we can load a DSO in perf's namespace and read
its names later in the target namespace. Is that what you want? I
don't think it needs a guard, but the comment above
dso__can_reopen_symtab() still says the reopen is in perf's namespace,

One small thing: dso__load_symbol_names() now runs under lazy_lock only,
so read_name_bytes() reads dso__symtab_type(dso) without
dso__lock(dso). symtab_type shares a bitfield word with binary_type,
which dso__find_binary_type_locked() writes under dso__lock(dso).
TSan would flag that as a data race. The value is always right since
symtab_type doesn't change after load. We could read it once under
dso__lock(dso) at the top of dso__load_symbol_names() and pass it down
to avoid the race.

Thanks,
Alireza
