Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500123;
	b=xK0pDAE7VtwFLIKV7DLwWoSFhuni2n4JGVfsd3oOSSzOLGHmt65fpAez9brhd5mF5E3k
	 NhnWAYgw3jT2bNEQETowVXHMnoXNeLl7DTdq71Cfz+FVICly5/eWqIVb50MP/lkp2oeIZ
	 YzkDeweGITrOf9HmPrYZ00BkPSX6E4ZknZUShuBidQB/ZkxkOcI9EvpZlgLtK/KNmkCxK
	 CvQB/sEhsgqcd+AhQhn1uUy43WIYb0N+DdOowewN4TUI6r09uV0fTNtsohTwsc7C7wDvb
	 jojzkEkiH4erQa7umR3dFjqhWeEn/KqPw7nAPE2WWccomE1HXspiTCgsFXXiOOYGlgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2JnT3QTNBULTVcqdptuJKT3Gzm/yBQP5KAe0P6QFJ+o=;
	b=Yh/lOYkwnFggeleV6Da7/59NGOO1vT9SCIXfKeMW+nOo0NJVm+tAHZKGudDZQQG8DdDl
	 ZcF/iD51Ak6WVssUvEF/RVWPAzIOI5kduXA7VVkkE9yAZcW4p7yjIDNIy/5oUnpOv7zOj
	 J+R3zElSBC+4UfVTlmFWSH5F0R9wXCsrucYRd5hXO48OmLXcRc8qA0/9gZtbymZJguYXe
	 3B1vZZplaQQSbEIWPi4NkzdbFEkCcRuFrg+0iQIjec/ftFkETanPYuAoqfF26EcugoSst
	 B/xv1fq3WdZ3KU/z3Tatyucw5ADvvyZXI4zCVf+NSq/MF+smjHN+HTD5FU5/ppTVDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdKrztRG;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CB6606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 23:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdKrztRG
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b9217a01f6so44650847b3.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 15:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500122; x=1799104922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JnT3QTNBULTVcqdptuJKT3Gzm/yBQP5KAe0P6QFJ+o=;
        b=VdKrztRG3Y6hQiVAzjOB/d3lUUQj7Oct1pSlBZADMc7yEkdVi+Rg4A1gci56Nn5Q8J
         ZPkLA/A780REzHSXmvKpQ4q8CJ/bofvKqShPpnIltuwQJaAN8+5u9wI0/9QAx7i0A9hF
         TSCmvBVM1JTuUn37VuvAPkNJKjWcvJ+OZZamcXfm2bxFyh7Aehegozov9wVdm8NKkonW
         UW5YpAJAO4Z2SU9qNQ23lvWg6xhWiSIaHDV78v8mMG3Kby4BHNrS2pdIJ1x4bJnNZ5Ux
         D+b99Wr5DhQTYpOrXdF+MsgjT/RWO8qTm/q1vpz1+zbmtzunvSUJfFRie57m7jJO6+m7
         huVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500122; x=1799104922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JnT3QTNBULTVcqdptuJKT3Gzm/yBQP5KAe0P6QFJ+o=;
        b=h/LHcmWQozJJTXzAaoBYtAuXzo1/M3ZE7BueKo3dwv7bwvW++8vkkG8irZbz5i80wb
         7FcggPM56vYKwlhZVsR8wW76etq8lUgSPU8qdSfvjFAwT5eSVhLBHkNG44B1AKz2r8YD
         cj8dv45rAQhI2vxO9dbgYvW61yCTxrdk2ZBUvd3H6xhIbFjiGqybUaE42SklQ5rz9dqi
         JfRpZP+MDT+DNbkqLvGjVtyN7v0FK+12LtPn3VTJv0OxqutY7j7DkKzqPJMtz7tFzNLd
         e038N/0K6U+aXvOqz/nvrYkA74WgzMgYt2/X3v/Wd9qoUBcRUa5rBqWJvBd4vHgb+deZ
         Lh+A==
X-Forwarded-Encrypted: i=1; AL+hErG6iXIpU2GhKSMTiGE42PmQr3qTAYOgnIz/LrHPsEVW7JPIjnQh8MT1j6HXQlvrBvScAImFpUM6cGtcWMVXKfwo@vger.kernel.org
X-Gm-Message-State: AB4q+uGoJV6dOUFh6HVemUFidaK9jgQsWsGxycoaRhCpuBDpoTIovvta
	s6GkChOb+T4YpULOjPQ6iVt7sQjuCZvXKYDtEujpzu0QUPHheBuA/Jf8
X-Gm-Gg: AZFdTZfiEUHTwDkAxKeKm0RMRcIR+DzxYqhLQcJ6JFHnOa9YjEzy1HHm5z3p3nzVfRb
	LY5wpIuf3TeNJpPoXrl2bLthEvTQO3g/zvoQnvwhk6YCiCJkAOyXElYggWeWfKaUtH76Z4+mNpt
	6+FpHhwL7bVKLTvFkj5xkiT1q1e0MDzZvK9DvFRmkgrGN5h5p7SuVYehfeqQ+KhZE8jZm6jtrdY
	2+cx7DfHD4v1imPLWxuVETIIqLaCJVNlEgm/cALGaf332AlzpLcmv532SfN/NEFrS7CZeJhrbd2
	SjsbZDHrjwRCQefghT74SJ5fRbPq9Z3Vt2dX+a8dQ9972zQ8C+NHaCY6Clt4Z9mHgV9K2IzgQbA
	A2EQ/jS/wkt1zDHM/gvjFlHi25Q0LEhq+s0HeNXCrtgBID3XvXi0+NL8rb/b8eIrtW9U2dAznNu
	G2vXM2V+9XwMBNvppLW+Oam4ci02FIzOTIvnQAbeBWJgF9Usp9XZuZuCJD2UeP6t0RiZaQ0akPC
	/LpmjC1Iv5tYgHaB8Xz9f7gtIJa3wFkXdPoK74SBbjne3qEqiVJDb9qQW9lwiUW2qN5ECXV+s4e
	yDB75iNfbE19ssW6W4EvgGIsJV3SMyrEYBiDzyq/a1kbWWOHphi187gMP3p7fx4CRJPEjmmHJLd
	sjXQO1n5UkLGSXQSBxpg0M9+gEq/Aud6PzhLx3uPhjS/qzwW7luHQ0hWzc4b3LJwt
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id 00721157ae682-8b94207ceabmr34151757b3.62.1798500121956;
        Mon, 28 Dec 2026 15:22:01 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm128689047b3.34.2026.12.28.15.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:22:01 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Melo <arnaldo.melo@gmail.com>,
	Alireza Haghdoost <haghdoost@uber.com>,
	Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
Date: Mon, 28 Dec 2026 23:21:59 +0000
Message-ID: <20261228232159.4725-1-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
References: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 06:50:02PM -0300, Arnaldo Melo wrote:
> I'll post a series for generating Firefox profiler from perf data as
> well, planning to then move to perfetto output from perf data as well,
> not using perf script.

Thanks Namhyung and Arnaldo for looping me in!

Sharing the protobuf encoder within perf sounds great. Perfetto only
needs varints and length-delimited fields, so a small generic writer
would work for both.

On moving the Perfetto exporter to perf data convert, I'm generally in
favor, but I do have some reservations.

Mainly, this comes down to perf script having a lot of shared
infrastructure for filtering samples, setting up callchains and so on,
while perf data convert only has the bare essentials, with each
converter setting up its own session.

Specifically, I see the following missing from perf data convert:

 - DWARF callchains: perf script sets up callchain unwinding for each
   event, which each converter has to do itself today. The JSON
   converter, for example, writes empty callchains for DWARF
   recordings.
 - Inlined frames: perf script shows inlined functions as their own
   frames by default, while the JSON converter never shows them.
 - Symbols: options to point perf at the right kernel image, kallsyms
   and binaries, or to limit the callchain depth.
 - Filtering: limiting the output to some cpus, processes, threads,
   commands, DSOs or symbols.

The first two in particular are very important to me.

Is the plan to port all of these over as well? Ideally they would live
in perf data convert itself, so that every converter gets them and
matches perf script.

The other nice thing perf script perfetto does is open the trace in the
Perfetto UI automatically: it serves the trace on 127.0.0.1:9001, where
the UI fetches it from. This is really nice for quick iteration, and it
would be a shame to lose it.

Would we want to support this in perf data convert as well, or keep a
thin perf script on top which does this?

I'd love for us to align on these points before considering this
different approach.

Thanks,
Lalit
