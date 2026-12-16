Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400649;
	b=pjsgIe9YNi/v4tPEI21LsWr/fukzhGc5eFZTdO/aFDowCYHxyoaePhqkchTskgYcup+B
	 IdQXXMW1JI3DweGv4j2mdoZmL9WIIHUCqkVwzEao0gcNe7PVe6sHy9dBVppa9immcPFB1
	 6AN9qA+a9+4E84Teurs+/yQKFp6YaPwSe5LJ1xEXDSxkdjLrMODSkQPuDFAwTUEMuqy1u
	 wgDwSwCZONEmEo01FvQdzGuNoIoJ0xUJqezjWXm9E34Aam6ojSPBwvMU6U5+Q2e7Gq8j0
	 9APWodausO09I3PTJA/cM4G+YNSAA1Q7FtmMWX93bwSxQPb2qz2Ws8Q4fIk8TTxLZzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
	b=4LLAJDWYJEYSENhSK27JyK+UH2D4/uIl0Jwoo1wWoSEqWrcDJ6OCZWK+H9r1lW1YhxRn
	 oVHFzfVklDhss4EHaVIJgzTBIzOEEswSbhZEMkqfY8MK7+D4e5Y051REkvd/BfWm6e2Dt
	 DN3pMzPStaUuZZrYs025Cq/5X23COEwRgBY2B+Ig6uw9RLZ/s2UJDdq4v868xcQBUcK48
	 i0VBeVc5PtEj7KU55jSY5EODDnnulpls+Ml4XRHWQ4KZMhSY+fd+nS8R8liq5NXMwnCFC
	 zg1n1NRTYbpMQCjYa/O51VDt921W8/Bz12XscNPLsuITR+ZZ+dbNlWAdisQDHF6q6BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bBHg3loi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4FD606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bBHg3loi
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-54492d8a988so124701cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:57:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400648; cv=none;
        d=google.com; s=arc-20260327;
        b=IUvWgYfXLzZPtpL+nCppHwbz4Z+w5FdEg43HI+9zn6Vq9eDJ5J+txgE8zVPQjqcp28
         lKgwfgeOqxof7XD3cU8aSJXHoYYbcBKmx4JfW3LrxaHfHgsRH2K4bW3jgcsk6a3zyf5w
         tuQ5c+KfWQjZPFlFm9CbThFhp9zMM27qpxE8TAbVPIANR7qxJ6THLhiEqMcEXH4uBME0
         Im/Eq0n4cYdzCxksxpkeW3VHa7g6H3IXfvvbDKKN13mDtuQO2bXNDKUXfcPT+EduG6vB
         R8QshAKHQsxekvNIKsDMHeXlaRnl96g0zmFQjPoYEiYqQwS9IfLNjeEJSXxSAXR76PqO
         77HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
        fh=Zz86CcQWgrBzxf+vQqA6Fo2DISIr+p4salOndYN86O8=;
        b=m3Nln6IX276e8YXu+D+tp2Xo3ShoxIwezFJeGpw2qGFBrZNbjOVN44e+oKNz5xYyf4
         N7NLBAsgdV9z+9V/7p16nGALDlYxafsbpvI/dRHF54z/UNlqmS2G0b2YVEx+nS33sLiG
         uPbu7xFxY5R1+SC5LGvw57ctPj+1C5SKjQ73QjHxX+i4Kk1jAj0oZo2jDjVDRTnWr/M6
         z/Mt3alpl9rLvoapFyyG7EQ8XTUvWt3k7SrfYsK6dIpLakzu1r1pAIGIOfSPa86QKOPt
         8C7MC4MavcYVJMe//WTsxvu6M8FBKZmpFS0hD7kwG9V4RY+d5eB2rhPXBY6J+egdA26I
         T8TA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400648; x=1798005448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
        b=bBHg3loi3KTUq44hgc9FN1z55ch2AUMojya2mHL/LMGfiHtFQl0gXP00spi1HhQqDx
         PMQENlPR93X0b4e9ugx0v2p2VyvcI2UuBbxhugLAisg+BoQseDmF+LWeD3LaxNPXyNse
         VKBkvhCEJaK+yIpbf4EP4huqLO411oCiuuBWic3cU48MTYFK1NU5td/n61ckXV4TCK9V
         RfEP6NDtiny5gH3+InyWmbw0DLrOFS57zmMGD/rKLIG9KnLiQVn8qVdn4NFzcahPoDBr
         FCgCnkO9w8WwS82BHOctie1CXURCqXYOQOsS6NrvZYGAbKiMbP3M274ksSiFdJaoCPpc
         dSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400648; x=1798005448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
        b=VkWEkuNZab/pnAtN2bFCCEcTH2HqHN47DJM+CeLzV77POjKye5a9SgY21tMtyoMdnf
         a9nxYfw9oMUYVQL5dvmf/Nr7NeBhJQFPA8sdltIRHnpomLggQz77J5pwuzUTrpFx4Eif
         vUOYiRyKJze5QSwNS8nCsSQXFsOABsdrJTI1QvNgp2FGmo28HaBTtHy8ge11zaVwK7oo
         8vqvN13kb9y21eio/Fv9K7WiTbidcGHosQqjOaCpfbc4w25MsV4tMulNQNUfyIy48x+c
         AHUFsd/IciYjgZB93qMxAVqSHcuEmTCb8bpo679q4lWDCbPduKs6xUaivNhH1Eza+jmv
         KVMg==
X-Forwarded-Encrypted: i=1; AL+hErFMy1lGVYeDbT+BCQrjNDvv+Vmpcov5RULH6BhMwqhYrv37YDbSpd8va1Ilw1GFZF0eD86nAbcMO/f8GhYEVvzn@vger.kernel.org
X-Gm-Message-State: AB4q+uG+MzzWBpKlc+r7YjXiX4gKXqITgAEz37OqWTYyltkb8T5zJo4x
	PqeVdfHfPzzbfhmLmpbMwFM5E5WFijA6OsKYHvazV5iSzG75I0RI5CrVxNAstFKzuhL8i1KOmaT
	slcb0C5NfzZ7rVFD3okU/8WtCYBH3o41dBROr9Ssw
X-Gm-Gg: AZFdTZcD84z+QNuFaS9Ruo34NdfKBBUDuCkPCp32CA/jF6yHuGdnsiQOfVS2r0/IPIU
	0m4qagXG+D1itenSrC52upYvDkARwERqTpUSfFQYDNuqE2R1/4CdxqYSGdd8+g/3VmmY2VOzgqW
	RzmZ7d6JTu64uJblSIKth41b3dvGq4VN3Ri1ZPseM95Wa5XPd8zG5qZLcb4qvv+QalllDvTmagZ
	NzqbG/h0xRpSNWJF4sQF6fLR8f3Zfrak3qDeRKNNXPlLsNVAPo8ElkAGCDEWxtmE4hdIZUXzs+d
	4FJ/QdcZfGiHP+0BihyhbKEGVZX8CcbLrIIazEJ2rh430efesmq6P3Aimn5HYMgZ6gX5P+UTpmn
	5vE40Pvq609osBfFDcbtcatBjhZZpagJ4o1dBiC4BEkGmJ2ZGKhN+zB0b17sZy2Q79EjaUJ2gfB
	g6+Os=
X-Received: by 2002:a05:622a:1f12:b0:55e:369e:5cdb with SMTP id
 d75a77b69052e-5603e371574mr7360991cf.16.1797400647731; Tue, 15 Dec 2026
 21:57:27 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com> <20261214182919.602130-14-irogers@google.com>
 <CA+w=M=Qypn3dR_8CbeNpVZdDgDpBBpvxtyPuTJTL4-Sxfpx1zg@mail.gmail.com>
In-Reply-To: <CA+w=M=Qypn3dR_8CbeNpVZdDgDpBBpvxtyPuTJTL4-Sxfpx1zg@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 21:57:16 -0800
X-Gm-Features: Aa3M54pTSElndQGv5R06XCz3gUbBLa-OSNGq64j0Fz2xYGV-3jbfmLef4SuPX5E
Message-ID: <CAP-5=fUyDvJtZ4FVum-d=zPm2TwVypYb-KueSV6kiT_jWOtckw@mail.gmail.com>
Subject: Re: [PATCH v13 13/15] perf symbol: Cache and validate symtab file
 when loading lazy names
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:50=E2=80=AFAM Alireza Haghdoost <haghdoost@uber.=
com> wrote:
>
> Hi Ian,
>
> On Mon, Dec 14, 2026 at 10:29 AM Ian Rogers wrote:
> > dso__load_symbol_names() previously rebuilt the path via
> > dso__get_filename() and called open(filename, O_RDONLY | O_CLOEXEC) on
> > every lazy symbol lookup without verifying that the reopened file still
> > matched the ELF binary opened by symsrc__init().
>
> Thanks for v13 and for dropping lazy-by-default. I ran the perf script
> workload on the 338 MiB binary again, since you asked about the pread64
> count. Here are base, v13, and Namhyung's v4 DSO data cache series [1],
> all with --lazy-load-symbols:
>
>                     base         v13          Namhyung v4
>   time              1.9-2.2 s    0.78 s       2.0-2.2 s
>   max RSS           182 MiB      170 MiB      182 MiB
>   openat            1,223        3,686        52
>   pread64           891,775      2,444        891,182
>
> Output is identical across all three and matches eager. Eager RSS is
> unchanged at 332 MiB.
>
> The big win is 14/15. Nearly all of those preads came from the alias
> pass. Keeping duplicate exported symbols lazy while reading the
> remaining aliases from the in-memory string tables fixes that and
> drops RSS by 12 MiB.
>
> On this workload, though, openat triples from 1,223 to 3,686. 14/15
> keeps more exported symbols lazy, so more distinct symbols trigger
> lazy lookups. 13/15 doubles the opens per lookup: an O_PATH open
> followed by a /proc/self/fd reopen.
>
> 13/15 also rewrites the same function as Namhyung's 24/26 ("perf
> symbols: Use dso data cache in dso__load_symbol_names()"). His patch
> reads through the cached data fd instead of reopening, also avoiding
> repeated DEBUGLINK re-parsing. 13/15 does not apply on top of his v4.
> 14/15 conflicts with his 24/26 too, since 24/26 changed
> read_symbol_names() to take a read callback.
>
> In my opinion, the two series complement each other: his 24 removes
> the per-lookup opens and your 14 removes the alias-pass preads. Would
> it make sense to drop 13 (perhaps keeping the is_regular_file() chroot
> fix) and rebase 14 on his series? If you still want the FIFO/symlink
> check, the data cache open might be a good place for it, since it would
> run once per open and cover the other data cache users as well.
>
> I'd also second the procfs point raised earlier: without procfs
> mounted, the /proc/self/fd reopen fails and lazy names show up as
> [unknown]. Perhaps dso__can_reopen_symtab() could return false when
> procfs__mountpoint() is NULL, so perf falls back to eager loading.

Thanks for running the benchmarks and pointing out the openat
regression and conflict with Namhyung's DSO data cache series! In v14
I've dropped v13 Patch 13's per-lookup O_PATH + /proc/self/fd symtab
reopen caching (keeping only the standalone is_regular_file() chroot
fallback fix), and moved the lazy-
loading improvements ahead of shrinking so Namhyung can take them
first and rebase his DSO data cache series cleanly on top.

Thanks,
Ian

> [1] https://lore.kernel.org/linux-perf-users/20261214000421.407395-1-namh=
yung@kernel.org/
>
> Thanks
> Alireza
