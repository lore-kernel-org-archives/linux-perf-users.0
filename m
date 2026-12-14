Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277829;
	b=clS7m/ORHidiUIsNbxs84LrL7UzVxiCZY5fCeTl0cE9VzJI8oXhQ76RhgDYzWRvvlg2x
	 hleo9G3f8qbjplzaPBOx1wgSVeO5R4Zz2H8uprgbOGyig70U9lrx1uCDTSoIf1UV1sfea
	 JovYaWYcCXgAzyZwqd6gLMLlLU5CdYE0nvlm7aKX/JaTHwNtgdhwnr3eEDmcqyuognhFc
	 OK/uqbrjjsvP7ckaF4vMUEFGWrKikQl26rv9rissNebHXyJFDEPfJibROsLwVNJVfteen
	 2DWQPdwnW6uNoQlCNP5aQYpfGcRWHhRSYFe8vusRlVuMe8pD+xlWu70rigJtmDN7bKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
	b=kPrfeC4j+y7lRCS1s7+xIqIctvhFu3MRlxZZUbUiBwqx9tP5L7NFKSeW50/3n97BGanU
	 m2xf7dr/8eWZiEjZ+/6M4/to/YQJL4w6HopCda9ELeT0FaynN9egV2dkS1J7ETCdJiW6e
	 oehRtpRVC14lC7PMJLFfBR/gMIFOiORtjPjpMwC7mhxYLNB9Enbk8JxP9YBOVixnJGO51
	 YxtzbSBfIg93AKlY+UiyHFsM8z1Yse7L16yEjYhDFDwHnHL6gskvV5xnEwGq7QjHwh0VM
	 ZuyOX5B7gRg+kWOxzcC6oVBkOURltdTtSe3xTTL0A15eufmwmYKeZIGkyYRrLC0FnKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=V1XnKAES;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A0F606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=V1XnKAES
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b10d24345dso33685157b3.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797277828; cv=none;
        d=google.com; s=arc-20260327;
        b=OsdpgsC6klz+5Qr1Qu/3qNk0TwgKl/Pa2DvKGkZKXOf5/7/ruGfJEt6BSN7NjEc8FM
         4Ncd+kJR8Jg9BJJIvgX7SkyH80P49YcpAcDRa+VbNdX7zFnkMMKmnIdsIx8KCz5XVqnI
         WKj1pT9M/JvVshTXnSSrDBMhW58DPlGtr2A4zLw2/T9W5pYUBdlBFQe//w9CV4fPD3LP
         mSL0zt2YvCbjbMdforj4YzHy88+RhzXi+0N84kAljykxKordu5n8ugg1HLeFETrDCJua
         fh7i4Gp1yHASctgMez7KIlbyJx0ELSxXO89JogfxniEDmgNs6Mu0gZvw7imDfNag0Vft
         VJMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
        fh=4maO2Gm6iQzTgfmsJBrdC3ceguq32M3TlS6dr1aagBQ=;
        b=KKDd7KLNJh4RUZHjP4imgFCYirxi8edwDIcH0ZjCiXPZynviY+pkEBHhfnOe9a3QmS
         TLscqjOABdWLsh2NVBT95xiRVxhETSQC6eKwYp/gQ6Y98AoMIqIVNr3p+t9oX21fjTXo
         6aRm4Dg8CKrqqWrirfuAaFuB6A5Y/J3HXv84Goi85hKZSEuTzeQxtZex3bHoX67U3CVB
         dc09Ojy2NjY4dqiCw8SLZiFc49wgNyETKTOHJNICH5EStC5uySt/qpfi8LM21Dq+JVgv
         psPqpBEBX22avAP39Lz5AYCkj0zJevDn467zyT3b8Tz5TcvmH3surNDxPdLFYGopfRy8
         EvYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1797277828; x=1797882628; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
        b=V1XnKAESBaCl8V5GcVME951xBAO5jWYTEG1DoiXMtqJWhzItG3i0tkfbpRpprKWWL/
         NxUBtM6srLy2UI9V8Ckl6fZG7LNuF6SfJzOmNZZEH2Bv9w1m6iPc39YjKqNexTO5fYJN
         2OGL2pLcjQ9/ukFg/eEZJKkyBaDez29LWE3V0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277828; x=1797882628;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
        b=iZQdhUHeZMCOsDR1hWbg1eCZvVbDmPpoIT4zWsnaMQoiWLveo+Fhp/1cI+bN92NPD2
         lZoozA5CXHpcZBjKe5aClggO4d8XXwJRjTlC8bRXyqtKR0LixddI3dnKjm3TGohKOINV
         ZbHIzzvc69rvGYZFJj3SVTNRTf/DFkEAloE5TCe9dBao7GiRreCi+5ZBFuL46U4G7Yig
         /Z1s5dPLETF0x0ttUNQyiThrz8H1LiRmH1uR9Hpwm7VqY9oBdQWdq63Mkoq2/gnkmqUz
         bSLYeuUH4fQen6dbTNIZmZlDgalLL2puop4DoOwa89cYvuf4UmHYN72AkbzKo2Azl+56
         DpFA==
X-Forwarded-Encrypted: i=1; AL+hErGBhjqhpH2EM4jWktZhH7WFeOfAxhWPZjToz9A+DtvYlTYB/+3FcLb5gx7CXowufJfDQpIyPWYABat61niTieM9@vger.kernel.org
X-Gm-Message-State: AB4q+uHA6TwTuKbCnHcZMH2hiqs40FUNG7zsfyJ7S3IMWRhDKU/WrEnP
	n+EUoc1ktJ0d0yXn6/55cYRxL5HB+KweRCeatoNEbeQngcIuxQHwPlAX+2Z4oSBjnS59GprEeRp
	J2GJSopKvmF8uAjmRrKvNfoTMtKYMEoMkFHgTxXXNqQ==
X-Gm-Gg: AZFdTZdDz9WctnVcCeupJf5n9it6+szQFan7xVnOpICDfj9ss3zs5EkA9wWv0VnyRMZ
	qSsrQqEnL7Jkam+yyYjgdzj3yKA6Pl7pwQFGJOrYepOegiyEQhm0ONdGLvAG15h2Syjj2f6bH6L
	s8mXFRkDBT9i+hko/wc5x559u2zuKNPtG2ctY+3UemtKTZBsvooiCuUcW9n/s/bi7S85QEnk6LF
	OY6ckuy2n3/1DVDZx3rIKmdzZ5XPM7Jkm/jG2HqNB+fCVbs9+BIgtQRWk0e8TbxzOfoYayW5T1+
	pwcxKkSNUJFlC7jwCix/OdckU+Qa1aOLwlrv4hNpXcAnuPBRfW2IQL2sCUtWtmC3lygCijZ9O0O
	K20nDzEZPO900l5J/C4wzeaIx9hcXsOWnJ9zElhvVOveuPh1W7CJD02GDIfE4gfryCSl/wFM=
X-Received: by 2002:a05:690e:4785:20b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-68067e47beemr2072968d50.101.1797277827927; Mon, 14 Dec 2026
 11:50:27 -0800 (PST)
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
In-Reply-To: <20261214182919.602130-14-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 14 Dec 2026 11:50:11 -0800
X-Gm-Features: Aa3M54rwe4IfxvdNh-XFibLpUrNl2qU9ttWhLNSZwkdCdDIviDhsClR4JcZyzcc
Message-ID: <CA+w=M=Qypn3dR_8CbeNpVZdDgDpBBpvxtyPuTJTL4-Sxfpx1zg@mail.gmail.com>
Subject: Re: [PATCH v13 13/15] perf symbol: Cache and validate symtab file
 when loading lazy names
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ian,

On Mon, Dec 14, 2026 at 10:29 AM Ian Rogers wrote:
> dso__load_symbol_names() previously rebuilt the path via
> dso__get_filename() and called open(filename, O_RDONLY | O_CLOEXEC) on
> every lazy symbol lookup without verifying that the reopened file still
> matched the ELF binary opened by symsrc__init().

Thanks for v13 and for dropping lazy-by-default. I ran the perf script
workload on the 338 MiB binary again, since you asked about the pread64
count. Here are base, v13, and Namhyung's v4 DSO data cache series [1],
all with --lazy-load-symbols:

                    base         v13          Namhyung v4
  time              1.9-2.2 s    0.78 s       2.0-2.2 s
  max RSS           182 MiB      170 MiB      182 MiB
  openat            1,223        3,686        52
  pread64           891,775      2,444        891,182

Output is identical across all three and matches eager. Eager RSS is
unchanged at 332 MiB.

The big win is 14/15. Nearly all of those preads came from the alias
pass. Keeping duplicate exported symbols lazy while reading the
remaining aliases from the in-memory string tables fixes that and
drops RSS by 12 MiB.

On this workload, though, openat triples from 1,223 to 3,686. 14/15
keeps more exported symbols lazy, so more distinct symbols trigger
lazy lookups. 13/15 doubles the opens per lookup: an O_PATH open
followed by a /proc/self/fd reopen.

13/15 also rewrites the same function as Namhyung's 24/26 ("perf
symbols: Use dso data cache in dso__load_symbol_names()"). His patch
reads through the cached data fd instead of reopening, also avoiding
repeated DEBUGLINK re-parsing. 13/15 does not apply on top of his v4.
14/15 conflicts with his 24/26 too, since 24/26 changed
read_symbol_names() to take a read callback.

In my opinion, the two series complement each other: his 24 removes
the per-lookup opens and your 14 removes the alias-pass preads. Would
it make sense to drop 13 (perhaps keeping the is_regular_file() chroot
fix) and rebase 14 on his series? If you still want the FIFO/symlink
check, the data cache open might be a good place for it, since it would
run once per open and cover the other data cache users as well.

I'd also second the procfs point raised earlier: without procfs
mounted, the /proc/self/fd reopen fails and lazy names show up as
[unknown]. Perhaps dso__can_reopen_symtab() could return false when
procfs__mountpoint() is NULL, so perf falls back to eager loading.

[1] https://lore.kernel.org/linux-perf-users/20261214000421.407395-1-namhyung@kernel.org/

Thanks
Alireza
