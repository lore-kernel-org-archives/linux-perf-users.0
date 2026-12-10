Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877317;
	b=pj6e4O+Z7JIA0aJGhm/VgL+RAnmhxPs1t7IIYIrriCNWcOKLkmweA/k9J3FGXGGZAVY2
	 zxkx45rWOuBjznxltjhKk4us8YWc0KFICUOZ7jFb2FMA+Xb5OGlFPlWtRRND91ROnR8XN
	 2cmdOKpa+u3A8M8B6PL9ke4ehivnHwj/HkY4ZpIQSIzlTxGw6LmAta0NrKT0itZr4VVs0
	 BURZcjXeHG8GFVCUbKDafDZpIz5+F5mEuHckmNaHHifFiBfBJy2z07yhdp4kpL05ZQuR2
	 ThpS5+oi1H7gdKm6DePLyXtoCNsntOfbUKAU7SMk28e01YLHWPVys2XYS2cCgMqcHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q3Q7e4P/RfDMOL3tje6pGutC0Hpcl+mrTWtvtwoPaaU=;
	b=yalKw9Ado08vGL8zpWpSXpuUHVJKACv7kX+nbDHTdzuGwm+wUiIbL1qiKEyWOUPblZTa
	 Rp6whV0X0za59fIpfdiHMeVzjBFfhk6gU+hASrMTpkr/F+4YaYmBGjwFrLCJYR18rHZ05
	 DvMNTuU+QB5F2FskD49nfd+nPYD0Miu3/Zg4L3sOet6tIHujuDHU/R32R5cQPo7oGGdJ1
	 DcQFR1pogCSU5PjwdV23d20398HTSkz5RSIjgnUvRNf0cGHlBwvHqSDyYYbvR1C2lmT5R
	 nJROkl5xRcefcyuycUdpcSExFiVcxgsPrWgP8/0VLjmsZAPlKV0piP28Kaiey6JAmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJAJGNVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8432606A31A;
	Thu, 10 Dec 2026 04:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJAJGNVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C561F0092B;
	Thu, 10 Dec 2026 04:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877317;
	bh=q3Q7e4P/RfDMOL3tje6pGutC0Hpcl+mrTWtvtwoPaaU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NJAJGNVqrw9dTd2e4wZwPxu6vyDd2/3B5IrU4Gm5bT7seWVu6QkvvW9UCyZ3sy2PZ
	 X5J15UzTQBc1BLFq4RyolfKh7DJa3L/9fuJkpNX+xPyr680UyREfNiBDlUc1EwBk98
	 adu+ICaKEZCzEX/8f80/CX9L/l0a0m+wkLf5bymE+rNnsCrB7nNiCbqlvqgcUmvN8F
	 YondTPoH4WkfVgK449IlIy4+HOWJ0zlJEeeGRjXMjh/AganwdNxXhS1Dukl7X77pfd
	 dHGCxggFFn+TCeqr+DD5XnqBaTx7N6wsed9W3qKyte5j+7s2Def/Fc2DH9E6K3jMUY
	 o+OHus2+eQ7FA==
Date: Wed, 9 Dec 2026 20:35:15 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Alireza Haghdoost <haghdoost@uber.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Message-ID: <axosA1-B1JseJKWc@google.com>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>
 <20261208214526.2301690-1-irogers@google.com>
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
In-Reply-To: <20261208214526.2301690-1-irogers@google.com>

On Tue, Dec 08, 2026 at 01:45:26PM -0800, Ian Rogers wrote:
> On Tue, Dec 8, 2026 at 12:20 PM Alireza Haghdoost <haghdoost@uber.com> wrote:
> >
> > Almost all the pread64 calls left are from the load-time alias pass.
> > dso__load_alias_names() reads both names of each .symtab/.dynsym pair
> > through syms_ss->fd. The 338 MiB binary has 429k .dynsym entries. This
> > series doesn't touch that path.
> >
> > My earlier cache prototype didn't help at sample time either.
> > Buffering the alias pass did. Based on my measurements, a short-lived
> > buffer on the loader's open fd took perf script from
> > 2.65 s to 1.90 s for about 1.5 MiB more RSS. I can send that as a
> > follow-up on top of this series if you think it's worth it.
> 
> Just a heads-up so we don't duplicate work: in v13 of my symbol-shrinking
> series (sending shortly), I have a patch addressing this exact load-time
> alias path directly from syms_ss's already-loaded .strtab/.dynstr Elf_Data
> buffers instead of issuing pread()s at all.

Right, it should use the already available data.

> 
> For non-IFUNC groups it deduplicates identical .symtab/.dynsym entries
> in-place by comparing the raw ELF names in Elf_Data, so surviving exported
> symbols stay lazy with zero pread(), zero extra buffer allocation, and
> zero load-time demangling. For true distinct aliases and IFUNCs it reads
> the names from Elf_Data without pread(), and for bulk dso__named_symbols()
> walks (like perf probe --funcs) it sorts pending symbols by name_off and
> reads through a 32 KiB sequential pread() buffer.

Sounds good, but for lazy loading, I think the data cache would do the
work transparently although it uses only 4 KiB buffer.  It seems your
version would perform better though, but not sure how much.

Thanks,
Namhyung

> 
> I'd be curious to hear what that does to the 891k pread64 count and RSS on
> your 338 MiB binary!
> 
> Thanks,
> Ian
