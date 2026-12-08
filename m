Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766317;
	b=ypMyzx6G0yY/XVueDve7Wzw7FPHT97YbO29jPVKYtATj1vF+/e+TlydgyZkpF3OnJvqG
	 EVhDVVxyB7aXrIahACT+8vyyc1quJgCVLT8aGADWp5Xy6k9yDyUnD6A7+dhjoFBrFFXgj
	 ZGvu4XqrF643W5Qqyn6qzCCr15JAZP/3qE2G2+bKjj5bO6yPgUj4tx3mXAOeiYXjdg/gT
	 MKjZJZk//Xg+hDBbW6LcxdR7mDVxLC0hsnq/mv7DDs7j+WW7PIyc+KF12bn92gEOG43ec
	 p6Ye7nQZr+rkZsywBNrZ6THXhmWd4HH0px96v6MTyHvPOh0gC7Y0D5tTvj7OoDXkUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=X/QbBMx6aWeqtOx9ImtNju1jAPO8lNQU2pCH5stwxVg=;
	b=M6nMhJsoUWhMb9aTS2lwj8t0gz+YmOUYerNPvBGqfWC400OjCm8Ah07bVz+QmqUtS+5+
	 mRNYv8p/C2ulgfo0bx7S+sSFM6/WbINC1gICAmDsUloQXG91eY4SJZXvtxvc7kTF7TGTb
	 rEc6K9+uwgDW6GuYmstBtxS0JzpZW9I4IzhYqZdWkv3n5HrBqG1Frk3CX2a305uh2Uhm1
	 8Gq0ofz4bx0eBtWJAtpObHQQ5fVggDDpfe0wwjRmLMTTupP7KYxaVr5WFYiciBw2BIH75
	 Y7BhWKRpRF1w89hpVUOR0XJue/7g6ddX9UmTQMHv/G/5qz80u8JZ+C+0XS+yWplUC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eNt4TFtz;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51B3606A333
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51B3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eNt4TFtz
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-492f39f29c4so326446fac.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766315; x=1797371115; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/QbBMx6aWeqtOx9ImtNju1jAPO8lNQU2pCH5stwxVg=;
        b=eNt4TFtzR3zf2uGjCk3PfglVyLR4lG7iYV8NdXbivGN5nOwv/XzGwHjBcmC4iK3aKF
         Iruir1aGJPc9ibEjBt8pdT7pE/YKydQhhfMtmiPZJ4D1AYkmYAMJmfvE0sG8P1ZKfCVp
         eRsFdOmTnruphRqduaubjzYrO7fQG0nW9oUwsGw8nhQr0h4OJa5AxNefGienzQ4POYJG
         YU822gaw8/Lpp+eWl38ks2gcZ/K7SYFRkKUe8v6/j//JuWWtMPJvuOvwlzRsCXEPn7ig
         6jnqxX1YuVX7jVmFkaweIByY3HF/NuBtIki9Rx9Bljq9SvUhB3J1nVHVjsVLEdd7FHNj
         bpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766315; x=1797371115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/QbBMx6aWeqtOx9ImtNju1jAPO8lNQU2pCH5stwxVg=;
        b=dajBzNKmiUS8/JTueKrH1jTgrlXD4Xt+YjNs4NBrADXl7dAP+Cf74hJSVu/1g25vrD
         pToBIBhPR9VMCJ2OMzSjoufMFshJvUcxMeDSVBW/v6S5q2v4sDC2qRtg3eNlYLukZffT
         afRZ9BpuKTWIZV31haQccPoBaGTAwQYUADHtBXcKcsteg3gZWWMp2YCnQ4/VMu76FpFF
         9GfM2sxbb5ZTYnFFp7uXHbn7C/8+Fqrbu451+cNomeD/hbDXF8ndxuye+HpnCINcUfrA
         329nwtO3jWnJ7Ae7GPxTZmJfl5a+WAwy6CbnwpiZay6nCnF0RGFsR4RHD4Wvmz2QKKLN
         WykQ==
X-Forwarded-Encrypted: i=1; AL+hErH3MET/Zi13gniEkNS8jZiCLRCwUutMSZXpNYCO0v6q08DZm1ORVbAPAu+zSqxianPWN53TSkZPJohcHhn6xyFf@vger.kernel.org
X-Gm-Message-State: AB4q+uFUoj76/1MO6ENci4FuhfBjqOaejVFZ61jd7GDJQc9ptv9QgIFM
	4VrAI82zV6ha1XGgHC/goKykIOVaPMKsZ+g5n7+FJZLwk0+O3hwu5zE7GElY5zadBX2MWkUocxH
	AH7etl31FkA==
X-Received: from oacag6-n2.prod.google.com ([2002:a05:6871:9006:20b0:4a9:5262:cb18])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:788e:b0:4b6:7d67:1ee1
 with SMTP id 586e51a60fabf-4f515a29f74mr279317fac.22.1796766315332; Tue, 08
 Dec 2026 13:45:15 -0800 (PST)
Date: Tue,  8 Dec 2026 13:45:07 -0800
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214508.2300690-1-irogers@google.com>
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Alireza Haghdoost <haghdoost@uber.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim <namhyung@kernel.org> wrote:
>
> Currently, the DSO data cache (struct dso_data) maintains a single file
> descriptor, page cache rb-tree, file size, and error status per struct
> dso, assuming callers only read from dso__binary_type(dso) (such as
> instruction annotation or Auxtrace decoding).  However, a single DSO can
> need cached file access for more than one binary type -- for example,
> its runtime binary alongside separate debuginfo/symtab files used for
> lazy symbol name resolution.

Hi Namhyung,

Thanks for putting this together -- it's a nice cleanup for the DSO data
cache. Sashiko and Alireza already covered the specific issues on the
other patches, so I won't repeat those; I only have one comment on patch
18/21 regarding the lazy_lock naming/design (replied inline there) and a
quick note to Alireza on the load-time alias pass.

One coordination note: v13 of my symbol-shrinking series (sending
shortly) already adds a dedicated dso->data.cache_lock rw_semaphore and
moves dso->binary_type / dso->bintype_searched to _Atomic fields with a
lockless fast path in dso__find_binary_type(), which lines up with the
Sashiko feedback on patches 1, 2, 8, and 15. Happy to rebase whichever
way makes merging easiest.

Thanks,
Ian
