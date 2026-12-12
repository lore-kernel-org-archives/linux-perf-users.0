Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049932;
	b=ACc+aa62RFHu4B+pJ34JpB914wa6RFJdH8Tx7UIxd+PvR/N6cR8VRtOxS3rcu5U9+GVw
	 o+14VBn/hVOXWeFROChOO8qNyXWGIkG8IbRFEGOt74ieq46lzQJG+5MEPcjuyyH5MkFyr
	 YN9A+m6vEFe0llsYpgECPBOSlBd7M3ZN+NqUT70BZ7XQtI6vWpCJtp15dFxNDp5+7P2dD
	 duiK35mA7tX8UvdVbolLjxcyIgS60uIHzUvSoc54xq6i4JHOf31UzFg/bHI/D15fhFWoJ
	 suzdvs/ZgYg/yzGteFLh8BApyhJ2pyrt3qEORQJR3XumYNnBgFVFEjeO/GPu1RnFkCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049932;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kN+kjJctyMpF/3FpsMu/FmD86VqRPhLpxL58tpTGe7c=;
	b=az51F7CqeOcB5g5rYKaSBVM8Y/q8sMWrphc9oLdD/YnVKwyrAUyuCckdd+9N6lUSYlcR
	 tDDnjg91mEKUZqey5B8MXbaUxYUAKlRjljK4QICQ60CA3Ie8i3w3FbaVimO3MOmggxeE4
	 33k8JFXYdxHiUXTv9jr3pKFLG/QSXFl6J01p3ARQ+5I1Lc4Y+FCD5Zqmc3Xqcg/M4J37M
	 bu6TJFtdnzfigesdgVUD0B63fPfLIz2GcoehmWo5FzlMZiw/mjcRelzXxPm/4+pQnJ16y
	 OolX4iZqyY1OAFhYm6LHwVMdlwsoHD8ZhKjiBOw29krSgTUZD79qy0STMKMrQC16psA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbAUgRXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04615606A31A;
	Sat, 12 Dec 2026 04:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbAUgRXK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE71E1F00936;
	Sat, 12 Dec 2026 04:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049931;
	bh=kN+kjJctyMpF/3FpsMu/FmD86VqRPhLpxL58tpTGe7c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IbAUgRXKdRxinnNI6eGzV1nr4J2U8xPtVMtgcRP60HZeMoNUQyT2sfMQT7Mg+V1LK
	 LZhxt2ckY/m7rqfkkpInD1t0Dpgt1OXdvGkYuGJ9FcfVf6Nw+uISD7tvuNLffaRmJt
	 XzvoK3/nyE1TR6oy3H5p3NvIveeSMYljMG235BVgdqRz7h3I7x0cizbG0huRm54XDN
	 aaEtGQ0xXfcSKeRAG/DXumFkRQ3XedncE4RliGUGJ+fG935C/WVsDBUhKMW01zEPiU
	 C11aej347CnM+bsPEvJYM2L/6mAAZcaRUjpjiRGhpD4mbbQDbM409EvqTMM6V/05Tq
	 9vYiGf2dqWhWQ==
Date: Fri, 11 Dec 2026 20:32:10 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 24/26] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Message-ID: <axzOSvmlWsLAb1ox@google.com>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-25-namhyung@kernel.org>
 <sashiko-outbox-260509@kernel.org>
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
In-Reply-To: <sashiko-outbox-260509@kernel.org>

On Thu, Dec 10, 2026 at 08:18:02AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf symbols: dso__load_symbol_names() may open host symtab
>   in wrong mountns
> --
> 
> commit 5934d5fe7898bfd4080740423803740ce2c07f8f
> Author: Namhyung Kim <namhyung@kernel.org>
> 
> perf symbols: Use dso data cache in dso__load_symbol_names()
> 
> This commit switches dso__load_symbol_names() from opening and reading
> the symbol table file directly with pread() to using the locked DSO data
> cache helpers dso__data_size_locked() and dso__data_read_offset_locked().
> 
> > diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> > index e623fb04cfbac..21eaffc5522f7 100644
> > --- a/tools/perf/util/symbol-elf.c
> > +++ b/tools/perf/util/symbol-elf.c
> 
> [ ... ]
> 
> > @@ -1700,17 +1721,11 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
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
> [Severity: Medium]
> As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names()
> now open the symbol table in the wrong mount namespace?
> 
> With the DSO data cache, dso__prepare_open_locked() calls
> nsinfo__mountns_enter() on the current dso__nsinfo(dso) whenever
> dso_binary_type__needs_ns(type) is true, which covers SYSTEM_PATH_DSO
> and host separate debuginfo types.
> 
> If a host DSO is loaded lazily while nsinfo__need_setns() is false and a
> container process later maps the same binary, machine__findnew_dso_id()
> can match the existing struct dso by build-ID and map__new() overwrites
> dso->nsinfo with the container's nsinfo.
> 
> A subsequent lazy lookup then enters the container's mount namespace,
> where missing host debuginfo causes set_open_status() to permanently set
> DSO_DATA_STATUS_ERROR (turning remaining symbols into "[unknown]") or a
> stripped container copy with the same build-ID is read at host offsets.

Yeah, I think this is theoretically possible but I'm not sure how
practical it is.  I believe it's rare and you can rerun perf report or
script if that happen.  Anyway, it won't see symbols if the binary is
stripped.

Thanks,
Namhyung

> 
> [1] https://lore.kernel.org/r/CA+w=M=QWccO=P+rEXukugtpz3UmJvSDa3hOtNYWjZ4nvJc=xtQ@mail.gmail.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210074926.84472-1-namhyung@kernel.org?part=24
