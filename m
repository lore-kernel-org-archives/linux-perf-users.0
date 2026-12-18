Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571490;
	b=facT4AfA6Iajdgm+PVg73fJ4EYMGSWrJz70D6vw3ORjU7x7zAvSVyup8QucU+OC905m0
	 /v+pc4qL6sva+ntxTwa4el6QhP7ltUkv/6hgqIRNae4FNv2SNGfIqn68e+z7pN3OwCZFm
	 5PuCUTQnhxaX47VRb6weBEXvDomcwml4gWRyJ0zciGaW8rS5lzi8ussv0CmrVOzqLzZH3
	 48vhk3izIjKL6/BpwVkaPwl1ct0k8CdIIaztTvfRSM1GHE3CKbrIaljPftZ9YslNlbeGm
	 DqxBeI9m6GUqODzXewMKbhhHRzCAK8JJ+mtQKsi8J+AWyr9jxHDmRYSpzh4us2mGnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571490;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xz43XkKaIOaIOOWajeMTgODWVvmImE7WlkxjMvgJkX4=;
	b=qG4kSdGs2SMlXXwFKRT0di5wnx5eccmJgi4McyMYhUAEK6Q/wpFBjr7PEmCeY355sSn9
	 2+URpCBtcJFKUHPsB7IVM+pUyOkoMLi7LPJj0tRJDdDMn84fqoulgUGQn0w1MPu0gQIC8
	 7+76ucNfE8cKLNqkK54Jv/KoBXuYoU1PVt7CrLtyAoQWt+4DDQaxJKLhy4LnEZxQgL0yZ
	 N6aVoQb3XJT6FxoiS4d3Zr80tz13u8UL/xXfo/45xTy6txtnek5xHjdriZwICtys8Pxjr
	 of11nE8EIIde36ar5BKTDsBbsZq7Yuy2/nwpbUObex8r3j5O5pNd+AmSM/O+2uiLn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R99OIZlt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3490C606A68D;
	Fri, 18 Dec 2026 05:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R99OIZlt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A162B1F000D9;
	Fri, 18 Dec 2026 05:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571489;
	bh=xz43XkKaIOaIOOWajeMTgODWVvmImE7WlkxjMvgJkX4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R99OIZltjVkjtOJnB+FLE2pJyDsplzY9AhdpZdyTjMGKUYE2oMZM7o6Tdq3bgdMZD
	 Ne8EYZ8l8nH4hnGEz2pKwq3VZTr67rBDYwdR8acntmnZoCKu/UQh7IRNC3S8gR2Ma4
	 BOQxR1O0dJ3etDLUynIHuE8j00lIFvSYig38FqKLOHjh219XT/8kNAq86vJSPASVN6
	 HcACthV8UI0E2L8wKyoUwtGimM8VibD6rw1tGFa27cu+LhXGP+8SdKWqrC8baqw8aM
	 0/QV9V2jYFhH6o5Jsl01VZhtCQTVSOxzXpt8KEn35EeUXfgaKZY5K+PN85ObRx2GKC
	 D3fJb1aMrwYGg==
Date: Thu, 17 Dec 2026 21:24:46 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v8 02/19] perf dso: Maintain separate fd and cache per
 binary type
Message-ID: <ayTDnmsnoio3gTLz@google.com>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-3-namhyung@kernel.org>
 <sashiko-outbox-276383@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-276383@kernel.org>

On Thu, Dec 17, 2026 at 11:28:56PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf dso: struct dso_data_entry doc comment misstates locking
>   for fd
> --
> 
> commit d112dea3c52d86c7eac22b71837510c4044b29ff
> Author: Namhyung Kim <namhyung@kernel.org>
> 
> perf dso: Maintain separate fd and cache per binary type
> 
> This commit moves per-file DSO state (fd, cache rb-tree, and file_size) into
> a list of struct dso_data_entry objects keyed by binary type, allowing a
> single DSO to maintain separate file descriptors and data caches for
> different binary types.
> 
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index 617604700c25a..f478a9621fe46 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -523,6 +523,24 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
> >  	dso__set_short_name(dso, strdup(m->name), true);
> >  }
> >  
> > +/**
> > + * struct dso_data_entry - Per-binary-type file descriptor and data cache state
> > + * @node: List node linking this entry into &struct dso_data.entries
> > + * @cache: RB-tree root of cached data blocks (&struct dso_cache) for @type
> > + * @type: Binary type of the backing file (e.g., executable, debuginfo, symtab)
> > + * @fd: Open file descriptor for @type, or -1 if closed
> > + * @file_size: Cached size in bytes of the backing file for @type, or 0 if unset
> > + *
> > + * Protected by &struct dso_data.lock.
> > + */
> > +struct dso_data_entry {
> > +	struct list_head	node;
> > +	struct rb_root		cache;
> > +	enum dso_binary_type	type;
> > +	int			fd;
> > +	u64			file_size;
> > +};
> 
> [Severity: Low]
> Does this comment misstate the locking for fd?
> 
> open_dso(), try_to_open_dso(), __dso__data_get_fd(), file_read(), and
> file_size() all read or write entry->fd under dso__data_open_lock without
> holding dso_data->lock, so a future caller following this comment and
> accessing entry->fd under dso_data->lock alone would introduce a data race.
> 
> Updating the comment to state that node, cache, and file_size are protected
> by struct dso_data.lock while fd is protected by dso__data_open_lock would
> match the actual locking rules.

Good point, I'll update it like this.

  Protected by &struct dso_data.lock except for fd which is proctected
  by dso__data_open_lock.

Thanks,
Namhyung

