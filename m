Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765807;
	b=kPWwD29h3ihaAeFY2LiNIni3mtUeMv8MP/0H6CSz6ZjUbYF5mLsETK3pniRXlq+aTXjL
	 LU95WZMWNFWjWAMlMgN7LIpZdb/Snbml4jinLqlUVDAdhweYJsGvvPIp1F7f/40UuHhgx
	 93lAw2H+rUX/U5pCkeCyTpSEDkE+d7gKnN6rVyjlwA45KgYt6Gv3kp/PtdfSHYMYpulQw
	 TK+AyaIcMYh0Iy7Yo55LXPqQePy+mFW7ByGZyhfyQ+IBRiZpIVhU4S4JJkvzWefi38aQY
	 uKgGAivAfEXC+btI6gzwExGotJ4jEwwlMd9gDTmAlbJyZYBB10zoqQZk8rDORTLn+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SOu07kI5D/1mZLcfWk5lydpGNpV85fMvyKhhymrW7MQ=;
	b=VXzF77NMhA3szTsVqygT3siiSGX1FAU8R2XryV7TQqkz4uXSco8g7r/3+QlgGQJxqaE9
	 HO++I1eGRBwuL+jX26nJ+P1d9yH1r9ctf6VQkACzcK8IiOhvU38oDgxbY0KZmVMnvmVnK
	 B3L+L9qmqi7oKlOx7j/mYsxb7/Oacd1hOSnyrq85mCfzeDyUKBuSu2ubCdtI/cSbvUOia
	 PFhOejfk5iER10OH8oMpb6u29Fb+jt/PIScnTM4kbxvCGwtbFSqQ3wX36GVjeMCAxAa9n
	 j+EdaM9OZtNQQnfK2DIUO+ECVt4p+zdrFkct05WYY3gSx90qAAm/rMxfglyhLBXd45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZQepPvBF;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2B2606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZQepPvBF
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57289376805so145339b6e.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765806; x=1797370606; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SOu07kI5D/1mZLcfWk5lydpGNpV85fMvyKhhymrW7MQ=;
        b=ZQepPvBF1/jMLmvzjbje+y2P7zln1VivBsunewAnNG7I1tCONFEhdzss5TSSD5zUYC
         d9d3sdtXWquLCy+holKLFKNYp83uwerCcq+jlmLIG2RkuP+An3I04qBOvcupAGRax+F+
         NSa86G3kziVUR3sZa8sagh3eerYEb2KwvqD4eM8oR1nP0aTsaJCIoFFoLLhmbDLF0lgx
         OIAIVScFasqLe6/73XU6/n7vJc+pQ/Q7CJeLrqWEIlEl7pY+fxI5oTfl6pwewZ/mruGH
         vR4HFfA5aAHmc0K62woQcdrQdMG1JpsbdUcGIbtZoE7Z4iYPzFB0FlSJIoUac8EmZMbV
         +4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765806; x=1797370606;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOu07kI5D/1mZLcfWk5lydpGNpV85fMvyKhhymrW7MQ=;
        b=Mc73Yicwfo4AeYy6oqKQzfbTUU0Tt8d4cla53CcucX+CIienD0l/2nGnSTWI/T2rd8
         VTYcgFtTGvOZ58LG4I1LJE8eEHg5xFCXaHrOUrpnLkKqobH+XvOHM5sgMeIBGon391By
         Th1/NdS0tBK1XkuTVoEyD4BnVmHBdwIox0MIIWkNj2Th67BXgGHd+RiY5Z5GPIuYWGTS
         UwltWgl+/O44xKXZrvJ1z8g2eYjTYxSFVLMidD9ptsW6dAZJkqknb4Mqf6CnVOdfpqBX
         bDSwo/PrvK8LetQHDeRAP67qUv2FhWFLS9N8YOLrT5A5VqGz6DsVO8M1BTQsoYeESeyD
         V//g==
X-Forwarded-Encrypted: i=1; AL+hErHKaQbpJwKu05hUlGoign9B8sEamgNcJPLCtm79pa3Aitkj3Xi1u0fAG18N/miWa/QmLFdyfPVGVCbZxa4di/BI@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ji+i4qDQYIKWRB9ssYZFNYbg8+GhBr1mj8qj8SOJXoNltHGrI
	rylBwN73Rruw8Qy5B6BFj4jE4phjWmoX1T4s6DRprWH7V3qhFW75IzkumWg/QhYvh7Lle+AwdAJ
	yMzVqOmmZQA==
X-Received: from oicuy1-n2.prod.google.com ([2002:a05:6809:20c1:20b0:57e:8e99:8f09])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:179e:b0:4e4:627a:e0a5
 with SMTP id 5614622812f47-57f93efebf4mr532338b6e.40.1796765806302; Tue, 08
 Dec 2026 13:36:46 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:29 -0800
In-Reply-To: <CA+w=M=QRdN6N89c0KxLrwPe-L4E9HXjtK5ayiG=hf0Qt0VQVuA@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-13-irogers@google.com>
 <CA+w=M=QRdN6N89c0KxLrwPe-L4E9HXjtK5ayiG=hf0Qt0VQVuA@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-4-irogers@google.com>
Subject: Re: [PATCH v12 12/12] perf symbol: Enable lazy symbol loading by default
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 2:19 PM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Thanks for pushing this forward. I agree lazy loading should become the
> default eventually, but I'd recommend keeping eager as the default for
> a while and leaving this patch out for now.
>
> My main worry is use cases we don't know about. symbol_conf is shared,
> so this changes every tool that loads userspace ELF symbols, not only
> report, script and top. Only those three (and perf bench symbols) have
> --no-lazy-load-symbols, and there is no perfconfig option for the
> others. Many of these uses are not memory sensitive, so they would take
> the risk for no gain.
>
> One example: perf probe -x <perf binary> --funcs
> --filter '*' (about 59k symbols) gives the same output, but makes
> 57,152 pread() calls instead of 2 and takes 0.18 s instead of 0.11 s.
> Each name is read with its own pread(), so the cost grows with the
> number of symbols.
>
> Users who need the memory savings in report, script and top can already
> pass --lazy-load-symbols. Once we at Uber have results from wider use,
> I'm happy to send the patch that flips the default, or to review yours.

Sounds good -- I'll drop the default-on patch for v13 so eager stays the
default for now while we land the rest of the work.

In v13 I'll also include fixes for the two gaps you pointed out:
- Bulk sequential pread() (32 KiB buffer sorted by name_off) in
  dso__load_symbol_names() and in-memory Elf_Data alias/IFUNC handling,
  so bulk name walks like perf probe --funcs make ~O(strtab_size / 32 KiB)
  pread() calls instead of one per symbol (for example, on 56k-symbol
  libLLVM.so.21.1, perf probe --funcs --filter '*' drops from 56,105
  pread64() calls / 129.5 ms to 127 pread64() calls / 101.5 ms, vs
  105.5 ms eager).
- A core.lazy-load-symbols perfconfig option plus --[no-]lazy-load-symbols
  across annotate, c2c, diff, probe, trace, and bench symbols.

When we do revisit enabling lazy loading by default later, defaulting
perf probe to eager (since it always walks all symbols by name) and
possibly promoting a DSO from lazy to eager once a high fraction of its
symbols have been resolved are also worth considering.

Thanks,
Ian
