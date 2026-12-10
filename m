Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879193;
	b=Zl438ZDdd3Sqmio2yeLNAMwM0gsI8E3mkJGO63nV2nPn9of7KxUpMlE84D6ZdA2JUvK9
	 iZNht16+Z6bKkyezbR99pRXBZstkXJm1JnhB3marTIWCF01n01+Bk+rN9mclbCkTqwRUS
	 dTW1rVIMNDPAmtuCuoKVTaGubAbf667pUtSIlPapa1Hri2Kfzr1mxG7fbil9LsLGaBRcc
	 Y0W6lgUoFEdlH5ELv5d3J+5FCXaK6ydlJqAXcvAAl/XvMoXb9PFTNUb6xTiVB3FJE6Tdd
	 0jm6bOic+1pu7VSxyJBIoSknztjfijMhuS7tIjUqsPa3rvHyRcPckRNQ8y7xOjh3Dkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879193;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=irc2VdvCVAGnPgejZ6JN+VjEdC/U01K0XQwKlA1asVk=;
	b=f+Qv3X/+UIBWq74BzSXOdarWUFa2SxAQJAjgkDXIi8I+NtmfV/FrEQLvZ8m1/mrBaJwW
	 TrTiU4y/GaHSocJ/tpTt3GkUUNa0uK4+89+xQs33jbP8nzsDjaKV5KtvLQps/vrdoQYI6
	 XqA8NuUI828qFqTn3zGhE+1EHKMnUPzxeS7k5HI7Xzvavmlbh22p4+JAjkUWfR9oq0P/J
	 JKmglzKpacsOIncGzim2NsRBlGmoYc6C51Wh250PbxjVyW7HlrZMXODXZat+BjzAjpDRy
	 jFChUQwb3kPaRUAgAWKcWW4lXscgypeZnekaMbLxcrIQrLzpAe1CXMgrFmKkvEu2DLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aab2zWNy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC06606A31A;
	Thu, 10 Dec 2026 05:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aab2zWNy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF881F00936;
	Thu, 10 Dec 2026 05:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796879192;
	bh=irc2VdvCVAGnPgejZ6JN+VjEdC/U01K0XQwKlA1asVk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aab2zWNyzsSsiOFrX1pjiGC98w0UTjCXRxhZXl/r/nb57JrqomrCuL02BhX2BDjaG
	 oZZl2W4EtUWjfvt/H1n0vfi2gpT3LxamWKEVGFqJ8gdDCDV6+Ii1IfSsl3WyLXqsLx
	 YLXnKSWNi/qqtvmmCFoVCEYDDtcMQGyyFOmR+m8E7O0cmiDoUJfSbGBdFjSnR8XXul
	 JIeC4Jd+QJLbddcVqzcmlnQH5kmydVc8UknSGlfQlKUKESLuqg/zOFXFgChPjHPkr1
	 v1VDex8uDSrzP6eT62fPg/HsrtHLzcfSihf7O+/iXVMm6xVIqpX0uWMXrc6P+xxRD7
	 xp86twLedmY1Q==
Date: Wed, 9 Dec 2026 21:06:30 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1 20/21] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Message-ID: <axozVsfliP5Rz03Q@google.com>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-21-namhyung@kernel.org>
 <CA+w=M=QWccO=P+rEXukugtpz3UmJvSDa3hOtNYWjZ4nvJc=xtQ@mail.gmail.com>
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
In-Reply-To: <CA+w=M=QWccO=P+rEXukugtpz3UmJvSDa3hOtNYWjZ4nvJc=xtQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 12:31:16PM -0800, Alireza Haghdoost wrote:
> On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> > +static ssize_t read_name_bytes(struct dso *dso, int fd, u64 off,
> > +       char *buf, size_t size)
> > +{
> > + if (fd >= 0)
> > + return pread(fd, buf, size, off);
> > +
> > + return dso__data_read_offset(dso, /*machine=*/NULL,
> > +     dso__symtab_type(dso), off,
> > +     (u8 *)buf, size);
> > +}
> 
> Once a name is strdup()ed into sym->name, we don't read it from the
> file again. The 4 KiB blocks still sit in the cache until dso__delete().
> That's small for sample-time lookups: max RSS on my recording was
> 182 MiB with or without this patch. But dso__named_symbols() reads
> every name. After a full walk the cache holds most of .strtab and
> .dynstr in addition to the copies. For the 338 MiB binary that's up
> to 35.9 MiB + 20.3 MiB.
> 
> Since the blocks don't get reused, could we pread() directly from the
> cached fd? dso__data_get_fd() returns with dso__data_open_lock held.
> For a full walk I'd dup() the fd under the lock and pread() outside
> it, or take and drop the lock for each chunk of names. That way other
> DSO data readers don't have to wait for the whole batch. We'd keep the
> openat reduction (1,223 -> 52 on my recording) and drop
> read_name_bytes().

I feel like it's ok to leave it.  Normal lazy lookups will benefit from
cached buffers for the next symbol.  The full symbol name loading would
be a problem only, maybe we can close the data cache after loading then.

> 
> >  /*
> > - * A name that cannot be read becomes "[unknown]". The file name is built
> > - * again and opened in perf's mount namespace, so lazy names must only be
> > - * created for a symbol table file that perf opened there by that name.
> > + * A name that cannot be read becomes "[unknown]". Reading via the DSO data
> > + * cache opens the file in perf's mount namespace unless dso_binary_type
> > + * requires nsenter, so lazy names must only be created for a symbol table
> > + * file that perf opened there by that name.
> >   */
> 
> Before this patch we'd always reopen in perf's namespace.
> dso__can_reopen_symtab() only allows lazy names if the load-time open
> was there too. With the cache, open_dso() enters dso__nsinfo(dso) if
> the type needs it, and map__new() can replace the DSO's nsinfo on a
> later mmap. That means we can load a DSO in perf's namespace and read
> its names later in the target namespace. Is that what you want? I
> don't think it needs a guard, but the comment above
> dso__can_reopen_symtab() still says the reopen is in perf's namespace,

Ok, will update the comment.  I'm not sure what we need to do.  Probably
it's ok to read from other namespace as long as the contents are the
same and I believe we guarantee that with dso-ID (i.e. build-ID).

> 
> One small thing: dso__load_symbol_names() now runs under lazy_lock only,
> so read_name_bytes() reads dso__symtab_type(dso) without
> dso__lock(dso). symtab_type shares a bitfield word with binary_type,
> which dso__find_binary_type_locked() writes under dso__lock(dso).
> TSan would flag that as a data race. The value is always right since
> symtab_type doesn't change after load. We could read it once under
> dso__lock(dso) at the top of dso__load_symbol_names() and pass it down
> to avoid the race.

Right, as Ian said, it'd be better to split the field and access it
atomically.  But regardless of the change, I think it should read the
type once and pass it down.

Thanks,
Namhyung

