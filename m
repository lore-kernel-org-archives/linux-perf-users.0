Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407854;
	b=tzQ7iKVHvxWkQ/D9W0xihMNCxMt3RT7lNV4Bmm0gjaJEZ+Fstxx6S3/d73LFrVIdt8pg
	 lEzoznPMt2DtpOFxqJFZ5coECaGBybFO1iY/HfnxojNVo4fmWGplcNgZAS8rxLJbazKTI
	 Bz6p6EDYn7EGkvWsPLqzXOis3a9P9yjKbwIPyn7Cb8hV6BTMR74mef7mr4QQVnkYp2tcB
	 WlWR5Ijr6ASIgbJ1Pyo0lswWrVtu8fgJbJUZAKXnefo5bCnoOau0ROxxqjpgGBPcxDVtK
	 iBiUU4dT6ann9PHqFbi5+H1clpVHdi63tdt4E1XF4ACZlyg59D6P3dgBXUaYMmZ7b6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=V0KXP5XxpNkb4teizJaTQrwAYPuOseeDTcsPL6uifwE=;
	b=0TQpwcvT6giiVG9r1k9xyV9OUVXpm5T5eDi20lPI20kGiMTi5EzeUAHSeaYMyjcJ4uhv
	 gfuPWVYkwNyLtkoTs437v9mMmi+ZIbCvkUFudx37lIcEFSI/GOylVXKdbRgo/YbgdpDQp
	 azkcloLw8hOgaA/g8BPCVzmmvs4Rj53fOJloD3UbjRJ3cp4Ro06sREOKnvJybBqjXo2wh
	 rqst2I2NpIFfTGIUG1PmkM7R4Nb9h5Oye9kjwbjXQtOjUj/81pdG3j9qDLkW/YsYtsohA
	 kXJVZgIO2JYnVTrGOiETuiApnVV/8cbmamA46gJjRU5lJfn3euQ7+aR/xU//wijwsyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dl/dWFsw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B884B606A31D;
	Wed, 16 Dec 2026 07:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl/dWFsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4811F00936;
	Wed, 16 Dec 2026 07:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407854;
	bh=V0KXP5XxpNkb4teizJaTQrwAYPuOseeDTcsPL6uifwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dl/dWFswY5TTArVYFHUz221adLtr9ySjFYsq+L/Yn2U1roNyCePHeN0JIu+5b+ZPw
	 xKx1mMmx13MBBUCFmGI+OILmlnPYhk3IFVO/hcOS8u+3LliAkZCvdIOGR1RHvhMvsu
	 d3pFzE5EI+rht0hJR88WifQKEEBtvF/0jygizQtWvJT/ncBt35c/BokELktC4tAw3h
	 EZZeugZYkipeWoVTlXUI7TEemB50sJS5PdT4lwGBJjlNUHtxclZRFmxZX/Ot9EV7KQ
	 IHf8BWSvQ3xAZx1nQa3T/dlKrDk78imviioBOn7xnRSn4SvRJsAGm70CrJgIpJp2ij
	 NhZs2LX9rkguQ==
Date: Tue, 15 Dec 2026 23:57:33 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v5 27/29] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Message-ID: <ayJEbSSxVQSaWbuE@google.com>
References: <20261216060030.1035826-1-namhyung@kernel.org>
 <20261216060030.1035826-28-namhyung@kernel.org>
 <sashiko-outbox-272315@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-272315@kernel.org>

On Wed, Dec 16, 2026 at 06:33:30AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] perf symbols: unbounded DSO cache RSS in
>   dso__load_symbol_names()
> - [Medium] perf symbols: dso__load_symbol_names() may open host symtab
>   in wrong mountns
> - [Low] perf symbols: dso__data_size_locked() bypassed on EMFILE after
>   fd eviction
> - [Low] perf: read_name_at() and data_read_write_offset() overshoot 4
>   KiB-aligned EOF
> --
> 
> commit 9fc4d70fc0ddc9ee8204fe7a8a715888bbbd621b
> Author: Namhyung Kim <namhyung@kernel.org>
> 
> perf symbols: Use dso data cache in dso__load_symbol_names()
> 
> This commit replaces the per-lookup open()/pread()/close() sequence in
> dso__load_symbol_names() with the locked DSO data cache helpers, checking
> dso__data_size_locked() once upfront and capping buffer growth in
> read_name_at() to SSIZE_MAX / 2.
> 
> > diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> > index e623fb04cfbac..92f28160c1a1f 100644
> > --- a/tools/perf/util/symbol-elf.c
> > +++ b/tools/perf/util/symbol-elf.c
> 
> [ ... ]
> 
> > @@ -1633,22 +1634,44 @@ static int dso__process_kernel_symbol(struct dso *dso, struct map *map,
> >  	return 0;
> >  }
> >  
> > -static char *read_name_at(int fd, u64 off)
> > +typedef ssize_t (*read_name_fn)(struct dso *dso, enum dso_binary_type type,
> > +				int fd, u64 off, char *buf, size_t size);
> > +
> > +static ssize_t read_name_bytes_fd(struct dso *dso __maybe_unused,
> > +				  enum dso_binary_type type __maybe_unused,
> > +				  int fd, u64 off, char *buf, size_t size)
> > +{
> > +	return pread(fd, buf, size, off);
> > +}
> > +
> > +static ssize_t read_name_bytes_cache(struct dso *dso, enum dso_binary_type type,
> > +				     int fd __maybe_unused, u64 off,
> > +				     char *buf, size_t size)
> > +	__must_hold(dso__lock(dso))
> > +{
> > +	return dso__data_read_offset_locked(dso, /*machine=*/NULL, type, off,
> > +					    (u8 *)buf, size);
> > +}
> 
> [Severity: Medium]
> As reported by Alireza Haghdoost on v1 [1], can routing lazy symbol name
> reads through dso__data_read_offset_locked() cause unbounded private heap
> RSS growth?

Well.. it's bounded to the size of string table.  But with lazy loading,
we expect most pages are not loaded.

> 
> Each cache miss in dso_cache__populate() allocates a 4 KiB page in
> entry->cache with no size cap or eviction policy (and a 256-byte read near
> a page boundary populates two pages).  Once a name is duplicated into
> sym->name it is never read from the file again, yet every touched .strtab
> page remains pinned in heap memory until dso__delete(), which undermines
> the RSS savings of --lazy-load-symbols on sparse profiles of large
> binaries.
> 
> Later commit "perf dso: Free symtab data cache in dso__named_symbols()"
> frees the cache after bulk loads, but per-symbol lookups under perf script
> --lazy-load-symbols (via dso__resolve_symbol_name()) never call it.
> Caching only the open fd and using pread() (or bounding the page cache)
> would avoid pinning .strtab pages.

No, that's the purpose of caching.  It can hit adjacent symbol names
later.

> 
> > +
> > +static char *read_name_at(struct dso *dso, enum dso_binary_type type, int fd,
> > +			  u64 off, read_name_fn read_name)
> >  {
> >  	char small[256], *buf = NULL, *tmp;
> >  	size_t size = sizeof(small);
> > -	ssize_t n = pread(fd, small, size, off);
> > +	ssize_t n = read_name(dso, type, fd, off, small, size);
> >  
> >  	if (n > 0 && memchr(small, '\0', n))
> >  		return strdup(small);
> >  
> >  	while (n == (ssize_t)size) {
> > +		if (size > (size_t)SSIZE_MAX / 2)
> > +			break;
> >  		size *= 2;
> >  		tmp = realloc(buf, size);
> >  		if (!tmp)
> >  			break;
> >  		buf = tmp;
> > -		n = pread(fd, buf, size, off);
> > +		n = read_name(dso, type, fd, off, buf, size);
> >  		if (n > 0 && memchr(buf, '\0', n))
> >  			return buf;
> >  	}
> 
> [Severity: Low]
> Can read_name_at() overshoot a 4 KiB-aligned EOF and discard already-cached
> symbol bytes when reading via read_name_bytes_cache()?
> 
> read_name_at() requests 256 bytes (doubling on retry) without clamping to
> the file size, and data_read_write_offset() neither clamps size to
> entry->file_size - offset nor stops when offset reaches entry->file_size.
> When a symbol table's size is a multiple of 4096 bytes and a read near EOF
> crosses entry->file_size, the cached fast path copies up to EOF and then
> falls through to cached_io() at offset == entry->file_size.
> 
> cached_io() then allocates a 4 KiB buffer, reopens an evicted fd if needed,
> and issues a pread() at EOF that returns 0 and is never cached.  If
> entry->fd was evicted by close_first_dso() and reopen fails (or allocation
> fails), data_read_write_offset() returns the negative error instead of the
> already-copied bytes, permanently turning a resolvable cached symbol into
> "[unknown]".  Clamping size to entry->file_size - offset in
> data_read_write_offset() would avoid the overshoot.

Ok, will fix.

> 
> [ ... ]
> 
> > @@ -1683,15 +1708,14 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
> >  }
> >  
> >  /*
> > - * A name that cannot be read becomes "[unknown]". The file name is built
> > - * again and opened in perf's mount namespace, so lazy names must only be
> > - * created for a symbol table file that perf opened there by that name.
> > + * A name that cannot be read becomes "[unknown]". Reading via the DSO data
> > + * cache opens the file in perf's mount namespace unless dso_binary_type
> > + * requires nsenter, so lazy names must only be created for a symbol table
> > + * file that perf opened there by that name.
> >   */
> >  void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
> >  {
> > -	char *filename;
> > -	bool decomp;
> > -	int fd = -1;
> > +	enum dso_binary_type type;
> >  	size_t i;
> >  
> >  	/* Another thread can load the names before the caller takes the lock. */
> > @@ -1700,17 +1724,11 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
> >  	if (i == nr)
> >  		return;
> >  
> > -	filename = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
> > -	if (filename)
> > -		fd = open(filename, O_RDONLY | O_CLOEXEC);
> > -	if (fd >= 0) {
> > -		read_symbol_names(dso, fd, syms, nr);
> > -		close(fd);
> > -	} else {
> > +	type = dso__symtab_type(dso);
> > +	if (dso__data_size_locked(dso, /*machine=*/NULL, type) < 0)
> >  		pr_debug("%s: cannot open the symbol table file\n", dso__long_name(dso));
> > -	}
> > -	if (filename)
> > -		dso__put_filename(dso, filename, decomp);
> > +	else
> > +		read_symbol_names(dso, type, /*fd=*/-1, syms, nr, read_name_bytes_cache);
> 
> [Severity: Low]
> Does the upfront dso__data_size_locked() check get bypassed after LRU fd
> eviction?
> 
> Because commit "perf dso: Preserve file size on LRU fd eviction" keeps
> entry->file_size non-zero when close_first_dso() closes entry->fd,
> __dso__data_file_size() returns 0 immediately without checking entry->fd or
> reopening the file.  If a bulk dso__load_symbol_names() call (such as
> dso__named_symbols()) runs while RLIMIT_NOFILE is exhausted, it enters
> read_symbol_names(), set_open_status() leaves DSO_DATA_STATUS_UNKNOWN on
> -EMFILE, and every remaining uncached symbol repeats the 4 KiB allocation,
> dso__data_open_lock acquisition, and failing open().

Will fix.

> 
> [Severity: Medium]
> As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names()
> open a host symbol table in the wrong mount namespace?

Yes, we discuss this before and concluded to ignore the issue for now.

Thanks,
Namhyung

> 
> dso__can_reopen_symtab() checks dso__nsinfo(dso) only at symbol load time
> and allows lazy names for host binaries and host separate debuginfo.  If a
> container process later maps the same binary and __dso_id__cmp() matches
> the existing host struct dso (for example by build-ID), map__new()
> overwrites dso->nsinfo with the container's nsinfo.
> 
> Because try_to_open_dso_locked() enters dso__nsinfo(dso) whenever
> dso_binary_type__needs_ns(entry->type) is true, a later
> dso__load_symbol_names() opens the symtab inside the container's mount
> namespace.  When host separate debuginfo is absent in the container, open()
> fails with -ENOENT and set_open_status() permanently marks
> DSO_DATA_STATUS_ERROR, turning all remaining lazy symbols for that DSO into
> "[unknown]" (or reading wrong bytes from a stripped container copy that
> shares the build-ID).
> 
> [1] https://lore.kernel.org/r/CA+w=M=QWccO=P+rEXukugtpz3UmJvSDa3hOtNYWjZ4nvJc=xtQ@mail.gmail.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261216060030.1035826-1-namhyung@kernel.org?part=27
